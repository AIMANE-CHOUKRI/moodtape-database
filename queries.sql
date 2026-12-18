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

