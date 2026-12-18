-- Afficher tout le catalogue.
SELECT*FROM courses;

-- Afficher le titre, le formateur et le prix.
SELECT title, instructor, price FROM courses;

-- Afficher les cours publiés.
SELECT*FROM courses
WHERE status = 'publie';

-- Lister les cours gratuits.
SELECT*FROM courses
WHERE price = 0;

-- Trouver les cours débutants en français.
SELECT*FROM courses
WHERE level = 'debutant'
AND language = 'fr';

-- Filtrer les prix de 100 à 300 DH inclus.
 SELECT* FROM courses WHERE price BETWEEN 100 AND 300;

-- Rechercher JavaScript dans le titre.
 SELECT* FROM courses WHERE title LIKE '%JavaScript%';

-- Afficher les cours en arabe ou en anglais.
 SELECT* FROM courses WHERE language IN ('ar','en');

-- Trier les cours du plus récent au plus ancien.
SELECT*FROM courses 
ORDER BY publication_date DESC;

-- Afficher les cinq cours les mieux notés.
SELECT*FROM courses
ORDER BY note DESC
LIMIT 5;  

-- Lister les formateurs sans doublon.
SELECT DISTINCT instructor FROM courses;
-- Trouver les cours sans note.
SELECT* FROM courses 
WHERE note IS NULL;
