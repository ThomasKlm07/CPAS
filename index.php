<?php
// =====================================================================
//  index.php : la page web (tableau de bord d'une salle)
//  Elle affiche les dernières mesures, des courbes et le contexte de la salle.
// =====================================================================
require __DIR__ . '/includes/donnees.php';   // = le fichier phpDonnees.php (voir la remarque dans les explications)

// ---------- 1) Les 4 grandeurs affichées ----------
// clé => nom affiché, unité, nombre de décimales, petit conseil
$MESURES = [
  'temperature' => ['nom' => 'Température', 'unite' => '°C',  'dec' => 1, 'info' => 'Zone de confort : 19 à 24 °C.'],
  'humidite'    => ['nom' => 'Humidité',    'unite' => '%',   'dec' => 0, 'info' => 'Zone de confort : 40 à 60 %.'],
  'co2'         => ['nom' => 'CO₂',         'unite' => 'ppm', 'dec' => 0, 'info' => 'Au-dessus de 1 000 ppm, pensez à aérer la salle.'],
  'luminosite'  => ['nom' => 'Luminosité',  'unite' => 'lux', 'dec' => 0, 'info' => 'Pour travailler : 300 à 500 lux recommandés.'],
];

// ---------- 2) Période des courbes (en heures) : 1 h, 24 h, 3 jours ou 7 jours ----------
$periodes = [1 => '1 h', 24 => '24 h', 72 => '3 jours', 168 => '7 jours', 720 => '1 mois', 0 => 'Tout'];
$h = (int)($_GET['h'] ?? 24);
if (!isset($periodes[$h])) {
  $h = 24;   // valeur inconnue : on remet 24 h
}

// ---------- 3) Choix de la salle ----------
// salles() renvoie [id_zone => nom]. Dans l'adresse de la page, on utilise l'id (?salle=3).
$salles  = salles();
$idSalle = (int)($_GET['salle'] ?? 0);
if (!isset($salles[$idSalle])) {
  // Garder A203 au démarrage si elle existe, sinon prendre la première salle.
  $idSalle = (int)(array_search(SALLE_DEFAUT, $salles, true) ?: (array_key_first($salles) ?? 0));
}
$nomSalle = $salles[$idSalle] ?? '–';

// ---------- 4) Nouveaux filtres (facultatifs) ----------
// Trois modes : période rapide, journée/minute exacte ou intervalle personnalisé.
function parametre(string $nom): string {
  return is_string($_GET[$nom] ?? null) ? $_GET[$nom] : '';
}
$date = parametre('date');
$heure = parametre('heure');
$debut = parametre('debut');
$fin = parametre('fin');
$mode = parametre('mode');
// Compatibilité avec les anciennes adresses du site.
if (!in_array($mode, ['rapide', 'date', 'intervalle'], true)) {
  $mode = ($debut !== '' || $fin !== '') ? 'intervalle' : ($date !== '' ? 'date' : 'rapide');
}
$erreurDate = '';
$bornes = null;
if ($mode === 'date') {
  $jour = date_valide($date, 'Y-m-d');
  $instant = $heure === '' ? $jour : date_valide($date . 'T' . $heure, 'Y-m-d\TH:i');
  if (!$jour || !$instant) {
    $erreurDate = 'Choisissez une date et, si souhaité, une heure valides.';
  } else {
    $bornes = [$instant, $instant->modify($heure === '' ? '+1 day' : '+1 minute')];
  }
} elseif ($mode === 'intervalle') {
  $d = date_valide($debut, 'Y-m-d\TH:i');
  $f = date_valide($fin, 'Y-m-d\TH:i');
  if (!$d || !$f) {
    $erreurDate = 'Renseignez la date et l’heure de début et de fin.';
  } elseif ($f < $d) {
    $erreurDate = 'La fin doit être égale ou postérieure au début.';
  } else {
    // La minute de fin est incluse, y compris les secondes 01 à 59.
    $bornes = [$d, $f->modify('+1 minute')];
  }
}
$personnes = filter_var($_GET['personnes'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 0, 'max_range' => 2147483647]]);
$personnes = $personnes === false ? null : $personnes;
$options = $idSalle ? options_contexte($idSalle) : [];
$etats = [];
// On n'accepte que les états proposés pour la salle sélectionnée.
foreach ($options as $id => $option) {
  $choix = $_GET['etat'][$id] ?? '';
  if (is_scalar($choix) && isset($option['etats'][(int)$choix])) $etats[$id] = (int)$choix;
}
// Requête locale (AJAX) : lire le contexte d'un point sans recharger le site.
if (parametre('contexte_point') === '1') {
  header('Content-Type: application/json; charset=utf-8');
  header('Cache-Control: no-store');
  $type = array_search(parametre('capteur'), TYPES_CAPTEURS, true);
  $duPoint = parametre('point_debut');
  $auPoint = parametre('point_fin');
  $nbAttendu = filter_var(parametre('point_n'), FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
  if (!$idSalle || (string)$idSalle !== parametre('salle') || $type === false || $type === 'AQI' ||
      !date_valide($duPoint, 'Y-m-d H:i:s') || !date_valide($auPoint, 'Y-m-d H:i:s') || $duPoint > $auPoint || !$nbAttendu) {
    http_response_code(400);
    echo json_encode(['erreur' => 'Point ou salle invalide.']);
    exit;
  }
  try {
    // Les bornes exactes du point suffisent et restent fixes, même en mode « 24 h ».
    $resultat = contextes_point($idSalle, $type, $duPoint, $auPoint, ['personnes' => $personnes, 'etats' => $etats]);
    if ($resultat['nombre'] !== $nbAttendu) {
      http_response_code(409);
      $resultat = ['erreur' => 'Les relevés ont changé depuis le chargement du graphique. Actualisez la page.'];
    }
    echo json_encode($resultat, JSON_UNESCAPED_UNICODE | JSON_INVALID_UTF8_SUBSTITUTE);
  } catch (Throwable $e) {
    error_log($e->getMessage());
    http_response_code(500);
    echo json_encode(['erreur' => 'Impossible de lire le contexte. Réessayez.']);
  }
  exit;
}

$filtreContexte = $personnes !== null || !empty($etats);
$filtreActif = $mode !== 'rapide' || $filtreContexte;
// Pour une période rapide, fixer les deux bornes une seule fois : la requête
// et les axes utilisent exactement le même intervalle (sans mesures futures).
$bornesGraphique = $bornes;
if ($mode === 'rapide' && $h > 0) {
  $maintenant = new DateTimeImmutable();
  $bornesGraphique = [$maintenant->setTimestamp($maintenant->getTimestamp() - $h * 3600), $maintenant->modify('+1 second')];
}
$filtres = ['h' => $h, 'bornes' => $bornesGraphique, 'personnes' => $personnes, 'etats' => $etats];
$periodeFuture = $bornes && $bornes[0] > new DateTimeImmutable();

// Comme avant, sans filtre on affiche le dernier relevé de la salle,
// indépendamment de la période choisie pour les courbes.
// Avec un filtre, les cartes, les courbes et le contexte correspondent à la recherche.
$last  = $idSalle && !$erreurDate ? derniere_mesure($idSalle, $filtreActif ? $filtres : []) : null;
$serie = $last ? serie($idSalle, $h, $filtres) : [];
$ctx   = $last ? contexte($idSalle, $last['id_mesure']) : null;
$axeTemps = bornes_courbes($serie, $bornesGraphique);

// ---------- 5) Deux petits outils d'affichage ----------
// e() protège le texte avant de l'afficher dans la page
function e($texte) { return htmlspecialchars((string)$texte, ENT_QUOTES, 'UTF-8'); }
// f() met un nombre en forme à la française (21,5) ; affiche – s'il n'y a pas de valeur
function f($valeur, $decimales) {
  return $valeur === null ? '–' : number_format((float)$valeur, $decimales, ',', ' ');
}
// Pictogrammes simples, sans bibliothèque ni connexion Internet.
function icone_contexte(string $nom): string {
  $mot = mb_strtolower_disponible($nom);
  foreach (['fenêt' => '🪟', 'fenet' => '🪟', 'porte' => '🚪', 'volet' => '▤',
            'radiateur' => '♨', 'chauffage' => '♨', 'éclair' => '💡', 'eclair' => '💡',
            'vidéo' => '📽', 'video' => '📽'] as $prefixe => $icone) {
    if (strpos($mot, $prefixe) !== false) return $icone;
  }
  return '⚙';
}
function mb_strtolower_disponible(string $texte): string {
  return function_exists('mb_strtolower') ? mb_strtolower($texte, 'UTF-8') : strtolower(strtr($texte, ['É'=>'é', 'È'=>'è', 'Ê'=>'ê']));
}
?><!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Actualisation comme avant, sauf pendant une recherche ou une saisie. -->
  <script>
    let saisieEnCours = false;
    let contexteSelectionActif = false;
    document.addEventListener('input', e => {
      if (e.target.closest('form')) saisieEnCours = true;
    });
    document.addEventListener('change', e => {
      if (e.target.closest('form')) saisieEnCours = true;
    });
    setInterval(() => {
      if (!saisieEnCours && !contexteSelectionActif && !document.activeElement?.closest('form')) location.reload();
    }, 60000);
  </script>
  <title>BlueConnect V8 – salle <?= e($nomSalle) ?></title>
  <!-- BlueConnect V8 : feuille intégrée, aucun risque de charger une ancienne version de style.css. -->
  <style>
/* =====================================================================
   style.css : l'apparence de la page (couleurs, tailles, espacements)
   ===================================================================== */

/* ----- Couleurs : modifiez-les ici, elles changent partout ----- */
:root {
  --fond: #f7f8fa;      /* fond de la page */
  --texte: #1f2933;     /* couleur du texte */
  --gris: #6b7785;      /* texte secondaire */
  --ligne: #e2e6ea;     /* traits de séparation */
  --blanc: #fff;
  --temperature: #e07a3a;
  --humidite: #2f7fb5;
  --co2: #3f9b6b;
  --luminosite: #d4a017;
}

/* ----- Réglages généraux ----- */
* { box-sizing: border-box; }
html { scroll-behavior: smooth; scroll-padding-top: 70px; }   /* défilement doux vers les sections */
body { margin: 0; font: 16px/1.6 system-ui, sans-serif; background: var(--fond); color: var(--texte); }
a { color: inherit; }

/* ----- Barre du haut (reste visible quand on descend) ----- */
header {
  display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 8px;
  padding: 14px 24px; background: var(--blanc); border-bottom: 1px solid var(--ligne);
  position: sticky; top: 0; z-index: 1;
}
.logo { font-weight: 700; text-decoration: none; }
nav a { margin-left: 16px; text-decoration: none; color: var(--gris); }
nav a:hover { color: var(--texte); }

/* ----- Contenu principal ----- */
main { max-width: 800px; margin: 0 auto; padding: 0 24px; }
section { padding: 56px 0; border-bottom: 1px solid var(--ligne); }
section:last-child { border-bottom: 0; }
h1 { font-size: 2rem; margin: 0 0 12px; line-height: 1.2; }
h2 { margin: 0 0 8px; }
small, .info { color: var(--gris); }

/* ----- Les 4 cartes de résumé en haut ----- */
.resume { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 12px; margin-top: 24px; }
.resume a { background: var(--blanc); border: 1px solid var(--ligne); border-radius: 10px; padding: 14px; text-decoration: none; }
.resume b { display: block; font-size: 1.6rem; }
.resume span { color: var(--gris); font-size: .9rem; }

/* ----- Une section par grandeur : chacune a sa couleur ----- */
.mesure { --c: var(--texte); }
#temperature { --c: var(--temperature); }
#humidite    { --c: var(--humidite); }
#co2         { --c: var(--co2); }
#luminosite  { --c: var(--luminosite); }

.valeur { font-size: 3.5rem; font-weight: 800; line-height: 1.1; color: var(--c); }   /* le grand chiffre */
.valeur small { font-size: 1.2rem; font-weight: 400; margin-left: 6px; }
.stats { display: flex; gap: 20px; color: var(--gris); font-size: .9rem; margin: 4px 0 16px; }
.courbe { background: var(--blanc); border: 1px solid var(--ligne); border-radius: 10px; padding: 8px; }
.courbe svg { width: 100%; height: 140px; display: block; color: var(--c); }   /* la courbe prend la couleur de sa section */

/* ----- Liste du contexte (personnes, fenêtre, porte...) ----- */
.contexte { list-style: none; padding: 0; margin: 0; }
.contexte li { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid var(--ligne); }

/* ----- Bas de page ----- */
footer { text-align: center; padding: 24px; color: var(--gris); font-size: .9rem; }

/* ----- Choix de la salle et boutons de période ----- */
.periode { display: flex; gap: 8px; margin-top: 16px; flex-wrap: wrap; }
.periode a { padding: 4px 12px; border: 1px solid var(--ligne); border-radius: 8px; text-decoration: none; background: var(--blanc); font-size: .9rem; }
.periode a.actif { background: var(--texte); color: var(--blanc); border-color: var(--texte); }   /* période choisie */

/* ----- Cas particuliers ----- */
.alerte { color: #c8412f; font-weight: 600; }   /* CO₂ trop élevé : rouge */
.vide { color: var(--gris); padding: 24px; text-align: center; background: var(--blanc); border: 1px dashed var(--ligne); border-radius: 10px; }   /* "aucune mesure" */


/* ----- Ajouts : uniquement les commandes de recherche ----- */
.periode { align-items: center; }
.periode label, .filtres label { font-size: .9rem; color: var(--gris); }
.periode select, .filtres input, .filtres select, .periode button {
  font: inherit; font-size: .9rem; color: var(--texte); background: var(--blanc);
  border: 1px solid var(--ligne); border-radius: 8px; padding: 4px 12px; min-width: 0;
}
.periode button { background: var(--texte); color: var(--blanc); cursor: pointer; }
.filtres details { margin-top: 12px; }
.filtres summary { cursor: pointer; font-size: .9rem; }
.filtres-contexte { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 8px; margin: 10px 0; }
.filtres-contexte label { display: flex; flex-direction: column; }
.filtres-contexte input, .filtres-contexte select { width: 100%; }

/* ----- V3 : uniquement le panneau de recherche ----- */
.recherche-date { margin: 18px 0 0; padding: 12px; border: 1px solid var(--ligne); border-radius: 10px; background: var(--blanc); min-width: 0; }
.recherche-date legend { font-weight: 650; font-size: .9rem; padding: 0 5px; }
.choix-mode, .choix-etats { display: flex; flex-wrap: wrap; gap: 6px; }
.filtres .choix-visuel { position: relative; display: inline-flex; cursor: pointer; }
.filtres .choix-visuel input { position: absolute; width: 1px; height: 1px; opacity: 0; padding: 0; }
.choix-visuel span { display: inline-flex; align-items: center; justify-content: center; border: 1px solid var(--ligne); border-radius: 8px; padding: 7px 10px; background: var(--blanc); color: var(--texte); font-size: .85rem; line-height: 1.3; min-height: 38px; }
.choix-visuel input:checked + span { background: #e8f4ee; color: #236747; border-color: var(--co2); font-weight: 650; box-shadow: inset 0 0 0 1px var(--co2); }
.choix-visuel input:checked + span::before { content: '✓'; margin-right: 5px; }
.choix-visuel.neutre input:checked + span { color: var(--gris); background: var(--fond); border-color: #a7b0b9; box-shadow: none; }
.choix-visuel input:focus-visible + span { outline: 2px solid var(--humidite); outline-offset: 3px; }
.choix-visuel:hover span { border-color: var(--co2); }
.champs-date { margin-top: 12px; display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 220px), 1fr)); gap: 8px; }
.champs-date[hidden] { display: none; }
.champs-date label { display: flex; flex-direction: column; gap: 3px; }
.champs-date input { width: 100%; min-height: 38px; }
.champs-date small { grid-column: 1 / -1; }
.filtres details { border: 1px solid var(--ligne); border-radius: 10px; background: var(--blanc); padding: 12px; }
.filtres .titre-contexte { font-weight: 650; }
.titre-contexte > small { float: right; font-weight: 400; }
.filtres-contexte { grid-template-columns: repeat(auto-fit, minmax(min(100%, 235px), 1fr)); gap: 10px; margin: 14px 0 10px; }
.carte-contexte { margin: 0; padding: 12px; border: 1px solid var(--ligne); border-radius: 9px; background: var(--fond); min-width: 0; }
.carte-contexte legend { padding: 0 4px; }
.nom-equipement { font-size: .9rem; font-weight: 650; color: var(--texte); }
.picto { font-size: 1.25rem; margin-right: 6px; }
.carte-contexte .choix-etats { margin-top: 3px; }
.personnes-carte .nom-equipement { display: flex; align-items: center; gap: 2px; margin-bottom: 7px; }
.personnes-carte .nom-equipement label { color: var(--texte); font-weight: 650; }
.compteur { display: flex; gap: 5px; align-items: center; }
.compteur input { text-align: center; min-width: 0; flex: 1; min-height: 38px; padding: 4px; }
.compteur input::-webkit-inner-spin-button { appearance: none; }
.compteur button { width: 38px; height: 38px; flex-shrink: 0; font: inherit; font-size: 1.25rem; background: var(--blanc); color: var(--texte); border: 1px solid var(--ligne); border-radius: 8px; cursor: pointer; }
.effacer-personnes { border: 0; background: transparent; padding: 5px 0 0; color: var(--gris); font: inherit; font-size: .8rem; cursor: pointer; text-decoration: underline; }


.date-valeur { color: var(--gris); font-size: .85rem; margin: 8px 0; }
/* ----- V5 : graphiques lisibles et interactifs, sans dépendance externe ----- */
.graphique-carte { background: var(--blanc); border: 1px solid var(--ligne); border-radius: 16px; padding: 20px; margin: 20px 0 14px; box-shadow: 0 3px 14px #1f293308; }
.graphique-entete { display: flex; justify-content: space-between; align-items: flex-start; gap: 12px; margin-bottom: 16px; }
.graphique-entete h3 { margin: 0; color: var(--texte); font-size: 1.05rem; line-height: 1.4; }
.graphique-sous-titre { font-size: .8rem; color: var(--gris); }
.releves-compteur { display: inline-flex; gap: 7px; align-items: center; flex-shrink: 0; color: var(--gris); font-size: .78rem; font-weight: 600; }
.releves-compteur i { display: block; width: 7px; height: 7px; background: var(--c); border-radius: 50%; }
.graphique-periode { display: grid; grid-template-columns: minmax(0,1fr) 24px minmax(0,1fr); align-items: center; gap: 10px; padding: 12px 14px; background: var(--fond); border-radius: 9px; }
.periode-bloc { display: flex; flex-direction: column; min-width: 0; line-height: 1.45; }
.periode-bloc span { color: var(--gris); font-size: .72rem; }
.periode-bloc strong { font-size: .95rem; font-variant-numeric: tabular-nums; }
.periode-bloc small { font-size: .8rem; font-variant-numeric: tabular-nums; }
.periode-fleche { color: var(--gris); text-align: center; }
.graphique-stats { display: grid; grid-template-columns: repeat(3,minmax(0,1fr)); gap: 8px; margin: 16px 0 12px; }
.stat-bloc { display: flex; flex-direction: column; padding: 11px 12px; border: 1px solid var(--ligne); border-radius: 10px; min-width: 0; line-height: 1.4; }
.stat-bloc span { font-size: .75rem; color: var(--gris); }
.stat-bloc strong { font-size: 1.25rem; font-variant-numeric: tabular-nums; overflow-wrap: anywhere; }
.stat-bloc strong small { font-size: .75rem; font-weight: 500; white-space: nowrap; }
.stat-moyenne { border-color: var(--c); }
.stat-moyenne strong { color: var(--c); }
.courbe.courbe-v5 { padding: 0; margin: 0 -3px; border: 0; border-radius: 6px; overflow: visible; cursor: crosshair; }
.courbe-v5:focus-visible { outline: 2px solid var(--c); outline-offset: 3px; }
.courbe-v5 svg.graphique-v5 { width: 100%; height: auto; min-width: 0; color: var(--c); display: block; overflow: visible; }
.courbe-v5 svg.graphique-mobile { display: none; }
.graphique-v5 .grille-h { stroke: #e2e6ea; stroke-width: 1; stroke-dasharray: 3 4; }
.graphique-v5 .grille-v { stroke: #edf0f3; stroke-width: 1; }
.graphique-v5 .axe-base { stroke: #c9d1da; stroke-width: 1; }
.graphique-v5 .graduation { font: 11px system-ui, sans-serif; fill: #596776; font-variant-numeric: tabular-nums; }
.graphique-v5 .axe-unite { font: 600 11px system-ui, sans-serif; fill: #596776; }
.graphique-v5 .trace { stroke-width: 2.4; }
.graphique-v5 .point-v5 { stroke-width: 1.1; cursor: crosshair; }
.graphique-v5 .point-v5:hover { r: 4; stroke: white; }
.graphique-v5 .curseur-temps { stroke: currentColor; stroke-width: 1.2; stroke-dasharray: 4 4; opacity: .8; pointer-events: none; }
.graphique-v5 .point-actif { fill: currentColor; stroke: #fff; stroke-width: 2; pointer-events: none; }
.lecture-point { display: flex; justify-content: space-between; align-items: center; gap: 12px; padding: 12px 14px; background: var(--fond); border-left: 3px solid var(--c); border-radius: 7px; margin-top: 12px; }
.lecture-date { display: flex; flex-direction: column; line-height: 1.5; min-width: 0; }
.lecture-label { color: var(--gris); font-size: .72rem; font-weight: 600; }
.lecture-instant { font-size: .82rem; font-weight: 600; overflow-wrap: anywhere; }
.lecture-detail { font-size: .72rem; color: var(--gris); }
.lecture-valeur { color: var(--c); font-size: 1.4rem; flex-shrink: 0; font-variant-numeric: tabular-nums; }
.graphique-pied { display: flex; flex-direction: column; gap: 4px; color: var(--gris); font-size: .76rem; margin-top: 12px; line-height: 1.55; }
.graphique-pied b { color: var(--texte); font-weight: 600; }
.graphique-pied small { font-size: .73rem; }
.graphique-vide { background: var(--blanc); border: 1px dashed var(--ligne); border-radius: 12px; padding: 18px; color: var(--gris); margin: 16px 0; display: flex; flex-direction: column; gap: 4px; }
@media (max-width: 580px) {
  .graphique-carte { padding: 12px; }
  .graphique-entete { flex-wrap: wrap; gap: 6px; }
  .graphique-periode { padding: 9px; gap: 5px; }
  .periode-bloc span { font-size: .68rem; }
  .periode-bloc strong { font-size: .85rem; }
  .stat-bloc { padding: 8px 6px; }
  .stat-bloc strong { font-size: 1.05rem; }
  .stat-bloc strong small { font-size: .65rem; }
  .courbe-v5 svg.graphique-desktop { display: none; }
  .courbe-v5 svg.graphique-mobile { display: block; }
  .graphique-v5 .graduation, .graphique-v5 .axe-unite { font-size: 10px; }
  .lecture-point { padding: 9px; gap: 8px; }
  .lecture-valeur { font-size: 1.05rem; }
}


/* ----- V6 : correction du rendu des graphiques ----- */
.courbe.courbe-v5 { padding: 0; margin: 4px 0 0; background: linear-gradient(180deg, #ffffff 0%, #fbfcfd 100%); border: 1px solid var(--ligne); border-radius: 14px; overflow: hidden; cursor: crosshair; }
.courbe-v5 svg.graphique-v6 { width: 100%; height: auto; display: block; color: var(--c); }
.graphique-v6 .fond-graphique { fill: #fcfdff; }
.graphique-v6 .grille-h { stroke: #e6ebf0; stroke-width: 1; }
.graphique-v6 .grille-v { stroke: #f0f3f6; stroke-width: 1; }
.graphique-v6 .axe-base, .graphique-v6 .axe-gauche { stroke: #aeb8c2; stroke-width: 1.2; }
.graphique-v6 .graduation { fill: #5f6f7f; font: 12px system-ui, sans-serif; font-variant-numeric: tabular-nums; }
.graphique-v6 .graduation-x-secondaire { fill: #8291a1; font-size: 11px; }
.graphique-v6 .axe-unite, .graphique-v6 .axe-titre-x { fill: #415263; font: 600 12px system-ui, sans-serif; }
.graphique-v6 .trace-v6 { fill: none; stroke: currentColor; stroke-width: 3; stroke-linecap: round; stroke-linejoin: round; }
.graphique-v6 .point-v6 { fill: currentColor; stroke: #fff; stroke-width: 2; cursor: pointer; transition: transform .12s ease, r .12s ease, opacity .12s ease; }
.graphique-v6 .point-v6:hover, .graphique-v6 .point-v6.point-selectionne { r: 6; }
.graphique-v6 .curseur-temps { stroke: currentColor; stroke-width: 1.5; stroke-dasharray: 5 5; opacity: .55; pointer-events: none; }
.graphique-v6 .point-actif { fill: currentColor; stroke: #fff; stroke-width: 3; pointer-events: none; }
.graphique-pied { gap: 6px; font-size: .8rem; }
.lecture-point { margin-top: 14px; background: #f8fbfd; }
.lecture-instant { font-size: .88rem; }
.lecture-valeur { font-size: 1.55rem; }
@media (max-width: 580px) {
  .courbe-v5 svg.graphique-v6 { min-height: 280px; }
  .graphique-v6 .graduation { font-size: 11px; }
  .graphique-v6 .axe-unite, .graphique-v6 .axe-titre-x { font-size: 11px; }
}

/* V7 : mise en page garantie par la feuille intégrée à index.php. */
.courbe.courbe-v5 { overflow-x: auto; overflow-y: hidden; }
.courbe-v5 svg.graphique-v6 { display: block; width: 100%; height: auto; min-width: 500px; min-height: 0; }
@media (max-width: 580px) { .courbe.courbe-v5 { overscroll-behavior-x: contain; } }

  
/* V8 : contexte historique du point sélectionné. */
.contexte-action { display:flex; flex-wrap:wrap; align-items:center; gap:8px; margin:12px 0 0; }
.contexte-action button, .contexte-retour { font:inherit; font-size:.85rem; padding:8px 13px; border:1px solid var(--ligne); border-radius:8px; background:var(--blanc); color:var(--texte); cursor:pointer; }
.contexte-action button { background:var(--texte); color:var(--blanc); border-color:var(--texte); }
.contexte-action button:hover, .contexte-retour:hover { opacity:.8; }
.contexte-action small { flex:1; min-width:150px; }
.contexte-point-local, #contexte-historique { margin:14px 0 0; padding:14px; border:1px solid var(--ligne); border-radius:12px; background:var(--fond); }
.contexte-point-local[hidden], #contexte-historique[hidden], #contexte-defaut[hidden] { display:none !important; }
.ctx-entete { display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:8px; }
.ctx-entete h3 { font-size:1rem; margin:0; }
.ctx-source { color:var(--gris); font-size:.82rem; margin:4px 0 10px; overflow-wrap:anywhere; }
.ctx-groupes { display:grid; grid-template-columns:repeat(auto-fit,minmax(min(100%,230px),1fr)); gap:10px; }
.ctx-groupe { background:var(--blanc); border:1px solid var(--ligne); border-radius:9px; padding:12px; min-width:0; }
.ctx-groupe h4 { font-size:.9rem; margin:0; }
.ctx-date { display:block; font-size:.75rem; color:var(--gris); margin:3px 0 8px; }
.ctx-liste { margin:0; padding:0; list-style:none; }
.ctx-liste li { display:flex; align-items:baseline; justify-content:space-between; gap:12px; padding:5px 0; border-top:1px solid var(--ligne); font-size:.85rem; overflow-wrap:anywhere; }
.ctx-liste b { text-align:right; }
.ctx-message { font-size:.85rem; margin:8px 0; color:var(--gris); }

</style>
</head>
<body>

<!-- ===== Barre du haut ===== -->
<header>
  <a class="logo" href="#accueil">BlueConnect<small style="font-size:.7rem;font-weight:400"></small></a>
  <nav>
    <?php foreach ($MESURES as $cle => $m): ?>
      <a href="#<?= $cle ?>"><?= $m['nom'] ?></a>
    <?php endforeach; ?>
    <a href="#contexte">Contexte</a>
  </nav>
</header>

<main>

  <!-- ===== Accueil : résumé + choix de la salle et de la période ===== -->
  <section id="accueil">
    <h1>Qualité de l'air de la salle <?= e($nomSalle) ?></h1>

    <?php if (!$last): ?>
      <p class="vide"><?= e($erreurDate ?: ($periodeFuture ? 'Aucune mesure disponible pour cette période future. Les relevés apparaîtront après leur enregistrement.' : ($filtreActif ? 'Aucune mesure ne correspond aux critères choisis.' : 'Aucune mesure reçue pour cette salle.'))) ?></p>

    <?php else: ?>
      <p><small><?= $filtreActif ? 'Dernière mesure correspondant aux critères' : 'Dernière mesure' ?> : <?= date('d/m/Y à H:i', strtotime($last['ts'])) ?> · page actualisée chaque minute</small></p>

      <!-- Les 4 cartes de résumé -->
      <div class="resume">
        <?php foreach ($MESURES as $cle => $m): ?>
          <a href="#<?= $cle ?>">
            <b><?= f($last[$cle] ?? null, $m['dec']) ?> <?= $m['unite'] ?></b>
            <span><?= $m['nom'] ?></span>
          </a>
        <?php endforeach; ?>
      </div>

    <?php endif; ?>

    <!-- Liste des salles : visible même si aucune mesure n'a été reçue. -->
    <?php if ($salles): ?>
      <form class="periode" method="get">
        <label for="salle">Salle :</label>
        <select id="salle" name="salle" onchange="this.form.submit()">
          <?php foreach ($salles as $id => $nom): ?>
            <option value="<?= e($id) ?>" <?= (int)$id === $idSalle ? 'selected' : '' ?>><?= e($nom) ?></option>
          <?php endforeach; ?>
        </select>
        <input type="hidden" name="h" value="<?= $h ?>">
        <input type="hidden" name="mode" value="<?= e($mode) ?>">
        <input type="hidden" name="debut" value="<?= e($debut) ?>">
        <input type="hidden" name="fin" value="<?= e($fin) ?>">
        <input type="hidden" name="date" value="<?= e($date) ?>">
        <input type="hidden" name="heure" value="<?= e($heure) ?>">
        <noscript><button type="submit">Choisir</button></noscript>
      </form>

      <!-- Boutons de période d'origine + Tout l'historique. -->
      <div class="periode">
        <?php foreach ($periodes as $heures => $libelle): ?>
          <a class="<?= $mode === 'rapide' && $heures === $h ? 'actif' : '' ?>" href="?<?= e(http_build_query(['salle' => $idSalle, 'h' => $heures, 'mode' => 'rapide', 'personnes' => $personnes, 'etat' => $etats])) ?>"><?= e($libelle) ?></a>
        <?php endforeach; ?>
      </div>

      <!-- Nouveaux champs sous les boutons, sans changer le reste du site. -->
      <form class="filtres" method="get">
        <input type="hidden" name="salle" value="<?= $idSalle ?>">
        <input type="hidden" name="h" value="<?= $h ?>">
        <fieldset class="recherche-date">
          <legend>Recherche par date</legend>
          <div class="choix-mode">
            <?php foreach (['rapide' => 'Période rapide', 'date' => 'Date précise', 'intervalle' => 'Intervalle personnalisé'] as $val => $titre): ?>
              <label class="choix-visuel"><input type="radio" name="mode" value="<?= $val ?>" <?= $mode === $val ? 'checked' : '' ?>><span><?= e($titre) ?></span></label>
            <?php endforeach; ?>
          </div>
          <div class="champs-date" data-mode="date">
            <label>Date <input type="date" name="date" value="<?= e($date) ?>"></label>
            <label>Heure (facultative) <input type="time" name="heure" value="<?= e($heure) ?>"></label>
            <small>Sans heure, toute la journée est recherchée.</small>
          </div>
          <div class="champs-date" data-mode="intervalle">
            <label>Du (date et heure) <input type="datetime-local" name="debut" value="<?= e($debut) ?>"></label>
            <label>Au (date et heure) <input type="datetime-local" name="fin" value="<?= e($fin) ?>"></label>
            <small>Dates passées ou futures. La minute de fin est incluse.</small>
          </div>
        </fieldset>
        <details <?= $filtreContexte ? 'open' : '' ?>>
          <summary class="titre-contexte"><span aria-hidden="true">⚙</span> Filtrer par contexte <small><?= $filtreContexte ? count($etats) + ($personnes !== null ? 1 : 0) . ' critère(s)' : 'Facultatif' ?></small></summary>
          <div class="filtres-contexte">
            <div class="carte-contexte personnes-carte">
              <div class="nom-equipement"><span class="picto" aria-hidden="true">👥</span><label for="personnes">Nombre de personnes</label></div>
              <div class="compteur">
                <button type="button" data-pas="-1" aria-label="Retirer une personne">−</button>
                <input id="personnes" type="number" name="personnes" min="0" max="2147483647" placeholder="Indifférent" value="<?= e($personnes ?? '') ?>">
                <button type="button" data-pas="1" aria-label="Ajouter une personne">+</button>
              </div>
              <button type="button" class="effacer-personnes">Indifférent</button>
            </div>
            <?php foreach ($options as $id => $option): ?>
              <fieldset class="carte-contexte">
                <legend class="nom-equipement"><span class="picto" aria-hidden="true"><?= e(icone_contexte($option['nom'])) ?></span><?= e($option['nom']) ?></legend>
                <div class="choix-etats">
                  <label class="choix-visuel neutre"><input type="radio" name="etat[<?= $id ?>]" value="" <?= !isset($etats[$id]) ? 'checked' : '' ?>><span>Indifférent</span></label>
                  <?php foreach ($option['etats'] as $idEtat => $etat): ?>
                    <label class="choix-visuel"><input type="radio" name="etat[<?= $id ?>]" value="<?= $idEtat ?>" <?= ($etats[$id] ?? null) === $idEtat ? 'checked' : '' ?>><span><?= e($etat) ?></span></label>
                  <?php endforeach; ?>
                </div>
              </fieldset>
            <?php endforeach; ?>
          </div>
          <small>Les critères sélectionnés se cumulent. « Indifférent » n’impose aucune condition.</small>
        </details>
        <div class="periode">
          <button type="submit">Rechercher</button>
          <a href="?salle=<?= $idSalle ?>&amp;h=24">Réinitialiser</a>
        </div>
      </form>
      <?php if ($bornes && !$erreurDate): ?>
        <p class="info"><?= $mode === 'date' ? 'Journée du ' . e($bornes[0]->format('d/m/Y')) . ($heure ? ' à ' . e($heure) : '') : 'Du ' . e($bornes[0]->format('d/m/Y à H:i')) . ' au ' . e($bornes[1]->modify('-1 minute')->format('d/m/Y à H:i')) ?>.</p>
      <?php endif; ?>
    <?php endif; ?>
  </section>

  <?php if ($last): ?>

    <!-- ===== Une section par grandeur : valeur, min/moyenne/max, courbe ===== -->
    <?php foreach ($MESURES as $cle => $m):
      // Valeurs et dates réelles de la courbe pour cette grandeur.
      $points = points_courbe($serie, $cle);
      $stat = statistiques($serie, $cle);
      $actuelle = $last[$cle] ?? null;
      $alerte = ($cle === 'co2' && $actuelle !== null && $actuelle > 1000);   // CO₂ trop élevé : affiché en rouge
    ?>
    <section id="<?= $cle ?>" class="mesure">
      <h2><?= $m['nom'] ?></h2>
      <div class="valeur<?= $alerte ? ' alerte' : '' ?>"><?= f($actuelle, $m['dec']) ?><small><?= $m['unite'] ?></small></div>

      <p class="date-valeur">Valeur ci-dessus : <?= $actuelle !== null ? e(date('d/m/Y à H:i:s', strtotime($last['ts']))) : 'non disponible à cet instant' ?></p>
      <?php if ($points):
        $premier = min(array_column($points, 'debut'));
        $dernier = max(array_column($points, 'fin'));
        $nbReleves = array_sum(array_column($points, 'n'));
        $du = $axeTemps[0];
        $au = $bornesGraphique ? $axeTemps[1] - 1 : $axeTemps[1];
      ?>
        <div class="graphique-carte" data-capteur="<?= e($cle) ?>" data-nom="<?= e($m['nom']) ?>">
          <div class="graphique-entete">
            <div><h3>Historique — <?= e($m['nom']) ?></h3><span class="graphique-sous-titre">Salle <?= e($nomSalle) ?></span></div>
            <span class="releves-compteur"><i></i><?= $nbReleves ?> relevé<?= $nbReleves > 1 ? 's' : '' ?></span>
          </div>
          <div class="graphique-periode">
            <div class="periode-bloc"><span>Début du graphique</span><strong><?= e(date('d/m/Y', $du)) ?></strong><small><?= e(date('H:i:s', $du)) ?></small></div>
            <span class="periode-fleche" aria-hidden="true">→</span>
            <div class="periode-bloc"><span>Fin du graphique</span><strong><?= e(date('d/m/Y', $au)) ?></strong><small><?= e(date('H:i:s', $au)) ?></small></div>
          </div>
          <div class="graphique-stats">
            <?php foreach (['min' => 'Minimum', 'moyenne' => 'Moyenne', 'max' => 'Maximum'] as $k => $libelle): ?>
              <div class="stat-bloc <?= $k === 'moyenne' ? 'stat-moyenne' : '' ?>"><span><?= $libelle ?></span><strong><?= f($stat[$k], $m['dec']) ?><small> <?= e($m['unite']) ?></small></strong></div>
            <?php endforeach; ?>
          </div>
          <div class="courbe courbe-v5" tabindex="0" aria-label="Graphique interactif. Flèches gauche et droite pour parcourir les points, Entrée pour consulter le contexte.">
            <?= courbe_svg($points, $axeTemps, $m['nom'], $m['unite'], $m['dec'], $cle) ?>
          </div>
          <div class="lecture-point">
            <div class="lecture-date"><span class="lecture-label">Point sélectionné</span><span class="lecture-instant">Survolez ou touchez la courbe.</span><span class="lecture-detail"></span></div>
            <strong class="lecture-valeur">–</strong>
          </div>
          <div class="contexte-action"><button type="button" class="voir-contexte-point">Voir le contexte du point</button><small>Cliquez sur un point ou touchez la courbe pour consulter son contexte.</small></div>
          <div class="contexte-point-local" hidden aria-live="polite"></div>
          <div class="graphique-pied"><span><b>Relevés disponibles :</b> <?= e(date('d/m/Y à H:i:s', $premier)) ?><?= $premier !== $dernier ? ' → ' . e(date('d/m/Y à H:i:s', $dernier)) : '' ?></span><small>Survolez ou touchez la courbe pour lire un point. Les points regroupés sont des moyennes ; la ligne relie les points disponibles.</small></div>
        </div>
      <?php else: ?>
        <div class="graphique-vide"><b>Aucune mesure sur cette période.</b><?php if ($axeTemps): ?><small>Du <?= e(date('d/m/Y à H:i:s', $axeTemps[0])) ?> au <?= e(date('d/m/Y à H:i:s', $bornesGraphique ? $axeTemps[1] - 1 : $axeTemps[1])) ?></small><?php endif; ?></div>
      <?php endif; ?>

      <p class="info"><?= $m['info'] ?></p>

      <?php if ($cle === 'co2' && isset($last['aqi'])): ?>
        <p class="info">Indice de qualité de l'air (ENS160) : <b><?= (int)$last['aqi'] ?>/5</b></p>
      <?php endif; ?>
    </section>
    <?php endforeach; ?>

    <!-- ===== Contexte de la dernière mesure ===== -->
    <section id="contexte">
      <h2>Contexte de la mesure</h2>
      <div id="contexte-defaut">
      <p class="info">Dernier relevé<?= $filtreActif ? ' correspondant aux critères' : ' de la salle' ?> : <?= e(date('d/m/Y à H:i:s', strtotime($last['ts']))) ?>. Cliquez sur un point d’une courbe pour consulter un contexte historique.</p>
      <ul class="contexte">
        <li><span>Personnes présentes</span><b><?= e($ctx['personnes'] ?? '–') ?></b></li>
        <?php foreach ($ctx['equipements'] as $equipement => $etat): ?>
          <li><span><?= e($equipement) ?></span><b><?= e($etat) ?></b></li>
        <?php endforeach; ?>
      </ul>
      </div>
      <div id="contexte-historique" hidden aria-live="polite"></div>
    </section>

  <?php endif; ?>
</main>

<footer>BlueConnect · projet Polytech Annecy-Chambéry . Guyot Leny, Valenti Remi, Klemm Thomas, Kizil Taylan</footer>
<script>
  // Affiche uniquement les champs du mode choisi et conserve les saisies.
  const formRecherche = document.querySelector('.filtres');
  if (formRecherche) {
    function afficherMode() {
      const mode = formRecherche.querySelector('input[name="mode"]:checked').value;
      formRecherche.querySelectorAll('[data-mode]').forEach(bloc => {
        const actif = bloc.dataset.mode === mode;
        bloc.hidden = !actif;
        bloc.querySelectorAll('input').forEach(champ => {
          champ.disabled = !actif;
          champ.required = actif && champ.name !== 'heure';
        });
      });
    }
    formRecherche.querySelectorAll('input[name="mode"]').forEach(radio => radio.addEventListener('change', afficherMode));
    afficherMode();
    const personnes = formRecherche.querySelector('#personnes');
    formRecherche.querySelectorAll('[data-pas]').forEach(bouton => bouton.addEventListener('click', () => {
      const n = personnes.value === '' ? 0 : Number(personnes.value);
      personnes.value = Math.max(0, Math.min(2147483647, n + Number(bouton.dataset.pas)));
      personnes.dispatchEvent(new Event('input', {bubbles: true}));
    }));
    formRecherche.querySelector('.effacer-personnes').addEventListener('click', () => {
      personnes.value = '';
      personnes.dispatchEvent(new Event('input', {bubbles: true}));
    });
  }
  // L'état du contexte est indépendant du simple survol de la courbe.
  const contexteDefaut = document.querySelector('#contexte-defaut');
  const contexteHistorique = document.querySelector('#contexte-historique');
  const parametresContexte = <?= json_encode(http_build_query(['salle' => $idSalle, 'personnes' => $personnes, 'etat' => $etats]), JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>;
  let requeteContexte = null;
  let selectionContexte = 0;
  let panneauLocal = null;
  function retourDernierContexte() {
    selectionContexte++;
    if (requeteContexte) requeteContexte.abort();
    if (panneauLocal) { panneauLocal.hidden = true; panneauLocal.replaceChildren(); }
    panneauLocal = null;
    if (contexteHistorique) { contexteHistorique.hidden = true; contexteHistorique.replaceChildren(); }
    if (contexteDefaut) contexteDefaut.hidden = false;
    contexteSelectionActif = false;
  }
  function elementCtx(tag, texte, classe) {
    const el = document.createElement(tag);
    if (classe) el.className = classe;
    if (texte !== undefined) el.textContent = texte;
    return el;
  }
  function dateCtx(texte) {
    const [jour, heure] = texte.split(' ');
    return jour.split('-').reverse().join('/') + ' à ' + heure;
  }
  function afficherContextePoint(panneau, source, resultat, message) {
    panneau.replaceChildren();
    const entete = elementCtx('div', undefined, 'ctx-entete');
    entete.append(elementCtx('h3', 'Contexte du point sélectionné'));
    const retour = elementCtx('button', 'Dernière mesure', 'contexte-retour');
    retour.type = 'button'; retour.addEventListener('click', retourDernierContexte);
    entete.append(retour); panneau.append(entete, elementCtx('p', source, 'ctx-source'));
    if (!resultat) { panneau.append(elementCtx('p', message, 'ctx-message')); return; }
    const nb = resultat.nombre, nctx = resultat.contextes.length;
    panneau.append(elementCtx('p', nb + (nb === 1 ? ' relevé' : ' relevés') + ' · ' + nctx + (nctx === 1 ? ' contexte distinct' : ' contextes distincts'), 'ctx-message'));
    const grille = elementCtx('div', undefined, 'ctx-groupes');
    resultat.contextes.forEach((g, i) => {
      const bloc = elementCtx('div', undefined, 'ctx-groupe');
      bloc.append(elementCtx('h4', (nctx > 1 ? 'Contexte ' + (i + 1) + ' · ' : '') + g.nombre + (g.nombre === 1 ? ' relevé' : ' relevés')));
      bloc.append(elementCtx('small', dateCtx(g.debut) + (g.debut === g.fin ? '' : ' → ' + dateCtx(g.fin)), 'ctx-date'));
      const ul = elementCtx('ul', undefined, 'ctx-liste');
      function ligne(nom, valeur) {
        const li = elementCtx('li'); li.append(elementCtx('span', nom), elementCtx('b', valeur)); ul.append(li);
      }
      ligne('Personnes présentes', g.personnes === null ? 'Non renseigné' : String(g.personnes));
      g.equipements.forEach(eq => ligne(eq.nom, eq.etats.join(' / ')));
      bloc.append(ul);
      if (!g.equipements.length) bloc.append(elementCtx('small', 'Aucun état d’équipement renseigné.', 'ctx-date'));
      grille.append(bloc);
    });
    panneau.append(grille);
    if (nctx > 1) panneau.append(elementCtx('p', 'Les contextes sont regroupés par nombre de personnes et états des équipements. Les dates indiquent le premier et le dernier relevé de chaque groupe, pas une durée continue.', 'ctx-message'));
  }
  async function chargerContextePoint(carte, point) {
    const numero = ++selectionContexte;
    if (requeteContexte) requeteContexte.abort();
    const controle = new AbortController(); requeteContexte = controle;
    contexteSelectionActif = true;
    if (panneauLocal) { panneauLocal.hidden = true; panneauLocal.replaceChildren(); }
    panneauLocal = carte.querySelector('.contexte-point-local');
    panneauLocal.hidden = false;
    contexteDefaut.hidden = true; contexteHistorique.hidden = false;
    const source = carte.dataset.nom + ' · ' + point.dataset.valeur + ' · ' + point.dataset.date;
    const actualiser = (resultat, message) => {
      if (numero !== selectionContexte) return;
      [panneauLocal, contexteHistorique].forEach(p => afficherContextePoint(p, source, resultat, message));
    };
    actualiser(null, 'Chargement du contexte…');
    const url = new URL(location.href);
    url.hash = ''; url.search = parametresContexte;
    url.searchParams.set('contexte_point', '1');
    url.searchParams.set('capteur', carte.dataset.capteur);
    url.searchParams.set('point_debut', point.dataset.debut);
    url.searchParams.set('point_fin', point.dataset.fin);
    url.searchParams.set('point_n', point.dataset.n);
    try {
      const r = await fetch(url, {signal:controle.signal, cache:'no-store'});
      const data = await r.json();
      if (!r.ok || data.erreur) throw new Error(data.erreur || 'Contexte indisponible.');
      actualiser(data, '');
    } catch (err) {
      if (err.name !== 'AbortError') actualiser(null, err instanceof SyntaxError ? 'Réponse du serveur illisible. Actualisez la page.' : err.message);
    }
  }
    // Lecture du point le plus proche dans le temps, au survol, au toucher ou au clavier.
  document.querySelectorAll('.graphique-carte').forEach(carte => {
    const zone = carte.querySelector('.courbe-v5');
    const svg = zone.querySelector('svg');
    const points = [...svg.querySelectorAll('.point-v6')];
    if (!points.length) return;
    let index = points.length - 1;
    function selectionner(i) {
      index = Math.max(0, Math.min(points.length - 1, i));
      const p = points[index];
      carte.querySelector('.lecture-instant').textContent = p.dataset.date;
      carte.querySelector('.lecture-valeur').textContent = p.dataset.valeur;
      carte.querySelector('.lecture-detail').textContent = Number(p.dataset.n) > 1 ? 'Moyenne de ' + p.dataset.n + ' relevés' : 'Relevé individuel';
      const x = p.getAttribute('cx'), y = p.getAttribute('cy');
      const ligne = svg.querySelector('.curseur-temps');
      const marqueur = svg.querySelector('.point-actif');
      ligne.setAttribute('x1', x); ligne.setAttribute('x2', x);
      marqueur.setAttribute('cx', x); marqueur.setAttribute('cy', y);
      ligne.setAttribute('visibility', 'visible');
      marqueur.setAttribute('visibility', 'visible');
      points.forEach((pt, idx) => pt.classList.toggle('point-selectionne', idx === index));
    }
    function chercher(e) {
      const matrice = svg.getScreenCTM();
      if (!matrice) return;
      const pos = svg.createSVGPoint();
      pos.x = e.clientX; pos.y = e.clientY;
      const x = pos.matrixTransform(matrice.inverse()).x;
      let proche = 0, distance = Infinity;
      points.forEach((p, i) => {
        const d = Math.abs(Number(p.getAttribute('cx')) - x);
        if (d < distance) { distance = d; proche = i; }
      });
      selectionner(proche);
    }
    svg.addEventListener('pointermove', e => { if (e.pointerType === 'mouse' || e.pointerType === 'pen') chercher(e); });
    svg.addEventListener('click', e => { chercher(e); chargerContextePoint(carte, points[index]); });
    carte.querySelector('.voir-contexte-point').addEventListener('click', () => chargerContextePoint(carte, points[index]));
    zone.addEventListener('keydown', e => {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault(); chargerContextePoint(carte, points[index]);
      } else if (['ArrowLeft', 'ArrowRight', 'Home', 'End'].includes(e.key)) {
        e.preventDefault();
        selectionner(e.key === 'Home' ? 0 : e.key === 'End' ? points.length - 1 : index + (e.key === 'ArrowLeft' ? -1 : 1));
      }
    });
    selectionner(index);
  });
</script>
</body>
</html>
