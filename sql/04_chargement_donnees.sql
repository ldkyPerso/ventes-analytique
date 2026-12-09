-- Chargement des fichiers CSV dans le schema BRUT
-- A executer avec le role SYSADMIN, apres avoir depose
-- clients.csv, produits.csv et commandes.csv dans le stage STG_VENTES

USE ROLE SYSADMIN;
USE WAREHOUSE WH_FORMATION;
USE SCHEMA VENTES_DB.BRUT;

-- 1. Format de fichier : comment lire nos CSV
CREATE FILE FORMAT IF NOT EXISTS FF_CSV
    TYPE = 'CSV'
    FIELD_DELIMITER = ','
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    NULL_IF = ('', 'NULL')
    EMPTY_FIELD_AS_NULL = TRUE
    COMMENT = 'CSV avec entete, separateur virgule';

-- 2. Stage interne : la zone de depot des fichiers
CREATE STAGE IF NOT EXISTS STG_VENTES
    FILE_FORMAT = FF_CSV
    COMMENT = 'Depot des fichiers du projet Ventes analytique';

-- 3. Chargement des 3 tables
COPY INTO CLIENTS
FROM @STG_VENTES
FILES = ('clients.csv')
FILE_FORMAT = (FORMAT_NAME = 'FF_CSV')
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO PRODUITS
FROM @STG_VENTES
FILES = ('produits.csv')
FILE_FORMAT = (FORMAT_NAME = 'FF_CSV')
ON_ERROR = 'ABORT_STATEMENT';

COPY INTO COMMANDES
FROM @STG_VENTES
FILES = ('commandes.csv')
FILE_FORMAT = (FORMAT_NAME = 'FF_CSV')
ON_ERROR = 'ABORT_STATEMENT';