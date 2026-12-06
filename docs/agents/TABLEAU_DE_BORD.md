# Tableau de bord : auto-biz

Mis à jour : 2026-12-06 (bilan de projet).

## État
- Porte courante : **G4 faite (brouillon)**, en attente de validation par Moussa avant G5. Aucun code produit.
- Décisions : réponses par défaut Q1 à Q16 adoptées (DEC-008) ; ADR-001 à ADR-003 acceptés.
- Trousse Tabax : installée sur le poste (`.claude/settings*.json`, `.scratch/`, `.xamxam/`) mais non commitée ; commande de vérification rapide et carte Xamxam à renseigner.
- Trousse Tabax : non installée (conteneur cloud sans PowerShell ni `C:\IT-Mozaic`). À faire par Moussa sur son poste.

## Fait
- [x] Lecture et analyse du CDC v1.0 (17 pages, 12 modules) → `docs/cadrage/00_ETAPE0_BRIEF.md`
- [x] CDC renforcé v2.0 (brouillon) → `docs/cadrage/CDC_v2_renforce.md`
- [x] Planning et lots `ROAD-` (brouillon) → `docs/cadrage/ROADMAP.md`
- [x] Décisions et ADR proposés → `docs/cadrage/DECISIONS.md`, `docs/adr/`
- [x] Risques → `docs/cadrage/RISQUES.md`
- [x] Bëkk-néeg : fiches de benchmark BK-001 à BK-006 et leurs prompts (Claude, NotebookLM, Gemini, Perplexity)
- [x] Veille web préliminaire → `jaraaf/auto-biz/bekneeg/benchmarks/BK-001_veille-web-preliminaire.md`
- [x] Protocole d'essai de pile → `docs/cadrage/ESSAI_DE_PILE.md` ; Postgres local → `infra/docker-compose.yml`
- [x] Maquette v0 du site public → `maquettes/site-public/index.html` (testée 1440 px / 390 px, mouvement réduit)
- [x] Bëkk-néeg, demandes de Moussa du 2026-12-05 : BK-007 CRM open source (Twenty), BK-008 outillage ECC + Graphify (programme de tests), BK-009 motion design et outils visuels, BK-010 marketing et lancement
- [x] Essai de pile, partie base (G1) : EP-01 à EP-04 et numérotation EP-07 verts sur Postgres 16 jetable ; **faille d'isolation trouvée et corrigée** (clés étrangères composées, R-05) → `docs/cadrage/ESSAI_DE_PILE.md`
- [x] Plan de recette brouillon (G6), 44 critères `EX-` → `docs/RECETTE.md`
- [x] Agent `gewel` (marketing) ajouté à l'équipe → `docs/agents/definitions/gewel.md`
- [x] PRD v1.0 (G2, brouillon) → `docs/PRD.md`
- [x] Architecture et modèle de données logique (G4, brouillon, ~70 tables par module, clés composées) → `docs/ARCHITECTURE.md`
- [x] Maquettes v0 des fonctionnalités et captures par l'agent designer → `maquettes/index.html`, `maquettes/captures/`

- [x] G4 : schéma de données détaillé par domaine, 8 diagrammes → `docs/schema/`, `docs/SCHEMA_DONNEES.md`
- [x] Cadrage : réponses par défaut Q1 à Q16 adoptées (DEC-008), ADR-001 à 003 acceptés → `docs/adr/`
- [x] Bëkk-néeg BK-011 (suggestions design) et BK-012 (emplacements photos) ; BK-014 : analyse externe du PRD et du schéma G4, 6 correctifs retenus

- [x] Benchmarks BK-003 (pile), BK-004 (paiements, messagerie), BK-005 (marché, réglementation), BK-006 (mobile) : premier passage par l'agent `chercheur` (2026-12-06), sources de seconde main, chiffres « à confirmer » → `jaraaf/auto-biz/bekneeg/benchmarks/`. Prompts NotebookLM et Gemini non lancés.
- [x] Téléphones de l'équipe : Android d'entrée de gamme en majorité, quelques iPhone (BK-006 §5 bis)

## Questions ouvertes issues des benchmarks
Tranchées par Moussa le 2026-12-06 : paiement (DEC-009 : saisie manuelle, pas d'agrégateur), Supabase repoussé en fin de projet (DEC-010, rôles `anon`/`authenticated` inclus), limite d'âge réservée à l'import (DEC-011).
1. Hors ligne : file d'envoi locale ou PowerSync (licence FSL) : décision Moussa.
2. Import : décret du 24/10/2025 (10 ans) et règle de l'année 2016 : à vérifier auprès des Douanes ; TVA et régime de la marge : classe C, « à confirmer ».
3. Plafond mobile money de 2 000 000 FCFA : à saisir dans `parametres_legaux` ; BK-004 cite une instruction BCEAO qui parle d'avoirs de 4 M FCFA : à rapprocher.
4. Version du SDK Expo (BK-003 : 56 en bêta ; BK-006 : 56 sorti) : à recouper avant l'essai.

## À faire (Moussa)
1. Lire `docs/cadrage/00_ETAPE0_BRIEF.md` et donner le feu vert G0.
2. Répondre aux questions Q1 à Q5 de `docs/QUESTIONS_PROPRIETAIRE.md` (avec les porteurs).
3. Lancer les prompts de `jaraaf/auto-biz/bekneeg/prompts/` dans NotebookLM, Gemini, recherche approfondie Claude ; rapporter les résultats.
4. Sur le poste Windows (trousse Tabax 0.19 avec Xamxam) : cloner le dépôt dans `C:\IT-Mozaic\auto-biz`, puis `pwsh -File outils\installer-auto-biz.ps1`. Il enchaîne `scratch.ps1 init -Criticality 3`, `maj-depot.ps1` (crée `.xamxam\`, taper OUI), la copie de Bëkk-néeg, l'affichage des ajouts à `jaraaf.config.json` (depots, alias, projets), les agents, l'envoi des fiches BK à Jaraaf et les commandes de démarrage.
5. Valider la direction visuelle de la maquette v0 avec les porteurs.
6. Après `maj-depot` : reporter dans les fichiers de la trousse les règles propres à auto-biz si `REVIEW.md` ou `.scratch\skills.md` ont été remplacés (sauvegarde indiquée par l'installateur) ; compléter `.scratch\host-profile.md`. Si `jaraaf.ps1 proposer` refuse une fiche BK, la recréer par `jaraaf.ps1 idee`. BK-011 et BK-012 sont déjà chez le designer : à régulariser par Jaraaf.

## Prochaines étapes (orchestrateur)
- Moussa : feu vert G0 formel (non tracé dans le dépôt), validation de G2 (PRD) à G4 (schéma), puis « GO codage ».
- Commiter la trousse Tabax après relecture de `.claude/settings.json` ; renseigner `.scratch/scratch.config.json` et la carte Xamxam.
- Premier lot envisagé : échafaudage de la pile (ADR-001) et migrations par l'agent `base-donnees`, avec retours arrière.
- Chiffres légaux et fiscaux (Q9, Q14, classe C) : rester « à confirmer » dans `parametres_legaux` jusqu'à décision de Moussa.
