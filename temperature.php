<?php
// 1. On se connecte à la base de données
// (remplacer "blueconnect" par le nom de votre base)
$connexion = mysqli_connect("localhost", "root", "", "blueconnect");
 
// 2. On écrit la question à poser à la base
$sql = "SELECT valeur FROM eco3_mesure
        JOIN eco3_capteur ON eco3_capteur.id_capteur = eco3_mesure.id_capteur
        WHERE eco3_capteur.type = 'Température'
        ORDER BY instant DESC
        LIMIT 1";
 
// 3. On envoie la question et on récupère la réponse
$resultat = mysqli_query($connexion, $sql);
$ligne = mysqli_fetch_assoc($resultat);
 
// 4. On garde la valeur dans une variable
$temperature = $ligne["valeur"];
?>
 
<h1>Température</h1>
<p><?php echo $temperature; ?> °C</p>