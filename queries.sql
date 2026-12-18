-- Sélectionner la base.
USE skillnest;

-- Catalogue complet.
SELECT * FROM courses;

-- Liste des tarifs.
SELECT title, instructor, price FROM courses;

-- Cours publiés.
SELECT * FROM courses WHERE status = 'publie';

-- Accès gratuit.
SELECT * FROM courses WHERE price = 0;

-- Initiation en français.
SELECT * FROM courses WHERE level = 'debutant' AND language = 'fr';

-- Budget de 100 à 300 DH inclus.
SELECT * FROM courses WHERE price BETWEEN 100 AND 300;

-- Recherche par mot-clé.
SELECT * FROM courses WHERE title LIKE '%JavaScript%';

-- Cours en arabe ou en anglais.
SELECT * FROM courses WHERE language IN ('ar', 'en');

-- Publications les plus récentes.
SELECT title, publication_date FROM courses
WHERE status = 'publie' ORDER BY publication_date DESC, id DESC;

-- Les cinq meilleures notes, avec départage par nombre d’inscrits.
SELECT title, note, enrolled FROM courses WHERE note IS NOT NULL
ORDER BY note DESC, enrolled DESC, id LIMIT 5;

-- Annuaire des formateurs.
SELECT DISTINCT instructor FROM courses ORDER BY instructor;

-- Cours sans évaluation.
SELECT title FROM courses WHERE note IS NULL;

-- Nombre de publications.
SELECT COUNT(*) AS published FROM courses WHERE status = 'publie';

-- Tarif moyen hors gratuité.
SELECT ROUND(AVG(price), 2) AS average_dh FROM courses WHERE price > 0;

-- Tarifs extrêmes, inscriptions et chiffre théorique aux prix actuels.
SELECT MIN(price) AS min_dh, MAX(price) AS max_dh,
       SUM(enrolled) AS registrations, SUM(price * enrolled) AS revenue_dh
FROM courses;

-- Répartition du catalogue par niveau.
SELECT level, COUNT(*) AS total FROM courses GROUP BY level;

-- Classement des formateurs par inscriptions.
SELECT instructor, SUM(enrolled) AS registrations FROM courses
GROUP BY instructor ORDER BY registrations DESC, instructor;

-- Formateurs avec au moins trois publications.
SELECT instructor, COUNT(*) AS published FROM courses
WHERE status = 'publie' GROUP BY instructor
HAVING COUNT(*) >= 3 ORDER BY published DESC, instructor;
