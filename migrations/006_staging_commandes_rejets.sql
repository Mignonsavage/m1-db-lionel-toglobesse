-- Table des rejets pour les commandes invalides interceptées avant l'insertion en staging.
CREATE TABLE commandes_rejets (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200),
    run_id        VARCHAR2(100)  NOT NULL,
    rejected_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    reason        VARCHAR2(500)  NOT NULL,
    payload       JSON           NOT NULL
);

COMMENT ON TABLE commandes_rejets IS 'Lignes rejetées avant insertion dans staging.commandes_raw, conservées avec leur motif.';
COMMENT ON COLUMN commandes_rejets.id IS 'Identifiant technique auto-incrémenté du rejet.';
COMMENT ON COLUMN commandes_rejets.source IS 'Nom logique de la source (ex: pg_commandes).';
COMMENT ON COLUMN commandes_rejets.endpoint IS 'Origine PostgreSQL (ex: shop.commandes).';
COMMENT ON COLUMN commandes_rejets.external_id IS 'Identifiant éventuel de la ligne rejetée (peut être nul si manquant).';
COMMENT ON COLUMN commandes_rejets.run_id IS 'Identifiant unique de l''exécution du script.';
COMMENT ON COLUMN commandes_rejets.rejected_at IS 'Horodatage UTC du rejet.';
COMMENT ON COLUMN commandes_rejets.reason IS 'Raison détaillée de la règle de validation en échec.';
COMMENT ON COLUMN commandes_rejets.payload IS 'Contenu JSON brut de la ligne rejetée.';
