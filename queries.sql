SELECT*FROM courses;

SELECT title, instructor, price FROM courses;

-- +-----------------------+----------------+--------+
-- | title                 | instructor     | price  |
-- +-----------------------+----------------+--------+
-- | CSS                   | Meryem Chabbi  |   0.00 |
-- | JavaScript            | Ahmed Alami    | 240.00 |
-- | PHP                   | Ahmed Alami    | 320.00 |
-- | React                 | Meryem Chabbi  | 400.00 |
-- | Software Architecture | Sara Amrani    | 600.00 |
-- | UML                   | Sara Amrani    |   0.00 |
-- | Design Patterns       | Youssef Karim  | 350.00 |
-- | Microservices         | Youssef Karim  | 700.00 |
-- | Network Engineering   | Omar Bennani   | 250.00 |
-- | Cloud Engineering     | Omar Bennani   | 600.00 |
-- | DevOps                | Youssef Karim  | 450.00 |
-- | Docker                | Omar Bennani   | 300.00 |
-- | Digital Marketing     | Salma Idrissi  |   0.00 |
-- | SEO                   | Salma Idrissi  | 200.00 |
-- | Social Media          | Salma Idrissi  | 150.00 |
-- | Content Marketing     | Salma Idrissi  | 350.00 |
-- | SQL                   | Nadia Mansouri |   0.00 |
-- | Python                | Nadia Mansouri | 400.00 |
-- | Power BI              | Nadia Mansouri | 300.00 |
-- | Machine Learning      | Nadia Mansouri | 800.00 |
-- | Project Management    | Hamza Fassi    | 200.00 |
-- | Scrum                 | Hamza Fassi    | 300.00 |
-- | Leadership            | Hamza Fassi    | 450.00 |
-- | Risk Management       | Hamza Fassi    | 350.00 |
-- | Soft Skills           | Hamza Fassi    |  99.00 |
-- +-----------------------+----------------+--------+

SELECT*FROM courses
WHERE status = 'publie';
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- | id | title                 | description                        | instructor     | level         | language | duration | price  | note | enrolled | status | publication_date | category_id |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- |  4 | CSS                   | Styling web pages                  | Meryem Chabbi  | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie | 2026-09-20       |           1 |
-- |  5 | JavaScript            | Interactive web pages              | Ahmed Alami    | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie | 2026-10-01       |           1 |
-- |  6 | PHP                   | Backend development                | Ahmed Alami    | intermediaire | fr       |    30.00 | 320.00 | NULL |        0 | publie | 2026-10-05       |           1 |
-- |  8 | Software Architecture | Software design principles         | Sara Amrani    | avance        | en       |    30.00 | 600.00 | NULL |        0 | publie | 2026-09-12       |           2 |
-- |  9 | UML                   | System modeling                    | Sara Amrani    | debutant      | fr       |    10.00 |   0.00 | NULL |        0 | publie | 2026-10-10       |           2 |
-- | 10 | Design Patterns       | Reusable software solutions        | Youssef Karim  | avance        | en       |    20.00 | 350.00 | NULL |        0 | publie | 2026-11-01       |           2 |
-- | 12 | Network Engineering   | Network fundamentals               | Omar Bennani   | debutant      | ar       |    15.00 | 250.00 | NULL |        0 | publie | 2026-09-18       |           3 |
-- | 13 | Cloud Engineering     | Cloud infrastructure               | Omar Bennani   | avance        | en       |    35.00 | 600.00 | NULL |        0 | publie | 2026-10-15       |           3 |
-- | 14 | DevOps                | Automation and deployment          | Youssef Karim  | intermediaire | fr       |    30.00 | 450.00 | NULL |        0 | publie | 2026-11-05       |           3 |
-- | 15 | Docker                | Container management               | Omar Bennani   | intermediaire | en       |    20.00 | 300.00 | NULL |        0 | publie | 2026-12-01       |           3 |
-- | 16 | Digital Marketing     | Marketing fundamentals             | Salma Idrissi  | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie | 2026-09-25       |           4 |
-- | 17 | SEO                   | Search engine optimization         | Salma Idrissi  | intermediaire | fr       |    15.00 | 200.00 | NULL |        0 | publie | 2026-10-20       |           4 |
-- | 18 | Social Media          | Social media strategies            | Salma Idrissi  | debutant      | en       |    12.00 | 150.00 | NULL |        0 | publie | 2026-11-10       |           4 |
-- | 20 | SQL                   | Database manipulation              | Nadia Mansouri | debutant      | fr       |    15.00 |   0.00 | NULL |        0 | publie | 2026-09-10       |           5 |
-- | 21 | Python                | Programming for data analysis      | Nadia Mansouri | intermediaire | en       |    30.00 | 400.00 | NULL |        0 | publie | 2026-10-25       |           5 |
-- | 22 | Power BI              | Data visualization                 | Nadia Mansouri | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie | 2026-11-15       |           5 |
-- | 24 | Project Management    | Project planning                   | Hamza Fassi    | debutant      | ar       |    15.00 | 200.00 | NULL |        0 | publie | 2026-09-30       |           6 |
-- | 25 | Scrum                 | Agile project management           | Hamza Fassi    | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie | 2026-10-30       |           6 |
-- | 26 | Leadership            | Team leadership skills             | Hamza Fassi    | avance        | en       |    25.00 | 450.00 | NULL |        0 | publie | 2026-11-20       |           6 |
-- | 27 | Risk Management       | Managing project risks             | Hamza Fassi    | avance        | ar       |    20.00 | 350.00 | NULL |        0 | publie | 2026-12-05       |           6 |
-- | 28 | Soft Skills           | verbal and none verbal competences | Hamza Fassi    | debutant      | ar       |    10.00 |  99.00 | NULL |        2 | publie | 2026-12-17       |           6 |

SELECT*FROM courses
WHERE price = 0;

-- +----+-------------------+------------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | id | title             | description            | instructor     | level    | language | duration | price | note | enrolled | status | publication_date | category_id |
-- +----+-------------------+------------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- |  4 | CSS               | Styling web pages      | Meryem Chabbi  | debutant | fr       |    12.00 |  0.00 | NULL |        0 | publie | 2026-09-20       |           1 |
-- |  9 | UML               | System modeling        | Sara Amrani    | debutant | fr       |    10.00 |  0.00 | NULL |        0 | publie | 2026-10-10       |           2 |
-- | 16 | Digital Marketing | Marketing fundamentals | Salma Idrissi  | debutant | ar       |    10.00 |  0.00 | NULL |        0 | publie | 2026-09-25       |           4 |
-- | 20 | SQL               | Database manipulation  | Nadia Mansouri | debutant | fr       |    15.00 |  0.00 | NULL |        0 | publie | 2026-09-10       |           5 |
-- +----+-------------------+------------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+

SELECT*FROM courses
WHERE level = 'debutant'
AND language = 'fr';


-- +----+-------+-----------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- | id | title | description           | instructor     | level    | language | duration | price | note | enrolled | status | publication_date | category_id |
-- +----+-------+-----------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+
-- |  4 | CSS   | Styling web pages     | Meryem Chabbi  | debutant | fr       |    12.00 |  0.00 | NULL |        0 | publie | 2026-09-20       |           1 |
-- |  9 | UML   | System modeling       | Sara Amrani    | debutant | fr       |    10.00 |  0.00 | NULL |        0 | publie | 2026-10-10       |           2 |
-- | 20 | SQL   | Database manipulation | Nadia Mansouri | debutant | fr       |    15.00 |  0.00 | NULL |        0 | publie | 2026-09-10       |           5 |
-- +----+-------+-----------------------+----------------+----------+----------+----------+-------+------+----------+--------+------------------+-------------+


 SELECT* FROM courses WHERE price BETWEEN 100 AND 300;
--  +----+---------------------+----------------------------+----------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- | id | title               | description                | instructor     | level         | language | duration | price  | note | enrolled | status | publication_date | category_id |
-- +----+---------------------+----------------------------+----------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- |  5 | JavaScript          | Interactive web pages      | Ahmed Alami    | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie | 2026-10-01       |           1 |
-- | 12 | Network Engineering | Network fundamentals       | Omar Bennani   | debutant      | ar       |    15.00 | 250.00 | NULL |        0 | publie | 2026-09-18       |           3 |
-- | 15 | Docker              | Container management       | Omar Bennani   | intermediaire | en       |    20.00 | 300.00 | NULL |        0 | publie | 2026-12-01       |           3 |
-- | 17 | SEO                 | Search engine optimization | Salma Idrissi  | intermediaire | fr       |    15.00 | 200.00 | NULL |        0 | publie | 2026-10-20       |           4 |
-- | 18 | Social Media        | Social media strategies    | Salma Idrissi  | debutant      | en       |    12.00 | 150.00 | NULL |        0 | publie | 2026-11-10       |           4 |
-- | 22 | Power BI            | Data visualization         | Nadia Mansouri | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie | 2026-11-15       |           5 |
-- | 24 | Project Management  | Project planning           | Hamza Fassi    | debutant      | ar       |    15.00 | 200.00 | NULL |        0 | publie | 2026-09-30       |           6 |
-- | 25 | Scrum               | Agile project management   | Hamza Fassi    | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie | 2026-10-30       |           6 |
-- +----+---------------------+----------------------------+----------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+

 SELECT* FROM courses WHERE title LIKE '%JavaScript%';
--  +----+------------+-----------------------+-------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- | id | title      | description           | instructor  | level         | language | duration | price  | note | enrolled | status | publication_date | category_id |
-- +----+------------+-----------------------+-------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+
-- |  5 | JavaScript | Interactive web pages | Ahmed Alami | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie | 2026-10-01       |           1 |
-- +----+------------+-----------------------+-------------+---------------+----------+----------+--------+------+----------+--------+------------------+-------------+

 SELECT* FROM courses WHERE language IN ('ar','en');
--  +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title                 | description                        | instructor     | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- |  5 | JavaScript            | Interactive web pages              | Ahmed Alami    | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- |  7 | React                 | Frontend development               | Meryem Chabbi  | avance        | en       |    35.00 | 400.00 | NULL |        0 | brouillon | NULL             |           1 |
-- |  8 | Software Architecture | Software design principles         | Sara Amrani    | avance        | en       |    30.00 | 600.00 | NULL |        0 | publie    | 2026-09-12       |           2 |
-- | 10 | Design Patterns       | Reusable software solutions        | Youssef Karim  | avance        | en       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-11-01       |           2 |
-- | 12 | Network Engineering   | Network fundamentals               | Omar Bennani   | debutant      | ar       |    15.00 | 250.00 | NULL |        0 | publie    | 2026-09-18       |           3 |
-- | 13 | Cloud Engineering     | Cloud infrastructure               | Omar Bennani   | avance        | en       |    35.00 | 600.00 | NULL |        0 | publie    | 2026-10-15       |           3 |
-- | 15 | Docker                | Container management               | Omar Bennani   | intermediaire | en       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-12-01       |           3 |
-- | 16 | Digital Marketing     | Marketing fundamentals             | Salma Idrissi  | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-09-25       |           4 |
-- | 18 | Social Media          | Social media strategies            | Salma Idrissi  | debutant      | en       |    12.00 | 150.00 | NULL |        0 | publie    | 2026-11-10       |           4 |
-- | 19 | Content Marketing     | Content creation strategies        | Salma Idrissi  | avance        | ar       |    25.00 | 350.00 | NULL |        0 | brouillon | NULL             |           4 |
-- | 21 | Python                | Programming for data analysis      | Nadia Mansouri | intermediaire | en       |    30.00 | 400.00 | NULL |        0 | publie    | 2026-10-25       |           5 |
-- | 23 | Machine Learning      | Predictive data models             | Nadia Mansouri | avance        | en       |    45.00 | 800.00 | NULL |        0 | brouillon | NULL             |           5 |
-- | 24 | Project Management    | Project planning                   | Hamza Fassi    | debutant      | ar       |    15.00 | 200.00 | NULL |        0 | publie    | 2026-09-30       |           6 |
-- | 26 | Leadership            | Team leadership skills             | Hamza Fassi    | avance        | en       |    25.00 | 450.00 | NULL |        0 | publie    | 2026-11-20       |           6 |
-- | 27 | Risk Management       | Managing project risks             | Hamza Fassi    | avance        | ar       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-12-05       |           6 |
-- | 28 | Soft Skills           | verbal and none verbal competences | Hamza Fassi    | debutant      | ar       |    10.00 |  99.00 | NULL |        2 | publie    | 2026-12-17       |           6 |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+

SELECT*FROM courses 
ORDER BY publication_date DESC;

-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title                 | description                        | instructor     | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | 28 | Soft Skills           | verbal and none verbal competences | Hamza Fassi    | debutant      | ar       |    10.00 |  99.00 | NULL |        2 | publie    | 2026-12-17       |           6 |
-- | 27 | Risk Management       | Managing project risks             | Hamza Fassi    | avance        | ar       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-12-05       |           6 |
-- | 15 | Docker                | Container management               | Omar Bennani   | intermediaire | en       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-12-01       |           3 |
-- | 26 | Leadership            | Team leadership skills             | Hamza Fassi    | avance        | en       |    25.00 | 450.00 | NULL |        0 | publie    | 2026-11-20       |           6 |
-- | 22 | Power BI              | Data visualization                 | Nadia Mansouri | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-11-15       |           5 |
-- | 18 | Social Media          | Social media strategies            | Salma Idrissi  | debutant      | en       |    12.00 | 150.00 | NULL |        0 | publie    | 2026-11-10       |           4 |
-- | 14 | DevOps                | Automation and deployment          | Youssef Karim  | intermediaire | fr       |    30.00 | 450.00 | NULL |        0 | publie    | 2026-11-05       |           3 |
-- | 10 | Design Patterns       | Reusable software solutions        | Youssef Karim  | avance        | en       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-11-01       |           2 |
-- | 25 | Scrum                 | Agile project management           | Hamza Fassi    | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-10-30       |           6 |
-- | 21 | Python                | Programming for data analysis      | Nadia Mansouri | intermediaire | en       |    30.00 | 400.00 | NULL |        0 | publie    | 2026-10-25       |           5 |
-- | 17 | SEO                   | Search engine optimization         | Salma Idrissi  | intermediaire | fr       |    15.00 | 200.00 | NULL |        0 | publie    | 2026-10-20       |           4 |
-- | 13 | Cloud Engineering     | Cloud infrastructure               | Omar Bennani   | avance        | en       |    35.00 | 600.00 | NULL |        0 | publie    | 2026-10-15       |           3 |
-- |  9 | UML                   | System modeling                    | Sara Amrani    | debutant      | fr       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-10-10       |           2 |
-- |  6 | PHP                   | Backend development                | Ahmed Alami    | intermediaire | fr       |    30.00 | 320.00 | NULL |        0 | publie    | 2026-10-05       |           1 |
-- |  5 | JavaScript            | Interactive web pages              | Ahmed Alami    | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- | 24 | Project Management    | Project planning                   | Hamza Fassi    | debutant      | ar       |    15.00 | 200.00 | NULL |        0 | publie    | 2026-09-30       |           6 |
-- | 16 | Digital Marketing     | Marketing fundamentals             | Salma Idrissi  | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-09-25       |           4 |
-- |  4 | CSS                   | Styling web pages                  | Meryem Chabbi  | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie    | 2026-09-20       |           1 |
-- | 12 | Network Engineering   | Network fundamentals               | Omar Bennani   | debutant      | ar       |    15.00 | 250.00 | NULL |        0 | publie    | 2026-09-18       |           3 |
-- |  8 | Software Architecture | Software design principles         | Sara Amrani    | avance        | en       |    30.00 | 600.00 | NULL |        0 | publie    | 2026-09-12       |           2 |
-- | 20 | SQL                   | Database manipulation              | Nadia Mansouri | debutant      | fr       |    15.00 |   0.00 | NULL |        0 | publie    | 2026-09-10       |           5 |
-- | 19 | Content Marketing     | Content creation strategies        | Salma Idrissi  | avance        | ar       |    25.00 | 350.00 | NULL |        0 | brouillon | NULL             |           4 |
-- | 23 | Machine Learning      | Predictive data models             | Nadia Mansouri | avance        | en       |    45.00 | 800.00 | NULL |        0 | brouillon | NULL             |           5 |
-- | 11 | Microservices         | Distributed architecture           | Youssef Karim  | avance        | fr       |    40.00 | 700.00 | NULL |        0 | brouillon | NULL             |           2 |
-- |  7 | React                 | Frontend development               | Meryem Chabbi  | avance        | en       |    35.00 | 400.00 | NULL |        0 | brouillon | NULL             |           1 |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+


SELECT*FROM courses
ORDER BY note DESC
LIMIT 5;  

-- +----+-----------------------+----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title                 | description                | instructor    | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+-----------------------+----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- |  4 | CSS                   | Styling web pages          | Meryem Chabbi | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie    | 2026-09-20       |           1 |
-- |  5 | JavaScript            | Interactive web pages      | Ahmed Alami   | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- |  6 | PHP                   | Backend development        | Ahmed Alami   | intermediaire | fr       |    30.00 | 320.00 | NULL |        0 | publie    | 2026-10-05       |           1 |
-- |  7 | React                 | Frontend development       | Meryem Chabbi | avance        | en       |    35.00 | 400.00 | NULL |        0 | brouillon | NULL             |           1 |
-- |  8 | Software Architecture | Software design principles | Sara Amrani   | avance        | en       |    30.00 | 600.00 | NULL |        0 | publie    | 2026-09-12       |           2 |
-- +----+-----------------------+----------------------------+---------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+

SELECT DISTINCT instructor FROM courses;
-- +----------------+
-- | instructor     |
-- +----------------+
-- | Meryem Chabbi  |
-- | Ahmed Alami    |
-- | Sara Amrani    |
-- | Youssef Karim  |
-- | Omar Bennani   |
-- | Salma Idrissi  |
-- | Nadia Mansouri |
-- | Hamza Fassi    |
-- +----------------+
SELECT* FROM courses 
WHERE note IS NULL;
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- | id | title                 | description                        | instructor     | level         | language | duration | price  | note | enrolled | status    | publication_date | category_id |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+
-- |  4 | CSS                   | Styling web pages                  | Meryem Chabbi  | debutant      | fr       |    12.00 |   0.00 | NULL |        0 | publie    | 2026-09-20       |           1 |
-- |  5 | JavaScript            | Interactive web pages              | Ahmed Alami    | intermediaire | en       |    25.00 | 240.00 | NULL |        0 | publie    | 2026-10-01       |           1 |
-- |  6 | PHP                   | Backend development                | Ahmed Alami    | intermediaire | fr       |    30.00 | 320.00 | NULL |        0 | publie    | 2026-10-05       |           1 |
-- |  7 | React                 | Frontend development               | Meryem Chabbi  | avance        | en       |    35.00 | 400.00 | NULL |        0 | brouillon | NULL             |           1 |
-- |  8 | Software Architecture | Software design principles         | Sara Amrani    | avance        | en       |    30.00 | 600.00 | NULL |        0 | publie    | 2026-09-12       |           2 |
-- |  9 | UML                   | System modeling                    | Sara Amrani    | debutant      | fr       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-10-10       |           2 |
-- | 10 | Design Patterns       | Reusable software solutions        | Youssef Karim  | avance        | en       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-11-01       |           2 |
-- | 11 | Microservices         | Distributed architecture           | Youssef Karim  | avance        | fr       |    40.00 | 700.00 | NULL |        0 | brouillon | NULL             |           2 |
-- | 12 | Network Engineering   | Network fundamentals               | Omar Bennani   | debutant      | ar       |    15.00 | 250.00 | NULL |        0 | publie    | 2026-09-18       |           3 |
-- | 13 | Cloud Engineering     | Cloud infrastructure               | Omar Bennani   | avance        | en       |    35.00 | 600.00 | NULL |        0 | publie    | 2026-10-15       |           3 |
-- | 14 | DevOps                | Automation and deployment          | Youssef Karim  | intermediaire | fr       |    30.00 | 450.00 | NULL |        0 | publie    | 2026-11-05       |           3 |
-- | 15 | Docker                | Container management               | Omar Bennani   | intermediaire | en       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-12-01       |           3 |
-- | 16 | Digital Marketing     | Marketing fundamentals             | Salma Idrissi  | debutant      | ar       |    10.00 |   0.00 | NULL |        0 | publie    | 2026-09-25       |           4 |
-- | 17 | SEO                   | Search engine optimization         | Salma Idrissi  | intermediaire | fr       |    15.00 | 200.00 | NULL |        0 | publie    | 2026-10-20       |           4 |
-- | 18 | Social Media          | Social media strategies            | Salma Idrissi  | debutant      | en       |    12.00 | 150.00 | NULL |        0 | publie    | 2026-11-10       |           4 |
-- | 19 | Content Marketing     | Content creation strategies        | Salma Idrissi  | avance        | ar       |    25.00 | 350.00 | NULL |        0 | brouillon | NULL             |           4 |
-- | 20 | SQL                   | Database manipulation              | Nadia Mansouri | debutant      | fr       |    15.00 |   0.00 | NULL |        0 | publie    | 2026-09-10       |           5 |
-- | 21 | Python                | Programming for data analysis      | Nadia Mansouri | intermediaire | en       |    30.00 | 400.00 | NULL |        0 | publie    | 2026-10-25       |           5 |
-- | 22 | Power BI              | Data visualization                 | Nadia Mansouri | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-11-15       |           5 |
-- | 23 | Machine Learning      | Predictive data models             | Nadia Mansouri | avance        | en       |    45.00 | 800.00 | NULL |        0 | brouillon | NULL             |           5 |
-- | 24 | Project Management    | Project planning                   | Hamza Fassi    | debutant      | ar       |    15.00 | 200.00 | NULL |        0 | publie    | 2026-09-30       |           6 |
-- | 25 | Scrum                 | Agile project management           | Hamza Fassi    | intermediaire | fr       |    20.00 | 300.00 | NULL |        0 | publie    | 2026-10-30       |           6 |
-- | 26 | Leadership            | Team leadership skills             | Hamza Fassi    | avance        | en       |    25.00 | 450.00 | NULL |        0 | publie    | 2026-11-20       |           6 |
-- | 27 | Risk Management       | Managing project risks             | Hamza Fassi    | avance        | ar       |    20.00 | 350.00 | NULL |        0 | publie    | 2026-12-05       |           6 |
-- | 28 | Soft Skills           | verbal and none verbal competences | Hamza Fassi    | debutant      | ar       |    10.00 |  99.00 | NULL |        2 | publie    | 2026-12-17       |           6 |
-- +----+-----------------------+------------------------------------+----------------+---------------+----------+----------+--------+------+----------+-----------+------------------+-------------+