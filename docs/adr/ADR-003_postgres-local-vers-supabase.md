# ADR-003 : Postgres local (Docker) puis Supabase

Statut : **accepté** le 2026-12-05 par Moussa (conséquence de Q1 option A, « Applique default »).

## Contexte
Développement sur le Docker Postgres de Moussa ; production sur Supabase. La veille web signale que la RLS et les rôles ne se migrent pas correctement par un simple `pg_dump` : il faut des migrations versionnées, pas une copie de base.

## Options
1. **Migrations SQL au format Supabase, rejouées sur un Postgres Docker simple** (proposée), avec un petit schéma de compatibilité local (`auth.uid()`, `auth.jwt()`, rôles `anon`, `authenticated`, `service_role`).
2. Pile locale Supabase complète (`supabase start`, plusieurs conteneurs).
3. ORM qui génère les migrations (Prisma, Drizzle) puis export vers Supabase.

## Décision proposée
Option 1 pour le quotidien (léger, 127.0.0.1, conforme au souhait de Moussa), option 2 dans la CI et avant chaque mise en préproduction pour tester Auth et Storage réels. Les migrations restent la source de vérité (`supabase/migrations/`), chacune avec son retour arrière (`db/rollback/`). Un ORM peut servir à typer les requêtes, mais il ne génère pas le schéma.

## Conséquences
- `infra/docker-compose.yml` : Postgres 17 sur 127.0.0.1:54329, avec l'extension `btree_gist` (exclusion des chevauchements).
- `db/compat/supabase_auth_shim.sql` (local et tests seulement, jamais poussé vers Supabase).
- Passage en ligne : `supabase db push` lancé par Moussa (action en ligne, classe C).
- Sauvegardes : export SQL quotidien chiffré, indépendant du fournisseur.
