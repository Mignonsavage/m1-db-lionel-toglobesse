-- Table brute des commandes extraites de PostgreSQL. Une ligne = une version d'une commande.
CREATE TABLE commandes_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_commandes_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE commandes_raw IS 'Historique brut des commandes extraites de PostgreSQL (une ligne par version distincte).';
COMMENT ON COLUMN commandes_raw.id IS 'Identifiant technique auto-incrémenté de la ligne.';
COMMENT ON COLUMN commandes_raw.source IS 'Nom logique de la source (ex: pg_commandes).';
COMMENT ON COLUMN commandes_raw.endpoint IS 'Origine PostgreSQL (ex: shop.commandes), sans mot de passe.';
COMMENT ON COLUMN commandes_raw.external_id IS 'Identifiant de la commande dans PostgreSQL (id).';
COMMENT ON COLUMN commandes_raw.ingested_at IS 'Horodatage UTC de réception en base.';
COMMENT ON COLUMN commandes_raw.run_id IS 'Identifiant unique de l''exécution du script.';
COMMENT ON COLUMN commandes_raw.payload IS 'Représentation JSON brute de la ligne commande.';
COMMENT ON COLUMN commandes_raw.payload_hash IS 'Empreinte SHA-256 du payload JSON pour absorber les relances.';
