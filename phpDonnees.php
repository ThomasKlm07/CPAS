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

// 1) Toutes les salles de la base, même sans mesure.
// On écarte les zones de regroupement (Polytech, bâtiments et étages).
function salles(): array {
  $sql = "SELECT id_zone, nom FROM eco3_zone
          WHERE nom <> 'Polytech'
            AND nom NOT REGEXP '^[A-Za-z]$|^RDC_[A-Za-z]$|^Etage [0-9]+ [A-Za-z]$'
          ORDER BY nom";
  return db()->query($sql)->fetchAll(PDO::FETCH_KEY_PAIR);
}

// Les équipements de la salle et leurs états possibles, lus dans la base.
function options_contexte(int $zone): array {
  $q = db()->prepare('SELECT a.id_actionneur, a.nom, e.id_etat, e.etat
                       FROM eco3_actionneur a
                       JOIN eco3_etat_actionneur e ON e.id_actionneur = a.id_actionneur
                       WHERE a.id_zone = ? ORDER BY a.nom, e.etat');
  $q->execute([$zone]);
  $options = [];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $ligne) {
    $id = (int)$ligne['id_actionneur'];
    $options[$id]['nom'] = $ligne['nom'];
    $options[$id]['etats'][(int)$ligne['id_etat']] = $ligne['etat'];
  }
  return $options;
}

// Vérification stricte des dates : PHP ne doit pas corriger silencieusement le 31 février.
function date_valide(string $texte, string $format): ?DateTimeImmutable {
  if (strlen($texte) > 25 || strpos($texte, "\0") !== false) return null;
  $date = DateTimeImmutable::createFromFormat('!' . $format, $texte);
  return $date && $date->format($format) === $texte && (int)$date->format('Y') >= 1 ? $date : null;
}

// Conditions communes : même salle, période et contexte pour toutes les mesures.
// La borne de fin est exclusive en SQL (calculée par le formulaire).
function conditions_mesures(int $zone, array $filtres = []): array {
  $conditions = ['m.id_zone = ?'];
  $params = [$zone];
  if (!empty($filtres['bornes'])) {
    [$debut, $fin] = $filtres['bornes'];
    $conditions[] = 'm.instant >= ? AND m.instant < ?';
    $params[] = $debut->format('Y-m-d H:i:s');
    $params[] = $fin->format('Y-m-d H:i:s');
  } elseif (!empty($filtres['h'])) {
    $conditions[] = 'm.instant >= DATE_SUB(NOW(), INTERVAL ? HOUR)';
    $params[] = (int)$filtres['h'];
  }
  if (isset($filtres['personnes'])) {
    $conditions[] = 'm.nb_personne = ?';
    $params[] = $filtres['personnes'];
  }
  foreach ($filtres['etats'] ?? [] as $idEtat) {
    $conditions[] = 'EXISTS (SELECT 1 FROM eco3_etat_actionneur2mesure l
                             WHERE l.id_mesure = m.id_mesure AND l.id_etat = ?)';
    $params[] = $idEtat;
  }
  return [implode(' AND ', $conditions), $params];
}

// 2) Dernier relevé correspondant aux critères (date réelle, pas ordre d'envoi).
// Toutes les grandeurs sont lues au même instant pour ne pas mélanger les relevés.
function derniere_mesure(int $zone, array $filtres = []): ?array {
  [$where, $params] = conditions_mesures($zone, $filtres);
  $types = "c.type IN ('Température', 'Humidité', 'CO2', 'AQI', 'Luxmètre')";
  $q = db()->prepare("SELECT m.id_mesure, m.instant FROM eco3_mesure m
                       JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
                       WHERE $where AND $types AND m.valeur IS NOT NULL
                       ORDER BY m.instant DESC, m.id_mesure DESC LIMIT 1");
  $q->execute($params);
  $ref = $q->fetch(PDO::FETCH_ASSOC);
  if (!$ref) return null;

  $q = db()->prepare("SELECT c.type, m.valeur FROM eco3_mesure m
                       JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
                       WHERE $where AND m.instant = ? AND $types
                       ORDER BY m.id_mesure");
  $q->execute(array_merge($params, [$ref['instant']]));
  $resultat = ['ts' => $ref['instant'], 'id_mesure' => (int)$ref['id_mesure']];
  foreach ($q->fetchAll(PDO::FETCH_ASSOC) as $ligne) {
    $nom = TYPES_CAPTEURS[$ligne['type']] ?? null;
    if ($nom !== null && $ligne['valeur'] !== null) $resultat[$nom] = $ligne['valeur'];
  }
  return $resultat;
}

// 3) Contexte du relevé effectivement affiché, et non du dernier envoi reçu.
function contexte(int $zone, int $idMesure): array {
  $q = db()->prepare('SELECT nb_personne FROM eco3_mesure WHERE id_zone = ? AND id_mesure = ?');
  $q->execute([$zone, $idMesure]);
  $mesure = $q->fetch(PDO::FETCH_ASSOC);
  if (!$mesure) return ['personnes' => null, 'equipements' => []];
  $q = db()->prepare('SELECT a.nom, e.etat
                       FROM eco3_etat_actionneur2mesure l
                       JOIN eco3_etat_actionneur e ON e.id_etat = l.id_etat
                       JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur
                       WHERE l.id_mesure = ? AND a.id_zone = ? ORDER BY a.nom');
  $q->execute([$idMesure, $zone]);
  return ['personnes' => $mesure['nb_personne'], 'equipements' => $q->fetchAll(PDO::FETCH_KEY_PAIR)];
}

// Regroupe les contextes complets des mesures qui composent un point.
// Une mesure peut être liée à plusieurs états : on compte chaque id_mesure une seule fois.
function regrouper_contextes(iterable $lignes): array {
  $groupes = [];
  $courant = null;
  $total = 0;
  $ajouter = function ($mesure) use (&$groupes, &$total) {
    if ($mesure === null) return;
    ksort($mesure['equipements']);
    foreach ($mesure['equipements'] as &$eq) {
      $eq['etats'] = array_values(array_unique($eq['etats']));
      sort($eq['etats'], SORT_STRING);
    }
    unset($eq);
    $cle = serialize([$mesure['personnes'], $mesure['equipements']]);
    if (!isset($groupes[$cle])) {
      $groupes[$cle] = ['personnes' => $mesure['personnes'],
        'equipements' => array_values($mesure['equipements']), 'nombre' => 0,
        'debut' => $mesure['instant'], 'fin' => $mesure['instant']];
    }
    $g = &$groupes[$cle];
    $g['nombre']++;
    $g['debut'] = min($g['debut'], $mesure['instant']);
    $g['fin'] = max($g['fin'], $mesure['instant']);
    $total++;
  };
  foreach ($lignes as $l) {
    $id = (int)$l['id_mesure'];
    if ($courant === null || $courant['id'] !== $id) {
      $ajouter($courant);
      $courant = ['id' => $id, 'instant' => $l['instant'],
        'personnes' => $l['nb_personne'] === null ? null : (int)$l['nb_personne'], 'equipements' => []];
    }
    if ($l['id_actionneur'] !== null && $l['etat'] !== null) {
      $a = (int)$l['id_actionneur'];
      $courant['equipements'][$a]['nom'] = $l['nom'];
      $courant['equipements'][$a]['etats'][] = $l['etat'];
    }
  }
  $ajouter($courant);
  return ['nombre' => $total, 'contextes' => array_values($groupes)];
}

// Les dates sont les bornes réelles du point (pas les dates arrondies du graphique).
// On conserve le capteur et les filtres de contexte : aucun relevé hors recherche.
function contextes_point(int $zone, string $type, string $debut, string $fin, array $filtres): array {
  [$where, $params] = conditions_mesures($zone, $filtres);
  $sql = "SELECT m.id_mesure, m.instant, m.nb_personne, a.id_actionneur, a.nom, e.etat
          FROM eco3_mesure m
          JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
          LEFT JOIN eco3_etat_actionneur2mesure l ON l.id_mesure = m.id_mesure
          LEFT JOIN eco3_etat_actionneur e ON e.id_etat = l.id_etat
          LEFT JOIN eco3_actionneur a ON a.id_actionneur = e.id_actionneur AND a.id_zone = m.id_zone
          WHERE $where AND c.type = ? AND m.instant >= ? AND m.instant <= ? AND m.valeur IS NOT NULL
          ORDER BY m.instant, m.id_mesure, a.id_actionneur, e.id_etat";
  $q = db()->prepare($sql);
  $q->execute(array_merge($params, [$type, $debut, $fin]));
  // PDOStatement est itérable : inutile de charger toutes les lignes dans un second tableau.
  return regrouper_contextes($q);
}

// 4) Historique : même principe de courbe que dans le site initial (environ 120 points).
function serie(int $zone, int $heures, array $filtres = []): array {
  $filtres['h'] = $heures;
  [$where, $params] = conditions_mesures($zone, $filtres);
  if (!empty($filtres['bornes'])) {
    $duree = max(60, $filtres['bornes'][1]->getTimestamp() - $filtres['bornes'][0]->getTimestamp());
  } elseif ($heures > 0) {
    $duree = $heures * 3600;
  } else {
    // Pour « Tout », adapter la taille des tranches à l'historique disponible.
    $q = db()->prepare("SELECT TIMESTAMPDIFF(SECOND, MIN(m.instant), MAX(m.instant))
                         FROM eco3_mesure m WHERE $where");
    $q->execute($params);
    $duree = (int)$q->fetchColumn();
  }
  $pas = max(60, (int)ceil($duree / 120));

  // On conserve les moyennes par tranche pour les courbes.
  // Min, max, somme et effectif permettent des statistiques sur les valeurs brutes.
  $colonnes = [];
  foreach (TYPES_CAPTEURS as $type => $cle) {
    if ($cle === 'aqi') continue;
    $valeur = "CASE WHEN c.type = '$type' THEN m.valeur END";
    $colonnes[] = "AVG($valeur) AS $cle";
    $colonnes[] = "MIN($valeur) AS {$cle}_min";
    $colonnes[] = "MAX($valeur) AS {$cle}_max";
    $colonnes[] = "SUM($valeur) AS {$cle}_somme";
    $colonnes[] = "COUNT($valeur) AS {$cle}_n";
    // Dates réelles du premier et du dernier relevé de ce capteur dans la tranche.
    $date = "CASE WHEN c.type = '$type' AND m.valeur IS NOT NULL THEN m.instant END";
    $colonnes[] = "MIN($date) AS {$cle}_debut";
    $colonnes[] = "MAX($date) AS {$cle}_fin";
  }
  $sql = "SELECT FROM_UNIXTIME(FLOOR(UNIX_TIMESTAMP(m.instant) / $pas) * $pas) AS t, "
         . implode(', ', $colonnes) . " FROM eco3_mesure m
          JOIN eco3_capteur c ON c.id_capteur = m.id_capteur
          WHERE $where AND c.type IN ('Température', 'Humidité', 'CO2', 'Luxmètre')
          GROUP BY t ORDER BY t";
  $q = db()->prepare($sql);
  $q->execute($params);
  return $q->fetchAll(PDO::FETCH_ASSOC);
}

// Statistiques exactes, même lorsque plusieurs relevés sont regroupés sur la courbe.
function statistiques(array $serie, string $cle): ?array {
  $min = null; $max = null; $somme = 0; $n = 0;
  foreach ($serie as $ligne) {
    if (!$ligne[$cle . '_n']) continue;
    $vmin = (float)$ligne[$cle . '_min'];
    $vmax = (float)$ligne[$cle . '_max'];
    $min = $min === null ? $vmin : min($min, $vmin);
    $max = $max === null ? $vmax : max($max, $vmax);
    $somme += (float)$ligne[$cle . '_somme'];
    $n += (int)$ligne[$cle . '_n'];
  }
  return $n ? ['min' => $min, 'max' => $max, 'moyenne' => $somme / $n] : null;
}

// 5) Graphiques : un point représente la moyenne d'une tranche de relevés.
// Son abscisse est le milieu entre la première et la dernière date réelle de cette tranche.
function points_courbe(array $serie, string $cle): array {
  $points = [];
  foreach ($serie as $ligne) {
    if (!isset($ligne[$cle], $ligne[$cle . '_debut'], $ligne[$cle . '_fin'])) continue;
    $d = strtotime($ligne[$cle . '_debut']);
    $f = strtotime($ligne[$cle . '_fin']);
    if ($d === false || $f === false || !is_finite((float)$ligne[$cle])) continue;
    $points[] = ['x' => ($d + $f) / 2, 'y' => (float)$ligne[$cle],
                 'debut' => $d, 'fin' => $f, 'n' => (int)$ligne[$cle . '_n'],
                 'debut_sql' => $ligne[$cle . '_debut'], 'fin_sql' => $ligne[$cle . '_fin']];
  }
  usort($points, fn($a, $b) => $a['x'] <=> $b['x']);
  return $points;
}

// La même échelle de temps pour les quatre graphiques, même si un capteur a des trous.
function bornes_courbes(array $serie, ?array $bornes): ?array {
  if ($bornes) return [$bornes[0]->getTimestamp(), $bornes[1]->getTimestamp()];
  $min = null; $max = null;
  foreach (TYPES_CAPTEURS as $cle) {
    if ($cle === 'aqi') continue;
    foreach (points_courbe($serie, $cle) as $p) {
      $min = $min === null ? $p['debut'] : min($min, $p['debut']);
      $max = $max === null ? $p['fin'] : max($max, $p['fin']);
    }
  }
  if ($min === null) return null;
  // Un seul instant : donner un peu de place autour du point, sans créer de mesure.
  return $min === $max ? [$min - 60, $max + 60] : [$min, $max];
}

function texte_svg(string $texte): string {
  return htmlspecialchars($texte, ENT_QUOTES | ENT_XML1, 'UTF-8');
}

// Pas de graduation arrondi à 1, 2, 2.5, 5 ou 10 fois une puissance de 10.
function pas_graduation(float $valeur): float {
  $puissance = pow(10, floor(log10($valeur)));
  foreach ([1, 2, 2.5, 5, 10] as $facteur) {
    if ($facteur * $puissance >= $valeur) return $facteur * $puissance;
  }
  return 10 * $puissance;
}

// Graduation temporelle lisible : minutes, heures ou jours entiers.
function graduations_temps(int $debut, int $fin, int $cible): array {
  $duree = max(1, $fin - $debut);
  $pas = pas_graduation($duree / $cible);
  foreach ([1, 2, 5, 10, 15, 30, 60, 120, 300, 600, 900, 1800, 3600, 7200, 10800, 14400, 21600, 43200, 86400, 172800, 259200, 604800, 1209600, 2592000, 7776000, 15552000, 31536000] as $candidat) {
    if ($candidat >= $duree / $cible) { $pas = $candidat; break; }
  }
  $pas = max(1, (int)ceil($pas));
  // Aligner les repères sur des heures rondes dans le fuseau du site.
  $offset = (int)date('Z', $debut);
  $premier = (int)(ceil(($debut + $offset) / $pas) * $pas - $offset);
  $ticks = [];
  for ($t = $premier; $t <= $fin && count($ticks) <= $cible + 1; $t += $pas) $ticks[] = $t;
  // Un intervalle très court garde au moins deux repères.
  return count($ticks) >= 2 ? $ticks : [$debut, $fin];
}


// Dessin d'une courbe SVG unique, responsive et lisible.
function courbe_svg(array $points, array $bornes, string $nom, string $unite, int $dec, string $cle): string {
  if (!$points) return '';
  [$tmin, $tmax] = $bornes;
  $duree = max(1, $tmax - $tmin);

  $largeur = 760;
  $hauteur = 360;
  $gauche = 72;
  $droite = 24;
  $haut = 20;
  $bas = 305;

  $valeurs = array_column($points, 'y');
  $min = min($valeurs);
  $max = max($valeurs);
  $precision = pow(10, -$dec);
  $marge = max($precision, ($max - $min) * 0.15, abs($max) * 0.01);
  $pas = max($precision, pas_graduation(($max - $min + 2 * $marge) / 5));
  $ymin = floor(($min - $marge) / $pas) * $pas;
  $ymax = ceil(($max + $marge) / $pas) * $pas;
  if ($min >= 0 && $ymin < 0 && $cle !== 'temperature') $ymin = 0;
  if ($ymax <= $ymin) $ymax = $ymin + $pas;

  $plotW = $largeur - $gauche - $droite;
  $plotH = $bas - $haut;
  $x = fn($t) => round($gauche + ($t - $tmin) / $duree * $plotW, 2);
  $y = fn($v) => round($bas - ($v - $ymin) / ($ymax - $ymin) * $plotH, 2);

  $couleur = ['temperature' => '#e07a3a', 'humidite' => '#2f7fb5', 'co2' => '#3f9b6b', 'luminosite' => '#d4a017'][$cle] ?? '#2f7fb5';
  $svg = '<svg class="graphique graphique-v6" style="width:100%;height:auto;min-width:500px;display:block" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' . $largeur . ' ' . $hauteur . '" role="img" aria-label="' . texte_svg('Évolution : ' . $nom . ' (' . $unite . ')') . '">';
  $svg .= '<rect class="fond-graphique" fill="#fcfdff" x="' . $gauche . '" y="' . $haut . '" width="' . $plotW . '" height="' . $plotH . '" rx="12"/>';

  $decAxe = $dec;
  while ($decAxe < 8 && abs($pas * pow(10, $decAxe) - round($pas * pow(10, $decAxe))) > 0.00001) $decAxe++;
  $nb = (int)round(($ymax - $ymin) / $pas);
  for ($i = 0; $i <= $nb; $i++) {
    $v = $ymin + $i * $pas;
    $yy = $y($v);
    $svg .= '<line class="grille-h" stroke="#e6ebf0" stroke-width="1" x1="' . $gauche . '" y1="' . $yy . '" x2="' . ($gauche + $plotW) . '" y2="' . $yy . '"/>';
    $svg .= '<text class="graduation graduation-y" fill="#5f6f7f" font-size="12" font-family="system-ui,sans-serif" text-anchor="end" x="' . ($gauche - 10) . '" y="' . ($yy + 4) . '">' . texte_svg(number_format(abs($v) < $pas / 1000 ? 0 : $v, $decAxe, ',', ' ')) . '</text>';
  }

  $memeJour = date('Y-m-d', $tmin) === date('Y-m-d', $tmax);
  foreach (graduations_temps((int)$tmin, (int)$tmax, 6) as $t) {
    $xx = $x($t);
    $svg .= '<line class="grille-v" stroke="#f0f3f6" stroke-width="1" x1="' . $xx . '" y1="' . $haut . '" x2="' . $xx . '" y2="' . $bas . '"/>';
    $format = $duree <= 300 ? 'H:i:s' : 'H:i';
    $ancre = $xx < $gauche + 16 ? 'start' : ($xx > ($gauche + $plotW) - 16 ? 'end' : 'middle');
    if ($memeJour) {
      $svg .= '<text class="graduation graduation-x" fill="#5f6f7f" font-size="12" font-family="system-ui,sans-serif" text-anchor="' . $ancre . '" x="' . $xx . '" y="' . ($bas + 20) . '">' . date($format, $t) . '</text>';
    } else {
      $svg .= '<text class="graduation graduation-x" fill="#5f6f7f" font-size="12" font-family="system-ui,sans-serif" text-anchor="' . $ancre . '" x="' . $xx . '" y="' . ($bas + 18) . '">' . date('d/m', $t) . '</text>';
      $svg .= '<text class="graduation graduation-x-secondaire" fill="#8291a1" font-size="11" font-family="system-ui,sans-serif" text-anchor="' . $ancre . '" x="' . $xx . '" y="' . ($bas + 34) . '">' . date($format, $t) . '</text>';
    }
  }

  $svg .= '<line class="axe-base" stroke="#aeb8c2" stroke-width="1.2" x1="' . $gauche . '" y1="' . $bas . '" x2="' . ($gauche + $plotW) . '" y2="' . $bas . '"/>';
  $svg .= '<line class="axe-gauche" stroke="#aeb8c2" stroke-width="1.2" x1="' . $gauche . '" y1="' . $haut . '" x2="' . $gauche . '" y2="' . $bas . '"/>';
  $svg .= '<text class="axe-unite" fill="#415263" font-size="12" font-weight="600" font-family="system-ui,sans-serif" x="' . ($gauche - 10) . '" y="12" text-anchor="end">' . texte_svg($unite) . '</text>';
  $svg .= '<text class="axe-titre-x" fill="#415263" font-size="12" font-weight="600" font-family="system-ui,sans-serif" x="' . ($gauche + $plotW / 2) . '" y="' . ($hauteur - 6) . '" text-anchor="middle">' . texte_svg($memeJour ? 'Heure · ' . date('d/m/Y', $tmin) : 'Date et heure') . '</text>';

  $coordonnees = [];
  foreach ($points as $p) $coordonnees[] = $x($p['x']) . ',' . $y($p['y']);
  if (count($points) > 1) {
    $svg .= '<polyline class="trace-v6" fill="none" stroke="' . $couleur . '" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" points="' . implode(' ', $coordonnees) . '"/>';
  }
  foreach ($points as $i => $p) {
    $date = date('d/m/Y à H:i:s', $p['debut']);
    if ($p['fin'] !== $p['debut']) $date .= ' – ' . date('d/m/Y à H:i:s', $p['fin']);
    $valeur = number_format($p['y'], $dec, ',', ' ') . ' ' . $unite;
    $info = $date . ' : ' . $valeur . ($p['n'] > 1 ? ' (moyenne de ' . $p['n'] . ' relevés)' : '');
    $rayon = count($points) === 1 ? 5 : (count($points) > 50 ? 3.2 : 4.2);
    $svg .= '<circle class="point-v6" fill="' . $couleur . '" stroke="#fff" stroke-width="2" data-index="' . $i . '" data-date="' . texte_svg($date) . '" data-valeur="' . texte_svg($valeur) . '" data-n="' . $p['n'] . '" data-debut="' . texte_svg($p['debut_sql']) . '" data-fin="' . texte_svg($p['fin_sql']) . '" cx="' . $x($p['x']) . '" cy="' . $y($p['y']) . '" r="' . $rayon . '"><title>' . texte_svg($info) . '</title></circle>';
  }

  $svg .= '<line class="curseur-temps" stroke="' . $couleur . '" stroke-width="1.5" stroke-dasharray="5 5" pointer-events="none" x1="0" x2="0" y1="' . $haut . '" y2="' . $bas . '" visibility="hidden"/>';
  $svg .= '<circle class="point-actif" fill="' . $couleur . '" stroke="#fff" stroke-width="3" pointer-events="none" cx="0" cy="0" r="6" visibility="hidden"/>';
  $svg .= '</svg>';
  return $svg;
}

