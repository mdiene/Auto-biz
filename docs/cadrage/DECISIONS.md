# Registre des décisions : auto-biz

Statuts : proposé · accepté (date + décideur) · refusé · remplacé. Seules les décisions acceptées s'appliquent.

| Id | Sujet | Proposition | Statut | Décideur | Réf. |
|---|---|---|---|---|---|
| DEC-001 | Réutiliser l'ossature du CDC v1.0 et la renforcer plutôt que la réécrire | CDC v2 en couches [v1]/[+]/[≠] | proposé | Moussa | `CDC_v2_renforce.md` |
| DEC-002 | Ajouter M0 socle, M13 site public, M14 mobile, M15 intégrations ; étendre M9 (créances, dettes, avoirs) | oui | proposé | Moussa + porteurs | GAP-01, 03, 04, 07 |
| DEC-003 | Ordre des modules : M0 → M5 minimal → M1 → M13 → M2 → … | oui | proposé | Moussa | GAP-02 |
| DEC-004 | Paie et déclarations sociales hors périmètre | oui | proposé | Moussa | GAP-17 |
| DEC-005 | Aucune 3D temps réel lourde en V1 sur le site ; 360° par photos | oui | proposé | Moussa | BK-001 |
| DEC-006 | CRM : module intégré inspiré de Twenty (UX), plutôt qu'un CRM AGPL séparé | option B de BK-007 | proposé | Jaraaf (J), Moussa si AGPL | `jaraaf/auto-biz/bekneeg/idees/BK-007.md` |
| DEC-007 | Graphify : tester sur une copie avant toute installation dans le dépôt | programme BK-008 | proposé | Jaraaf (J) | `jaraaf/auto-biz/bekneeg/tests/BK-008_outillage.md` |
| ADR-001 | Pile technique | TypeScript : Next.js + Expo + Postgres/Supabase | accepté 2026-12-05 | Moussa (défaut Q1) | `docs/adr/ADR-001_pile-technique.md` |
| ADR-002 | Multi-concession (multi-tenant) | colonne `concession_id` + RLS, une base partagée | accepté 2026-12-05 | Moussa (défaut Q2) | `docs/adr/ADR-002_multi-concession.md` |
| ADR-003 | Base locale et migration vers Supabase | migrations SQL Supabase rejouées sur Postgres Docker local | accepté 2026-12-05 | Moussa (suite de Q1) | `docs/adr/ADR-003_postgres-local-vers-supabase.md` |
| DEC-008 | Réponses par défaut aux questions Q1 à Q16 | « Applique default » | accepté 2026-12-05 | Moussa | `docs/QUESTIONS_PROPRIETAIRE.md` |
