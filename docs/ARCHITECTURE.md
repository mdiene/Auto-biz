# Architecture et modèle de données : auto-biz (brouillon G4, 2026-12-05)

Statut : **proposé**. Dépend d'ADR-001 (pile, option A par défaut), ADR-002 (multi-concession), ADR-003 (Postgres local → Supabase). Vérifié en partie par l'essai de pile (EP-02 à EP-04, EP-07).

## 1. Vue d'ensemble

```mermaid
flowchart LR
  subgraph Clients
    W[Site public<br/>Next.js]
    B[Back-office<br/>Next.js, PWA]
    M[App terrain<br/>Expo]
  end
  subgraph Serveur
    API[Actions serveur / routes API<br/>règles métier packages/core]
    J[Tâches planifiées<br/>rappels, échéances, résumé patron]
  end
  subgraph Données
    PG[(Postgres<br/>RLS par concession)]
    ST[(Stockage privé<br/>URL signées)]
  end
  EXT[WhatsApp / SMS / e-mail<br/>pas d'API de paiement en V1, DEC-009]
  W --> API
  B --> API
  M --> API
  API --> PG
  API --> ST
  J --> PG
  API --> EXT
```

- Le navigateur et l'app ne parlent jamais à la base avec une clé de service. La clé publique + JWT utilisateur suffit pour la lecture soumise à RLS ; toute écriture métier passe par le serveur (règles de `packages/core`).
- Tâches planifiées : requêtes SQL et envoi de messages à partir de modèles validés ; **aucun LLM en tâche de fond**.

## 2. Monorepo (option A)

```
apps/web               site public (/) + back-office (/gestion), Next.js
apps/mobile            Expo : patron, état des lieux, chauffeurs
packages/core          règles métier pures et testées (prix de location, coût de revient, soldes, numérotation)
packages/db            types générés, requêtes
packages/ui            design system (jetons, composants, motion)
supabase/migrations/   SQL horodaté, source de vérité
db/rollback/           retours arrière
db/compat/             couche auth locale (jamais poussée)
db/tests/              tests SQL (étanchéité, invariants)
```

## 3. Principes du schéma

1. Toutes les tables métier dans le schéma `app`, avec `id uuid`, `concession_id uuid not null`, `created_at`, `created_by`, RLS activée (R-01).
2. **Clé candidate `(concession_id, id)` sur chaque table référencée, et clés étrangères composées** entre tables métier (R-05) : la RLS ne protège pas les clés étrangères (faille constatée à l'essai EP-03).
3. Montants FCFA en `bigint`, devises en `numeric(14,2)` avec `devise char(3)`, taux en `numeric(18,8)` daté (R-16).
4. Statuts en `text` + `check` (lisible, migrable) ; historique des statuts dans `app.evenements` (R-18).
5. Rien de financier n'est supprimé : colonnes `annule_le`, `annule_par`, `motif_annulation` (R-13).
6. Fonctions de contrôle en `security definer set search_path = ''`.
7. Paramètres légaux dans `app.parametres_legaux` (clé, valeur, source, date d'effet, décidé par) ; aucune constante en dur (R-22).

## 4. Modèle de données logique (V1)

Schéma détaillé par domaine (colonnes, types, relations, diagrammes) : `docs/SCHEMA_DONNEES.md` et `docs/schema/*.png`.

### Socle (M0, M11)
| Table | Rôle | Clés et contraintes notables |
|---|---|---|
| `concessions` | locataire (tenant), marque blanche | — |
| `concession_parametres` | logo, couleurs, domaine, mentions, seuils (remise max, etc.) | 1-1 concession |
| `agences` | points de vente | (concession_id, id) |
| `membres` | utilisateur × concession × rôle, actif/suspendu | PK (concession_id, user_id) |
| `permissions` | rôle × module × action (consulter, créer, modifier, valider, annuler) | par concession |
| `validations` | demandes de validation (remise, annulation, retenue de caution) | objet, demandeur, valideur, statut |
| `evenements` | journal d'audit : qui, quoi, quand, avant/après (jsonb) | insertion seule |
| `compteurs` | numérotation DEV/FAC/AV/REC/CTR par année | verrou de ligne (EP-07) |
| `parametres_legaux` | taux, plafonds, âges, mentions | source + date d'effet obligatoires |
| `devises_taux` | taux de change saisis, datés, sourcés | — |

### Parc (M1)
| Table | Rôle | Notes |
|---|---|---|
| `vehicules` | fiche véhicule, statut, usage (vente/location/les deux), provenance, prix | VIN unique par concession (R-10) |
| `vehicule_medias` | photos, ordre, principale, 360°, vidéo | stockage privé ; publication contrôlée |
| `vehicule_defauts` | défaut annoté : position x/y, photo, description, gravité | publiés sur la fiche |
| `inspections` + `inspection_points` | rapport d'inspection (checklist, notes) | publiable |
| `vehicule_echeances` | assurance, visite technique, vignette, carte grise | alertes (EX-024) |
| `vehicule_couts` | acquisition, préparation, entretien, sinistre, import (lien) | coût complet calculé (EX-023) |
| `depots_vente` | déposant, prix plancher, commission, mandat | lien vers client déposant |
| `reversements_deposants` | prix de vente, commission, montant reversé, date de paiement | reversé = prix − commission (check) ; seule la commission est une recette (BK-014, EX-045) |

### Clients et prospection (M5, M6)
| Table | Rôle | Notes |
|---|---|---|
| `clients` | particulier ou entreprise, contacts (+221), pays de résidence, consentement | détection de doublons (téléphone, e-mail, pièce) ; R-04 |
| `client_pieces` | pièce d'identité, permis (dates d'expiration) | stockage privé, R-03 |
| `prospects` | source, besoin, budget, étape, responsable, prochaine action | actif ⇒ responsable + prochaine action |
| `interactions` | timeline : appel, WhatsApp, visite, e-mail, note | inspirée de Twenty (BK-007), sans reprise de code |
| `taches` | tâches et relances, échéance, assigné | |

### Ventes (M2)
| Table | Rôle | Notes |
|---|---|---|
| `devis` + `devis_lignes` | prix, remise, validité, conditions | remise > seuil ⇒ `validations` (EX-041) |
| `ventes` | client, véhicule, étapes, livraison, reprise | réservé puis vendu (EX-040) |
| `reprises` | véhicule du client, estimation, offre ferme datée | crée un véhicule « en préparation » (EX-043) |
| `factures` + `facture_lignes` | facture émise, immuable | numéro via `compteurs` |
| `avoirs` + `avoir_lignes` | correction d'une facture | référence obligatoire (R-19) |
| `dossiers_financement` | partenaire, statut | pas de calcul de taux réglementé |

### Locations (M3)
| Table | Rôle | Notes |
|---|---|---|
| `tarifs_location` | catégorie × formule (jour, semaine, mois, forfaits), saison | |
| `locations` | client, véhicule, `periode tstzrange`, avec/sans chauffeur, montant, caution | `EXCLUDE USING gist` (EP-04, R-12) ; un véhicule par contrat au MVP, `location_vehicules` en V1 (DEC-012) |
| `location_avenants` | ancienne et nouvelle fin, tarif, motif, validation | prolongation : `periode` étendue dans la même transaction (EX-055) |
| `etats_des_lieux` + `edl_photos` + `edl_dommages` | départ et retour, carburant, km, signature | créés hors ligne (id client), synchronisation idempotente |
| `chauffeurs_missions` | chauffeur, location, trajet, horaires, frais | pas de paie |
| `liste_vigilance` | impayés, sinistres | accès restreint |

### Importations (M4)
| Table | Rôle | Notes |
|---|---|---|
| `fournisseurs` | vendeurs, transitaires, transporteurs | |
| `dossiers_import` | fournisseur, pays, véhicule, client éventuel, étape, budget | contrôle d'âge via `parametres_legaux` (EX-071), à l'import seulement : aucune limite pour revente, achat-vente ni dépôt-vente de véhicules déjà au Sénégal (DEC-011) |
| `import_frais` | composante, montant, devise, taux, date du taux | R-15 |
| `import_etapes` | historique des étapes et dates | visible côté client (EX-072) |

### SAV (M7)
`dossiers_sav`, `interventions`, `garanties`, `entretiens_planifies`, `sinistres`.

### Finances (M9)
| Table | Rôle | Notes |
|---|---|---|
| `paiements` | montant, date, mode, auteur, opération rattachée, référence de transaction | jamais supprimé ; référence unique par concession (EX-064) ; saisie manuelle (montant, référence, capture) puis validation par un responsable (DEC-009, EX-068) |
| `cheques` | numéro, banque, tireur, montant, date d'échéance, statut (reçu, déposé, encaissé, impayé, annulé), paiement rattaché | suivi jusqu'à l'encaissement ; jamais supprimé (EX-065) |
| vue `v_soldes_operations` | par vente ou réservation : prix, acomptes, reliquat restant | acomptes de réservation par Wave ou autre mode (EX-066) |
| `cautions` + `cautions_mouvements` | encaissement, restitution, retenue justifiée | compte séparé des recettes (R-14) ; mode, référence de transaction et session de caisse sur chaque mouvement (EX-069) |
| `echeanciers` + `echeances` | ventes à tempérament, relances | balance âgée (vue) |
| `factures_fournisseurs` + `paiements_fournisseurs` | dettes fournisseurs | |
| `avoirs_fournisseurs` | avoirs reçus | |
| `caisses` + `caisse_sessions` + `caisse_mouvements` | ouverture, clôture, écart justifié | EX-062 |
| `depenses` | catégorie, véhicule ou dossier | |

### Documents (M10) et secrétariat (M8)
`documents` (objet lié, catégorie, confidentialité, version, chemin de stockage), `modeles_documents`, `signatures` ; `appels`, `visites`, `courriers`, `rendez_vous`.

### Vues de pilotage (M12)
Vues SQL (ou vues matérialisées rafraîchies par tâche) : `v_stock`, `v_occupation_location`, `v_marges_vehicules`, `v_creances_agees`, `v_dettes_a_payer`, `v_cautions_detenues`, `v_pipeline`. Le tableau de bord ne lit que ces vues.

## 5. Relations principales

```mermaid
erDiagram
  CONCESSIONS ||--o{ MEMBRES : emploie
  CONCESSIONS ||--o{ VEHICULES : possede
  CONCESSIONS ||--o{ CLIENTS : sert
  CLIENTS ||--o{ VENTES : achete
  CLIENTS ||--o{ LOCATIONS : loue
  VEHICULES ||--o{ LOCATIONS : "loue sans chevauchement"
  VEHICULES ||--o| VENTES : "vendu une fois"
  VENTES ||--o{ FACTURES : facture
  FACTURES ||--o{ AVOIRS : corrige
  FACTURES ||--o{ PAIEMENTS : regle
  LOCATIONS ||--o{ CAUTIONS : garantit
  LOCATIONS ||--o{ ETATS_DES_LIEUX : documente
  DOSSIERS_IMPORT ||--o{ IMPORT_FRAIS : coute
  DOSSIERS_IMPORT ||--o| VEHICULES : produit
  PROSPECTS ||--o| CLIENTS : devient
```
Toutes ces relations sont des clés étrangères composées sur `concession_id`.

## 6. Accès et sécurité
- Rôles applicatifs : `membres.role` + `permissions` ; vérification serveur avant chaque action (R-20), RLS en dernier rempart.
- Client final : rôle `client`, accès limité à ses propres lignes (`clients.user_id = auth.uid()`), jamais aux notes internes.
- Garage partenaire et déposant : rôles restreints à leurs dossiers.
- Stockage : chemin `concession_id/objet/id/fichier`, politique d'accès identique à la table, URL signées courtes (R-03).
- Paiements : aucun webhook ni API de paiement en V1 (DEC-009). Saisie manuelle, référence de transaction unique par concession, validation par un responsable, journal d'audit ; plafond mobile money par transaction lu dans `parametres_legaux` (EX-067).

## 7. Hors ligne mobile
Identifiants générés sur le téléphone (uuid), file locale, envoi idempotent ; le serveur refuse un état des lieux en conflit et l'app le signale (EX-081). Choix de la bibliothèque de synchronisation : BK-003 / BK-006.

## 8. Points ouverts
- Q1 (pile) conditionne `apps/` ; le schéma reste valable pour l'option B (Laravel + Filament).
- Plafond mobile money : 2 000 000 FCFA par transaction directe, déclaré par Moussa (DEC-009), à saisir dans `parametres_legaux` ; à rapprocher de l'instruction BCEAO citée par BK-004 (à confirmer).
- Supabase : intégration repoussée en fin de projet, rôles `anon`/`authenticated`/`service_role` inclus (DEC-010).
- Paramètres légaux : TVA, âge des véhicules importés, mentions de facture (BK-005, classe C).
