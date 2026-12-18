-- Use the "moodtape" database
-- USE moodtape;

-- **Niveau 1 — Lire**

-- En tant qu'utilisateur·rice, je veux voir tout le catalogue.
SELECT * FROM morceaux;

-- En tant qu'utilisateur·rice, je veux voir le titre et l'artiste de chaque morceau.
SELECT titre, artiste FROM morceaux;

-- En tant qu'utilisateur·rice, je veux voir les playlists avec leur mood.
SELECT nom, createur, mood FROM playlists;

-- En tant qu'utilisateur·rice, je veux voir les genres, sans doublon.
SELECT DISTINCT genre FROM morceaux;

-- ----------------------------------------------------------------------------------------

-- **Niveau 2 — Filtrer**

-- En tant qu'utilisateur·rice, je veux voir les morceaux de Rap.
SELECT * FROM morceaux WHERE genre = "Rap";

-- En tant qu'utilisateur·rice, je veux voir les morceaux d'un artiste précis.
SELECT * FROM morceaux WHERE artiste = "The Weeknd";

-- En tant qu'utilisateur·rice, je veux voir les morceaux de plus de 4 minutes.
SELECT * FROM morceaux WHERE duree >= 240;

-- En tant qu'utilisateur·rice, je veux voir les morceaux sortis entre 2020 et 2024.
SELECT * FROM morceaux WHERE annee_sortie >= 2020 AND annee_sortie <= 2024;

-- En tant qu'utilisateur·rice, je cherche les titres qui contiennent « nuit ».
SELECT * FROM morceaux WHERE titre LIKE "%nuit%";

-- En tant qu'utilisateur·rice, je veux voir le Raï, le Gnaoua et le Chaâbi en une seule requête.
SELECT * FROM morceaux WHERE genre = "Raï" OR genre = "Gnaoua" OR genre = "Chaâbi";

-- En tant que créateur·rice, je veux voir les playlists privées au mood study.
SELECT * FROM playlists WHERE vision = "privée" AND mood = "study";

