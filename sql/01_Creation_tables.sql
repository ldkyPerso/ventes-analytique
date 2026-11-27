-- Création des tables brutes du projet Ventes analytique

CREATE TABLE IF NOT EXISTS clients (
    client_id     INTEGER,
    nom           VARCHAR(100),
    courriel      VARCHAR(200),
    ville         VARCHAR(100),
    date_creation DATE
);