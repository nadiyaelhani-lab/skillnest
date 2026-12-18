--  le nombre de cours publiés
SELECT COUNT(*) FROM courses WHERE status = 'publie';

-- +----------+
-- | count(*) |
-- +----------+
-- |       21 |
-- +----------+
-- le prix moyen des cours payants (arrondi à 2 décimales)
SELECT AVG(price) FROM courses;
-- | avg(price) |
-- +------------+
-- | 312.360000 |

SELECT ROUND (AVG(price), 2) FROM courses  WHERE price > 0;
-- +-----------------------+
-- | round (avg(price), 2) |
-- +-----------------------+
-- |                371.86 |
-- +-----------------------+
--  le prix le plus haut et le plus bas
SELECT MIN(price), MAX(price) FROM courses;
-- +------------+------------+
-- | min(price) | max(price) |
-- +------------+------------+
-- |       0.00 |     800.00 |
-- +------------+------------+


-- le total des inscrits et 
SELECT SUM(enrolled) FROM courses;
-- +---------------+
-- | sum(enrolled) |
-- +---------------+
-- |             2 |
-- +---------------+

-- le chiffre d'affaires théorique 
SELECT SUM(enrolled*price) FROM courses;
-- +---------------------+
-- | sum(enrolled*price) |
-- +---------------------+
-- |              198.00 |
-- +---------------------+

-- le nombre de cours par niveau
SELECT level, COUNT(*) 
FROM courses 
GROUP BY level;
-- +---------------+----------+
-- | level         | count(*) |
-- +---------------+----------+
-- | debutant      |        8 |
-- | intermediaire |        8 |
-- | avance        |        9 |
-- +---------------+----------+

--  les inscrits par formateur du plus au moins suivi

SELECT instructor, SUM(enrolled)
FROM courses
GROUP BY instructor
ORDER BY SUM(enrolled) DESC;
-- les formateurs ayant publié au moins 3 cours

SELECT instructor, COUNT(*)
FROM courses
WHERE status="publie"
GROUP BY instructor
HAVING COUNT(*) >= 3;

-- +----------------+----------+
-- | instructor     | COUNT(*) |
-- +----------------+----------+
-- | Omar Bennani   |        3 |
-- | Salma Idrissi  |        3 |
-- | Nadia Mansouri |        3 |
-- | Hamza Fassi    |        5 |
-- +----------------+----------+-

