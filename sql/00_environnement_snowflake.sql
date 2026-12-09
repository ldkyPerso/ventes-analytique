-- Environnement Snowflake du projet Ventes analytique
-- A executer avec le role SYSADMIN

USE ROLE SYSADMIN;

CREATE WAREHOUSE IF NOT EXISTS WH_FORMATION
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE
    COMMENT = 'Entrepot de la formation, taille minimale';

CREATE DATABASE IF NOT EXISTS VENTES_DB
    COMMENT = 'Projet fil rouge Ventes analytique';

CREATE SCHEMA IF NOT EXISTS VENTES_DB.BRUT
    COMMENT = 'Donnees telles que chargees depuis les fichiers';

CREATE SCHEMA IF NOT EXISTS VENTES_DB.TRANSFORME
    COMMENT = 'Donnees nettoyees';

CREATE SCHEMA IF NOT EXISTS VENTES_DB.ANALYTIQUE
    COMMENT = 'Tables et vues pretes pour les tableaux de bord';