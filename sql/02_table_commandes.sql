-- Table brute des commandes

CREATE TABLE IF NOT EXISTS commandes (
    commande_id    INTEGER,
    client_id      INTEGER,
    produit_id     INTEGER,
    date_commande  DATE,
    quantite       INTEGER,
    montant        NUMBER(12, 2)
);