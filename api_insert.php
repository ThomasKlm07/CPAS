<?php
// =====================================================================
//  api_insert.php : la "boîte aux lettres" du serveur
//
//  Ce que fait le programme, en résumé :
//    1. le Raspberry Pi (programme_blueconnect.py) envoie une mesure à cette adresse
//       (bouton ENVOYER), au format JSON, avec une clé secrète ;
//    2. le programme vérifie la clé, puis vérifie que les données sont complètes ;
//    3. il retrouve la salle dans la table eco3_zone ... ou la CRÉE si elle n'existe pas encore ;
//    4. il retrouve les capteurs dans eco3_capteur (et crée ceux qui manquent) ;
//    5. il retrouve les équipements de la salle (fenêtre, porte...) dans eco3_actionneur
//       et leurs états dans eco3_etat_actionneur (créés eux aussi s'ils n'existent pas) ;
//    6. il range tout dans la base :
//         - une ligne par capteur dans   eco3_mesure
//         - l'état des équipements au moment de la mesure dans   eco3_etat_actionneur2mesure
//    7. il répond au Raspberry : "200" si tout est enregistré, sinon un code d'erreur + un message.
//
//  Tout est enregistré "en bloc" : si un problème arrive en cours de route, RIEN n'est écrit
//  (on évite ainsi des mesures à moitié enregistrées).
//
//  Le Raspberry envoie par exemple ce JSON (une ligne du fichier mesures.jsonl) :
//    {"co2": 650, "aqi": 2, "temperature": 21.5, "humidite": 45.3, "luminosite": 300,
//     "salle": "A203", "nb_personnes": 24, "actionneurs": {"Fenêtre": "Fermée"}, "date_mesure": "2026-11-12 09:30:00"}
// =====================================================================
 
// "require" = on recopie ici le contenu de config.php (mot de passe de la base, clé secrète, fonction db()).
// __DIR__ = le dossier où se trouve ce fichier.
require __DIR__ . '/config.php';
 
// On prévient celui qui reçoit la réponse (le Raspberry) qu'elle est écrite en JSON.
header('Content-Type: application/json; charset=utf-8');
 
// ====================== 1) PETITES FONCTIONS (utilisées plus bas) ======================
 
// Envoie la réponse au Raspberry puis arrête le programme.
//   $code    : le code de réponse (200 = tout va bien, 400 = données incorrectes, 401 = mauvaise clé, 500 = problème serveur)
//   $donnees : un tableau qui sera transformé en JSON (par exemple ['erreur' => 'clé invalide'])
function fin(int $code, array $donnees) {
  http_response_code($code);                                   // le code lu par le Raspberry (code != 200 -> il garde la mesure)
  exit(json_encode($donnees, JSON_UNESCAPED_UNICODE));         // exit = on affiche la réponse et on s'arrête là ; UNESCAPED_UNICODE = les accents restent lisibles
}
 
// Crée une salle dans la table eco3_zone et renvoie son numéro (id_zone).
//   $pdo : la connexion à la base       $nom : le nom de la salle, par exemple "A202"
// Une salle "A203" (bâtiment A, étage 2) est rangée dans la zone "Etage 2 A" si elle existe
// (l'étage 0 donne "RDC_A"). Pour "Autre" ou un nom inhabituel, la salle est créée sans zone parente.
function creer_zone(PDO $pdo, string $nom): int {
  $etage = null;      // null = "pas de valeur" (la case restera vide dans la base)
  $parent = null;
 
  // preg_match cherche un modèle dans le texte : une lettre, puis un chiffre (l'étage), puis 2 chiffres (le numéro).
  // Si ça correspond, $m[1] contient la lettre et $m[2] le chiffre de l'étage.
  if (preg_match('/^([A-Za-z])([0-9])[0-9]{2}$/', $nom, $m)) {
    $batiment = strtoupper($m[1]);     // strtoupper = en majuscules ("a" -> "A")
    $etage = (int)$m[2];               // (int) = on transforme le texte "2" en nombre 2
    // Nom de la zone qui contient la salle, écrit comme dans la base : "RDC_A" ou "Etage 2 A"
    $nomParent = ($etage === 0) ? "RDC_$batiment" : "Etage $etage $batiment";
 
    // On cherche cette zone parente. Le "?" sera remplacé par $nomParent : c'est une "requête préparée",
    // elle protège la base (le texte ne peut pas être pris pour une commande SQL).
    $q = $pdo->prepare('SELECT id_zone FROM eco3_zone WHERE nom = ? LIMIT 1');
    $q->execute([$nomParent]);
    $id = $q->fetchColumn();                      // fetchColumn = la première valeur trouvée, ou false s'il n'y en a pas
    $parent = ($id === false) ? null : (int)$id;  // zone parente introuvable : on laisse la case vide
  }
 
  // On ajoute la nouvelle salle dans la table eco3_zone
  $q = $pdo->prepare('INSERT INTO eco3_zone (nom, id_zone_container, etage) VALUES (?, ?, ?)');
  $q->execute([$nom, $parent, $etage]);
  return (int)$pdo->lastInsertId();               // lastInsertId = le numéro que la base vient de donner à la ligne ajoutée
}
 
// Retrouve le numéro (id_capteur) d'un capteur à partir de son type ("CO2", "Température"...).
// S'il n'existe pas encore dans eco3_capteur, il est créé avec les informations de $def.
//   $def = [nom, description, unité, résolution, précision, valeur min, valeur max]
function id_capteur(PDO $pdo, string $type, array $def): int {
  $q = $pdo->prepare('SELECT id_capteur FROM eco3_capteur WHERE type = ? LIMIT 1');
  $q->execute([$type]);
  $id = $q->fetchColumn();
  if ($id !== false) {
    return (int)$id;                              // le capteur existe déjà : on renvoie son numéro
  }
  // Le capteur n'existe pas : on l'ajoute (cela évite d'avoir à exécuter ajout_capteurs.sql à la main)
  $q = $pdo->prepare('INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax)
                      VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
  $q->execute([$def[0], $type, $def[1], $def[2], $def[3], $def[4], $def[5], $def[6]]);
  return (int)$pdo->lastInsertId();
}
 
// Renvoie la liste des numéros d'états (id_etat) des équipements de la salle.
// Le Raspberry envoie par exemple {"Fenêtre": "Fermée", "Porte": "Ouverte", ...}. Pour chaque équipement :
//   - on cherche dans eco3_actionneur un équipement de CETTE salle dont le nom COMMENCE par "Fenêtre"
//     (dans la base, ils s'appellent "Fenêtre A203", "Porte A203"...) ;
//   - s'il n'existe pas (cas d'une salle nouvelle), on le crée : "Fenêtre A202" ;
//   - on cherche l'état ("Fermée") dans eco3_etat_actionneur ; s'il n'existe pas, on le crée.
function etats_equipements(PDO $pdo, int $idZone, string $nomSalle, $equipements): array {
  $ids = [];
  if (!is_array($equipements)) {
    return $ids;                                  // pas d'équipements envoyés : rien à relier
  }
  // foreach = "pour chaque" : à chaque tour, $equipement vaut "Fenêtre" et $etat vaut "Fermée", puis "Porte" / "Ouverte"...
  foreach ($equipements as $equipement => $etat) {
    $equipement = trim((string)$equipement);      // trim = on enlève les espaces au début et à la fin
    $etat = trim((string)$etat);
    if ($equipement === '' || $etat === '' || strlen($equipement) > 100 || strlen($etat) > 100) {
      continue;                                   // continue = on saute cet équipement et on passe au suivant
    }
 
    // Dans une recherche LIKE, % et _ sont des caractères spéciaux : on les "protège" avec un \
    // puis on ajoute % à la fin, qui veut dire "n'importe quoi après" (donc : le nom commence par $equipement).
    $debut = str_replace(['\\', '%', '_'], ['\\\\', '\\%', '\\_'], $equipement) . '%';
    $q = $pdo->prepare('SELECT id_actionneur FROM eco3_actionneur WHERE id_zone = ? AND nom LIKE ?');
    $q->execute([$idZone, $debut]);
    $actionneurs = $q->fetchAll(PDO::FETCH_COLUMN);   // fetchAll = TOUTES les lignes trouvées (il peut y en avoir plusieurs : 2 éclairages en C108)
 
    if (!$actionneurs) {                          // liste vide : l'équipement n'existe pas dans cette salle, on le crée
      $q = $pdo->prepare('INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (?, ?, ?, ?)');
      $q->execute([$idZone, "$equipement $nomSalle", $equipement,
                   "$equipement de la salle $nomSalle (créé automatiquement par BlueConnect)"]);
      $actionneurs = [(int)$pdo->lastInsertId()];
    }
 
    // Pour chaque équipement trouvé (ou créé), on retrouve l'état envoyé par le Raspberry
    foreach ($actionneurs as $idActionneur) {
      $q = $pdo->prepare('SELECT id_etat FROM eco3_etat_actionneur WHERE id_actionneur = ? AND etat = ? LIMIT 1');
      $q->execute([$idActionneur, $etat]);
      $idEtat = $q->fetchColumn();
      if ($idEtat === false) {                    // état jamais vu pour cet équipement : on le crée
        $q = $pdo->prepare('INSERT INTO eco3_etat_actionneur (id_actionneur, etat) VALUES (?, ?)');
        $q->execute([$idActionneur, $etat]);
        $idEtat = $pdo->lastInsertId();
      }
      $ids[] = (int)$idEtat;                      // [] = on ajoute ce numéro à la fin de la liste
    }
  }
  return $ids;
}
 
// ====================== 2) VÉRIFICATION DE LA CLÉ SECRÈTE ======================
// Le Raspberry envoie la clé dans l'en-tête "X-API-KEY" ; PHP la range dans $_SERVER['HTTP_X_API_KEY'].
// "?? ''" = si l'en-tête est absent, on prend un texte vide. Mauvaise clé : on refuse tout de suite (code 401).
if (($_SERVER['HTTP_X_API_KEY'] ?? '') !== API_KEY) {
  fin(401, ['erreur' => 'clé invalide']);
}
 
// ====================== 3) LECTURE ET VÉRIFICATION DES DONNÉES ======================
// file_get_contents('php://input') = le contenu brut envoyé par le Raspberry (le texte JSON).
// json_decode le transforme en tableau PHP : $d['co2'], $d['salle'], $d['actionneurs']...
$d = json_decode(file_get_contents('php://input'), true);
if (!is_array($d)) {
  fin(400, ['erreur' => 'données illisibles']);   // ce n'était pas du JSON correct
}
 
// Pour chaque grandeur mesurée :
//   type du capteur dans eco3_capteur  =>  [nom du champ envoyé par le Raspberry, informations utilisées
//                                           SEULEMENT si le capteur n'existe pas encore dans la base]
// Les informations sont dans l'ordre : nom, description, unité, résolution, précision, valeur min, valeur max.
$capteurs = [
  'Température' => ['temperature', ['DHT22 température', 'Température mesurée par le capteur DHT22 du boîtier BlueConnect', 'degré celsius', 0.1, 0.5, -40.0, 80.0]],
  'Humidité'    => ['humidite',    ['DHT22 humidité', 'Humidité relative mesurée par le capteur DHT22 du boîtier BlueConnect', '%RH', 0.1, 2.0, 0.0, 100.0]],
  'CO2'         => ['co2',         ['ENS160 CO2', 'CO2 équivalent (eCO2) mesuré par le capteur ENS160 du boîtier BlueConnect', 'ppm', 1.0, 0.0, 400.0, 65000.0]],
  'AQI'         => ['aqi',         ['ENS160 AQI', 'Indice de qualité de l air (1 = excellent, 5 = mauvais) mesuré par le capteur ENS160', 'indice 1 à 5', 1.0, 0.0, 1.0, 5.0]],
  'Luxmètre'    => ['luminosite',  ['BH1750 luxmètre', 'Luminosité mesurée par le capteur BH1750 du boîtier BlueConnect', 'lux', 1.0, 20.0, 0.0, 65535.0]],
];
 
// On vérifie que chaque grandeur est bien présente et que c'est un nombre
// (le Raspberry n'enregistre pas de mesure si un capteur est encore en chauffe, mais on revérifie ici).
foreach ($capteurs as [$champ, $def]) {
  if (!isset($d[$champ]) || !is_numeric($d[$champ])) {
    fin(400, ['erreur' => "champ invalide : $champ"]);
  }
}
 
// Nom de la salle choisie sur l'écran du boîtier. "?:" = si le nom est vide, on prend SALLE_DEFAUT (voir config.php)
$nomSalle = trim((string)($d['salle'] ?? '')) ?: SALLE_DEFAUT;
if (strlen($nomSalle) > 100) {
  fin(400, ['erreur' => 'nom de salle trop long']);   // la colonne "nom" de eco3_zone est limitée à 100 caractères
}
 
// ====================== 4) LA DATE DE LA MESURE ======================
// Par défaut : l'heure actuelle du serveur. Mais si le Raspberry était hors-ligne, il a gardé la mesure
// dans son fichier et envoie ici la date ORIGINALE de la mesure : on la garde, si elle est bien écrite
// sous la forme "2026-11-12 09:30:00" (on la relit pour vérifier qu'elle est correcte).
$instant = date('Y-m-d H:i:s');
$dateRecue = (string)($d['date_mesure'] ?? '');
$dt = DateTime::createFromFormat('Y-m-d H:i:s', $dateRecue);
if ($dt && $dt->format('Y-m-d H:i:s') === $dateRecue) {
  $instant = $dateRecue;
}
 
// ====================== 5) LA SALLE EXISTE-T-ELLE DÉJÀ ? ======================
$pdo = db();   // ouvre la connexion à la base (fonction définie dans config.php)
 
$q = $pdo->prepare('SELECT id_zone FROM eco3_zone WHERE nom = ? LIMIT 1');
$q->execute([$nomSalle]);
$idZone = $q->fetchColumn();   // le numéro de la salle, ou false si elle n'existe pas encore (elle sera créée plus bas)
 
// Si la salle existe, on regarde si cette mesure est déjà dans la base (envoi en double, par exemple
// si le Raspberry n'a pas reçu notre réponse et renvoie la même mesure). On ne la réenregistre pas,
// mais on répond 200 pour que le Raspberry la retire de son fichier.
if ($idZone !== false) {
  $q = $pdo->prepare('SELECT 1 FROM eco3_mesure WHERE id_zone = ? AND instant = ? LIMIT 1');
  $q->execute([$idZone, $instant]);
  if ($q->fetchColumn()) {
    fin(200, ['ok' => true, 'info' => 'déjà enregistrée']);
  }
}
 
// ====================== 6) ENREGISTREMENT (tout ou rien grâce à la transaction) ======================
// nb_personnes : le nombre saisi sur l'écran (null s'il n'a pas été envoyé)
$nbPersonnes = isset($d['nb_personnes']) ? (int)$d['nb_personnes'] : null;
$salleCreee = false;
 
// "try / catch" = on essaie, et si une erreur survient (base inaccessible, colonne manquante...)
// on passe dans "catch" au lieu de planter.
try {
  // Une "transaction" regroupe plusieurs écritures : elles sont toutes validées ensemble (commit)
  // ou toutes annulées ensemble (rollback).
  $pdo->beginTransaction();
 
  // 6a) La salle : créée si elle n'existe pas encore
  if ($idZone === false) {
    $idZone = creer_zone($pdo, $nomSalle);
    $salleCreee = true;
  }
  $idZone = (int)$idZone;
 
  // 6b) Les capteurs (créés s'ils manquent). Exemple : ['temperature' => 1, 'co2' => 7, ...]
  $idCapteurs = [];
  foreach ($capteurs as $type => [$champ, $def]) {
    $idCapteurs[$champ] = id_capteur($pdo, $type, $def);
  }
 
  // 6c) L'état des équipements de la salle (fenêtre, porte...)
  $idEtats = etats_equipements($pdo, $idZone, $nomSalle, $d['actionneurs'] ?? []);
 
  // 6d) Une ligne dans eco3_mesure pour chaque capteur, puis le lien avec l'état de chaque équipement
  // (on prépare les 2 requêtes UNE fois, puis on les utilise à chaque tour de boucle)
  $insMesure = $pdo->prepare('INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur)
                              VALUES (?, ?, ?, ?, ?)');
  $insLien   = $pdo->prepare('INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (?, ?)');
 
  foreach ($idCapteurs as $champ => $idCapteur) {
    // une ligne dans eco3_mesure pour ce capteur ((float) = on s'assure que la valeur est un nombre)
    $insMesure->execute([$idCapteur, $idZone, $instant, $nbPersonnes, (float)$d[$champ]]);
    $idMesure = (int)$pdo->lastInsertId();   // le numéro de la mesure qu'on vient d'ajouter
 
    // on relie cette mesure à l'état de chaque équipement au même moment
    foreach ($idEtats as $idEtat) {
      $insLien->execute([$idEtat, $idMesure]);
    }
  }
 
  $pdo->commit();   // tout s'est bien passé : on valide toutes les écritures d'un coup
} catch (Throwable $e) {
  if ($pdo->inTransaction()) {
    $pdo->rollBack();   // en cas de problème, on annule tout pour ne pas laisser de données à moitié écrites
  }
  fin(500, ['erreur' => 'enregistrement impossible : ' . $e->getMessage()]);
}
 
// ====================== 7) RÉPONSE AU RASPBERRY ======================
// Code 200 : le Raspberry retire cette mesure de son fichier mesures.jsonl.
// On indique aussi si la salle vient d'être créée (pratique pour vérifier dans le terminal).
fin(200, ['ok' => true, 'salle' => $nomSalle, 'salle_creee' => $salleCreee,
          'mesures' => count($idCapteurs), 'equipements_lies' => count($idEtats)]);
 
