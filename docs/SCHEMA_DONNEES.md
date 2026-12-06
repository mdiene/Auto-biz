# Schéma de la base de données : auto-biz (brouillon G4, 2026-12-05)

Statut : **proposé** (modèle logique détaillé). Les migrations SQL seront écrites par l'agent `base-donnees` après « GO codage », lot par lot (ROAD-01, 03, 10, 40, 50, 60…), chacune avec son retour arrière.
Base : PostgreSQL 17 local → Supabase (ADR-001, ADR-003 acceptés le 2026-12-05) ; multi-concession par `concession_id` + RLS (ADR-002 accepté). Vue d'ensemble : `docs/ARCHITECTURE.md`. Essai : `jaraaf/auto-biz/bekneeg/tests/essai-pile-sql/`.
Images des diagrammes : `docs/schema/*.png` (générées depuis ce fichier ; rendu non régénéré après DEC-009 à DEC-011 et BK-014 : les blocs Mermaid de ce fichier font foi).

## Conventions communes (non répétées dans les diagrammes)

- Schéma `app`. Chaque table métier a : `id uuid` (clé primaire), **`concession_id uuid not null`**, `created_at timestamptz`, `created_by uuid`, `updated_at`. RLS activée, politique `concession_id = app.concession_courante()` (R-01).
- Chaque table référencée porte `unique (concession_id, id)` ; **toute clé étrangère entre tables métier est composée** : `(concession_id, x_id) → x(concession_id, id)` (R-05). Les diagrammes montrent `x_id` seulement.
- Montants FCFA : `bigint` (suffixe `_fcfa`). Devises : `numeric(14,2)` + `devise char(3)`. Taux : `numeric(18,8)` + `taux_date` (R-15, R-16).
- Statuts : `text` + `check`. Changement de statut → ligne dans `evenements` (R-18).
- Finances : jamais de suppression ; `annule_le`, `annule_par`, `motif_annulation` (R-13).
- Numéros de documents : `numero text` attribué par `app.prochain_numero()` (table `compteurs`), unique par concession, jamais modifié (R-17).
- Données personnelles : `consentement_le`, `conserver_jusqu_au` sur clients et prospects (R-04). Fichiers sensibles : chemin de stockage privé seulement, jamais d'URL publique (R-03).

## 1. Socle (M0, M11)

```mermaid
erDiagram
  CONCESSIONS ||--|| CONCESSION_PARAMETRES : "a"
  CONCESSIONS ||--o{ AGENCES : "a"
  CONCESSIONS ||--o{ MEMBRES : "emploie"
  MEMBRES }o--o{ AGENCES : "rattache"
  CONCESSIONS ||--o{ PERMISSIONS : "definit"
  MEMBRES ||--o{ VALIDATIONS : "demande ou valide"
  CONCESSIONS ||--o{ EVENEMENTS : "journalise"
  CONCESSIONS ||--o{ COMPTEURS : "numerote"
  CONCESSIONS ||--o{ PARAMETRES_LEGAUX : "applique"
  CONCESSIONS ||--o{ DEVISES_TAUX : "saisit"
  CONCESSIONS {
    uuid id PK
    text nom
    text slug UK
    text statut "active, suspendue"
  }
  CONCESSION_PARAMETRES {
    uuid concession_id PK
    text logo_chemin
    text couleurs
    text domaine
    text fuseau "Africa/Dakar"
    bigint seuil_remise_fcfa
    numeric seuil_remise_pct
  }
  AGENCES {
    uuid id PK
    text nom
    text ville
    text telephone
  }
  MEMBRES {
    uuid user_id PK "auth.users"
    uuid concession_id PK
    text role "direction, commercial, location, import, sav, comptable, secretaire, chauffeur, client"
    text statut "actif, suspendu"
    boolean deux_facteurs
  }
  PERMISSIONS {
    uuid id PK
    text role
    text module "M1 a M14"
    text action "consulter, creer, modifier, valider, annuler"
    boolean autorise
  }
  VALIDATIONS {
    uuid id PK
    text objet_type
    uuid objet_id
    text motif "remise, annulation, retenue_caution"
    uuid demandeur_id
    uuid valideur_id
    text statut "en_attente, acceptee, refusee"
  }
  EVENEMENTS {
    bigint id PK
    text objet_type
    uuid objet_id
    text action
    jsonb avant
    jsonb apres
    uuid auteur_id
    timestamptz le "insertion seule"
  }
  COMPTEURS {
    text type PK "DEV, FAC, AV, REC, CTR, IMP"
    int annee PK
    int dernier "verrou de ligne"
  }
  PARAMETRES_LEGAUX {
    uuid id PK
    text cle "tva, age_max_import, plafond_mobile_money_fcfa..."
    text valeur
    text source "obligatoire"
    date date_effet
    text decide_par
    boolean a_confirmer
  }
  DEVISES_TAUX {
    uuid id PK
    char devise
    numeric taux_fcfa
    date taux_date
    text source
  }
```

## 2. Parc automobile (M1)

```mermaid
erDiagram
  VEHICULES ||--o{ VEHICULE_MEDIAS : "illustre"
  VEHICULES ||--o{ VEHICULE_DEFAUTS : "montre"
  VEHICULES ||--o{ INSPECTIONS : "controle"
  INSPECTIONS ||--o{ INSPECTION_POINTS : "detaille"
  VEHICULES ||--o{ VEHICULE_ECHEANCES : "expire"
  VEHICULES ||--o{ VEHICULE_COUTS : "coute"
  VEHICULES ||--o| DEPOTS_VENTE : "mandat"
  DEPOTS_VENTE ||--o{ REVERSEMENTS_DEPOSANTS : "reverse au deposant"
  VEHICULE_MEDIAS ||--o{ VEHICULE_MEDIAS : "derive_de"
  VEHICULES {
    uuid id PK
    uuid agence_id FK
    text vin "unique par concession si renseigne"
    text immatriculation
    text marque
    text modele
    int annee
    int kilometrage
    text carburant
    text boite
    text couleur
    text usage "vente, location, les_deux"
    text categorie_location
    text provenance "achat_local, import, depot_vente, reprise"
    text regime_fiscal_code "cle vers parametres_legaux ; valeurs et regles a confirmer (Q14, classe C), aucune valeur en dur"
    text statut "en_preparation, disponible, reserve, en_location, en_maintenance, vendu, retire"
    bigint prix_achat_fcfa
    bigint prix_vente_fcfa
    boolean publie_site
  }
  VEHICULE_MEDIAS {
    uuid id PK
    uuid vehicule_id FK
    text type "original, detoure, miniature, video, vue360"
    uuid derive_de FK
    text chemin "stockage prive"
    int ordre
    boolean principale
    text statut_validation
  }
  VEHICULE_DEFAUTS {
    uuid id PK
    uuid vehicule_id FK
    numeric pos_x
    numeric pos_y
    text gravite "leger, moyen, important"
    text description
    uuid media_id FK
  }
  INSPECTIONS {
    uuid id PK
    uuid vehicule_id FK
    date le
    int points_conformes
    int points_total
    uuid controleur_id
    boolean publiee
  }
  INSPECTION_POINTS {
    uuid id PK
    uuid inspection_id FK
    text categorie
    text point
    text resultat
  }
  VEHICULE_ECHEANCES {
    uuid id PK
    uuid vehicule_id FK
    text type "assurance, visite_technique, vignette, carte_grise"
    date expire_le
  }
  VEHICULE_COUTS {
    uuid id PK
    uuid vehicule_id FK
    text type "acquisition, import, preparation, entretien, sinistre"
    bigint montant_fcfa
    uuid source_id "dossier import, SAV..."
  }
  DEPOTS_VENTE {
    uuid id PK
    uuid vehicule_id FK
    uuid deposant_client_id FK
    bigint prix_plancher_fcfa
    numeric commission_pct "fixee par la concession"
    date mandat_jusqu_au
  }
  REVERSEMENTS_DEPOSANTS {
    uuid id PK
    uuid depot_vente_id FK
    uuid vente_id FK
    bigint prix_vente_fcfa
    bigint commission_fcfa "seul chiffre d'affaires de la concession"
    bigint reverse_fcfa "prix - commission, check"
    date paye_le "NULL = a reverser"
    timestamptz annule_le "jamais supprime, R-13"
  }
```

## 3. Clients et prospection (M5, M6)

```mermaid
erDiagram
  CLIENTS ||--o{ CLIENT_PIECES : "fournit"
  PROSPECTS }o--o| CLIENTS : "devient"
  PROSPECTS }o--o| VEHICULES : "interesse par"
  CLIENTS ||--o{ INTERACTIONS : "historique"
  PROSPECTS ||--o{ INTERACTIONS : "historique"
  PROSPECTS ||--o{ TACHES : "relance"
  CLIENTS {
    uuid id PK
    text type "particulier, entreprise"
    text nom
    text telephone "+221, cle de doublon"
    text email
    text pays_residence
    uuid commercial_id
    uuid user_id "espace client"
    timestamptz consentement_le
    date conserver_jusqu_au
  }
  CLIENT_PIECES {
    uuid id PK
    uuid client_id FK
    text type "cni, passeport, permis"
    text numero
    date expire_le
    text chemin "stockage prive"
  }
  PROSPECTS {
    uuid id PK
    text source "site, whatsapp, telephone, visite"
    text besoin "achat, location, import, reprise"
    bigint budget_fcfa
    text etape "nouveau, contacte, interesse, negociation, converti, perdu"
    uuid responsable_id "obligatoire si actif"
    date prochaine_action_le "obligatoire si actif"
    text motif_perte
    uuid client_id FK
    uuid vehicule_id FK
    timestamptz consentement_le
  }
  INTERACTIONS {
    uuid id PK
    text canal "appel, whatsapp, visite, email, note"
    uuid client_id FK
    uuid prospect_id FK
    text resume
    uuid auteur_id
  }
  TACHES {
    uuid id PK
    text titre
    date echeance
    uuid assigne_id
    text statut
  }
```

## 4. Ventes, factures et avoirs (M2)

```mermaid
erDiagram
  CLIENTS ||--o{ DEVIS : "recoit"
  DEVIS ||--o{ DEVIS_LIGNES : "contient"
  DEVIS ||--o| VENTES : "aboutit"
  VEHICULES ||--o| VENTES : "vendu une fois"
  VENTES ||--o| REPRISES : "inclut"
  REPRISES ||--|| VEHICULES : "cree"
  VENTES ||--o{ FACTURES : "facture"
  FACTURES ||--o{ FACTURE_LIGNES : "contient"
  FACTURES ||--o{ AVOIRS : "corrigee par"
  AVOIRS ||--o{ AVOIR_LIGNES : "contient"
  VENTES ||--o| DOSSIERS_FINANCEMENT : "finance"
  DEVIS {
    uuid id PK
    text numero "DEV-2026-00001"
    uuid client_id FK
    uuid vehicule_id FK
    bigint total_fcfa
    bigint remise_fcfa
    uuid validation_id FK "si remise au-dela du seuil"
    date valide_jusqu_au
    text statut
  }
  DEVIS_LIGNES {
    uuid id PK
    uuid devis_id FK
    text libelle
    bigint montant_fcfa
  }
  VENTES {
    uuid id PK
    uuid client_id FK
    uuid vehicule_id FK
    uuid devis_id FK
    uuid commercial_id
    text etape "reservation, paiement, contrat, livraison, livree"
    date reservation_expire_le
    date livree_le
    int km_livraison
  }
  REPRISES {
    uuid id PK
    uuid vente_id FK
    uuid vehicule_cree_id FK "entre au parc en preparation"
    bigint estimation_fcfa
    bigint offre_ferme_fcfa
    date offre_valable_jusqu_au
  }
  FACTURES {
    uuid id PK
    text numero "FAC-, immuable"
    uuid client_id FK
    uuid vente_id FK
    uuid location_id FK
    bigint total_fcfa
    date emise_le
  }
  FACTURE_LIGNES {
    uuid id PK
    uuid facture_id FK
    text libelle
    bigint montant_fcfa
    uuid parametre_legal_id FK "taxe eventuelle"
  }
  AVOIRS {
    uuid id PK
    text numero "AV-"
    uuid facture_id FK "obligatoire, R-19"
    bigint total_fcfa
    text motif
  }
  AVOIR_LIGNES {
    uuid id PK
    uuid avoir_id FK
    text libelle
    bigint montant_fcfa
  }
  DOSSIERS_FINANCEMENT {
    uuid id PK
    uuid vente_id FK
    text partenaire
    text statut "statut seulement, aucun taux calcule"
  }
```

## 5. Locations et cautions (M3)

```mermaid
erDiagram
  TARIFS_LOCATION ||--o{ LOCATIONS : "tarife"
  CLIENTS ||--o{ LOCATIONS : "loue"
  VEHICULES ||--o{ LOCATIONS : "sans chevauchement"
  LOCATIONS ||--o{ LOCATION_AVENANTS : "prolonge"
  LOCATIONS ||--o{ ETATS_DES_LIEUX : "depart et retour"
  ETATS_DES_LIEUX ||--o{ EDL_PHOTOS : "8 angles"
  ETATS_DES_LIEUX ||--o{ EDL_DOMMAGES : "releve"
  LOCATIONS ||--o{ CHAUFFEURS_MISSIONS : "avec chauffeur"
  LOCATIONS ||--o| CAUTIONS : "garantie"
  CAUTIONS ||--o{ CAUTIONS_MOUVEMENTS : "encaisse, restitue, retient"
  CLIENTS ||--o| LISTE_VIGILANCE : "signale"
  TARIFS_LOCATION {
    uuid id PK
    text categorie
    text formule "jour, semaine, mois, week_end, aeroport, evenement, interieur"
    text saison
    bigint prix_fcfa
    int km_inclus
    bigint prix_km_sup_fcfa
    bigint chauffeur_jour_fcfa
  }
  LOCATIONS {
    uuid id PK
    text numero "CTR-"
    uuid client_id FK
    uuid vehicule_id FK
    uuid tarif_id FK
    tstzrange periode "EXCLUDE gist hors annulee"
    boolean avec_chauffeur
    bigint montant_fcfa
    text statut "option, confirmee, en_cours, terminee, annulee"
  }
  LOCATION_AVENANTS {
    uuid id PK
    uuid location_id FK
    timestamptz ancienne_fin
    timestamptz nouvelle_fin "locations.periode etendue dans la meme transaction"
    uuid tarif_id FK "nouvelle formule eventuelle (jour vers semaine)"
    text motif
    uuid valide_par "membre responsable"
  }
  ETATS_DES_LIEUX {
    uuid id PK "genere sur le telephone"
    uuid location_id FK
    text moment "depart, retour"
    int kilometrage
    int carburant_huitiemes
    text signature_chemin
    timestamptz realise_le
    timestamptz synchronise_le
  }
  EDL_PHOTOS {
    uuid id PK
    uuid edl_id FK
    text angle
    text chemin
  }
  EDL_DOMMAGES {
    uuid id PK
    uuid edl_id FK
    numeric pos_x
    numeric pos_y
    text description
    boolean nouveau "difference depart-retour"
  }
  CHAUFFEURS_MISSIONS {
    uuid id PK
    uuid location_id FK
    uuid chauffeur_id "membre"
    text trajet
    timestamptz debut
    timestamptz fin
    bigint frais_fcfa "pas de paie"
  }
  CAUTIONS {
    uuid id PK
    uuid location_id FK
    bigint montant_fcfa
    text statut "detenue, restituee, retenue_partielle"
    text compte "distinct des recettes, R-14"
  }
  CAUTIONS_MOUVEMENTS {
    uuid id PK
    uuid caution_id FK
    text type "encaissement, restitution, retenue"
    bigint montant_fcfa
    text mode "especes, virement, cheque, mobile_money"
    text reference_transaction "unique avec celles de paiements, voir references_transactions"
    uuid caisse_session_id FK "V1 : rapprochement de caisse, jamais une recette"
    text justification "obligatoire si retenue"
    uuid validation_id FK
  }
  LISTE_VIGILANCE {
    uuid id PK
    uuid client_id FK
    text motif "impaye, sinistre"
    text acces "restreint"
  }
```

## 6. Importations et SAV (M4, M7)

```mermaid
erDiagram
  FOURNISSEURS ||--o{ DOSSIERS_IMPORT : "vend ou transporte"
  DOSSIERS_IMPORT ||--o{ IMPORT_FRAIS : "coute"
  DOSSIERS_IMPORT ||--o{ IMPORT_ETAPES : "avance"
  DOSSIERS_IMPORT ||--o| VEHICULES : "produit"
  CLIENTS ||--o{ DOSSIERS_IMPORT : "commande"
  VEHICULES ||--o{ DOSSIERS_SAV : "concerne"
  DOSSIERS_SAV ||--o{ INTERVENTIONS : "traite"
  VEHICULES ||--o{ GARANTIES : "couvre"
  LOCATIONS ||--o{ SINISTRES : "declare"
  FOURNISSEURS {
    uuid id PK
    text type "vendeur, transitaire, transporteur, garage"
    text nom
    text pays
  }
  DOSSIERS_IMPORT {
    uuid id PK
    text numero "IMP-"
    uuid fournisseur_id FK
    uuid client_id FK "import a la demande"
    uuid vehicule_id FK
    text pays_origine
    int annee_vehicule "seul controle d'age du schema, via parametres_legaux (DEC-011)"
    text etape "commande, preparation, expedie, en_transit, arrive_port, dedouanement, receptionne, annule"
    text conteneur
    text connaissement
    date arrivee_estimee
    bigint budget_fcfa
  }
  IMPORT_FRAIS {
    uuid id PK
    uuid dossier_id FK
    text composante "achat, inspection, transport, fret, assurance, transit, douane, immatriculation"
    numeric montant_devise
    char devise
    numeric taux
    date taux_date
    bigint montant_fcfa
  }
  IMPORT_ETAPES {
    uuid id PK
    uuid dossier_id FK
    text etape
    timestamptz le
    text note_client "visible par le client"
  }
  DOSSIERS_SAV {
    uuid id PK
    uuid vehicule_id FK
    uuid client_id FK
    text priorite
    text statut "nouveau, en_cours, attente_pieces, resolu"
    uuid garage_id FK "fournisseur garage"
  }
  INTERVENTIONS {
    uuid id PK
    uuid dossier_id FK
    text description
    bigint cout_fcfa
    uuid technicien_id
  }
  GARANTIES {
    uuid id PK
    uuid vehicule_id FK
    date jusqu_au
    int km_max
  }
  SINISTRES {
    uuid id PK
    uuid location_id FK
    bigint franchise_fcfa
    bigint refacture_fcfa
    text statut_assureur
  }
```

## 7. Finances (M9)

```mermaid
erDiagram
  CLIENTS ||--o{ PAIEMENTS : "regle"
  FACTURES ||--o{ PAIEMENTS : "soldee par"
  CAISSE_SESSIONS ||--o{ PAIEMENTS : "encaisse en especes"
  PAIEMENTS ||--o| CHEQUES : "rattache"
  DOCUMENTS ||--o{ PAIEMENTS : "capture"
  CAISSES ||--o{ CAISSE_SESSIONS : "ouvre et clot"
  CAISSE_SESSIONS ||--o{ CAISSE_MOUVEMENTS : "enregistre"
  VENTES ||--o| ECHEANCIERS : "a temperament"
  ECHEANCIERS ||--o{ ECHEANCES : "planifie"
  FOURNISSEURS ||--o{ FACTURES_FOURNISSEURS : "facture"
  FACTURES_FOURNISSEURS ||--o{ PAIEMENTS_FOURNISSEURS : "reglee par"
  FACTURES_FOURNISSEURS ||--o{ AVOIRS_FOURNISSEURS : "corrigee par"
  PAIEMENTS {
    uuid id PK
    text numero "REC-"
    uuid client_id FK
    uuid facture_id FK
    text objet_type "vente, location, import, sav"
    uuid objet_id
    bigint montant_fcfa
    text mode "especes, virement, cheque, wave, orange_money, free_money"
    text reference_transaction "saisie a la main, unique par concession"
    uuid capture_document_id FK "DOCUMENTS : capture ou justificatif"
    date paye_le
    uuid saisi_par
    uuid valide_par "responsable, different de saisi_par"
    timestamptz valide_le "NULL = ne compte pas encore"
    timestamptz annule_le "jamais supprime"
    text motif_annulation
  }
  CHEQUES {
    uuid id PK
    text numero
    text banque
    text tireur
    bigint montant_fcfa
    date echeance_le
    text statut "recu, depose, encaisse, impaye, annule"
    uuid paiement_id FK "paiement rattache"
  }
  CAISSES {
    uuid id PK
    uuid agence_id FK
    text nom
  }
  CAISSE_SESSIONS {
    uuid id PK
    uuid caisse_id FK
    timestamptz ouverte_le
    timestamptz close_le
    bigint theorique_fcfa
    bigint compte_fcfa
    text justification_ecart "obligatoire si ecart"
  }
  CAISSE_MOUVEMENTS {
    uuid id PK
    uuid session_id FK
    text sens "entree, sortie"
    bigint montant_fcfa
    text motif
  }
  ECHEANCIERS {
    uuid id PK
    uuid vente_id FK
    bigint total_fcfa
  }
  ECHEANCES {
    uuid id PK
    uuid echeancier_id FK
    date due_le
    bigint montant_fcfa
    text statut "a_venir, payee, en_retard"
  }
  FACTURES_FOURNISSEURS {
    uuid id PK
    uuid fournisseur_id FK
    uuid dossier_import_id FK
    numeric montant_devise
    char devise
    bigint montant_fcfa
    date echeance
  }
  PAIEMENTS_FOURNISSEURS {
    uuid id PK
    uuid facture_fournisseur_id FK
    bigint montant_fcfa
    date paye_le
  }
  AVOIRS_FOURNISSEURS {
    uuid id PK
    uuid facture_fournisseur_id FK
    bigint montant_fcfa
  }
```

Règles de paiement (DEC-009, EX-065 à EX-068) :
- Aucun webhook ni API de paiement : le paiement est saisi à la main (montant, mode, `reference_transaction`, capture liée à `documents`) par `saisi_par`, puis validé par un responsable (`valide_par`, `valide_le`). Tant que `valide_le` est nul, il ne compte ni dans les soldes ni dans la caisse. Jamais supprimé : annulation tracée (`annule_le`, `annule_par`, `motif_annulation`).
- `cheques` : changement de `statut` journalisé dans `evenements` (`objet_type = 'cheque'`, R-18) ; jamais supprimé ; clé étrangère composée `(concession_id, paiement_id) → paiements(concession_id, id)` (R-05). RLS comme les autres tables métier (R-01).
- Plafond mobile money par transaction : aucune constante dans le schéma ni le code. Clé `plafond_mobile_money_fcfa` de `parametres_legaux` (valeur `2000000` FCFA déclarée par Moussa, source « Moussa », `decide_par` = Moussa, `a_confirmer` = vrai, `date_effet` renseignée). Le contrôle de saisie lit cette clé pour les modes `wave`, `orange_money`, `free_money`.
- Vue `v_soldes_operations` (`security_invoker`, filtrée par RLS) : une ligne par vente ou réservation avec `prix_fcfa`, `acomptes_valides_fcfa` (somme des `paiements` validés et non annulés, `bigint`), `reliquat_fcfa` = prix − acomptes validés. Les acomptes de réservation (Wave ou autre mode) y comptent dès leur validation (EX-066).

Dépenses : `depenses` (catégorie, montant_fcfa, véhicule ou dossier lié, justificatif). Vues de pilotage (M12) : `v_stock`, `v_occupation_location`, `v_marges_vehicules`, `v_creances_agees` (0-30, 31-60, 61-90, +90 jours), `v_dettes_a_payer`, `v_cautions_detenues`, `v_pipeline`, `v_solde_client` (factures − avoirs − encaissements, R-19).

## 8. Documents et secrétariat (M8, M10)

```mermaid
erDiagram
  MODELES_DOCUMENTS ||--o{ DOCUMENTS : "genere"
  DOCUMENTS ||--o{ SIGNATURES : "signe"
  CLIENTS ||--o{ RENDEZ_VOUS : "prend"
  DOCUMENTS {
    uuid id PK
    text objet_type "vehicule, client, vente, location, import, sav"
    uuid objet_id
    text categorie
    text confidentialite "standard, restreint"
    int version
    text chemin "stockage prive, URL signee courte"
    date expire_le
  }
  MODELES_DOCUMENTS {
    uuid id PK
    text type "devis, facture, avoir, recu, contrat, edl"
    int version
    text contenu
  }
  SIGNATURES {
    uuid id PK
    uuid document_id FK
    text methode "tactile, lien_otp"
    text signataire
    timestamptz signe_le
  }
  RENDEZ_VOUS {
    uuid id PK
    uuid client_id FK
    text motif "essai, visite, expertise_reprise"
    timestamptz le
    uuid membre_id
  }
```

Secrétariat aussi : `appels`, `visites`, `courriers` (numéro de registre, sens, expéditeur, pièce jointe).

## Contraintes clés

| Règle | Mise en œuvre | Preuve |
|---|---|---|
| R-01, R-05 étanchéité | RLS + clés étrangères composées | EP-03 (essai du 2026-12-05) |
| R-10 VIN unique | `unique (concession_id, vin) where vin is not null` | EP-03 |
| R-11 véhicule non louable | déclencheur `security definer` sur `locations` | EP-03 |
| R-12 pas de chevauchement | `exclude using gist (vehicule_id with =, periode with &&) where (statut <> 'annulee')` | EP-04 |
| R-17 numérotation | `compteurs` + verrou de ligne | EP-07 (20 créations concurrentes) |
| R-13 paiement jamais supprimé | pas de droit `delete` ; annulation tracée | à tester (ROAD-50a) |
| EX-064 référence de transaction | `unique (concession_id, reference_transaction) where reference_transaction is not null` | à tester (ROAD-50a) |
| EX-068 paiement compté après validation | `v_soldes_operations` ne somme que `valide_le is not null and annule_le is null` ; `check (valide_par <> saisi_par)` | à tester (ROAD-50a) |
| EX-065 chèque | `check (statut in (...))`, FK composée vers `paiements`, statut journalisé, pas de droit `delete` | à tester (ROAD-50b) |
| EX-067 plafond mobile money | lu dans `parametres_legaux` (`plafond_mobile_money_fcfa`), jamais en constante | à tester (ROAD-50a) |
| BK-014 reversement | `check (reverse_fcfa = prix_vente_fcfa - commission_fcfa)` ; `v_marges_vehicules` ne compte que `commission_fcfa` pour un véhicule `provenance = depot_vente` | à tester (ROAD-13) |
| BK-014 prolongation | `location_avenants` + extension de `locations.periode` dans la même transaction : la contrainte R-12 reste seule garante, une prolongation qui chevauche échoue | à tester (ROAD-41) |
| BK-014 référence unique paiements et cautions | table `references_transactions (concession_id, reference, source_type, source_id)` avec `unique (concession_id, reference)`, alimentée par `paiements` et `cautions_mouvements` ; une clé unique ne traverse pas deux tables (proposition à valider par `base-donnees`) | à tester (ROAD-50a) |
| BK-014 caution hors recettes | `cautions_mouvements` n'entre jamais dans les recettes ni dans `v_marges_vehicules` (R-14) ; elle apparaît au rapprochement de caisse via `caisse_session_id` | à tester (ROAD-50b) |
| BK-014 régime fiscal | `vehicules.regime_fiscal_code` référence `parametres_legaux` ; contrainte de clé étrangère, aucune liste de valeurs dans le schéma ; règles de calcul à confirmer (Q14) | à tester (ROAD-10, ROAD-31) |
| DEC-011 âge | contrôle sur `dossiers_import` seulement ; aucune contrainte d'âge sur `vehicules` (occasion, dépôt-vente, revente) | à tester (ROAD-10) |

Report de la V1 (décision de Moussa, BK-014) : `location_vehicules` (plusieurs véhicules sur un contrat) n'est pas au schéma du MVP ni de ROAD-40 ; `locations.vehicule_id` reste unique. Si la V1 l'introduit, la contrainte d'exclusion passera sur `location_vehicules` et `locations` deviendra le contrat.

Volume : environ 75 tables et 8 vues pour la V1 complète ; le MVP (M0, M1, M5 min., M2, M6, M13) en utilise une trentaine.
