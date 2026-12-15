CREATE DATABASE IF NOT EXISTS TpLivraison;
USE TpLivraison;

CREATE TABLE livreur (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    telephone VARCHAR(100)
);

CREATE TABLE moto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(100),
    modele VARCHAR(100)
);

CREATE TABLE depot (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100),
    adresse VARCHAR(100)
);

CREATE TABLE zone (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100)
);

CREATE TABLE affectation_moto (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_livreur INTEGER NOT NULL,
    id_moto INTEGER NOT NULL,
    date_affectation DATE NOT NULL,
    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    UNIQUE (id_livreur, date_affectation),
    UNIQUE (id_moto, date_affectation)
);

CREATE TABLE tournee (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_livreur INTEGER NOT NULL,
    id_moto INTEGER NOT NULL,
    id_depot INTEGER NOT NULL,
    id_zone INTEGER NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME,
    recette REAL NOT NULL,     
    carburant REAL NOT NULL,
    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id)
);

CREATE TABLE distance_depot_zone (
    id_distance INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_depot INTEGER NOT NULL,
    id_zone INTEGER NOT NULL,
    distance_km REAL NOT NULL,

    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id),

    UNIQUE (id_depot, id_zone)
);

CREATE TABLE panne_moto (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_moto INTEGER NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME,

    FOREIGN KEY (id_moto) REFERENCES moto(id),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE versement_minimum_moto (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_moto INTEGER NOT NULL,
    montant REAL NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE,
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    UNIQUE (id_moto, date_debut),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE taux_salaire (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    taux_superieur REAL NOT NULL,
    taux_inferieur REAL NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE,          
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);