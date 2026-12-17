-- Table intégrée des commandes (clé métier unique = commande_id, dernière version conservée).
-- À exécuter depuis la connexion oracle-free-integration.
CREATE TABLE commandes (
    id                  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    commande_id         NUMBER         NOT NULL,
    client_id           NUMBER         NOT NULL,
    statut              VARCHAR2(30)   NOT NULL,
    montant             NUMBER(10, 2)  NOT NULL,
    created_at          TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at          TIMESTAMP WITH TIME ZONE NOT NULL,
    source_payload_hash VARCHAR2(64)   NOT NULL,
    integrated_at       TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_integration_commandes_id UNIQUE (commande_id)
);

COMMENT ON TABLE commandes IS 'Table de la couche integration : état courant dédupliqué de chaque commande (clé métier commande_id).';
COMMENT ON COLUMN commandes.id IS 'Identifiant technique auto-incrémenté.';
COMMENT ON COLUMN commandes.commande_id IS 'Clé métier unique de la commande (id PostgreSQL).';
COMMENT ON COLUMN commandes.client_id IS 'Identifiant du client associé.';
COMMENT ON COLUMN commandes.statut IS 'Dernier statut connu de la commande.';
COMMENT ON COLUMN commandes.montant IS 'Montant typé en euros (NUMBER(10,2)).';
COMMENT ON COLUMN commandes.created_at IS 'Horodatage de création de la commande.';
COMMENT ON COLUMN commandes.updated_at IS 'Horodatage de dernière mise à jour retenu.';
COMMENT ON COLUMN commandes.source_payload_hash IS 'Empreinte SHA-256 de la version retenue (permet la comparaison sans réécriture inutile).';
COMMENT ON COLUMN commandes.integrated_at IS 'Horodatage d''intégration dans la couche integration.';
