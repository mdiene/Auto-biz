# BK-008 : programme de tests de l'outillage (ECC, Graphify)

Pour : session dédiée « outillage » sur le poste de Moussa, après installation de Tabax. Durée estimée : 1 h 30.
Règle : aucune installation dans une session qui code ; chaque nouvelle dépendance passe en J.

## Objectif
Vérifier que les skills ECC utiles répondent dans le projet et que Graphify produit un graphe exploitable du dossier auto-biz, sans casser la méthode (CLAUDE.md, bloc Tabax, crochets).

## Cas

| Id | Données / commande | Résultat attendu |
|---|---|---|
| OT-01 | Dans Claude Code à la racine du dépôt : lister les skills disponibles et comparer à `.scratch/skills.md` | toutes les skills du registre présentes ; absentes notées dans le HANDOFF |
| OT-02 | `ecc:postgres-patterns` sur `docs/adr/ADR-002_multi-concession.md` | avis sur la RLS par `concession_id`, sans écriture de fichier |
| OT-03 | `ecc:motion-foundations` puis `ecc:motion-patterns` sur `maquettes/site-public/index.html` | liste d'améliorations motion respectant `prefers-reduced-motion` |
| OT-04 | `ecc:accessibility` sur la maquette | rapport WCAG 2.2 ; aucun défaut bloquant non signalé |
| OT-05 | venv dédié ; `pip install graphifyy==<version épinglée>` ; `graphify --help` | commande disponible, version affichée |
| OT-06 | `/graphify .` sur une **copie** du dépôt (`essais/graphify/`) | graphe créé ; liste des fichiers envoyés à l'API notée |
| OT-07 | Question au graphe : « quelles règles métier concernent les cautions ? » | réponse citant REVIEW R-14, CDC M3 et M9 |
| OT-08 | `graphify claude install` sur la copie, puis `git diff` | diff limité à CLAUDE.md (hors bloc `scratch:begin`/`scratch:end`) et au hook ; aucun autre fichier |
| OT-09 | Relancer `scratch.ps1 validate` sur la copie | Tabax toujours valide |

## Critères de réussite
OT-01 à OT-09 verts ; décision J écrite sur l'installation de Graphify dans le dépôt réel (oui / non / avec exclusions) ; `.scratch/skills.md` mis à jour.
