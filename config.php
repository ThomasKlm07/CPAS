<?php
// =====================================================================
//  config.php : les réglages communs à tous les programmes PHP
//
//  Ce fichier ne fait rien tout seul : il est "recopié" au début des autres programmes
//  (api_insert.php, et indirectement index.php) grâce à la commande "require".
//  Il contient :
//    - le fuseau horaire ;
//    - les informations pour se connecter à la base de données ;
//    - la clé secrète partagée avec le Raspberry ;
//    - la salle utilisée par défaut ;
//    - la fonction db() qui ouvre la connexion à la base.
//  Pour changer un réglage, on le modifie UNIQUEMENT ici : il change partout.
// =====================================================================
 
// Fuseau horaire : les heures envoyées par le Raspberry sont des heures françaises.
// Sans cette ligne, la fonction date() de api_insert.php pourrait donner une heure décalée.
date_default_timezone_set('Europe/Paris');
 
// --- Connexion à la base de données (XAMPP : utilisateur "root" sans mot de passe) ---
// "const" = une valeur fixe, qui ne change jamais pendant l'exécution du programme.
// DSN = l'adresse de la base : le type (mysql), le serveur (localhost = ce PC), le nom de la base,
// et l'encodage des textes (utf8mb4 = les accents s'affichent correctement).
// ATTENTION : remplacez "blueconnect" par le NOM EXACT de votre base (celle qui contient les tables eco3_...)
const DB_DSN  = 'mysql:host=localhost;dbname=blueconnect;charset=utf8mb4';
const DB_USER = 'root';   // utilisateur de la base (celui de XAMPP par défaut)
const DB_PASS = '';       // mot de passe de la base (vide dans XAMPP par défaut)
 
// --- Clé secrète : elle doit être IDENTIQUE à API_KEY dans programme_blueconnect.py ---
// Elle sert à refuser les envois qui ne viennent pas du boîtier BlueConnect.
const API_KEY = 'MaCleSecrete123';
 
// --- Salle utilisée si le Raspberry n'en précise aucune ---
// (si elle n'existe pas dans eco3_zone, elle est créée automatiquement par api_insert.php)
const SALLE_DEFAUT = 'A203';
 
// --- Fonction qui ouvre la connexion à la base (une seule fois, puis réutilisée) ---
// PDO = l'outil de PHP pour parler à une base de données.
function db(): PDO {
  static $pdo;   // "static" = la variable est conservée entre deux appels de la fonction
  // "??=" = si $pdo est encore vide, on crée la connexion ; sinon on réutilise celle qui existe déjà.
  // ERRMODE_EXCEPTION = en cas d'erreur SQL, PHP lève une "exception" (récupérée par le try / catch de api_insert.php)
  return $pdo ??= new PDO(DB_DSN, DB_USER, DB_PASS, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
}
 
