# Règles de revue : auto-biz

Appliquées par `controleur`, `securite`, `/code-review` et `seetkat`. Un écart sur une règle ci-dessous bloque la fusion.

## Données et isolation
- R-01 Toute table métier porte `concession_id NOT NULL` et une politique RLS ; un test prouve qu'une concession ne lit ni n'écrit les données d'une autre.
- R-02 Aucune requête côté client avec une clé de service. La clé `service_role` ne quitte jamais le serveur.
- R-03 Les documents sensibles (pièces d'identité, permis, contrats, justificatifs) sont dans un stockage privé, servis par URL signée à durée courte. Jamais d'URL publique.
- R-05 Toute relation entre deux tables métier passe par une clé étrangère composée `(concession_id, x_id) → (concession_id, id)` : la RLS ne protège pas les clés étrangères (constat de l'essai de pile du 2026-12-05). Les déclencheurs de contrôle sont `security definer` avec `search_path = ''`. Les tests d'assertion utilisent un code d'erreur distinct de celui du contrôle testé.
- R-04 Données personnelles minimales ; champ de consentement et durée de conservation pour prospects et clients.

## Règles métier (invariants testés)
- R-10 VIN unique par concession lorsqu'il est renseigné.
- R-11 Un véhicule `vendu`, `retire` ou `en_maintenance` n'est ni réservable ni vendable.
- R-12 Deux locations d'un même véhicule ne se chevauchent pas (contrainte d'exclusion Postgres sur la période, pas seulement un contrôle applicatif).
- R-13 Chaque paiement conserve montant, date, mode, auteur et opération rattachée ; il n'est jamais supprimé, seulement annulé avec motif.
- R-14 Les cautions sont dans un compte distinct des recettes ; une retenue sur caution est justifiée.
- R-15 Coût de revient d'import : devise d'origine, taux appliqué, date du taux et frais détaillés conservés.
- R-16 Montants en entiers FCFA (`bigint`), devises étrangères en `numeric(14,2)` ; jamais de `float`.
- R-17 Numérotation des devis, factures, avoirs, reçus et contrats séquentielle par concession, sans trou, non modifiable.
- R-18 Changements de statut importants historisés (table d'événements, auteur, horodatage).
- R-19 Un avoir référence toujours la facture qu'il corrige ; le solde client = factures − avoirs − encaissements.

## Sécurité
- R-20 Autorisation vérifiée côté serveur pour chaque action (consulter, créer, modifier, valider, annuler).
- R-21 Les actions sensibles (validation de paiement, modification de prix, remise au-delà du seuil, clôture de contrat, suppression) exigent le rôle adéquat et sont journalisées.
- R-22 Aucune constante légale ou fiscale en dur (voir `parametres_legaux`).
- R-23 Aucun secret dans le dépôt, les journaux ou les messages d'erreur.

## Qualité
- R-30 Migration livrée avec son retour arrière.
- R-31 Interface accessible WCAG 2.2 AA (contraste, clavier, libellés) ; toute animation respecte `prefers-reduced-motion`.
- R-32 Site public : budget de poids par page et Core Web Vitals vérifiés sur profil mobile 4G lent.
- R-33 Pas de refacto mêlée à un changement de comportement.
