# Registre des skills par étape : auto-biz

Charger chaque skill juste avant son étape. Un skill absent se note dans le HANDOFF, il ne s'imite pas.

| Étape | Skills |
|---|---|
| Cadrage, portes G0-G7 | `mozaic-dev-method`, `analyse-decision-critique`, `aegis-conformite-app` (G4), `ecc:architecture-decision-records`, `ecc:plan-prd` |
| Idées, benchmarks | `bekneeg`, `anthropic-skills:deep-research`, `ecc:market-research`, `ecc:competitive-platform-analysis`, `notebooklm-access` |
| Supervision | `jaraaf` (avec Xamxam, maillon interne de la chaîne Jaraaf, installé sur le poste de Moussa), `mozaic-session-bridge` |
| Lot (toute session qui code) | `scratch-methode` |
| Base de données | `ecc:postgres-patterns`, `ecc:database-migrations`, Supabase agent skills (`npx skills add supabase/agent-skills`, à valider en J) |
| Web (Next.js, si ADR-001 A) | `vercel:react-best-practices`, `ecc:frontend-patterns`, `ecc:nextjs-turbopack`, `modern-web-guidance:modern-web-guidance` |
| Design et motion | `ecc:design-system`, `ecc:frontend-design-direction`, `ecc:motion-foundations`, `ecc:motion-patterns`, `ecc:motion-advanced`, `ecc:make-interfaces-feel-better` |
| Marketing (agent `gewel`) | `anthropic-skills:mozais-marketing-strategy-pmm`, `ecc:brand-voice`, `ecc:brand-discovery`, `ecc:content-engine`, `ecc:marketing-campaign`, `ecc:market-research`, `ecc:seo` |
| Accessibilité, SEO | `ecc:accessibility`, `ecc:frontend-a11y`, `ecc:seo` |
| Mobile (Expo) | `ecc:react-native-patterns` |
| API | `ecc:api-design`, `ecc:backend-patterns`, `ecc:contract-first` |
| Tests | `ecc:tdd-workflow`, `ecc:e2e-testing`, `ecc:browser-qa`, `ecc:verification-loop` |
| Relecture | `/code-review`, `/security-review`, `seetkat` (lots C sur `chemins_c`) |
| Documents | `anthropic-skills:docx`, `anthropic-skills:pdf`, `anthropic-skills:xlsx` |

## ECC (everything-claude-code) : rappel

Les skills `ecc:*` ci-dessus viennent du plugin ECC, déjà disponible. Utiles aussi : `ecc:search-first` (avant d'ajouter une dépendance), `ecc:docker-patterns` (Postgres local), `ecc:security-review`, `ecc:deployment-patterns` (préproduction), `ecc:remotion-video-creation` (vidéos de véhicules, V2).

## À valider (Jaraaf, classe J) : BK-008

| Outil | Usage | Point d'attention |
|---|---|---|
| Graphify (`pip install graphifyy`, skill `/graphify`) | graphe de connaissance du dépôt (CDC, benchmarks, code) interrogé avant Glob/Grep | modifie CLAUDE.md et ajoute un hook ; envoie docs, PDF et images à l'API Anthropic ; tester d'abord sur une copie (`jaraaf/auto-biz/bekneeg/tests/BK-008_outillage.md`) |

Exclus : `ecc:taste*`, `ecc:orch-*`, `ecc:dev-team`, `ecc:devfleet`, `ecc:gan-*`, `ecc:loop-start`, `ecc:continuous-learning*`, `ecc:learn`, `ecc:instinct-*`.
