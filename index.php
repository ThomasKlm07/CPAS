<?php
// =====================================================================
//  index.php : la page web (tableau de bord d'une salle)
//  Elle affiche les mesures (en direct ou à une date choisie), des courbes,
//  le contexte de la salle, et permet de chercher des salles par contexte.
// =====================================================================
require __DIR__ . '/includes/donnees.php';

// ---------- 1) Les 4 grandeurs affichées ----------
$MESURES = [
  'temperature' => ['nom' => 'Température', 'unite' => '°C',  'dec' => 1, 'info' => 'Zone de confort : 19 à 24 °C.'],
  'humidite'    => ['nom' => 'Humidité',    'unite' => '%',   'dec' => 0, 'info' => 'Zone de confort : 40 à 60 %.'],
  'co2'         => ['nom' => 'CO₂',         'unite' => 'ppm', 'dec' => 0, 'info' => 'Au-dessus de 1 000 ppm, pensez à aérer la salle.'],
  'luminosite'  => ['nom' => 'Luminosité',  'unite' => 'lux', 'dec' => 0, 'info' => 'Pour travailler : 300 à 500 lux recommandés.'],
];

// ---------- 2) Période des courbes (en heures) ----------
$periodes = [1 => '1 h', 24 => '24 h', 72 => '3 jours', 168 => '7 jours', 720 => '1 mois'];
$h = (int)($_GET['h'] ?? 24);
if (!isset($periodes[$h])) {
  $h = 24;
}

// ---------- 3) Choix de la salle (toutes celles qui existent dans la base) ----------
$salles  = salles();   // [id_zone => nom]
$idSalle = (int)($_GET['salle'] ?? 0);
if (!isset($salles[$idSalle])) {
  $idSalle = array_key_first($salles) ?? 0;
}
$nomSalle = $salles[$idSalle] ?? '–';

// ---------- 4) Choix de la date et de l'heure ----------
// date = AAAA-MM-JJ, heure = HH:MM (facultative). Sans date : on est "en direct".
$date  = (string)($_GET['date']  ?? '');
$heure = (string)($_GET['heure'] ?? '');
$dateOk = preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $date, $mm) && checkdate((int)$mm[2], (int)$mm[3], (int)$mm[1]);
if (!$dateOk) { $date = ''; }
if (!preg_match('/^([01]\d|2[0-3]):[0-5]\d$/', $heure)) { $heure = ''; }
if ($date === '') { $heure = ''; }

// $fin = instant jusqu'auquel on regarde les données (null = maintenant)
$fin = $date === '' ? null : $date . ' ' . ($heure !== '' ? $heure . ':59' : '23:59:59');
$enDirect = ($fin === null);

// ---------- 5) Recherche par contexte ----------
$equipementsPossibles = equipements_possibles();   // [nom => [état1, état2, ...]]
$pers = $_GET['pers'] ?? '';
$pers = ($pers !== '' && ctype_digit((string)$pers)) ? (int)$pers : null;
$eqChoisis = [];
foreach ((array)($_GET['eq'] ?? []) as $nomEq => $etat) {
  if ($etat !== '' && isset($equipementsPossibles[$nomEq])) {
    $eqChoisis[$nomEq] = (string)$etat;
  }
}
$rechercheLancee = isset($_GET['chercher']);
$resultats = $rechercheLancee
  ? salles_par_contexte(['personnes' => $pers, 'equipements' => $eqChoisis], $date !== '' ? $date : null)
  : [];

// ---------- 6) Lecture des données dans la base ----------
$last  = $idSalle ? derniere_mesure($idSalle, $fin) : null;   // dernière mesure avant $fin
$serie = $last ? serie($idSalle, $h, $fin) : [];
$ctx   = $last ? contexte($idSalle, $last['ts']) : null;      // contexte au moment de cette mesure

// ---------- 7) Petits outils d'affichage ----------
function e($texte) { return htmlspecialchars((string)$texte, ENT_QUOTES, 'UTF-8'); }
function f($valeur, $decimales) {
  return $valeur === null ? '–' : number_format((float)$valeur, $decimales, ',', ' ');
}
// lien() construit une adresse en gardant les réglages actuels, sauf ceux qu'on change
$base = ['salle' => $idSalle, 'h' => $h, 'date' => $date, 'heure' => $heure];
function lien(array $base, array $change = []) {
  $p = array_merge($base, $change);
  $p = array_filter($p, fn($v) => $v !== '' && $v !== null);
  return '?' . http_build_query($p);
}
?><!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <?php if ($enDirect && !$rechercheLancee): ?>
    <meta http-equiv="refresh" content="60"><!-- rechargement auto, seulement en direct et hors recherche -->
  <?php endif; ?>
  <title>BlueConnect – salle <?= e($nomSalle) ?></title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<!-- ===== Barre du haut ===== -->
<header>
  <a class="logo" href="#accueil">BlueConnect</a>
  <nav>
    <a href="#recherche">Recherche</a>
    <?php foreach ($MESURES as $cle => $m): ?>
      <a href="#<?= $cle ?>"><?= $m['nom'] ?></a>
    <?php endforeach; ?>
    <a href="#contexte">Contexte</a>
  </nav>
</header>

<main>

  <!-- ===== Accueil : choix de la salle, de la date et de la période ===== -->
  <section id="accueil">
    <h1>Qualité de l'air de la salle <?= e($nomSalle) ?></h1>

    <!-- Salle + date + heure (toujours affichés, même si la salle n'a pas de mesure) -->
    <form class="filtres" method="get">
      <label>Salle
        <select name="salle" onchange="this.form.submit()">
          <?php foreach ($salles as $id => $nom): ?>
            <option value="<?= $id ?>" <?= $id === $idSalle ? 'selected' : '' ?>><?= e($nom) ?></option>
          <?php endforeach; ?>
        </select>
      </label>
      <label>Date
        <input type="date" name="date" value="<?= e($date) ?>" max="<?= date('Y-m-d') ?>">
      </label>
      <label>Heure (facultatif)
        <input type="time" name="heure" value="<?= e($heure) ?>">
      </label>
      <input type="hidden" name="h" value="<?= $h ?>">
      <button type="submit">Afficher</button>
      <?php if (!$enDirect): ?>
        <a class="bouton clair" href="<?= e(lien($base, ['date' => '', 'heure' => ''])) ?>">Revenir en direct</a>
      <?php endif; ?>
    </form>

    <?php if (!$enDirect): ?>
      <p class="historique">
        Vous consultez les données du
        <b><?= date('d/m/Y', strtotime($date)) ?><?= $heure !== '' ? ' jusqu\'à ' . e($heure) : '' ?></b>
        (et non les mesures actuelles).
      </p>
    <?php endif; ?>

    <?php if (!$last): ?>
      <p class="vide">
        <?php if ($enDirect): ?>
          Aucune mesure reçue pour cette salle. Lancez le programme <code>programme_blueconnect.py</code> sur le Raspberry Pi.
        <?php else: ?>
          Aucune mesure pour cette salle à cette date. Essayez un autre jour ou une autre salle.
        <?php endif; ?>
      </p>

    <?php else: ?>
      <p><small>
        <?= $enDirect ? 'Dernière mesure' : 'Mesure retenue' ?> : <?= date('d/m/Y à H:i', strtotime($last['ts'])) ?>
        <?= $enDirect ? ' · page actualisée chaque minute' : '' ?>
      </small></p>

      <!-- Les 4 cartes de résumé -->
      <div class="resume">
        <?php foreach ($MESURES as $cle => $m): ?>
          <a href="#<?= $cle ?>">
            <b><?= f($last[$cle] ?? null, $m['dec']) ?> <?= $m['unite'] ?></b>
            <span><?= $m['nom'] ?></span>
          </a>
        <?php endforeach; ?>
      </div>

      <!-- Boutons de période -->
      <div class="periode">
        <?php foreach ($periodes as $heures => $libelle): ?>
          <a class="<?= $heures === $h ? 'actif' : '' ?>" href="<?= e(lien($base, ['h' => $heures])) ?>"><?= $libelle ?></a>
        <?php endforeach; ?>
      </div>
    <?php endif; ?>
  </section>

  <!-- ===== Recherche de salles par contexte ===== -->
  <section id="recherche">
    <h2>Trouver une salle selon le contexte</h2>
    <p class="info">
      Choisissez le contexte voulu : on vous propose les salles qui y correspondent
      <?= $date !== '' ? 'le ' . date('d/m/Y', strtotime($date)) : 'sur toutes les dates' ?>.
      Cliquez sur un résultat pour voir ses données à ce moment-là.
    </p>

    <form method="get">
      <input type="hidden" name="salle" value="<?= $idSalle ?>">
      <input type="hidden" name="h" value="<?= $h ?>">
      <input type="hidden" name="date" value="<?= e($date) ?>">
      <input type="hidden" name="heure" value="<?= e($heure) ?>">
      <input type="hidden" name="chercher" value="1">

      <div class="recherche">
        <label>Personnes présentes
          <input type="number" name="pers" min="0" placeholder="Peu importe" value="<?= $pers === null ? '' : $pers ?>">
        </label>
        <?php foreach ($equipementsPossibles as $nomEq => $etats): ?>
          <label><?= e($nomEq) ?>
            <select name="eq[<?= e($nomEq) ?>]">
              <option value="">Peu importe</option>
              <?php foreach ($etats as $etat): ?>
                <option value="<?= e($etat) ?>" <?= ($eqChoisis[$nomEq] ?? null) === $etat ? 'selected' : '' ?>><?= e($etat) ?></option>
              <?php endforeach; ?>
            </select>
          </label>
        <?php endforeach; ?>
      </div>
      <button type="submit">Chercher</button>
    </form>

    <?php if ($rechercheLancee): ?>
      <?php if (!$resultats): ?>
        <p class="vide" style="margin-top:16px">Aucune salle ne correspond à ce contexte<?= $date !== '' ? ' à cette date' : '' ?>.</p>
      <?php else: ?>
        <ul class="resultats">
          <?php foreach ($resultats as $r):
            $t = strtotime($r['ts']);
            $url = lien($base, ['salle' => $r['id'], 'date' => date('Y-m-d', $t), 'heure' => date('H:i', $t)]);
          ?>
            <li>
              <a href="<?= e($url) ?>">
                <span>
                  <b><?= e($r['nom']) ?></b>
                  <small><?= date('d/m/Y à H:i', $t) ?></small>
                </span>
                <span>
                  <?= e($r['personnes'] ?? '–') ?> pers.
                  <?php foreach (($r['equipements'] ?? []) as $eq => $etat): ?>
                    · <?= e($eq) ?> : <?= e($etat) ?>
                  <?php endforeach; ?>
                </span>
              </a>
            </li>
          <?php endforeach; ?>
        </ul>
      <?php endif; ?>
    <?php endif; ?>
  </section>

  <?php if ($last): ?>

    <!-- ===== Une section par grandeur : valeur, min/moyenne/max, courbe ===== -->
    <?php foreach ($MESURES as $cle => $m):
      $valeurs = array_map('floatval', array_filter(array_column($serie, $cle), fn($x) => $x !== null));
      $actuelle = $last[$cle] ?? null;
      $alerte = ($cle === 'co2' && $actuelle !== null && $actuelle > 1000);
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

    <!-- ===== Contexte de la mesure ===== -->
    <section id="contexte">
      <h2>Contexte de la mesure</h2>
      <p class="info">Saisi sur l'écran tactile du BlueConnect.</p>
      <ul class="contexte">
        <li><span>Personnes présentes</span><b><?= e($ctx['personnes'] ?? '–') ?></b></li>
        <?php foreach (($ctx['equipements'] ?? []) as $equipement => $etat): ?>
          <li><span><?= e($equipement) ?></span><b><?= e($etat) ?></b></li>
        <?php endforeach; ?>
      </ul>
    </section>

  <?php endif; ?>
</main>

<footer>BlueConnect · projet Polytech Annecy-Chambéry . GUyot Leny, Valenti Remi, Klemm Thomas, Kizil Taylan</footer>
</body>
</html>
