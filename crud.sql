-- Select the database that we want to actively use
USE moodtape;

-- SELECT
SELECT * FROM morceaux;

-- INSERT : En tant que créateur·rice, j'ajoute un morceau dans ma playlist (INSERT).
INSERT INTO morceaux (titre,artiste,genre,duree,annee_sortie,nombre_ecoutes,date_ajout,playlist_id) VALUES
("lofi rain","eevee","Lo-fi",134,2017,640100,DEFAULT,24);
-- Select any morceaux that was made by "eevee"
SELECT id,titre,nombre_ecoutes FROM morceaux WHERE artiste = "eevee";

-- UPDATE : En tant qu'utilisateur·rice, quand j'écoute un morceau, ses écoutes augmentent de 1 (UPDATE).
UPDATE morceaux SET nombre_ecoutes = nombre_ecoutes + 1 WHERE artiste = "eevee";
SELECT id, titre, artiste, playlist_id, nombre_ecoutes FROM morceaux WHERE artiste = "eevee";

-- DELETE : En tant que créateur·rice, je retire un morceau de ma playlist (DELETE).
DELETE FROM morceaux WHERE titre = "lofi rain";
SELECT id, titre, artiste, genre, playlist_id FROM morceaux WHERE genre = "Lo-fi";
SELECT id, titre, artiste, genre, playlist_id FROM morceaux WHERE artiste = "eevee";