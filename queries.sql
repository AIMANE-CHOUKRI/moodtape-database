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

-- ----------------------------------------------------------------------------------------

-- **Niveau 3 — Trier et limiter**

-- En tant qu'utilisateur·rice, je veux voir les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux ORDER BY annee_sortie DESC;

-- En tant qu'utilisateur·rice, je veux voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nombre_ecoutes DESC LIMIT 5;

-- En tant qu'utilisateur·rice, je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree ASC LIMIT 3;

-- En tant qu'utilisateur·rice, je veux voir les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux ORDER BY genre, titre;

-- En tant que membre de l'équipe, je veux voir les 10 derniers morceaux ajoutés.
SELECT * FROM morceaux ORDER BY date_ajout DESC;

-- ----------------------------------------------------------------------------------------

-- **Niveau 4 — Calculer**

-- En tant que membre de l'équipe, je veux connaître le nombre total de morceaux.
SELECT COUNT(*) FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée moyenne, en secondes puis en minutes arrondies.
SELECT AVG(duree) AS duree_secondes, ROUND(AVG(duree / 60), 1) AS duree_minutes FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée du morceau le plus long et du plus court.
SELECT MAX(duree) AS morceau_plus_long, MIN(duree) AS morceau_plus_court FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître le total des écoutes de la plateforme.
SELECT SUM(nombre_ecoutes) FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée totale du catalogue en minutes.
SELECT SUM(duree / 60) AS duree_totale_minutes FROM morceaux; 

-- En tant que créateur·rice, je veux savoir combien de morceaux contient la playlist n°1.
SELECT COUNT(*) FROM morceaux WHERE playlist_id = 24; -- La première playlist a l'id = 24

-- ----------------------------------------------------------------------------------------

-- **Niveau 5 — Regrouper :**

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par genre.
SELECT genre, COUNT(*) AS nombre_morceaux FROM morceaux GROUP BY genre;

-- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste,nombre_ecoutes FROM morceaux GROUP BY artiste,nombre_ecoutes ORDER BY nombre_ecoutes DESC;

-- En tant que membre de l'équipe, je veux voir les genres qui ont au moins 3 morceaux.
SELECT genre, COUNT(genre) FROM morceaux GROUP BY genre HAVING COUNT(genre) >= 3;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux de chaque playlist.
SELECT playlist_id, COUNT(*) AS nb_morceaux FROM morceaux GROUP BY playlist_id;

-- En tant que membre de l'équipe, je veux voir les playlists d'au moins 5 morceaux.
SELECT playlist_id, COUNT(playlist_id) AS nombre_morceaux FROM morceaux GROUP BY playlist_id HAVING COUNT(playlist_id) >= 5;