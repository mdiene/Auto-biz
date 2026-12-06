# ADR-001, amendement 1 : ajustements issus du benchmark BK-003

Statut : **accepté** le 2026-12-06 : points 1 et 4 par Jaraaf (ticket T-20261206-1700-adr001-amendement-veille, réponse A) ; points 2 et 3 (RLS locale, test de garde) par Moussa (ticket T-20261206-1705-rls-local-compat-et-test-garde, réponse A). Proposé le 2026-12-06 (lot BK-003). Source : `jaraaf/auto-biz/bekneeg/benchmarks/BK-003_pile-technique.md` (§5, §9).

## Décision proposée (option A confirmée)
1. **Filament** : la mention « Filament v4 » de l'option B devient « Filament v4 ou v5 » (v5 existe ; v4 reste supporté jusqu'au 2027-01-15, à confirmer). Aucun effet sur l'option A.
2. **Développement local** (touche la RLS, C) : Postgres 17 nu en Docker plus un fichier de compatibilité versionné (`packages/db/compat/00_compat_auth.sql`, issu de `essai-pile-sql/00_compat_auth.sql`) qui crée les rôles `anon`, `authenticated`, `service_role` et un `auth.uid()` factice. Il n'est jamais envoyé vers Supabase. Alternative écartée pour l'instant : `supabase start` (plus fidèle, plus lourd ; DEC-010 repousse Supabase). Les rôles réels sont traités à l'intégration Supabase.
3. **Test de garde RLS** (touche la RLS, C) : un test automatisé qui échoue si une table du schéma `public` n'a pas la RLS activée ou si `anon` peut y lire ou écrire. Il rejoint la porte de chaque lot de migration.
4. **Veille Next.js** : une mise à jour de correctifs par mois (version de sécurité mensuelle annoncée), versions épinglées, comptée dans la charge de maintenance.

## Hors amendement (suivis ailleurs)
Hors ligne mobile (PowerSync ou file d'envoi simple) : BK-006. Choix des bibliothèques de motion : BK-009 (ADR-007). Hébergement et coûts : tarifs à confirmer à la date de décision, après DEC-010.

## Conséquences
Aucune dépendance nouvelle au sens du projet : le fichier de compatibilité est du SQL maison. Le test de garde (point 3) prépare ROAD-01.
