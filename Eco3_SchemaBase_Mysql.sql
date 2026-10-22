

-- Suppression des tables si elles existent
drop table if exists eco3_mesure cascade;
drop table if exists eco3_capteur cascade;
drop table if exists eco3_actionneur cascade;
drop table if exists eco3_etat_actionneur;
drop table if exists eco3_zone cascade;
drop table if exists eco3_etat_actionneur2mesure cascade;

create table eco3_mesure(
	id_mesure integer auto_increment primary key,
	id_capteur integer,
	id_zone integer,
	instant timestamp,
	nb_personne integer default NULL, 
	valeur float
) ;


create table eco3_capteur(
	id_capteur integer auto_increment primary key,
	nom varchar(100),
	type varchar(100),
	description varchar(500),
	unite varchar(50),
	resolution float,
	laprecision float,
	valmin float,
	valmax float
);


create table eco3_actionneur(
	id_actionneur integer auto_increment primary key,
	id_zone integer,
	nom varchar(100),
	type varchar(100),
	description varchar(500)
);

create table eco3_etat_actionneur(
	id_etat integer auto_increment primary key,
	id_actionneur integer,            		  
	etat varchar(200)
);
			 
create table eco3_etat_actionneur2mesure(
	id_eam integer auto_increment primary key,
	id_etat integer, 
	id_mesure integer
);

create table eco3_zone(
	id_zone integer auto_increment primary key,
	nom varchar(100),
	id_zone_container integer,
	longueur float,
	largeur float,
	etage integer,
	orientation varchar(10)
);


		             
-- Ajout d'une contrainte
-- ALTER TABLE eco3_mesure ADD CONSTRAINT fk_ref_capteur FOREIGN KEY (id_capteur) REFERENCES eco3_capteur (id_capteur);
