# auto-biz

Plateforme pour concessionnaire automobile (Sénégal) : site public nouvelle génération, back-office de gestion (parc, ventes, locations, importations, clients, SAV, caisse, créances, dettes, avoirs, documents), application mobile. Conçue pour être réplicable (multi-concession).

**Phase : cadrage (portes G0-G1).** Aucun code applicatif avant « GO codage ».

| Pour… | Lire |
|---|---|
| L'état du projet | `docs/agents/TABLEAU_DE_BORD.md` |
| L'analyse du cahier des charges d'origine | `docs/cadrage/00_ETAPE0_BRIEF.md` |
| Le cahier des charges renforcé | `docs/cadrage/CDC_v2_renforce.md` |
| Le planning et les lots | `docs/cadrage/ROADMAP.md` |
| Les questions aux porteurs | `docs/QUESTIONS_PROPRIETAIRE.md` |
| Les décisions et ADR | `docs/cadrage/DECISIONS.md`, `docs/adr/` |
| Les benchmarks et prompts de recherche | `jaraaf/auto-biz/bekneeg/` |
| Les maquettes | `maquettes/` |
| La méthode | `CLAUDE.md`, `docs/ORCHESTRATEUR.md`, `REVIEW.md` |

Base locale : `docker compose -f infra/docker-compose.yml up -d` (Postgres 17, 127.0.0.1:54329).
Installation sur le poste Mozaïc : `pwsh -File outils\installer-auto-biz.ps1`.
