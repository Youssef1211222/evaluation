-- Créer la base de données.

CREATE DATABASE boutique ;
USE boutique ;

-- Créer la table des clients.

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
);

-- Créer la table des cartes de fidélité.

CREATE TABLE cartes_fidelite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL UNIQUE,
    date_de_creation DATE NOT NULL,
    clients_id INT NOT NULL
);

-- Créer la table des commandes.

CREATE TABLE commandes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_de_commande DATE NOT NULL,
    montant_total INT NOT NULL,
    client_id INT NOT NULL
)
