# moodtape-database

Moodtape est une jeune start-up où l'on ne cherche pas un morceau : on choisit un mood (Study, Gym, Chill, Road trip, Party).

## Commandes docker

- docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -d mysql:8.4
- docker ps

- cd documents/github/moodtape...
- docker exec -i moodtape-db mysql -u root -proot < schema.sql
- docker exec -it moodtape-db mysql -u root -proot

## Commandes database

- CREATE DATABASE moodtape;
- SHOW DATABASES;

## Commandes tables (schema.sql)

- Table playlists  
CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    createur VARCHAR(100) NOT NULL,
    mood ENUM("study","gym","chill","road_trip","party"),
    vision ENUM("publique","privée") DEFAULT "publique",
    date_creation DATE DEFAULT (CURRENT_DATE)
);

- Affichage du table playlists
DESCRIBE playlists;

- Table morceaux  
CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    artiste VARCHAR(100) NOT NULL,
    genre ENUM("Rap","Pop","Raï","Gnaoua","Chaâbi","Électro","Lo-fi","R&B") NOT NULL,
    duree INT NOT NULL CHECK (duree > 0),
    annee_sortie YEAR,
    nombre_ecoutes INT DEFAULT 0 CHECK (nombre_ecoutes >= 0),
    date_ajout DATE DEFAULT (CURRENT_DATE),
    playlist_id INT NOT NULL,
    CONSTRAINT fk_morceaux_playlist FOREIGN KEY (playlist_id)
    REFERENCES playlists(id) ON DELETE CASCADE
);

- Affichage du table morceaux
DESCRIBE morceaux;

![App screenshot](captures/DESCRIBE terminal.png)

## Commandes insértion (seed.sql)

- Insértion dans la table "playlists"
INSERT INTO playlists (nom, createur, mood, vision, date_creation) VALUES
("Chillax","Tony","chill","publique","2025-06-24"),
("BEAST","Sam","gym","privée",DEFAULT),
("Fun :D","Hamza","party","privée","2026-01-07"),
("Adventure","Sami","road_trip","publique","2024-11-09")
-- ("","","","privée","2023-08-21");

- Affichage des playlists
select * from playlists;

- Insértion dans la table "morceaux"
INSERT INTO morceaux (titre,artiste,genre,duree,annee_sortie,nombre_ecoutes,date_ajout,playlist_id) VALUES
("See you again","CARTOONZ","Électro",230,2023,1340303,"2026-11-23",25),
("Levitating","Dua Lipa","Pop",360,2024,235340303,"2026-10-21",24),
("Blinding Lights","The Weeknd","Pop",250,2025,54340303,"2026-08-14",26),
("Uptown Funk","Bruno Mars","Pop",380,2016,1984753892,"2026-05-27",26),
("Rap god","Eminem","Rap",420,2014,239429785,"2026-07-17",25),
("One More Time","Daft Punk","Électro",320,2000,382473842,"2026-09-16",26),
("Redbone","Childish Gambino","R&B",210,2016,21345216,"2026-02-22",24),
("HUMBLE.","Kendrick Lamar","Rap",177,2017,1349340303,"2026-01-14",25),
("Till I Collapse","Eminem","Rap",297,2002,4520100,"2026-01-12",25),
("Get You","Daniel Caesar","R&B",278,2017,980120,DEFAULT,24),
("Midnight City","M83","Électro",243,2011,892410,"2025-06-24",24),
("Sunset Lover","Petit Biscuit","R&B",237,2015,1540200,"2025-07-02",24),
("C'est la vie","Cheb Khaled","Raï",231,2012,5890000,"2026-01-14",26),
("Titanium","David Guetta","Électro",245,2011,4100900,DEFAULT,25),
("Snowman","WYS","Lo-fi",195,2018,1420500,"2025-06-24",24),
("Bania","Hamid El Kasri","Gnaoua",390,2010,1120400,"2024-11-09",27),
("Lala Fatima","Mehdi Nassouli","Gnaoua",310,2018,760800,"2025-02-18",27),
("Starboy","The Weeknd","Pop",264,2016,4950100,DEFAULT,27),
("Sidi Mansour","Maâlem Mahmoud Guinia","Gnaoua",415,1994,890200,"2024-11-12",27),
("Affection","Jinsang","Lo-fi",142,2016,980300,"2025-06-25",24);

- Affichage des morceaux
select * from morceaux;

## Commandes CRUD (crud.sql)

### Select

SELECT * FROM morceaux;

### Insert

INSERT INTO morceaux (titre,artiste,genre,duree,annee_sortie,nombre_ecoutes,date_ajout,playlist_id) VALUES
("lofi rain","eevee","Lo-fi",134,2017,640100,DEFAULT,24);

- Select des données ajoutées
SELECT id,titre,nombre_ecoutes FROM morceaux WHERE artiste = "eevee";

### Update

UPDATE morceaux SET nombre_ecoutes = nombre_ecoutes + 1 WHERE artiste = "eevee";

- Select des données modifiées
SELECT id, titre, artiste, playlist_id, nombre_ecoutes FROM morceaux WHERE artiste = "eevee";

### Delete

DELETE FROM morceaux WHERE titre = "lofi rain";

- Select de l'élément modifiée
SELECT id, titre, artiste, genre, playlist_id FROM morceaux WHERE artiste = "eevee";

## Commandes requête (queries.sql)

### Niveau 1 - Lire

- En tant qu'utilisateur·rice, je veux voir tout le catalogue.
SELECT * FROM morceaux;

- En tant qu'utilisateur·rice, je veux voir le titre et l'artiste de chaque morceau.
SELECT titre, artiste FROM morceaux;

- En tant qu'utilisateur·rice, je veux voir les playlists avec leur mood.
SELECT nom, createur, mood FROM playlists;

- En tant qu'utilisateur·rice, je veux voir les genres, sans doublon.
SELECT DISTINCT genre FROM morceaux;

### Niveau 2 - Filtrer

- En tant qu'utilisateur·rice, je veux voir les morceaux de Rap.
SELECT * FROM morceaux WHERE genre = "Rap";

- En tant qu'utilisateur·rice, je veux voir les morceaux d'un artiste précis.
SELECT * FROM morceaux WHERE artiste = "The Weeknd";

- En tant qu'utilisateur·rice, je veux voir les morceaux de plus de 4 minutes.
SELECT * FROM morceaux WHERE duree >= 240;

- En tant qu'utilisateur·rice, je veux voir les morceaux sortis entre 2020 et 2024.
SELECT * FROM morceaux WHERE annee_sortie >= 2020 AND annee_sortie <= 2024;

- En tant qu'utilisateur·rice, je cherche les titres qui contiennent « nuit ».
SELECT * FROM morceaux WHERE titre LIKE "%nuit%";

- En tant qu'utilisateur·rice, je veux voir le Raï, le Gnaoua et le Chaâbi en une seule requête.
SELECT * FROM morceaux WHERE genre = "Raï" OR genre = "Gnaoua" OR genre = "Chaâbi";

- En tant que créateur·rice, je veux voir les playlists privées au mood study.
SELECT * FROM playlists WHERE vision = "privée" AND mood = "study";

### Niveau 3 - Trier et limiter

- En tant qu'utilisateur·rice, je veux voir les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux ORDER BY annee_sortie DESC;

- En tant qu'utilisateur·rice, je veux voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nombre_ecoutes DESC LIMIT 5;

- En tant qu'utilisateur·rice, je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree ASC LIMIT 3;

- En tant qu'utilisateur·rice, je veux voir les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux ORDER BY genre, titre;

- En tant que membre de l'équipe, je veux voir les 10 derniers morceaux ajoutés.
SELECT * FROM morceaux ORDER BY date_ajout DESC;

### Niveau 4 - Calculer

- En tant que membre de l'équipe, je veux connaître le nombre total de morceaux.
SELECT COUNT(*) FROM morceaux;

- En tant que membre de l'équipe, je veux connaître la durée moyenne, en secondes puis en minutes arrondies.
SELECT AVG(duree) AS duree_secondes, ROUND(AVG(duree / 60), 1) AS duree_minutes FROM morceaux;

- En tant que membre de l'équipe, je veux connaître la durée du morceau le plus long et du plus court.
SELECT MAX(duree) AS morceau_plus_long, MIN(duree) AS morceau_plus_court FROM morceaux;

- En tant que membre de l'équipe, je veux connaître le total des écoutes de la plateforme.
SELECT SUM(nombre_ecoutes) FROM morceaux;

- En tant que membre de l'équipe, je veux connaître la durée totale du catalogue en minutes.
SELECT SUM(duree / 60) AS duree_totale_minutes FROM morceaux;

- En tant que créateur·rice, je veux savoir combien de morceaux contient la playlist n°1.
SELECT COUNT(*) FROM morceaux WHERE playlist_id = 24; -- La première playlist a l'id = 24

### Niveau 5 - Regrouper

- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par genre.
SELECT genre, COUNT(*) AS nombre_morceaux FROM morceaux GROUP BY genre;

- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste,nombre_ecoutes FROM morceaux GROUP BY artiste,nombre_ecoutes ORDER BY nombre_ecoutes DESC;

- En tant que membre de l'équipe, je veux voir les genres qui ont au moins 3 morceaux.
SELECT genre, COUNT(genre) FROM morceaux GROUP BY genre HAVING COUNT(genre) >= 3;

- En tant que membre de l'équipe, je veux connaître le nombre de morceaux de chaque playlist.
SELECT playlist_id FROM morceaux GROUP BY playlist_id;

- En tant que membre de l'équipe, je veux voir les playlists d'au moins 5 morceaux.
SELECT playlist_id, COUNT(playlist_id) AS nombre_morceaux FROM morceaux GROUP BY playlist_id HAVING COUNT(playlist_id) >= 5;
