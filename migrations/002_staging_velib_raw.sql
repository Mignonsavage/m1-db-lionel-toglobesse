-- Table brute des réponses de l'API Vélib' Métropole. Une ligne = une station, telle quelle.
CREATE TABLE velib_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_velib_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE velib_raw IS 'Données brutes des stations Vélib'' Métropole (une ligne par station et par état distinct).';
COMMENT ON COLUMN velib_raw.id IS 'Identifiant technique auto-incrémenté de la ligne.';
COMMENT ON COLUMN velib_raw.source IS 'Nom de la source API (''velib'').';
COMMENT ON COLUMN velib_raw.endpoint IS 'URL appelée pour collecter la donnée, sans secret.';
COMMENT ON COLUMN velib_raw.external_id IS 'Identifiant de la station dans l''API Vélib'' (station_id).';
COMMENT ON COLUMN velib_raw.ingested_at IS 'Horodatage UTC de réception en base (rempli automatiquement).';
COMMENT ON COLUMN velib_raw.run_id IS 'Identifiant unique de l''exécution du script d''ingestion.';
COMMENT ON COLUMN velib_raw.payload IS 'Objet JSON brut d''une station tel que renvoyé par l''API.';
COMMENT ON COLUMN velib_raw.payload_hash IS 'Empreinte SHA-256 du payload JSON pour détecter les doublons.';
