DROP DATABASE IF EXISTS medical_db;

CREATE DATABASE medical_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE medical_db;

CREATE TABLE users (
                       id BIGINT AUTO_INCREMENT PRIMARY KEY,
                       username VARCHAR(255) NOT NULL UNIQUE,
                       password VARCHAR(255) NOT NULL,
                       role ENUM('ADMIN', 'USER') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE patients (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                          nom VARCHAR(255) NOT NULL,
                          prenom VARCHAR(255) NOT NULL,
                          telephone VARCHAR(20) NOT NULL,
                          email VARCHAR(255) UNIQUE
) ENGINE=InnoDB;

CREATE TABLE doctors (
                         id BIGINT AUTO_INCREMENT PRIMARY KEY,
                         nom VARCHAR(255) NOT NULL,
                         prenom VARCHAR(255) NOT NULL,
                         telephone VARCHAR(20),
                         specialite VARCHAR(255) NOT NULL,
                         local_travail VARCHAR(255),
                         temps_ouverture VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE rendez_vous (
                             id BIGINT AUTO_INCREMENT PRIMARY KEY,
                             dateHeure DATETIME NOT NULL,
                             description VARCHAR(255),
                             patient_id BIGINT NOT NULL,
                             doctor_id BIGINT NOT NULL,
                             FOREIGN KEY (patient_id) REFERENCES patients(id)
                                 ON DELETE CASCADE ON UPDATE CASCADE,
                             FOREIGN KEY (doctor_id) REFERENCES doctors(id)
                                 ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO users (username, password, role) VALUES
                                                 ('admin', '$2a$10$hashedpasswordexample', 'ADMIN'),
                                                 ('user1', '$2a$10$hashedpasswordexample', 'USER');

INSERT INTO patients (nom, prenom, telephone, email) VALUES
                                                         ('Dupont', 'Jean', '0123456789', 'jean.dupont@example.com'),
                                                         ('Martin', 'Sophie', '0698765432', 'sophie.martin@example.com');

INSERT INTO doctors (nom, prenom, telephone, specialite, local_travail, temps_ouverture) VALUES
                                                                                             ('Lefevre', 'Anne', '0711223344', 'Generaliste', 'Cabinet Centre-Ville', '08:00 - 18:00'),
                                                                                             ('Dubois', 'Marc', '0755667788', 'Pediatre', 'Clinique Enfants', '09:00 - 17:00');

INSERT INTO rendez_vous (dateHeure, description, patient_id, doctor_id) VALUES
                                                                            ('2026-04-25 10:00:00', 'Consultation annuelle', 1, 1),
                                                                            ('2026-04-26 14:30:00', 'Vaccination enfant', 2, 2);