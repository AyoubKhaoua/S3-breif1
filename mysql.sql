use ayoub04;
--create tables
CREATE Table if NOT exists members (
    id int NOT NULL PRIMARY KEY AUTO_INCREMENT,
    date_rejoint DATE,
    coordonnees VARCHAR(50)
);

CREATE TABLE if not exists Tournois (
    id_tounois int NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name_club VARCHAR(50),
    date DATE,
    récompenses VARCHAR(70)
);

CREATE TABLE if not exists jeux (
    id_jeux int NOT null PRIMARY key AUTO_INCREMENT,
    titre_jeux VARCHAR(50),
    studio_dev VARCHAR(50),
    date_sortie DATE,
    genre_jeux ENUM(
        'aventure',
        'action',
        'Survival '
    ),
    type_jeux BOOLEAN
);

CREATE Table if not exists abonnement (
    id_abonnement int not null PRIMARY KEY AUTO_INCREMENT,
    prix_abonnement FLOAT
);

--Tables pivount
CREATE Table info (
    id int not NULL PRIMARY KEY AUTO_INCREMENT,
    idTournois int,
    idMembers int,
    Foreign Key (idTournois) REFERENCES Tournois (id_tounois),
    Foreign Key (idMembers) REFERENCES members (id)
)

create Table emprunts (
    id int not NULL PRIMARY key AUTO_INCREMENT,
    idMember int,
    idJeux int,
    Foreign Key (idMember) REFERENCES members (id),
    Foreign Key (idJeux) REFERENCES jeux (id_jeux)
);
--add column to table emprunts
alter table emprunts
add column date_prévue DATE,
add column date_retour DATE;

--insertion in the tables
--Table member
INSERT INTO
    members (date_rejoint, coordonnees)
VALUES ('2023-01-12', '0661-548732'),
    ('2023-03-08', '0612-789543'),
    ('2023-05-21', '0670-334221'),
    ('2023-07-19', '0698-224510'),
    ('2023-09-02', '0654-778392'),
    ('2024-01-05', '0621-448903'),
    ('2024-02-17', '0677-993210'),
    ('2024-04-29', '0634-128765'),
    ('2024-06-11', '0689-442019'),
    ('2024-09-23', '0658-778201');
--Table Tournois
INSERT INTO
    Tournois (name_club, date, récompenses)
VALUES (
        'Club Atlas',
        '2023-02-10',
        'Trophée + 5,000 MAD'
    ),
    (
        'Club Casablanca',
        '2023-04-22',
        'Médaille d’or + 3,000 MAD'
    ),
    (
        'Club Fennecs',
        '2023-06-15',
        'Trophée + équipements sportifs'
    ),
    (
        'Club Tigers',
        '2023-09-03',
        '2,000 MAD'
    ),
    (
        'Club Dragons',
        '2023-11-19',
        'Voyage + certificat'
    ),
    (
        'Club Phoenix',
        '2024-01-14',
        'Trophée d’or'
    ),
    (
        'Club Rif Warriors',
        '2024-03-28',
        '5,500 MAD'
    ),
    (
        'Club Red Lions',
        '2024-05-09',
        'Médaille + 1,500 MAD'
    ),
    (
        'Club Amazigh',
        '2024-08-17',
        'Trophée + 10,000 MAD'
    ),
    (
        'Club Spartans',
        '2024-10-01',
        'Équipements + certificat'
    );
--Table jeux
INSERT INTO
    jeux (
        titre_jeux,
        studio_dev,
        date_sortie,
        genre_jeux,
        type_jeux
    )
VALUES (
        'Shadow Quest',
        'Nova Studios',
        '2020-03-15',
        'aventure',
        0
    ),
    (
        'Iron Strike',
        'BlueForge',
        '2019-11-02',
        'action',
        1
    ),
    (
        'Lost Survivors',
        'WildCore',
        '2021-07-28',
        'Survival ',
        1
    ),
    (
        'Eternal Blade',
        'DragonWorks',
        '2022-01-10',
        'aventure',
        0
    ),
    (
        'Combat Horizon',
        'ThunderDev',
        '2018-09-05',
        'action',
        1
    ),
    (
        'Forest Escape',
        'GreenPixel',
        '2023-04-22',
        'Survival ',
        0
    ),
    (
        'Nightfall Legends',
        'DarkMoon',
        '2020-10-13',
        'aventure',
        1
    ),
    (
        'Rogue Assault',
        'Viper Interactive',
        '2021-12-07',
        'action',
        0
    ),
    (
        'Survive the Deep',
        'OceanByte',
        '2023-02-19',
        'Survival ',
        1
    ),
    (
        'Crystal Path',
        'Skyline Studios',
        '2019-05-30',
        'aventure',
        0
    );
--tabel abonment
INSERT INTO
    abonnement (prix_abonnement)
VALUES (49.99),
    (79.00),
    (99.50),
    (120.00),
    (150.99),
    (199.00),
    (249.99),
    (300.00),
    (399.50),
    (499.00);
--table info
INSERT INTO
    info (idTournois, idMembers)
VALUES (1, 3),
    (2, 1),
    (3, 5),
    (4, 2),
    (5, 7),
    (6, 4),
    (7, 6),
    (8, 9),
    (9, 8),
    (10, 10);

--table emprunts
INSERT INTO
    emprunts (idMember, idJeux)
VALUES (1, 2),
    (2, 5),
    (3, 2),
    (4, 7),
    (5, 3),
    (6, 9),
    (7, 4),
    (8, 6),
    (9, 8),
    (10, 10);

###################################################################################
--1-Lister les informations de tous les membres
select * FROM members;
--2-Afficher la liste des jeux disponibles, avec leur titre, genre, et studio de développement
SELECT *
from jeux
where
    id_jeux NOT IN(
        SELECT idJeux
        from emprunts
    );
--3-Afficher les détails d'un tournoi spécifique à partir de son nom
select * from tournois where name_club = 'club tigers';
--4-

alter Table members add COLUMN name VARCHAR(50);

SELECT (
        SELECT name
        FROM members
        WHERE
            members.id = emprunts.idMember
    ) AS pseudo_membre, (
        SELECT titre_jeux
        FROM jeux
        WHERE
            jeux.id_jeux = emprunts.idJeux
    ) AS titre_jeu
FROM emprunts;