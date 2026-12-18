-- Ajouter un cours dans une catégorie existante
INSERT INTO courses (
    title,
    description,
    instructor,
    language,
    duration,
    level,
    price,
    status,
    publication_date,
    category_id
)
VALUES
('Soft Skills','verbal and none verbal competences','Hamza Fassi', 'ar',10,'debutant',99,'brouillon', NULL,6);

-- Vérifier le brouillon qui vient d’être ajouté.
SELECT* FROM courses
WHERE id = LAST_INSERT_ID();

-- Publier ce cours à la date du jour.
UPDATE courses
SET status = 'publie',
publication_date = CURRENT_DATE
WHERE id = LAST_INSERT_ID();

-- Vérifier le nombre d’inscrits avant l’inscription.
SELECT* FROM courses
WHERE id = LAST_INSERT_ID();
-- Enregistrer une inscription.
UPDATE courses 
SET enrolled = enrolled + 1
WHERE id = LAST_INSERT_ID();
-- Vérifier les prix avant la remise.
SELECT* FROM courses
WHERE category_id = 1;

-- Réduire les prix de la catégorie de 20 %.
UPDATE courses
SET price = price - price*0.2
WHERE category_id = 1;

-- Vérifier les nouveaux prix.
SELECT*FROM courses
WHERE category_id =1;

-- Identifier le cours HTML avant sa suppression.
SELECT* FROM courses
WHERE category_id =1
AND title = 'HTML';

-- Supprimer le cours HTML de la catégorie Development.
DELETE FROM courses
WHERE category_id =1
AND title = 'HTML';

-- Vérifier que le cours a été supprimé.
SELECT * FROM courses
WHERE category_id = 1
AND title = 'HTML';

-- Vérifier la catégorie avant le test de suppression.
SELECT * FROM categories
WHERE id = 4;

-- Tester le refus de suppression d’une catégorie utilisée.
-- DELETE FROM categories 
-- WHERE id = 4;

-- ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`courses`, CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE)

-- insérer un cours de 0 heure  
-- INSERT INTO courses
-- (title, description, instructor, level, language, duration, price, category_id)
-- VALUES
-- ('Cybersecurity Fundamentals', 'Introduction to cybersecurity', 'Hamza Fassi', 'debutant', 'fr', 0, 100, 1);
-- ERROR 3819 (HY000): Check constraint 'courses_chk_1' is violated.
-- insérer une catégorie au nom déjà pris
-- INSERT INTO categories (name, description)
-- VALUES ('Development', 'Web development');
-- ERROR 1062 (23000): Duplicate entry 'Development' for key 'categories.name'

/*
Les trois opérations sont refusées grâce aux contraintes d'intégrité :
- FOREIGN KEY : empêche la suppression d'une catégorie contenant des cours.
- CHECK : interdit une durée de cours inférieure ou égale à 0.
- UNIQUE : empêche la duplication des noms de catégories.

Ces contraintes garantissent la cohérence des données.
*/
