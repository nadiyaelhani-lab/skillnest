-- Sélectionner le catalogue.
USE skillnest;

-- Regrouper les changements.
START TRANSACTION;

-- Ajouter un brouillon en management.
INSERT INTO courses (title, description, instructor, level, duration, price, category_id)
VALUES ('Soft Skills', 'Communication verbale et non verbale', 'Hamza Fassi', 'debutant', 10, 99, 6);

-- Vérifier le brouillon React.
SELECT * FROM courses WHERE id = 5 AND status = 'brouillon';
-- Publier React.
UPDATE courses SET status = 'publie', publication_date = CURRENT_DATE
WHERE id = 5 AND status = 'brouillon';

-- Vérifier les inscriptions à JavaScript.
SELECT * FROM courses WHERE id = 3;
-- Enregistrer une inscription.
UPDATE courses SET enrolled = enrolled + 1 WHERE id = 3;

-- Examiner les tarifs du marketing.
SELECT id, title, price FROM courses WHERE category_id = 4;
-- Appliquer 20 % de remise.
UPDATE courses SET price = ROUND(price * 0.80, 2) WHERE category_id = 4;

-- Vérifier le brouillon retiré.
SELECT * FROM courses WHERE id = 9 AND title = 'Microservices';
-- Retirer le cours.
DELETE FROM courses WHERE id = 9 AND title = 'Microservices';

-- Valider les changements.
COMMIT;

-- Tests négatifs à exécuter séparément sur la base de démonstration.
-- SELECT * FROM categories WHERE id = 1;
-- DELETE FROM categories WHERE id = 1;
-- INSERT INTO courses (title, description, instructor, level, duration, category_id)
-- VALUES ('Test', 'Durée nulle', 'Hamza Fassi', 'debutant', 0, 6);
-- INSERT INTO categories (name) VALUES ('Development');
-- 1451 : des cours dépendent encore de cette catégorie.
-- ERROR 1451 (23000) at line 1: Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`courses`, CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE)
-- 3819 : la durée doit être strictement positive.
-- ERROR 3819 (HY000) at line 1: Check constraint 'chk_duration' is violated.
-- 1062 : chaque nom de catégorie doit être unique.
-- ERROR 1062 (23000) at line 1: Duplicate entry 'Development' for key 'categories.name'
