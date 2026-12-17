-- Table mart répondant à la question : "Combien a-t-on vendu par jour (nombre de commandes et chiffre d'affaires) ?"
-- À exécuter depuis la connexion oracle-free-mart.
CREATE TABLE ventes_par_jour (
    jour           DATE           PRIMARY KEY,
    nb_commandes   NUMBER         NOT NULL,
    montant_total  NUMBER(14, 2)  NOT NULL,
    montant_moyen  NUMBER(10, 2)  NOT NULL,
    updated_at     TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

COMMENT ON TABLE ventes_par_jour IS 'Indicateurs quotidiens de ventes (une ligne par jour UTC, calculés depuis integration.commandes).';
COMMENT ON COLUMN ventes_par_jour.jour IS 'Date UTC des commandes agrégées (clé primaire).';
COMMENT ON COLUMN ventes_par_jour.nb_commandes IS 'Nombre de lignes (commandes) sur lesquelles la réponse du jour est calculée.';
COMMENT ON COLUMN ventes_par_jour.montant_total IS 'Somme des montants des commandes du jour.';
COMMENT ON COLUMN ventes_par_jour.montant_moyen IS 'Montant moyen par commande sur la journée.';
COMMENT ON COLUMN ventes_par_jour.updated_at IS 'Horodatage de la dernière mise à jour de la ligne.';
