-- Sélectionner la base.
USE skillnest;

-- Ajouter six thèmes.
INSERT INTO categories (name, description)
VALUES
    ('Development', 'Web and software development'),
    ('Architecture', 'Software and system architecture'),
    ('Engineering', 'Engineering and technical skills'),
    ('Marketing', NULL),
    ('Data Analysis', 'Data analysis and visualization'),
    ('Management', 'Project and team management');

    
-- Charger les cours et leurs indicateurs.
INSERT INTO courses (
    title, description, instructor, level,
    language, duration, price, status,
    publication_date, category_id, note, enrolled
)
VALUES
('HTML', 'Building webpages structure', 'Meryem Chabbi', 'debutant', 'ar', 10, 0, 'publie', '2026-09-15', 1, 4.7, 145),

('CSS', 'Styling web pages', 'Meryem Chabbi', 'debutant', 'fr', 12, 0, 'publie', '2026-09-20', 1, 4.4, 258),

('JavaScript', 'Interactive web pages', 'Ahmed Alami', 'intermediaire', 'en', 25, 300, 'publie', '2026-10-01', 1, 4.1, 371),

('PHP', 'Backend development', 'Ahmed Alami', 'intermediaire', 'fr', 30, 400, 'publie', '2026-10-05', 1, 4.8, 484),

('React', 'Frontend development', 'Meryem Chabbi', 'avance', 'en', 35, 500, 'brouillon', NULL, 1, NULL, 0),

('Software Architecture', 'Software design principles', 'Sara Amrani', 'avance', 'en', 30, 600, 'publie', '2026-09-12', 2, 4.2, 229),

('UML', 'System modeling', 'Sara Amrani', 'debutant', 'fr', 10, 0, 'publie', '2026-10-10', 2, 4.9, 342),

('Design Patterns', 'Reusable software solutions', 'Youssef Karim', 'avance', 'en', 20, 350, 'publie', '2026-11-01', 2, 4.6, 455),

('Microservices', 'Distributed architecture', 'Youssef Karim', 'avance', 'fr', 40, 700, 'brouillon', NULL, 2, NULL, 0),

('Network Engineering', 'Network fundamentals', 'Omar Bennani', 'debutant', 'ar', 15, 250, 'publie', '2026-09-18', 3, 4.0, 200),

('Cloud Engineering', 'Cloud infrastructure', 'Omar Bennani', 'avance', 'en', 35, 600, 'publie', '2026-10-15', 3, 4.7, 313),

('DevOps', 'Automation and deployment', 'Youssef Karim', 'intermediaire', 'fr', 30, 450, 'publie', '2026-11-05', 3, 4.4, 426),

('Docker', 'Container management', 'Omar Bennani', 'intermediaire', 'en', 20, 300, 'publie', '2026-12-01', 3, 4.1, 58),

('Digital Marketing', 'Marketing fundamentals', 'Salma Idrissi', 'debutant', 'ar', 10, 0, 'publie', '2026-09-25', 4, 4.8, 171),

('SEO', 'Search engine optimization', 'Salma Idrissi', 'intermediaire', 'fr', 15, 200, 'publie', '2026-10-20', 4, 4.5, 284),

('Social Media', 'Social media strategies', 'Salma Idrissi', 'debutant', 'en', 12, 150, 'publie', '2026-11-10', 4, 4.2, 397),

('Content Marketing', 'Content creation strategies', 'Salma Idrissi', 'avance', 'ar', 25, 350, 'brouillon', NULL, 4, NULL, 0),

('SQL', 'Database manipulation', 'Nadia Mansouri', 'debutant', 'fr', 15, 0, 'publie', '2026-09-10', 5, 4.6, 142),

('Python', 'Programming for data analysis', 'Nadia Mansouri', 'intermediaire', 'en', 30, 400, 'publie', '2026-10-25', 5, 4.3, 255),

('Power BI', 'Data visualization', 'Nadia Mansouri', 'intermediaire', 'fr', 20, 300, 'publie', '2026-11-15', 5, 4.0, 368),

('Machine Learning', 'Predictive data models', 'Nadia Mansouri', 'avance', 'en', 45, 800, 'brouillon', NULL, 5, NULL, 0),

('Project Management', 'Project planning', 'Hamza Fassi', 'debutant', 'ar', 15, 200, 'publie', '2026-09-30', 6, 4.4, 113),

('Scrum', 'Agile project management', 'Hamza Fassi', 'intermediaire', 'fr', 20, 300, 'publie', '2026-10-30', 6, 4.1, 226),

('Leadership', 'Team leadership skills', 'Hamza Fassi', 'avance', 'en', 25, 450, 'publie', '2026-11-20', 6, 4.8, 339),

('Risk Management', 'Managing project risks', 'Hamza Fassi', 'avance', 'ar', 20, 350, 'publie', '2026-12-05', 6, 4.5, 452);
