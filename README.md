# Base de données Oracle (`m1-db`)

Ce dépôt contient les scripts SQL numérotés de création des schémas et des tables Oracle du projet.

## Ordre d'application des migrations

Les scripts doivent être exécutés dans l'ordre numérique, depuis SQL Developer (touche **F5** pour exécuter en script), sur la base `localhost:1521/FREEPDB1` :

| Ordre | Fichier | Connexion SQL Developer | Description |
|---|---|---|---|
| 1 | `migrations/000_create_schemas.sql` | `oracle-free-admin` (`system`) | Crée les 3 schémas isolés : `staging`, `integration`, `mart`. |
| 2 | `migrations/001_staging_meteo_raw.sql` | `oracle-free-staging` (`staging`) | Crée la table brute `staging.meteo_raw` (Open-Meteo). |
| 3 | `migrations/002_staging_velib_raw.sql` | `oracle-free-staging` (`staging`) | Crée la table brute `staging.velib_raw` (Vélib' Métropole). |
| 4 | `migrations/003_staging_checkpoints.sql` | `oracle-free-staging` (`staging`) | Crée la table `staging.checkpoints` (curseur/watermark par connecteur). |
| 5 | `migrations/004_staging_github_issues_raw.sql` | `oracle-free-staging` (`staging`) | Crée la table brute `staging.github_issues_raw` (API GitHub paginée). |
| 6 | `migrations/005_staging_commandes_raw.sql` | `oracle-free-staging` (`staging`) | Crée la table brute `staging.commandes_raw` (extraction incrémentale PostgreSQL). |
| 7 | `migrations/006_staging_commandes_rejets.sql` | `oracle-free-staging` (`staging`) | Crée la table de rejets `staging.commandes_rejets` (validation avant staging). |
| 8 | `migrations/007_grant_staging_to_integration.sql` | `oracle-free-staging` (`staging`) | Donne à `integration` le droit `SELECT` sur `staging.commandes_raw`. |
| 9 | `migrations/008_integration_commandes.sql` | `oracle-free-integration` (`integration`) | Crée la table typée `integration.commandes` (clé métier unique `commande_id`). |
| 10 | `migrations/009_grant_integration_to_mart.sql` | `oracle-free-integration` (`integration`) | Donne à `mart` le droit `SELECT` sur `integration.commandes`. |
| 11 | `migrations/010_mart_ventes_par_jour.sql` | `oracle-free-mart` (`mart`) | Crée la table décisionnelle `mart.ventes_par_jour` (CA et volume par jour). |

## Vérification d'isolation des schémas

Après application de `002_staging_velib_raw.sql` :

- Depuis `oracle-free-staging` : `SELECT count(*) FROM velib_raw;` → `0` (ou nombre de lignes ingérées)
- Depuis `oracle-free-admin` : `SELECT count(*) FROM staging.velib_raw;` → `0` (ou nombre de lignes ingérées)
- Depuis `oracle-free-integration` : `SELECT count(*) FROM staging.velib_raw;` → `ORA-00942: table or view "STAGING"."VELIB_RAW" does not exist`
