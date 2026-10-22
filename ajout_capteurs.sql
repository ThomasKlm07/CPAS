-- =====================================================================
--  ajout_capteurs.sql : À EXÉCUTER UNE SEULE FOIS (phpMyAdmin > onglet SQL)
--
--  Pourquoi ? Le boîtier BlueConnect mesure le CO2 et la qualité de l'air (AQI),
--  mais ces deux capteurs n'existent pas encore dans votre table eco3_capteur.
--  Sans eux, ces deux mesures ne pourraient pas être enregistrées.
--  Le script ne crée rien si le capteur existe déjà (pas de doublon).
-- =====================================================================

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax)
SELECT 'ENS160 CO2', 'CO2', 'CO2 équivalent (eCO2) mesuré par le capteur ENS160 du boîtier BlueConnect',
       'ppm', 1.0, 0.0, 400.0, 65000.0
WHERE NOT EXISTS (SELECT 1 FROM eco3_capteur WHERE type = 'CO2');

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax)
SELECT 'ENS160 AQI', 'AQI', 'Indice de qualité de l air (1 = excellent, 5 = mauvais) mesuré par le capteur ENS160',
       'indice 1 à 5', 1.0, 0.0, 1.0, 5.0
WHERE NOT EXISTS (SELECT 1 FROM eco3_capteur WHERE type = 'AQI');
