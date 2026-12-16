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

## Commandes tables

- Table playlists  
CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    createur VARCHAR(100) NOT NULL,
    mood ENUM("study","gym","chill","road_trip","party"),
    vision ENUM("publique","privée") DEFAULT "publique",
    date_creation DATE DEFAULT (CURRENT_DATE)
);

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