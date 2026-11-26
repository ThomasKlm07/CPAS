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
$periodes = [1 => '1 h', 24 => '24 h', 72 => '3 jours', 168 => '7 jours', 720 => '1 mois'];
$h = (int)($_GET['h'] ?? 24);
if (!isset($periodes[$h])) {
  $h = 24;   // valeur inconnue : on remet 24 h
}

// ---------- 3) Choix de la salle ----------
// salles() renvoie [id_zone => nom]. Dans l'adresse de la page, on utilise l'id (?salle=3).
$salles  = salles();
$idSalle = (int)($_GET['salle'] ?? 0);
if (!isset($salles[$idSalle])) {
  $idSalle = array_key_first($salles) ?? 0;   // salle inconnue : on prend la première
}
$nomSalle = $salles[$idSalle] ?? '–';

// ---------- 4) Lecture des données dans la base ----------
$last  = $idSalle ? derniere_mesure($idSalle) : null;   // dernières valeurs (ou null s'il n'y en a pas)
$serie = $last ? serie($idSalle, $h) : [];              // historique pour les courbes
$ctx   = $last ? contexte($idSalle) : null;             // personnes + équipements

// ---------- 5) Deux petits outils d'affichage ----------
// e() protège le texte avant de l'afficher dans la page
function e($texte) { return htmlspecialchars((string)$texte, ENT_QUOTES, 'UTF-8'); }
// f() met un nombre en forme à la française (21,5) ; affiche – s'il n'y a pas de valeur
function f($valeur, $decimales) {
  return $valeur === null ? '–' : number_format((float)$valeur, $decimales, ',', ' ');
}
?><!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="refresh" content="60"><!-- la page se recharge toute seule chaque minute -->
  <title>BlueConnect – salle <?= e($nomSalle) ?></title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<!-- ===== Barre du haut ===== -->
<header>
  <a class="logo" href="#accueil">BlueConnect</a>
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
      <p class="vide">Aucune mesure reçue. Lancez le programme <code>programme_blueconnect.py</code> sur le Raspberry Pi.</p>

    <?php else: ?>
      <p><small>Dernière mesure : <?= date('d/m/Y à H:i', strtotime($last['ts'])) ?> · page actualisée chaque minute</small></p>

      <!-- Les 4 cartes de résumé -->
      <div class="resume">
        <?php foreach ($MESURES as $cle => $m): ?>
          <a href="#<?= $cle ?>">
            <b><?= f($last[$cle] ?? null, $m['dec']) ?> <?= $m['unite'] ?></b>
            <span><?= $m['nom'] ?></span>
          </a>
        <?php endforeach; ?>
      </div>

      <!-- Liste déroulante des salles (seulement s'il y en a plusieurs) -->
      <?php if (count($salles) > 1): ?>
        <form class="periode" method="get">
          <select name="salle" onchange="this.form.submit()">
            <?php foreach ($salles as $id => $nom): ?>
              <option value="<?= $id ?>" <?= $id === $idSalle ? 'selected' : '' ?>><?= e($nom) ?></option>
            <?php endforeach; ?>
          </select>
          <input type="hidden" name="h" value="<?= $h ?>">
        </form>
      <?php endif; ?>

      <!-- Boutons de période -->
      <div class="periode">
        <?php foreach ($periodes as $heures => $libelle): ?>
          <a class="<?= $heures === $h ? 'actif' : '' ?>" href="?salle=<?= $idSalle ?>&h=<?= $heures ?>"><?= $libelle ?></a>
        <?php endforeach; ?>
      </div>
    <?php endif; ?>
  </section>

  <?php if ($last): ?>

    <!-- ===== Une section par grandeur : valeur, min/moyenne/max, courbe ===== -->
    <?php foreach ($MESURES as $cle => $m):
      // Valeurs de la courbe pour cette grandeur (on ignore les trous)
      $valeurs = array_map('floatval', array_filter(array_column($serie, $cle), fn($x) => $x !== null));
      $actuelle = $last[$cle] ?? null;
      $alerte = ($cle === 'co2' && $actuelle !== null && $actuelle > 1000);   // CO₂ trop élevé : affiché en rouge
    ?>
    <section id="<?= $cle ?>" class="mesure">
      <h2><?= $m['nom'] ?></h2>
      <div class="valeur<?= $alerte ? ' alerte' : '' ?>"><?= f($actuelle, $m['dec']) ?><small><?= $m['unite'] ?></small></div>

      <?php if ($valeurs): ?>
        <div class="stats">
          <span>min <?= f(min($valeurs), $m['dec']) ?></span>
          <span>moyenne <?= f(array_sum($valeurs) / count($valeurs), $m['dec']) ?></span>
          <span>max <?= f(max($valeurs), $m['dec']) ?></span>
        </div>
        <div class="courbe"><?= courbe_svg($valeurs) ?></div>
      <?php else: ?>
        <p class="info">Aucune mesure sur cette période.</p>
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
      <p class="info">Saisi sur l'écran tactile du BlueConnect.</p>
      <ul class="contexte">
        <li><span>Personnes présentes</span><b><?= e($ctx['personnes'] ?? '–') ?></b></li>
        <?php foreach ($ctx['equipements'] as $equipement => $etat): ?>
          <li><span><?= e($equipement) ?></span><b><?= e($etat) ?></b></li>
        <?php endforeach; ?>
      </ul>
    </section>

  <?php endif; ?>
</main>

<footer>BlueConnect · projet Polytech Annecy-Chambéry . Guyot Leny, Valenti Remi, Klemm Thomas, Kizil Taylan</footer>
</body>
</html>
