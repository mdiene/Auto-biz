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
## Méthode Tabax (bloc géré par scratch.ps1, alias tabax.ps1)

Les règles sans exception (chemins protégés, `.env`, push, coupe-circuit, porte du lot) sont imposées par les hooks et les scripts. Ce bloc rappelle la façon de travailler.

- Un lot = une spécification courte (`docs/specs/<lot>.md`), une session fraîche, un point de reprise, un changement autonome et petit, tests inclus.
- Vérification rapide : `pwsh -NoProfile -Command "Write-Output 'aucun code : rien a verifier'"`. Porte du lot : `scratch.ps1 gate`. Montrer la commande lancée et sa sortie, pas seulement « ça passe ».
- Deux échecs de suite sur la même vérification ou le même fichier : arrêter, noter l'impasse (HANDOFF, ticket C « coupe-circuit »), reprendre dans une session neuve avec une spécification reformulée.
- À l'ouverture : skill `scratch-methode`, puis `tabax.ps1 xamxam chercher` (base `.xamxam`) ; skills ceux de chaque étape selon `.scratch/skills.md`.
- Tests : ajouter un nouveau fichier de test est permis ; un test existant ne se modifie ni ne se supprime, sauf s'il est listé sous « Tests modifiés » de la spécification (le diff part au résumé avant push). Scripts de vérification : ne pas les modifier ; proposer dans `.scratch/quarantine/`.
- Seuils d'un lot (tests exclus) : alerte à 150 lignes de production ou 8 fichiers, refus à 400 lignes ou 15 fichiers ; `scratch.ps1 split-hint` propose un découpage.
- Un refus de permission ou d'un crochet est définitif : ne reformule pas la commande.
- Aucun push : il reste à Moussa, seule porte humaine. Fusion sans accord (porte PASS ; lot C : cérémonie prouvée) ; tu ne lances jamais scratch.ps1 accord. Une commande que tu ne peux pas lancer : demande JSON à Jaraaf (liste fermée) ; toute autre commande PowerShell : demande `<projet>\demandes\<id>.md` (but, commande, dossier), que Jaraaf exécute aussitôt par `jaraaf.ps1 pwsh` sauf refus (noyau, liste destructive) ; un refus est définitif. Tickets J : Jaraaf tranche ; tickets C (paie et chiffres légaux, migration destructrice ou RLS, en ligne, push) : Moussa.
- Une décision C ne t'arrête pas : mets la partie de côté (ligne `bloque_sur` de ton état) et continue sur une autre partie ou un autre lot.
- Aucune valeur légale ou métier codée en dur : la lire dans sa table sourcée. Aucun secret dans le code ni dans les leçons.
- Les décisions du propriétaire ne se rediscutent pas ; paie, fiscalité, migration destructrice, RLS et nouvelle dépendance relèvent de Moussa.
- En fin de lot : compte rendu, ce qui reste vrai par `tabax.ps1 xamxam noter`, commité avant la porte (cinq lignes au plus, dont deux leçons candidates avec preuve), commit local qui cite l'exigence.
- Après une compaction : relire ce bloc et la spécification du lot.
<!-- scratch:end -->

@REVIEW.md
