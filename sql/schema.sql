-- Schéma de la base de données de la clinique
PRAGMA foreign_keys = ON;

CREATE TABLE Service (
    id_service   INTEGER PRIMARY KEY AUTOINCREMENT,
    nom          VARCHAR(50) NOT NULL UNIQUE,
    localisation VARCHAR(50)
);

CREATE TABLE Medecin (
    id_medecin INTEGER PRIMARY KEY AUTOINCREMENT,
    nom        VARCHAR(50) NOT NULL,
    prenom     VARCHAR(50) NOT NULL,
    specialite VARCHAR(50),
    id_service INTEGER NOT NULL,
    FOREIGN KEY (id_service) REFERENCES Service(id_service)
);

CREATE TABLE Patient(
    id_patient INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naissance DATE,
    sexe CHAR(1) CHECK (sexe IN ('F', 'M')),
    telephone VARCHAR(20) NOT NULL UNIQUE,
    adresse VARCHAR(100) 
);

CREATE TABLE RendezVous (
    id_rdv     INTEGER PRIMARY KEY AUTOINCREMENT,
    date_heure DATETIME NOT NULL,
    statut     VARCHAR(20) NOT NULL DEFAULT 'prévu'
               CHECK (statut IN ('prévu', 'honoré', 'annulé')),
    motif      VARCHAR(100),
    id_patient INTEGER NOT NULL,
    id_medecin INTEGER NOT NULL,
    FOREIGN KEY (id_patient) REFERENCES Patient(id_patient),
    FOREIGN KEY (id_medecin) REFERENCES Medecin(id_medecin)
);

CREATE TABLE Consultation (
    id_consultation INTEGER PRIMARY KEY AUTOINCREMENT,
    diagnostic      VARCHAR(255),
    observations    TEXT,
    tarif           DECIMAL(8,2) CHECK (tarif >= 0),
    id_rdv          INTEGER NOT NULL UNIQUE,
    FOREIGN KEY (id_rdv) REFERENCES RendezVous(id_rdv)
);

CREATE TABLE Medicament (
    id_medicament INTEGER PRIMARY KEY AUTOINCREMENT,
    nom           VARCHAR(50) NOT NULL,
    forme         VARCHAR(30),
    dosage        VARCHAR(30)
);

CREATE TABLE Prescription (
    id_consultation INTEGER NOT NULL,
    id_medicament   INTEGER NOT NULL,
    posologie       VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_consultation, id_medicament),
    FOREIGN KEY (id_consultation) REFERENCES Consultation(id_consultation),
    FOREIGN KEY (id_medicament) REFERENCES Medicament(id_medicament)
);