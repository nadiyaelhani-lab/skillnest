-- Compter les cours publiés.
SELECT COUNT(*) FROM courses WHERE status = 'publie';

-- Calculer le prix moyen de tous les cours.
SELECT AVG(price) FROM courses;

-- Calculer le prix moyen des cours payants à deux décimales.
SELECT ROUND (AVG(price), 2) FROM courses  WHERE price > 0;
-- Trouver les prix minimum et maximum.
SELECT MIN(price), MAX(price) FROM courses;

-- Compter les inscriptions.
SELECT SUM(enrolled) FROM courses;

-- Calculer le chiffre d’affaires théorique.
SELECT SUM(enrolled*price) FROM courses;

-- Compter les cours par niveau.
SELECT level, COUNT(*) 
FROM courses 
GROUP BY level;

-- Classer les formateurs par nombre d’inscriptions.
SELECT instructor, SUM(enrolled)
FROM courses
GROUP BY instructor
ORDER BY SUM(enrolled) DESC;

-- Lister les formateurs ayant publié au moins trois cours.
SELECT instructor, COUNT(*)
FROM courses
WHERE status="publie"
GROUP BY instructor
HAVING COUNT(*) >= 3;
