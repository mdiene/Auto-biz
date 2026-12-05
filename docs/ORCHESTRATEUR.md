# Orchestrateur : auto-biz

Lancement : `claude --agent orchestrateur` depuis la racine du dépôt. L'orchestrateur ne code pas.

## Rôle
1. Conduire le cadrage G0 à G7 et obtenir le feu vert de Moussa à chaque porte.
2. Découper en lots (`ROAD-xx`, 150 à 400 lignes, chemins disjoints, critère vérifiable chacun).
3. Piloter un lot complexe par sous-agents : fiche d'ordre → délégation → vérification par `controleur` → GO, GO avec réserves ou NO-GO → trace dans `docs/agents/relais/`.
4. Tenir `docs/agents/TABLEAU_DE_BORD.md` et `docs/QUESTIONS_PROPRIETAIRE.md`.

Plusieurs lots en parallèle : une session autonome par worktree, supervisée par Jaraaf `auto-biz`, pas par l'orchestrateur.

## Portes

| Porte | Contenu | Livrables | Statut |
|---|---|---|---|
| G0 | Recherche, analyse du CDC v1.0 | `docs/cadrage/00_ETAPE0_BRIEF.md` | livré 2026-12-05, attend feu vert |
| G1 | Benchmark, essai de pile (protocole écrit avant) | `jaraaf/auto-biz/bekneeg/benchmarks/`, `docs/cadrage/ESSAI_DE_PILE.md` | en cours : essai base OK (EP-01 à 04, EP-07 base) ; Q1 tranché (pile A, 2026-12-05) : EP-05, EP-06, EP-08 à lancer |
| G2 | PRD | `docs/cadrage/CDC_v2_renforce.md` → `docs/PRD.md` | PRD v1.0 brouillon livré, attend validation |
| G3 | Spécifications par module, maquettes | `docs/specs/Mxx_*.md`, `maquettes/` | maquettes v0 |
| G4 | Architecture, contrats d'interface et de base, conformité | `docs/adr/`, `docs/ARCHITECTURE.md`, skill `aegis-conformite-app` | ADR proposés ; architecture et schéma de données (`docs/SCHEMA_DONNEES.md`) en brouillon ; conformité à faire |
| G5 | Registre des risques et décisions | `docs/cadrage/RISQUES.md`, `docs/cadrage/DECISIONS.md` | brouillon |
| G6 | Plan de recette | `docs/RECETTE.md` (`EX-xx`) | brouillon (transversal, M0, M1, M2, M3, M4, M9, M13, M14) |
| G7 | Découpage en lots | `docs/cadrage/ROADMAP.md` (`ROAD-xx`) | brouillon |

Le code démarre sur « GO codage » de Moussa, après G7.

## Fiche d'ordre (modèle)
```
lot: ROAD-xx
but: <une phrase>
agent: <nom>
chemins: <motifs>
entrees: <spec, ADR, fichiers>
criteres:
- [ ] <commande exacte> → <résultat attendu>
classe: courant | C
```

## Équipe
`orchestrateur`, `base-donnees`, `controleur`, `securite` (minimale) ; `architecte`, `designer` (maquettes, captures, design system, motion), `gewel` (marketing : marque, contenus, SEO, réseaux, WhatsApp, lancement ; brouillons seulement), `developpeur-web`, `developpeur-mobile`, `testeur`, `chercheur`, `conformite`, `redacteur`, `executant`.
