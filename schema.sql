-- Réinitialiser uniquement la base de démonstration.
DROP DATABASE IF EXISTS skillnest;
-- Créer la base en UTF-8.
CREATE DATABASE skillnest CHARACTER SET utf8mb4;
-- Sélectionner la base.
USE skillnest;

-- Définir les thèmes du catalogue.
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- Rattacher chaque cours à un thème existant.
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    description VARCHAR(255) NOT NULL,
    instructor  VARCHAR(100) NOT NULL,
    level ENUM ('debutant', 'intermediaire','avance') NOT NULL,
    language ENUM ('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duration DECIMAL (5,2) NOT NULL CONSTRAINT chk_duration CHECK (duration > 0),
    price DECIMAL (10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    note DECIMAL (2,1)  NULL CHECK (note >= 0 AND note <= 5),
    enrolled INT NOT NULL DEFAULT 0 CHECK (enrolled >= 0),
    status ENUM ('publie','brouillon') NOT NULL DEFAULT 'brouillon',
    publication_date DATE NULL,
    category_id INT NOT NULL,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE

);
