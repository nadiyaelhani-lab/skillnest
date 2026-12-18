--  le nombre de cours publiés
select count(*) from courses where status = 'publie';

-- +----------+
-- | count(*) |
-- +----------+
-- |       21 |
-- +----------+
-- le prix moyen des cours payants (arrondi à 2 décimales)
select avg(price) from courses;
-- | avg(price) |
-- +------------+
-- | 312.360000 |

select round (avg(price), 2) from courses  where price > 0;
-- +-----------------------+
-- | round (avg(price), 2) |
-- +-----------------------+
-- |                371.86 |
-- +-----------------------+
--  le prix le plus haut et le plus bas
select min(price), max(price) from courses;
-- +------------+------------+
-- | min(price) | max(price) |
-- +------------+------------+
-- |       0.00 |     800.00 |
-- +------------+------------+


-- le total des inscrits et 
select sum(enrolled) from courses;
-- +---------------+
-- | sum(enrolled) |
-- +---------------+
-- |             2 |
-- +---------------+

-- le chiffre d'affaires théorique 
select sum(enrolled*price) from courses;
-- +---------------------+
-- | sum(enrolled*price) |
-- +---------------------+
-- |              198.00 |
-- +---------------------+

-- le nombre de cours par niveau
select level, count(*) 
from courses 
group by level;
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

