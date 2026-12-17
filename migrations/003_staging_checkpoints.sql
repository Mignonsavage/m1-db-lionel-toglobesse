-- Table des checkpoints d'ingestion pour reprendre après panne ou extraction incrémentale.
CREATE TABLE checkpoints (
    connector     VARCHAR2(100)  PRIMARY KEY,
    cursor_value  VARCHAR2(1000),
    updated_at    TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

COMMENT ON TABLE checkpoints IS 'Dernier état validé (curseur ou watermark) par connecteur d''ingestion.';
COMMENT ON COLUMN checkpoints.connector IS 'Nom logique du connecteur (ex: github_issues, pg_commandes).';
COMMENT ON COLUMN checkpoints.cursor_value IS 'URL suivante, numéro de page ou watermark ISO-8601 validé après commit.';
COMMENT ON COLUMN checkpoints.updated_at IS 'Horodatage UTC de la dernière mise à jour du checkpoint.';
