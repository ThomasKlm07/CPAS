<?php
// =====================================================================
//  config.php : les réglages communs à tous les programmes PHP
// =====================================================================

// --- Connexion à la base de données (XAMPP : utilisateur "root" sans mot de passe) ---
// ATTENTION : remplacez "blueconnect" par le NOM EXACT de votre base (celle qui contient les tables eco3_...)
const DB_DSN  = 'mysql:host=localhost;dbname=blueconnect;charset=utf8mb4';
const DB_USER = 'root';
const DB_PASS = '';

// --- Clé secrète : elle doit être IDENTIQUE à API_KEY dans programme_blueconnect.py ---
const API_KEY = 'MaCleSecrete123';

// --- Salle utilisée si le Raspberry n'en précise aucune ---
// Elle doit exister dans la table eco3_zone (colonne "nom").
const SALLE_DEFAUT = 'A203';

// --- Fonction qui ouvre la connexion à la base (une seule fois, puis réutilisée) ---
function db(): PDO {
  static $pdo;
  return $pdo ??= new PDO(DB_DSN, DB_USER, DB_PASS, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
}
