
CREATE DATABASE IF NOT EXISTS gr1Tp1Db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gr1Tp1Db;

-- Table AUTEUR
CREATE TABLE AUTEUR (
    matricule INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    genre ENUM('Masculin', 'Féminin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table LIVRE
CREATE TABLE LIVRE (
    ISBN INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    description TEXT,
    date_edition DATE,
    editeur ENUM('ENI', 'DUNOD', 'FIRST') NOT NULL,
    matricule INT,
    FOREIGN KEY (matricule) REFERENCES AUTEUR(matricule) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table USER
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'Visiteur') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample users
INSERT INTO user (login, password, role) VALUES 
('admin@isga.ma', 'admin123', 'Admin'),
('visiteur@isga.ma', 'visiteur123', 'Visiteur');

-- Insert sample authors
INSERT INTO AUTEUR (nom, prenom, genre) VALUES 
('Deitel', 'Paul', 'Masculin'),
('Sierra', 'Kathy', 'Féminin'),
('Bloch', 'Joshua', 'Masculin'),
('Gamma', 'Erich', 'Masculin');

-- Insert sample books
INSERT INTO LIVRE (titre, description, date_edition, editeur, matricule) VALUES 
('Java How to Program', 'Comprehensive introduction to Java programming', '2020-01-15', 'ENI', 1),
('Head First Java', 'Brain-friendly guide to Java', '2019-06-20', 'DUNOD', 2),
('Effective Java', 'Best practices for Java programming', '2021-03-10', 'FIRST', 3),
('Design Patterns', 'Elements of reusable object-oriented software', '2018-11-05', 'ENI', 4);