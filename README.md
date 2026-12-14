# moodtape-database
Moodtape est une jeune start-up où l'on ne cherche pas un morceau : on choisit un mood (Study, Gym, Chill, Road trip, Party).

## Commandes docker
- docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -d mysql:8.4
- docker ps 

- cd documents/github/moodtape...
- docker exec -i moodtape-db mysql -u root -proot < schema.sql
- docker exec -it moodtape-db mysql -u root -proot

## Commandes création
- CREATE DATABASE moodtape;
- SHOW DATABASES;
