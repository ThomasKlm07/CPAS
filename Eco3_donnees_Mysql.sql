-- Commencer par vider les tables:

TRUNCATE `eco3_actionneur`;
TRUNCATE `eco3_etat_actionneur2mesure`;
TRUNCATE `eco3_etat_actionneur`;
TRUNCATE `eco3_capteur`;
TRUNCATE `eco3_mesure`;
TRUNCATE `eco3_zone`;

-- zones (table eco3_zone)
-- NB : utiliser un alias dans le select imbriqué pour éviter l’erreur « référence circulaire »

INSERT INTO eco3_zone (nom) VALUES ('Polytech') ;

INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('A', (select z.id_zone from eco3_zone z where z.nom like 'Polytech')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('B', (select z.id_zone from eco3_zone z where z.nom like 'Polytech')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C', (select z.id_zone from eco3_zone z where z.nom like 'Polytech')) ;

INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('RDC_A', (select z.id_zone from eco3_zone z where z.nom like 'A')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 1 A', (select z.id_zone from eco3_zone z where z.nom like 'A')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 2 A', (select z.id_zone from eco3_zone z where z.nom like 'A')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('RDC_B', (select z.id_zone from eco3_zone z where z.nom like 'B')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 1 B', (select z.id_zone from eco3_zone z where z.nom like 'B')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 2 B', (select z.id_zone from eco3_zone z where z.nom like 'B')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('RDC_C', (select z.id_zone from eco3_zone z where z.nom like 'C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 1 C', (select z.id_zone from eco3_zone z where z.nom like 'C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('Etage 2 C', (select z.id_zone from eco3_zone z where z.nom like 'C')) ;

INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C103', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C107', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C108', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C109', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C114', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C115', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C119', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C121', (select z.id_zone from eco3_zone z where z.nom like 'Etage 1 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C202', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C203', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C205', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C206-C207', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C206', (select z.id_zone from eco3_zone z where z.nom like 'C206-C207')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C207', (select z.id_zone from eco3_zone z where z.nom like 'C206-C207')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C208', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;


INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C213', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C214', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C215', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C216', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C217', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C209', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;
INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('C210', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 C')) ;

INSERT INTO eco3_zone (nom, id_zone_container) VALUES ('A203', (select z.id_zone from eco3_zone z where z.nom like 'Etage 2 A')) ;


-- capteurs
INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-9680 température', 
        'Température',
        "Capteur de température contenu dans le boitier portable RS-9680",
        'degré celsius', 
        0.1,
        2.0, 
        -20.0, 
        70.0
    ) ;

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-9680 humidité', 
        'Humidité',
        "Capteur d'humidité relative RH dans l'air. ce capteur est contenu dans le boitier portable RS-9680. Il mesure la quantité de vapeur d'eau contenu dans l'air en pourcentage",
        '%RH',
        0.1,
        3.5,
        0.0,
        100.0
    ) ;

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-9680 PM2.5', 
        'PM2.5',
        "Capteur de particules fines inférieures à 2.5 micron",
        '%RH',
        1.0,
        0.0,
        0.0,
        2000.0
    ) ;

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-9680 PM10', 
        'PM10',
        "Capteur de particules fines inférieures à 10 micron",
        'micro gramme par mètre cube',
        1.0,
        0.0,
        0.0,
        2000.0
    ) ;

INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-9680 COVT', 
        'COVT',
        "Capteur de Carbon Organic Volatil Total",
        'milligramme par mètre cube mg/m3',
        0.01,
        5.0,
        0.0,
        9.99
    ) ;


INSERT INTO eco3_capteur (nom, type, description, unite, resolution, laprecision, valmin, valmax) 
    VALUES (
        'RS-92 luxmètre', 
        'Luxmètre',
        "Capteur de luminosité",
        'lux',
        0.1, -- résolution
        5.0, -- précision en %
        0.0,
        40000
    ) ;

-- ---------
-- actionneurs et ses états possibles
-- ---------

-- Actionneurs de la salle C203

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Fenêtre A203', 
    'Fenêtre',
    'Fenêtres présentes dans la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Fenêtre A203'),
    'Ouverte'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Fenêtre A203'),
    'Fermée'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Radiateur A203', 
    'Radiateur',
    'Radiateurs présents dans la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Radiateur A203'),
    'Fermé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Radiateur A203'),
    'Ouvert'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Volet A203', 
    'Volet',
    'Les volets de la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Volet A203'),
    'Fermé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Volet A203'),
    'Ouvert'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Eclairage A203', 
    'Eclairage',
    'Les néons de la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage A203'),
    'Allumé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage A203'),
    'Eteint'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Porte A203', 
    'Porte',
    'La porte donnant sur l extérieur de la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Porte A203'),
    'Ouverte'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Porte A203'),
    'Fermée'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'A203'),
    'Vidéoproj A203', 
    'Vidéoprojecteur',
    'Le vidéoprojecteur de la salle A203'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Vidéoproj A203'),
    'Allumé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Vidéoproj A203'),
    'Eteint'
);



-- Actionneurs de la salle C108


INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Fenêtre C108', 
    'Fenêtre',
    'Fenêtres présentes dans la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Fenêtre C108'),
    'Ouverte'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Fenêtre C108'),
    'Fermée'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Radiateur C108', 
    'Radiateur',
    'Radiateurs présents dans la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Radiateur C108'),
    'Fermé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Radiateur C108'),
    'Ouvert'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Volet C108', 
    'Volet',
    'Les volets de la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Volet C108'),
    'Fermé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Volet C108'),
    'Ouvert'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Eclairage principal C108', 
    'Eclairage',
    'Les néons de la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage principal C108'),
    'Allumé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage principal C108'),
    'Eteint'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Eclairage tableau C108', 
    'Eclairage',
    'Les néons de la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage tableau C108'),
    'Allumé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Eclairage tableau C108'),
    'Eteint'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Porte C108', 
    'Porte',
    'La porte donnant sur l extérieur de la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Porte C108'),
    'Ouverte'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Porte C108'),
    'Fermée'
);

INSERT INTO eco3_actionneur (id_zone, nom, type, description) VALUES (
    (SELECT id_zone FROM eco3_zone WHERE nom like 'C108'),
    'Vidéoproj C108',
    'Projecteur',
    'Le vidéoprojecteur de la salle C108'
) ;
INSERT INTO eco3_etat_actionneur(id_actionneur, etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Vidéoproj C108'),
    'Allumé'
);
INSERT INTO eco3_etat_actionneur(id_actionneur,etat) VALUES (
    (select c.id_actionneur from eco3_actionneur c where c.nom like 'Vidéoproj C108'),
    'Eteint'
);


-- mesures et états des actionneurs au moment de la mesure (si connu)


-- SELECT Date(current_timestamp) ; -- renvoie la date du jour sans l'heure
-- SELECT timestampadd(MONTH, -1, current_timestamp()); -- soustrait 1h à current_timestamp


-- Insertion du mesure avec les états des actionneurs correspondants


-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 09h20 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière éteinte, porte fermée, vidéoproj éteint
-- t=19.9 Hum=42.5% Lux=10 pm2.5=2 pm10=NULL
-- ------

SET @date_acquisition = cast('2025-01-08 09:20:00' as datetime);

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température'),
    (select z.id_zone from eco3_zone z where z.nom like 'A203'),
    @date_acquisition,
    25,
    19.9
);
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Fenêtre A203' 
        and e.etat like 'Fermée'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Radiateur A203' 
        and e.etat like 'Ouvert'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Volet A203' 
        and e.etat like 'Ouvert'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Eclairage A203' 
        and e.etat like 'Eteint'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Porte A203' 
        and e.etat like 'Fermée'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);

INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES (
    (select e.id_etat from 
        eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
        where a.nom like 'Vidéoproj A203' 
        and e.etat like 'Eteint'),
    (select m.id_mesure from eco3_mesure m where
        m.id_capteur = (select id_capteur from eco3_capteur where nom like 'RS-9680 température')
        AND
        m.id_zone = (select id_zone from eco3_zone where nom like 'A203')
        AND
        m.instant = @date_acquisition
    )
);





-- Mesure suivante à la même date
SET @date_acquisition = cast('2025-01-08 09:20:00' as datetime);
SET @valeur = 42.5;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 09:20:00' as datetime);
SET @valeur = 2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 09:20:00' as datetime);
SET @valeur = 10;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 10h03 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=24.6 Hum=35.2% Lux=150 pm2.5=4 pm10=12
-- ------


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:03:00' as datetime);
SET @valeur = 24.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:03:00' as datetime);
SET @valeur = 35.2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:03:00' as datetime);
SET @valeur = 150;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:03:00' as datetime);
SET @valeur = 4;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:03:00' as datetime);
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 10h14 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=23.6 Hum=40.6% Lux=NULL pm2.5=8 pm10=16
-- ------

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:14:00' as datetime);
SET @valeur = 23.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:14:00' as datetime);
SET @valeur = 40.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:14:00' as datetime);
SET @valeur = 8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:14:00' as datetime);
SET @valeur = 16;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);





-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 10h26 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=24,6 Hum=42,9% Lux=160 pm2.5=8 pm10=14
-- ------

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:26:00' as datetime);
SET @valeur = 24.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:26:00' as datetime);
SET @valeur = 42.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:26:00' as datetime);
SET @valeur = 160;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:26:00' as datetime);
SET @valeur = 8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:26:00' as datetime);
SET @valeur = 14;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);





-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 10h41 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=24.5 Hum=44.9% Lux=242 pm2.5=6 pm10=11
-- ------

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:41:00' as datetime);
SET @valeur = 24.5;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:41:00' as datetime);
SET @valeur = 44.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:41:00' as datetime);
SET @valeur = 242;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:41:00' as datetime);
SET @valeur = 6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 10:41:00' as datetime);
SET @valeur = 11;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 11h14 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=25.9 Hum=47,1% Lux=231 pm2.5=13 pm10=24
-- ------

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:14:00' as datetime);
SET @valeur = 25.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = NULL;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:14:00' as datetime);
SET @valeur = 47.1;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = NULL;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:14:00' as datetime);
SET @valeur = 231;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = NULL;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:14:00' as datetime);
SET @valeur = 13;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = NULL;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:14:00' as datetime);
SET @valeur = 24;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = NULL;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 08/01/2025 à 11h30 en C203 avec 25 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé
-- t=25.8 Hum=48.2% Lux=240 pm2.5=12 pm10=20
-- ------

-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:30:00' as datetime);
SET @valeur = 25.8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:30:00' as datetime);
SET @valeur = 48.2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:30:00' as datetime);
SET @valeur = 240;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:30:00' as datetime);
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @date_acquisition = cast('2025-01-08 11:30:00' as datetime);
SET @valeur = 20;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');
SET @nb_personne = 25;

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);





-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 08h00 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal et tableau allumée, porte ouverte, vidéoproj allumé, radiateur ouvert
-- t=22.7 Hum=39.4% Lux=506 pm2.5=17 pm10=46
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 08:00:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 22.7;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 39.4;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 506;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 17;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 46;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 08h09 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal et tableau allumée, porte fermée, vidéoproj allumé, radiateur fermé
-- t=22.9 Hum=46.7% Lux=501 pm2.5=16 pm10=48
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 08:09:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 22.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 46.7;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 501;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 16;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 48;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 08h25 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal et tableau allumée, porte fermée, vidéoproj allumé, radiateur fermé
-- t=24.5 Hum=48.8% Lux=491 pm2.5=14 pm10=37
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 08:25:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 24.5;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 48.8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 491;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 14;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 37;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 08h36 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal et tableau allumée, porte fermée, vidéoproj allumé, radiateur fermé
-- t=24.1 Hum=50.3% Lux=498 pm2.5=12 pm10=24
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 08:36:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 24.1;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 50.3;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 498;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 24;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 08h49 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal et tableau allumée, porte fermée, vidéoproj allumé, radiateur fermé
-- t=24.8 Hum=51.2% Lux=485 pm2.5=12 pm10=33
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 08:49:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 24.8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 51.2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 485;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 33;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 09h07 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal allumée et tableau éteint, porte fermée, vidéoproj allumé, radiateur fermé
-- t=24.9 Hum=42.4% Lux=528 pm2.5=12 pm10=24
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 09:07:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 24.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 52.4;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 528;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 24;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 09h26 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal allumée et tableau éteint, porte fermée, vidéoproj allumé, radiateur fermé
-- t=26.1 Hum=52.5% Lux=534 pm2.5=14 pm10=25
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 09:26:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 26.1;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 52.5;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 534;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 14;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 25;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 09h32 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal allumée et tableau éteint, porte fermée, vidéoproj allumé, radiateur fermé
-- t=26 Hum=52.8% Lux=538 pm2.5=13 pm10=29
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 09:32:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 26.0;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 52.8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 538;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 13;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 29;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 09/01/2025 à 09h43 en C108 avec 23 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière principal allumée et tableau éteint, porte fermée, vidéoproj allumé, radiateur fermé
-- t=26.1 Hum=53.2% Lux=532 pm2.5=10 pm10=22
-- ------

-- Données communes à toutes les mesures
SET @date_acquisition = cast('2025-01-09 09:43:00' as datetime);
SET @nb_personne = 23;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'C108');

-- Nouvelle mesure

SET @valeur = 26.1;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 53.2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 532;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 10;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 22;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur C108' and e.etat like 'Fermé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet C108' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage principal C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage tableau C108' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj C108' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte C108' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);





-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 07h49 en C203 avec 1 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte ouverte, vidéoproj éteint, radiateur sur 1
-- t=22.6 Hum=23.2% Lux=603 pm2.5=6 pm10=12
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 07:49:00' as datetime);
SET @nb_personne = 1;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure

SET @valeur = 22.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 23.2;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 603;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure

SET @valeur = 6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 12;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 08h01 en C203 avec 24 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte ouverte, vidéoproj éteint, radiateur sur 1
-- t=22.5 Hum=23.9% Lux=595 pm2.5=6 pm10=10
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 08:01:00' as datetime);
SET @nb_personne = 24;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure

SET @valeur = 22.6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 23.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 595;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure

SET @valeur = 6;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 10;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);




-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 08h07 en C203 avec 24 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte ouverte, vidéoproj éteint, radiateur sur 1
-- t=22.4 Hum=24.3% Lux=596 pm2.5=9 pm10=15
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 08:07:00' as datetime);
SET @nb_personne = 24;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure

SET @valeur = 22.4;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 24.3;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 596;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure

SET @valeur = 9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 15;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Eteint');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Ouverte');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 08h15 en C203 avec 24 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé, radiateur sur 1
-- t=22.4 Hum=26.3% Lux=576 pm2.5=8 pm10=11
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 08:15:00' as datetime);
SET @nb_personne = 24;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure

SET @valeur = 22.4;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 26.3;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 576;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure

SET @valeur = 8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 11;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);





-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 09h09 en C203 avec 24 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé, radiateur sur 1
-- t=23.8 Hum=31.9% Lux=623 pm2.5=9 pm10=17
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 09:09:00' as datetime);
SET @nb_personne = 24;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure

SET @valeur = 23.8;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 température');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- Nouvelle mesure
SET @valeur = 31.9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 humidité');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 623;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure

SET @valeur = 9;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM2.5');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);


-- Nouvelle mesure
SET @valeur = 17;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-9680 PM10');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);



-- ------
-- Nouvelle série de mesures prise à un même instant
-- prise le 14/01/2025 à 09h46 en C203 avec 24 personnes dans la salle
-- Fenêtre fermée, volet ouvert, lumière allumée, porte fermée, vidéoproj allumé, radiateur sur 1
-- t=NULL Hum=NULL% Lux=677 pm2.5=NULL pm10=NULL
-- ------

-- valeur commune
SET @date_acquisition = cast('2025-01-14 09:46:00' as datetime);
SET @nb_personne = 24;
SET @id_zone = (select z.id_zone from eco3_zone z where z.nom like 'A203');

-- Nouvelle mesure
SET @valeur = 677;
SET @id_capteur = (select c.id_capteur from eco3_capteur c where c.nom like 'RS-92 luxmètre');

INSERT INTO eco3_mesure (id_capteur, id_zone, instant, nb_personne, valeur) VALUES (
    @id_capteur,
    @id_zone,
    @date_acquisition,
    @nb_personne,
    @valeur
);

SET @id_mesure =(SELECT @@IDENTITY); -- récupère la valeur du dernier autoincrement réalisé

SELECT @id_mesure;

SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Fenêtre A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Radiateur A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Volet A203' and e.etat like 'Ouvert');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Eclairage A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Vidéoproj A203' and e.etat like 'Allumé');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);
SET @id_etat = (select e.id_etat from eco3_etat_actionneur e join eco3_actionneur a  on e.id_actionneur=a.id_actionneur 
    where a.nom like 'Porte A203' and e.etat like 'Fermée');
INSERT INTO eco3_etat_actionneur2mesure (id_etat, id_mesure) VALUES ( @id_etat, @id_mesure);

