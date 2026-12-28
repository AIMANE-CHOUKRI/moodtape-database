-- Select the database that we want to actively use
USE moodtape;

-- Insert different kinds of playlists into the "playlists" table
INSERT INTO playlists (nom, createur, mood, vision, date_creation) VALUES 
("Chillax","Tony","chill","publique","2025-06-24"),
("BEAST","Sam","gym","privée",DEFAULT),
("Fun :D","Hamza","party","privée","2026-01-07"),
("Adventure","Sami","road_trip","publique","2024-11-09")
-- ("","","","privée","2023-08-21");

-- Display the playlists
select * from playlists;

-- Insert different kinds of songs into the "morceaux" table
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

-- Display the songs
select * from morceaux;