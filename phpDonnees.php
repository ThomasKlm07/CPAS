<?php
// =====================================================================
//  includes/donnees.php : tout ce qui lit la base de données pour la page web
//  (index.php appelle ces fonctions ; la connexion vient de config.php)
//  Tables utilisées : eco3_zone, eco3_mesure, eco3_capteur,
//                     eco3_actionneur, eco3_etat_actionneur, eco3_etat_actionneur2mesure
// =====================================================================
require __DIR__ . '/../config.php';   // db(), fuseau horaire Europe/Paris

// Type de capteur dans eco3_capteur  =>  clé utilisée par index.php
const CHAMPS_CAPTEURS = [
  'Température' => 'temperature',
  'Humidité'    => 'humidite',
  'CO2'         => 'co2',
  'AQI'         => 'aqi',
  'Luxmètre'    => 'luminosite',
];

// Nom "générique" d'un équipement : son type (Fenêtre, Porte...) s'il existe, sinon son nom.
const LIBELLE_EQUIPEMENT = "COALESCE(NULLIF(a.type, ''), a.nom)";

// [id_zone => nom] des salles qui ont au moins une mesure.
// (pour lister toutes les salles de la table, remplacez la requête par :
//  SELECT id_zone, nom FROM eco3_zone WHERE etage IS NOT NULL ORDER BY nom)
function salles(): array {
  $q = db()->query('SELECT DISTINCT z.id_zone, z.nom
                    FROM eco3_zone z JOIN eco3_mesure m ON m.id_zone = z.id_zone
                    ORDER BY z.nom');
  return array_column($q->fetchAll(PDO::FETCH_ASSOC), 'nom', 'id_zone');
}

// Dernière mesure de la salle (au plus tard à $fin). Renvoie null s'il n'y en a pas.
// Résultat : ['ts' => ..., 'temperature' => ..., 'humidite' => ..., 'co2' => ..., 'aqi' => ..., 'luminosite' => ..., 'personnes' => ...]
function derniere_mesure(int $idZone, ?string $fin = null): ?array {
  $sql = 'SELECT MAX(instant) FROM eco3_mesure WHERE id_zone = ?';
  $par = [$idZone];
  if ($fin !== null) { $sql .= ' AND instant <= ?'; $par[] = $fin; }
  $q = db()->prepare($sql);
  $q->execute($par);
  $ts = $q->fetchColumn();
  if (!$ts) { return null; }

  $q = db()->prepare('SELECT c.type, m.valeur, m.nb_personne
                      FROM eco3_mesure m JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
                      WHERE m.id_zone = ? AND m.instant = ?');
  $q->execute([$idZone, $ts]);
  $res = ['ts' => $ts, 'personnes' => null];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $l) {
    if (isset(CHAMPS_CAPTEURS[$l['type']])) { $res[CHAMPS_CAPTEURS[$l['type']]] = $l['valeur']; }
    $res['personnes'] = $l['nb_personne'];
  }
  return $res;
}

// Historique pour les courbes : les mesures des $h dernières heures avant $fin (maintenant si null).
function serie(int $idZone, int $h, ?string $fin = null): array {
  $fin   = $fin ?? date('Y-m-d H:i:s');
  $debut = date('Y-m-d H:i:s', strtotime($fin) - $h * 3600);
  $q = db()->prepare('SELECT m.instant, c.type, m.valeur
                      FROM eco3_mesure m JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
                      WHERE m.id_zone = ? AND m.instant BETWEEN ? AND ?
                      ORDER BY m.instant');
  $q->execute([$idZone, $debut, $fin]);
  $lignes = [];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $l) {
    if (!isset(CHAMPS_CAPTEURS[$l['type']])) { continue; }
    $lignes[$l['instant']]['ts'] = $l['instant'];
    $lignes[$l['instant']][CHAMPS_CAPTEURS[$l['type']]] = $l['valeur'];
  }
  return array_values($lignes);
}

// Contexte d'une mesure : nombre de personnes et état des équipements (à l'instant $ts, ou le plus récent).
function contexte(int $idZone, ?string $ts = null): array {
  if ($ts === null) {
    $q = db()->prepare('SELECT MAX(instant) FROM eco3_mesure WHERE id_zone = ?');
    $q->execute([$idZone]);
    $ts = $q->fetchColumn();
  }
  $q = db()->prepare('SELECT nb_personne FROM eco3_mesure WHERE id_zone = ? AND instant = ? LIMIT 1');
  $q->execute([$idZone, $ts]);
  $pers = $q->fetchColumn();

  $q = db()->prepare('SELECT DISTINCT ' . LIBELLE_EQUIPEMENT . ' AS equipement, e.etat
                      FROM eco3_mesure m
                      JOIN eco3_etat_actionneur2mesure l ON l.id_mesure = m.id_mesure
                      JOIN eco3_etat_actionneur e ON e.id_etat = l.id_etat
                      JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur
                      WHERE m.id_zone = ? AND m.instant = ?
                      ORDER BY equipement');
  $q->execute([$idZone, $ts]);
  return [
    'personnes'   => $pers === false ? null : $pers,
    'equipements' => array_column($q->fetchAll(PDO::FETCH_ASSOC), 'etat', 'equipement'),
  ];
}

// Équipements et états connus dans la base : ['Fenêtre' => ['Ouverte', 'Fermée'], ...]
function equipements_possibles(): array {
  $q = db()->query('SELECT DISTINCT ' . LIBELLE_EQUIPEMENT . ' AS equipement, e.etat
                    FROM eco3_actionneur a JOIN eco3_etat_actionneur e ON e.id_actionneur = a.id_actionneur
                    ORDER BY equipement, e.etat');
  $res = [];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $l) { $res[$l['equipement']][] = $l['etat']; }
  return $res;
}

// Salles dont une mesure correspond au contexte demandé (le même jour si $date est donné).
// Pour chaque salle : sa mesure la plus récente qui correspond.
function salles_par_contexte(array $filtres, ?string $date = null): array {
  $where = []; $par = [];
  if ($date !== null) {
    $where[] = 'm.instant >= ? AND m.instant < ?';
    $par[] = $date . ' 00:00:00';
    $par[] = date('Y-m-d', strtotime($date . ' +1 day')) . ' 00:00:00';
  }
  if (($filtres['personnes'] ?? null) !== null) {
    $where[] = 'm.nb_personne = ?';
    $par[] = (int)$filtres['personnes'];
  }
  foreach (($filtres['equipements'] ?? []) as $equipement => $etat) {
    $where[] = 'EXISTS (SELECT 1 FROM eco3_etat_actionneur2mesure l
                        JOIN eco3_etat_actionneur e ON e.id_etat = l.id_etat
                        JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur
                        WHERE l.id_mesure = m.id_mesure AND ' . LIBELLE_EQUIPEMENT . ' = ? AND e.etat = ?)';
    $par[] = $equipement;
    $par[] = $etat;
  }
  $sql = 'SELECT z.id_zone, z.nom, MAX(m.instant) AS ts
          FROM eco3_mesure m JOIN eco3_zone z ON z.id_zone = m.id_zone'
       . ($where ? ' WHERE ' . implode(' AND ', $where) : '')
       . ' GROUP BY z.id_zone, z.nom ORDER BY z.nom LIMIT 50';
  $q = db()->prepare($sql);
  $q->execute($par);

  $res = [];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $l) {
    $c = contexte((int)$l['id_zone'], $l['ts']);
    $res[] = ['id' => (int)$l['id_zone'], 'nom' => $l['nom'], 'ts' => $l['ts'],
              'personnes' => $c['personnes'], 'equipements' => $c['equipements']];
  }
  return $res;
}

// Dessine une courbe en SVG à partir d'une liste de valeurs (couleur = celle de la section, via currentColor).
function courbe_svg(array $valeurs): string {
  $valeurs = array_values($valeurs);
  if (count($valeurs) === 1) { $valeurs[] = $valeurs[0]; }   // une seule mesure : trait horizontal
  $n = count($valeurs);
  $min = min($valeurs);
  $ecart = (max($valeurs) - $min) ?: 1;
  $points = [];
  foreach ($valeurs as $i => $v) {
    $x = round($i / ($n - 1) * 300, 1);
    $y = round(95 - (($v - $min) / $ecart) * 90, 1);
    $points[] = "$x,$y";
  }
  return '<svg viewBox="0 0 300 100" preserveAspectRatio="none" role="img" aria-label="courbe">'
       . '<polyline fill="none" stroke="currentColor" stroke-width="2" vector-effect="non-scaling-stroke" points="'
       . implode(' ', $points) . '"/></svg>';
}
