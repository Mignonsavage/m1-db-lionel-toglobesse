-- Table brute des issues GitHub récupérées par pagination. Une ligne = une issue, telle quelle.
CREATE TABLE github_issues_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_github_issues_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE github_issues_raw IS 'Données brutes des issues GitHub (une ligne par issue et par version distincte).';
COMMENT ON COLUMN github_issues_raw.id IS 'Identifiant technique auto-incrémenté de la ligne.';
COMMENT ON COLUMN github_issues_raw.source IS 'Nom logique de la source (ex: github_issues).';
COMMENT ON COLUMN github_issues_raw.endpoint IS 'URL appelée pour la page collectée, sans secret.';
COMMENT ON COLUMN github_issues_raw.external_id IS 'Identifiant unique de l''issue côté GitHub (id).';
COMMENT ON COLUMN github_issues_raw.ingested_at IS 'Horodatage UTC de réception en base.';
COMMENT ON COLUMN github_issues_raw.run_id IS 'Identifiant unique de l''exécution du script.';
COMMENT ON COLUMN github_issues_raw.payload IS 'Objet JSON brut d''une issue tel que renvoyé par l''API GitHub.';
COMMENT ON COLUMN github_issues_raw.payload_hash IS 'Empreinte SHA-256 du payload JSON pour détecter les doublons.';
