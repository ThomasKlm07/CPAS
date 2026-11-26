<?php
// =====================================================================
//  phpDonnees.php : les fonctions qui LISENT la base pour les pages web
//  (à laisser dans le même dossier qu'avant : il va chercher ../config.php)
// =====================================================================
require_once __DIR__ . '/../config.php';

// Dans la base, le type d'un capteur est écrit "Température", "Humidité"...
// Les pages web utilisent des noms plus simples : "temperature", "humidite"...
// Ce tableau fait la traduction (type dans eco3_capteur => nom utilisé ensuite).
const TYPES_CAPTEURS = [
  'Température' => 'temperature',
  'Humidité'    => 'humidite',
  'CO2'         => 'co2',
  'AQI'         => 'aqi',
  'Luxmètre'    => 'luminosite',
];

// 1) Liste des salles qui ont des mesures
//    Renvoie [id_zone => nom], par exemple [3 => 'A203', 4 => 'C108']
function salles(): array {
  $sql = 'SELECT DISTINCT z.id_zone, z.nom
          FROM eco3_zone z
          JOIN eco3_mesure m ON m.id_zone = z.id_zone
          ORDER BY z.nom';
  return db()->query($sql)->fetchAll(PDO::FETCH_KEY_PAIR);
}

// 2) Dernière valeur de chaque capteur d'une salle
//    Renvoie par exemple ['temperature' => 21.5, 'co2' => 600, 'ts' => '2026-10-22 10:00:00']
function derniere_mesure(int $zone): ?array {
  // MAX(id_mesure) = la mesure la plus récente de chaque capteur dans la salle
  $sql = 'SELECT c.type, m.valeur, m.instant
          FROM eco3_mesure m
          JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
          WHERE m.id_mesure IN (
            SELECT MAX(id_mesure) FROM eco3_mesure WHERE id_zone = ? GROUP BY id_capteur
          )';
  $requete = db()->prepare($sql);
  $requete->execute([$zone]);

  $resultat = [];
  foreach ($requete->fetchAll(PDO::FETCH_ASSOC) as $ligne) {
    $nom = TYPES_CAPTEURS[$ligne['type']] ?? null;   // on traduit le type
    if ($nom === null) {
      continue;   // capteur inconnu de l'affichage (PM2.5, COVT...) : on l'ignore
    }
    $resultat[$nom] = $ligne['valeur'];   // ex : 'temperature' => 21.5
    $resultat['ts'] = $ligne['instant'];  // date de la mesure
  }

  if (count($resultat) == 0) {
    return null;   // aucune mesure pour cette salle
  }
  return $resultat;
}

// 3) Contexte de la dernière mesure d'une salle : nombre de personnes + état des équipements
//    Renvoie par exemple ['personnes' => 24, 'equipements' => ['Fenêtre A203' => 'Fermée', 'Porte A203' => 'Ouverte']]
function contexte(int $zone): array {
  // La toute dernière mesure de la salle (on en tire le nombre de personnes)
  $requete = db()->prepare('SELECT id_mesure, nb_personne FROM eco3_mesure
                            WHERE id_zone = ? ORDER BY instant DESC, id_mesure DESC LIMIT 1');
  $requete->execute([$zone]);
  $mesure = $requete->fetch(PDO::FETCH_ASSOC);
  if (!$mesure) {
    return ['personnes' => null, 'equipements' => []];
  }

  // L'état des équipements au moment de cette mesure (table de liaison eco3_etat_actionneur2mesure)
  $requete = db()->prepare('SELECT a.nom, e.etat
                            FROM eco3_etat_actionneur2mesure l
                            JOIN eco3_etat_actionneur e ON e.id_etat = l.id_etat
                            JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur
                            WHERE l.id_mesure = ?
                            ORDER BY a.nom');
  $requete->execute([$mesure['id_mesure']]);

  return [
    'personnes'   => $mesure['nb_personne'],
    'equipements' => $requete->fetchAll(PDO::FETCH_KEY_PAIR),
  ];
}

// 4) Historique d'une salle sur les X dernières heures (environ 120 points maximum)
function serie(int $zone, int $heures): array {
  // Durée (en secondes) regroupée dans un seul point de la courbe, 60 s minimum
  $pas = intdiv($heures * 3600, 120);
  if ($pas < 60) {
    $pas = 60;
  }

  // Moyenne des valeurs de chaque type dans chaque tranche de temps.
  // CASE WHEN met chaque type de capteur dans sa propre colonne.
  $sql = "SELECT
            FROM_UNIXTIME(FLOOR(UNIX_TIMESTAMP(m.instant) / $pas) * $pas) AS t,
            AVG(CASE WHEN c.type = 'Température' THEN m.valeur END) AS temperature,
            AVG(CASE WHEN c.type = 'Humidité'    THEN m.valeur END) AS humidite,
            AVG(CASE WHEN c.type = 'CO2'         THEN m.valeur END) AS co2,
            AVG(CASE WHEN c.type = 'Luxmètre'    THEN m.valeur END) AS luminosite
          FROM eco3_mesure m
          JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
          WHERE m.id_zone = ?
            AND m.instant >= DATE_SUB(NOW(), INTERVAL ? HOUR)
          GROUP BY t
          ORDER BY t";
  $requete = db()->prepare($sql);
  $requete->execute([$zone, $heures]);
  return $requete->fetchAll(PDO::FETCH_ASSOC);
}

// 5) Dessine une courbe SVG à partir d'une liste de valeurs
function courbe_svg(array $valeurs): string {
  $nombre = count($valeurs);
  if ($nombre < 2) {
    return '';   // pas assez de points pour tracer une ligne
  }

  $min = min($valeurs);
  $ecart = max($valeurs) - $min;
  if ($ecart == 0) {
    $ecart = 1;  // évite une division par zéro si toutes les valeurs sont égales
  }

  // Chaque valeur devient un point "x,y" dans un cadre de 300 x 100
  $points = [];
  $i = 0;
  foreach ($valeurs as $valeur) {
    $x = $i / ($nombre - 1) * 300;
    $y = 90 - ($valeur - $min) / $ecart * 80;
    $points[] = round($x, 1) . ',' . round($y, 1);
    $i++;
  }

  return '<svg viewBox="0 0 300 100" preserveAspectRatio="none">'
       . '<polyline points="' . implode(' ', $points) . '" fill="none" stroke="currentColor" '
       . 'stroke-width="2" vector-effect="non-scaling-stroke"/></svg>';
}
