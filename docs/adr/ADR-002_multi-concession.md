# ADR-002 : multi-concession (multi-tenant)

Statut : **accepté** le 2026-12-05 par Moussa (« Applique default » : Q2 option A). Classe C (RLS) : chaque migration RLS reste un lot C relu.

## Contexte
Moussa veut un système réplicable pour d'autres concessionnaires. Le client pilote a 20-50 véhicules et 5-10 employés ; une cible de 50 concessions reste un petit volume pour Postgres.

## Options
1. **Une base, colonne `concession_id` + RLS** (proposée).
2. Un schéma Postgres par concession.
3. Une base (ou un projet Supabase) par concession.

## Décision proposée
Option 1 :
- Tables `concessions`, `agences`, `membres` (utilisateur × concession × rôle).
- Chaque table métier : `concession_id uuid not null references concessions`, index en tête des index composés.
- RLS : `concession_id = (select concession_id_courante())`, fonction lisant le claim du JWT (Supabase) ou un paramètre de session (local, tests).
- Contraintes d'unicité préfixées par `concession_id` (VIN, numéros de documents).
- Stockage des fichiers : chemin `concession_id/…`, politique d'accès identique.
- Personnalisation (marque blanche) : table `concession_parametres` (logo, couleurs, domaine, modèles PDF).
- Une concession qui exige l'isolement physique pourra passer en option 3 en rejouant les mêmes migrations.

## Vérifié par l'essai de pile (2026-12-05)
EP-03 vert après correction : RLS par claim `concession_id` contrôlé contre `membres` (un claim usurpé ne donne accès à rien), **plus** clés étrangères composées, indispensables car la RLS ne s'applique pas aux contrôles de clés étrangères. Détail : `docs/cadrage/ESSAI_DE_PILE.md`.

## Conséquences
- Test d'étanchéité obligatoire pour chaque table (REVIEW R-01).
- Le super-administrateur plateforme n'a pas d'accès implicite aux données métier.
