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



-- publier un de mes brouillons avec la date du jour
SELECT* FROM courses
WHERE id = LAST_INSERT_ID();

UPDATE courses
SET status = 'publie',
publication_date = CURRENT_DATE
WHERE id = LAST_INSERT_ID();


/*le nombre d'inscrits d'un cours augmente de 1 quand je m'inscris*/

SELECT* FROM courses
WHERE id = LAST_INSERT_ID();
-- --------------

-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | id | title       | description                        | instructor  | level    | language | duration | price | note | enrolled | status | publication_date | category_id |
-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | 28 | Soft Skills | verbal and none verbal competences | Hamza Fassi | debutant | ar       |    10.00 | 99.00 | NULL |        1 | publie | 2026-12-17       |           6 |
-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- --------------
-- Update courses 
-- set enrolled = enrolled + 1
-- where id = 28
UPDATE courses 
SET enrolled = enrolled + 1
WHERE id = LAST_INSERT_ID();
-- --------------

-- --------------
-- select * from courses
-- where id = 28
-- --------------

-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | id | title       | description                        | instructor  | level    | language | duration | price | note | enrolled | status | publication_date | category_id |
-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | 28 | Soft Skills | verbal and none verbal competences | Hamza Fassi | debutant | ar       |    10.00 | 99.00 | NULL |        2 | publie | 2026-12-17       |           6 |
-- +----+-------------+------------------------------------+-------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+



--  baisser de 20 % le prix des cours d'une catégorie
SELECT* FROM courses
WHERE category_id = 1;

-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title      | description                 | instructor    | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- |  2 | HTML       | Building webpages structure | Meryem Chabbi | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-09-15       |           1 |
-- |  4 | CSS        | Styling web pages           | Meryem Chabbi | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie    | 2026-09-20       |           1 |
-- |  5 | JavaScript | Interactive web pages       | Ahmed Alami   | intermediaire | en       |    25.00 | 300.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- |  6 | PHP        | Backend development         | Ahmed Alami   | intermediaire | fr       |    30.00 | 400.00 | NULL |        0 | publie    | 2026-10-05       |           1 |
-- |  7 | React      | Frontend development        | Meryem Chabbi | avance        | en       |    35.00 | 500.00 | NULL |        0 | brouillon | NULL             |           1 |
-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+

UPDATE courses
SET price = price - price*0.2
WHERE category_id = 1;

SELECT*FROM courses
WHERE category_id =1;
-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title      | description                 | instructor    | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- |  2 | HTML       | Building webpages structure | Meryem Chabbi | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-09-15       |           1 |
-- |  4 | CSS        | Styling web pages           | Meryem Chabbi | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie    | 2026-09-20       |           1 |
-- |  5 | JavaScript | Interactive web pages       | Ahmed Alami   | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- |  6 | PHP        | Backend development         | Ahmed Alami   | intermediaire | fr       |    30.00 | 320.00 | NULL |        0 | publie    | 2026-10-05       |           1 |
-- |  7 | React      | Frontend development        | Meryem Chabbi | avance        | en       |    35.00 | 400.00 | NULL |        0 | brouillon | NULL             |           1 |
-- +----+------------+-----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+

-- supprimer un cours retiré du catalogue
SELECT* FROM courses
WHERE category_id =1
AND title = 'HTML';

DELETE FROM courses
WHERE category_id =1
AND title = 'HTML';

SELECT * FROM courses
WHERE category_id = 1
AND title = 'HTML';

-- mysql> delete from courses
--     -> where category_id = 1
--     -> and title = 'HTML';
-- Query OK, 1 row affected (0.01 sec)

-- mysql> select * from courses
--     -> where category_id = 1
--     -> and title = 'HTML';
-- Empty set (0.00 sec)

-- mysql>

--  supprimer une catégorie qui a des cours

SELECT * FROM categories
WHERE id = 4;

-- delete from categories 
-- where id = 4;

-- /**************************
-- ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`courses`, CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE)
-- mysql> 

-- insérer un cours de 0 heure  
-- insert into courses
-- (title, description, instructor, level, language, duration, price, category_id)
-- values
-- ('Cybersecurity Fundamentals', 'Introduction to cybersecurity', 'Hamza Fassi', 'debutant', 'fr', 0, 100, 1);
-- /**************************
-- ERROR 3819 (HY000): Check constraint 'courses_chk_1' is violated.
-- mysql> 
-- insérer une catégorie au nom déjà pris
-- INSERT INTO categories (name, description)
-- VALUES ('Development', 'Web development');
-- -- /**************************
-- ERROR 1062 (23000): Duplicate entry 'Development' for key 'categories.name'

/*
Les trois opérations sont refusées grâce aux contraintes d'intégrité :
- FOREIGN KEY : empêche la suppression d'une catégorie contenant des cours.
- CHECK : interdit une durée de cours inférieure ou égale à 0.
- UNIQUE : empêche la duplication des noms de catégories.

Ces contraintes garantissent la cohérence des données.
*/