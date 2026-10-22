<?php
// =====================================================================
//  api_insert.php : la "boîte aux lettres" du serveur
//
//  Le Raspberry Pi (programme_blueconnect.py) envoie ici ses mesures.
//  Ce fichier les range dans votre base eco3 :
//    - une ligne par capteur dans   eco3_mesure
//    - l'état des équipements (fenêtre, porte...) dans   eco3_etat_actionneur2mesure
//  Il répond "200" si tout est enregistré, sinon un code d'erreur + un message.
// =====================================================================
require __DIR__ . '/config.php';
header('Content-Type: application/json; charset=utf-8');

// Petite fonction : envoie la réponse au Raspberry puis arrête le programme
function fin(int $code, array $donnees) {
  http_response_code($code);
  exit(json_encode($donnees, JSON_UNESCAPED_UNICODE));
}

// ---------- ÉTAPE 1 : vérifier la clé secrète ----------
if (($_SERVER['HTTP_X_API_KEY'] ?? '') !== API_KEY) {
  fin(401, ['erreur' => 'clé invalide']);
}

// ---------- ÉTAPE 2 : lire et vérifier ce que le Raspberry a envoyé ----------
$d = json_decode(file_get_contents('php://input'), true);
if (!is_array($d)) {
  fin(400, ['erreur' => 'données illisibles']);
}

// Correspondance :  type du capteur dans eco3_capteur  =>  nom du champ envoyé par le Raspberry
$capteurs = [
  'Température' => 'temperature',
  'Humidité'    => 'humidite',
  'CO2'         => 'co2',
  'AQI'         => 'aqi',
  'Luxmètre'    => 'luminosite',
];
foreach ($capteurs as $champ) {
  if (!isset($d[$champ]) || !is_numeric($d[$champ])) {
    fin(400, ['erreur' => "champ invalide : $champ"]);
  }
}

$pdo = db();

// ---------- ÉTAPE 3 : retrouver la salle (table eco3_zone) ----------
$nomSalle = trim($d['salle'] ?? '') ?: SALLE_DEFAUT;
$q = $pdo->prepare('SELECT id_zone FROM eco3_zone WHERE nom = ?');
$q->execute([$nomSalle]);
$idZone = $q->fetchColumn();
if ($idZone === false) {
  fin(400, ['erreur' => "salle inconnue dans eco3_zone : $nomSalle"]);
}

// ---------- ÉTAPE 4 : retrouver chaque capteur (table eco3_capteur) ----------
$idCapteurs = [];   // exemple : ['temperature' => 1, 'co2' => 7, ...]
foreach ($capteurs as $type => $champ) {
  $q = $pdo->prepare('SELECT id_capteur FROM eco3_capteur WHERE type = ? LIMIT 1');
  $q->execute([$type]);
  $id = $q->fetchColumn();
  if ($id === false) {
    fin(500, ['erreur' => "capteur '$type' absent de eco3_capteur : exécutez ajout_capteurs.sql"]);
  }
  $idCapteurs[$champ] = (int)$id;
}

// ---------- ÉTAPE 5 : la date de la mesure ----------
// (si le Raspberry était hors-ligne, il envoie la date d'origine de la mesure)
$instant = date('Y-m-d H:i:s', strtotime($d['date_mesure'] ?? '') ?: time());

// Si cette mesure existe déjà (envoi en double), on ne la réenregistre pas
$q = $pdo->prepare('SELECT 1 FROM eco3_mesure WHERE id_zone = ? AND instant = ? LIMIT 1');
$q->execute([$idZone, $instant]);
if ($q->fetchColumn()) {
  fin(200, ['ok' => true, 'info' => 'déjà enregistrée']);
}

// ---------- ÉTAPE 6 : retrouver les états des équipements ----------
// Le Raspberry envoie par exemple : {"Fenêtre": "Fermée", "Porte": "Ouverte", ...}
// On cherche dans eco3_actionneur / eco3_etat_actionneur les lignes qui correspondent
// pour CETTE salle (le nom de l'équipement commence par "Fenêtre", "Porte", etc.).
$idEtats = [];
foreach (($d['actionneurs'] ?? []) as $equipement => $etat) {
  $q = $pdo->prepare('SELECT e.id_etat
                      FROM eco3_etat_actionneur e
                      JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur
                      WHERE a.id_zone = ? AND a.nom LIKE ? AND e.etat = ?');
  $q->execute([$idZone, $equipement . '%', $etat]);
  foreach ($q->fetchAll(PDO::FETCH_COLUMN) as $idEtat) {
    $idEtats[] = (int)$idEtat;
  }
}

// ---------- ÉTAPE 7 : enregistrer (tout ou rien grâce à la transaction) ----------
$nbPersonnes = isset($d['nb_personnes']) ? (int)$d['nb_personnes'] : null;

try {
  $pdo->beginTransaction();

  $insMesure = $pdo->prepare('INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur)
                              VALUES (?, ?, ?, ?, ?)');
  $insLien   = $pdo->prepare('INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (?, ?)');

  foreach ($idCapteurs as $champ => $idCapteur) {
    // une ligne dans eco3_mesure pour ce capteur
    $insMesure->execute([$idCapteur, $idZone, $instant, $nbPersonnes, (float)$d[$champ]]);
    $idMesure = (int)$pdo->lastInsertId();

    // on relie cette mesure à l'état de chaque équipement au même moment
    foreach ($idEtats as $idEtat) {
      $insLien->execute([$idEtat, $idMesure]);
    }
  }

  $pdo->commit();
} catch (Throwable $e) {
  $pdo->rollBack();   // en cas de problème, on annule tout pour ne pas laisser de données à moitié écrites
  fin(500, ['erreur' => 'enregistrement impossible : ' . $e->getMessage()]);
}

fin(200, ['ok' => true, 'mesures' => count($idCapteurs), 'equipements_lies' => count($idEtats)]);
