-- Select the database that we want to actively use
USE moodtape;

-- En tant qu'utilisateur·rice, je veux voir les morceaux avec le nom et le mood de leur playlist.
SELECT morceaux.titre, morceaux.artiste, playlists.id, playlists.nom, playlists.createur, playlists.mood FROM morceaux INNER JOIN playlists ON playlists.id = morceaux.playlist_id

-- En tant qu'utilisateur·rice, je veux connaître la durée totale de chaque playlist, avec son nom.
SELECT playlists.nom AS nom_playlist, SUM(morceaux.duree) AS duree_totale FROM morceaux INNER JOIN playlists ON playlists.id = morceaux.playlist_id GROUP BY playlists.nom;

-- En tant que membre de l'équipe, je veux voir les playlists vides.
SELECT playlists.nom AS nom_playlist, COUNT(morceaux.playlist_id) AS nombre_morceaux FROM playlists LEFT JOIN morceaux ON playlists.id = morceaux.playlist_id GROUP BY playlists.nom HAVING COUNT(morceaux.playlist_id) = 0;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par mood.
SELECT playlists.mood, COUNT(morceaux.playlist_id) AS nombre_morceaux FROM morceaux INNER JOIN playlists ON playlists.id = morceaux.playlist_id GROUP BY playlists.mood;