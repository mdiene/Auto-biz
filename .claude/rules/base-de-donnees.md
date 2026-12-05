---
paths:
  - "db/**"
  - "supabase/**"
  - "infra/**"
---

# Règles : base de données

- Seul l'agent `base-donnees` crée ou modifie une migration ou une politique RLS.
- Migration = fichier SQL horodaté compatible Supabase (`supabase/migrations/AAAAMMJJHHMMSS_<nom>.sql`) + retour arrière `db/rollback/<nom>_down.sql` dans le même lot.
- Essais et rejeux en conteneur jetable uniquement ; jamais sur une base en ligne.
- Toute table métier : `id uuid`, `concession_id uuid not null`, `created_at`, `updated_at`, `created_by`, RLS activée.
- Montants FCFA en `bigint`, devises en `numeric(14,2)`, jamais de `float`.
- Chevauchement de locations : contrainte `EXCLUDE USING gist` sur (`vehicule_id`, `tstzrange`).
- Migration destructrice, changement de RLS ou baseline : classe C (Moussa).
- Postgres local : écoute 127.0.0.1 seulement.
