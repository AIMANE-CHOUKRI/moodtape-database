-- Create the database "moodtape" if it doesn't exist already
CREATE DATABASE IF NOT EXISTS moodtape;

-- Select the database that we want to actively use
USE moodtape;

-- Create the table "playlists" if it doesn't already exist
CREATE TABLE IF NOT EXISTS playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    createur VARCHAR(100) NOT NULL,
    mood ENUM("study","gym","chill","road_trip","party"),
    vision ENUM("publique","privée") DEFAULT "publique",
    date_creation DATE DEFAULT (CURRENT_DATE)
);

-- Create the table "morceaux" if it doesn't already exist (uses playlist's id as a foreign key)
CREATE TABLE IF NOT EXISTS morceaux (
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

-- Describes the table "playlists" with all of it's columns and rows
DESCRIBE playlists;

-- Describes the table "morceaux" with all of it's columns and rows
DESCRIBE morceaux;