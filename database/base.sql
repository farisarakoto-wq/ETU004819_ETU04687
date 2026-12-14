CREATE DATABASE IF NOT EXISTS cooperative_livraison
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE cooperative_livraison;

CREATE TABLE motos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque VARCHAR(50),
    modele VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE depots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE zones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE distances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,
    UNIQUE (id_depot, id_zone),
    FOREIGN KEY (id_depot) REFERENCES depots(id),
    FOREIGN KEY (id_zone) REFERENCES zones(id)
) ENGINE=InnoDB;

CREATE TABLE tournees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    date_heure_debut DATETIME NOT NULL,
    date_heure_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_moto) REFERENCES motos(id),
    FOREIGN KEY (id_livreur) REFERENCES livreurs(id),
    FOREIGN KEY (id_depot) REFERENCES depots(id),
    FOREIGN KEY (id_zone) REFERENCES zones(id)
) ENGINE=InnoDB;

CREATE TABLE pannes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE DEFAULT NULL,
    description TEXT,
    FOREIGN KEY (id_moto) REFERENCES motos(id)
) ENGINE=InnoDB;

CREATE TABLE parametres_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_effet DATE NOT NULL,
    montant_minimum DECIMAL(12,2) NOT NULL,
    taux_normal DECIMAL(5,2) NOT NULL DEFAULT 25.00,
    taux_reduit DECIMAL(5,2) NOT NULL DEFAULT 8.00,
    UNIQUE (id_moto, date_effet),
    FOREIGN KEY (id_moto) REFERENCES motos(id)
) ENGINE=InnoDB;

CREATE TABLE salaires (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    date_jour DATE NOT NULL,
    recette_totale DECIMAL(12,2) NOT NULL,
    seuil_applique DECIMAL(12,2) NOT NULL,
    taux_applique DECIMAL(5,2) NOT NULL,
    montant_salaire DECIMAL(12,2) NOT NULL,
    UNIQUE (id_livreur, id_moto, date_jour),
    FOREIGN KEY (id_livreur) REFERENCES livreurs(id),
    FOREIGN KEY (id_moto) REFERENCES motos(id)
) ENGINE=InnoDB;