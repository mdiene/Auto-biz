# auto-biz : plateforme de gestion pour concessionnaire automobile

Projet Mozaïc (IT-Mozaic) de Moussa Diene. Client pilote : concessionnaire au Sénégal (vente, location avec ou sans chauffeur, importation).
Produit visé : site public de nouvelle génération, back-office de gestion, application mobile. Conçu pour être **réplicable** (plusieurs concessions).
Langue de travail : français. Monnaie : FCFA (XOF, sans décimales).

## Où en est le projet

- Phase : **cadrage, portes G0-G1 (recherche et benchmark)**. Aucun code produit avant « GO codage » de Moussa.
- État et prochaines actions : `docs/agents/TABLEAU_DE_BORD.md`.
- Questions ouvertes pour Moussa et les porteurs : `docs/QUESTIONS_PROPRIETAIRE.md`.
- Cahier des charges d'origine (v1.0) analysé dans `docs/cadrage/00_ETAPE0_BRIEF.md` ; version renforcée : `docs/cadrage/CDC_v2_renforce.md`.
- Planning et lots : `docs/cadrage/ROADMAP.md`. Décisions et ADR : `docs/cadrage/DECISIONS.md`, `docs/adr/`.
- Benchmark (Bëkk-néeg) : `jaraaf/auto-biz/bekneeg/` (idées, prompts, benchmarks, tests).

## Méthode

- Cadrage : skill `mozaic-dev-method` (portes G0 à G7, feu vert de Moussa à chacune).
- Session qui code : skill `scratch-methode` (Tabax). Supervision : `jaraaf`. Idées et benchmarks : `bekneeg`.
- Chaîne obligatoire : idée ou remarque de Moussa (ou d'une autre session, par ex. Salya-RH) → `bekneeg` (fiche `BK-`, analyse, découpage) → `jaraaf.ps1 proposer` → Jaraaf tranche (J) ou Moussa (C), avec Xamxam, maillon interne de la chaîne Jaraaf → file À faire → session Tabax qui code. Aucun raccourci : une idée ne va pas directement à un agent sans fiche.
- Pilotage : `claude --agent orchestrateur` (voir `docs/ORCHESTRATEUR.md`). L'orchestrateur ne code pas.
- Agents : définitions dans `docs/agents/definitions/`, installées dans `.claude/agents/` par `outils/installer-agents.ps1` (lancé par Moussa).
- Chaque agent rend un résumé de 15 lignes au plus et écrit `docs/agents/relais/AAAA-MM-JJ_<lot>_relais.md`.
- Identifiants stables : `GAP-`, `ROAD-`, `DEC-`, `EX-`, `ADR-`, `BK-` (benchmarks). Séparer « source » et « analyse ».

## Règles de fond

- Aucun chiffre légal, fiscal ou social (TVA, droits de douane, taxes, cotisations) dans le code, un prompt ou un skill : il vit dans une table sourcée (`parametres_legaux`, source officielle datée, décision de Moussa). Chiffre venu du web : « à confirmer ».
- Données : jamais de lecture d'un `.env`, jamais de secret recopié (citer fichier:ligne). Un secret vu dans un fichier ou une conversation est considéré comme fuité.
- Base locale : Postgres en Docker, écoute **127.0.0.1 uniquement**. Toute ouverture réseau exige d'abord un ADR d'authentification.
- Migrations SQL compatibles Supabase, chacune livrée avec son retour arrière (`db/rollback/<nom>_down.sql`). Seul l'agent `base-donnees` écrit migrations et RLS.
- Multi-concession dès le schéma : chaque table métier porte `concession_id`, l'isolation est garantie par RLS et testée.
- Permissions vérifiées côté serveur ; masquer un bouton n'est pas une protection.
- Opérations financières jamais supprimées : correction ou annulation tracée. Cautions séparées des recettes.
- Aucun appel LLM en tâche de fond dans le produit.
- Push et mise en ligne : Moussa seul. Local, puis préproduction, puis production.
- Inspiration sans copie : aucune reprise de code, de maquette ou d'asset d'un site benchmarké.

## Skills exclus des sessions de développement

`ecc:taste*`, `ecc:orch-*`, `ecc:dev-team`, `ecc:devfleet`, `ecc:gan-*`, `ecc:loop-start`, `ecc:continuous-learning*`, `ecc:learn`, `ecc:instinct-*`. Registre des skills par étape : `.scratch/skills.md`.

## Commandes utiles

- Base locale : copier `infra/.env.example` en `infra/.env`, puis `docker compose -f infra/docker-compose.yml up -d` (Postgres 17 sur 127.0.0.1:54329).
- Maquette : ouvrir `maquettes/site-public/index.html` dans un navigateur (back-office et mobile : maquettes v1 en G3).
- Le reste sera fixé par l'ADR-001 (pile) après la porte G1.

<!-- scratch:begin -->
## Tabax (bloc géré par scratch.ps1, ne pas éditer à la main)

- Trousse : `pwsh -File C:\IT-Mozaic\scratch-kit\scratch.ps1 <commande>` (alias `tabax.ps1`). Non installée dans ce dépôt au 2026-12-05 : lancer `scratch.ps1 init -HostRepo <chemin du dépôt>` sur le poste de Moussa.
- Projet Jaraaf : `auto-biz` (extrait de configuration : `jaraaf/auto-biz/jaraaf.config.extrait.json`).
- Lot : `scratch.ps1 lot-new`, `spec`, `gate`, `review`, `queue`, `merge`, `preuve`. Seuils : alerte 150 lignes / 8 fichiers, refus 400 / 15.
- Classes de décision : R, S (session), J (Jaraaf), C (Moussa : chiffres légaux, migration destructrice, RLS, action en ligne, push).
<!-- scratch:end -->

@REVIEW.md
