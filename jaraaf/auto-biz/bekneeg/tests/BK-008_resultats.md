# BK-008 : résultats du programme de tests (session auto-biz, 2026-12-06)

Programme : `BK-008_outillage.md`. Contrainte de la session : aucune action en ligne, aucune installation, aucun envoi de documents à une API.

| Id | Résultat | Preuve |
|---|---|---|
| OT-01 | OK | les 30 skills du registre `.scratch/skills.md` (ecc:*, anthropic-skills:aegis-conformite-app, seetkat, claude-mem:handoff, modern-web-guidance, frontend-design) figurent dans la liste des skills de la session ; aucune absente |
| OT-02 à OT-04 | non lancés | avis de skills ecc sur ADR-002 et sur la maquette : consomment des jetons sans lever de décision ; à faire dans la session « outillage » prévue par la fiche |
| OT-05 | OK avec réserve | `graphify --version` rend 0.9.51 ; `pip show graphifyy` : Apache-2.0, installé hors venv dans le profil utilisateur (le test prévoyait un venv dédié) ; aucune installation faite par cette session |
| OT-06 à OT-08 | bloqués (ticket C) | le dépôt ne contient que des documents : `/graphify .` enverrait CDC, benchmarks et maquettes à l'API Anthropic avec la clé de l'utilisateur (fiche BK-008), et `graphify claude install` modifie CLAUDE.md et ajoute un crochet |
| OT-09 | OK | `scratch.ps1 validate` : 0 échec, 2 avertissements (criticité 2 non validée par Moussa ; voir la sortie complète) |

Décision J à écrire sur Graphify dans le dépôt réel : en attente du ticket C (envoi des documents à l'API). Aucune modification de `.scratch/skills.md` : fichier protégé, et le registre est déjà conforme (OT-01).
