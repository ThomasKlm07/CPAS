drop table if exists eco3_mesure cascade;
drop table if exists eco3_capteur cascade;
drop table if exists eco3_actionneur cascade;
drop table if exists eco3_zone cascade;
drop table if exists eco3_actionneur2zone cascade;

drop procedure if exists capteurs_actionneurs_zone;
drop procedure if exists trouver_zones_sans_confort;
drop function if exists moyenne_capteur;
drop function if exists nbsszones_zone;

drop table if exists compteur_mesures;

DROP TRIGGER if exists after_insert_mesure;
DROP TRIGGER if exists before_update_capteur;
