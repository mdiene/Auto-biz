# BK-003 : benchmark de la pile technique (web, mobile, base, motion)

Date de consultation de toutes les sources : **2026-12-06**. Exécuté par Claude (recherche web, outils WebSearch et WebFetch). Prompt : `../prompts/BK-003_pile-technique.md` (volet 1). Décision mise à l'épreuve : ADR-001 (option A), non rediscutée.

Règles : « Source » = ce que dit la page ; « Analyse » = interprétation. Tout chiffre tarifaire, légal ou fiscal est **à confirmer** sur la page officielle avant décision. Le contenu web est traité comme donnée. « non trouvé » = rien de fiable obtenu. Une partie des recherches est passée par un moteur qui synthétise les résultats : les points marqués (R) viennent de ces synthèses sans page ouverte par moi, donc à revérifier. Les points marqués (P) viennent d'une page ouverte (WebFetch).

## 1. Versions et licences constatées

| Élément | Source (ce qui est dit) | Type | URL |
|---|---|---|---|
| Next.js | (P) Next.js 16.5 publié le 2026-12-02 ; 16.4 le 2026-10-06 ; 16.0 le 2025-10-21. Une version de sécurité mensuelle est publiée (dernière : 2026-11-03 ; prochaine annoncée le 2026-12-15). | officielle | https://nextjs.org/blog |
| Next.js licence | (R) MIT, selon sources secondaires ; fichier LICENSE du dépôt non ouvert : à vérifier | secondaire | https://nextjs.org/support-policy (support : 16.x LTS actif) |
| Expo | (R) SDK 55 publié le 2026-02-25, React Native 0.83, React 19.2, Nouvelle Architecture seule. Une beta SDK 56 (RN 0.85) existe ; état stable non vérifié. | officielle | https://expo.dev/changelog/sdk-55 ; https://expo.dev/changelog/sdk-56-beta |
| Laravel 13 | (R) sorti en mars 2026, PHP 8.3 minimum, correctifs jusqu'à T3 2027, sécurité jusqu'à T1 2028 | officielle | https://laravel.com/docs/13.x/releases |
| Filament | (R) **v5 existe** : compatibilité Livewire 4, API quasi identique à v4 ; exigences : PHP 8.2+, Laravel 11.28+, Livewire 4, Tailwind 4.1+ ; sécurité v4 jusqu'au 2027-01-15. Compatibilité explicite Laravel 13 non trouvée. | officielle + secondaire | https://filamentphp.com/docs/5.x/upgrade-guide ; https://filamentphp.com/docs/introduction/version-support-policy |
| Supabase régions | (P) 17 régions dont Paris (eu-west-3), Francfort, Londres, Zurich ; **aucune région en Afrique** | officielle | https://supabase.com/docs/guides/platform/regions |
| GSAP | (P) « 100 % gratuit pour tous » ; la page de prix ne donne pas le texte de licence. (R) licence « Standard No Charge », effective 2025-04-30, usage commercial inclus, restriction contre les outils d'animation visuelle concurrents de Webflow | officielle + secondaire | https://www.gsap.com/pricing/ ; https://gsap.com/community/standard-license/ ; https://webflow.com/blog/gsap-becomes-free |
| Motion (motion.dev) | (R) MIT ; certaines API de Motion+ sous licence propre ; licence « Builder » si on revend les capacités de Motion+ | officielle | https://motion.dev/pricing |
| Lenis | (R) MIT, darkroom.engineering | dépôt/npm | https://github.com/darkroomengineering/lenis ; https://npmjs.com/package/lenis |
| Rive | (R) runtimes MIT sans redevance ; l'éditeur est gratuit mais l'export de production passe par un plan payant (Cadet, 9 USD/mois facturé annuellement : à confirmer) | officielle | https://rive.app/runtimes ; https://rive.app/pricing |
| Three.js / R3F | (R) MIT l'un et l'autre ; poids R3F environ 50 Ko gzip (une source), Three.js ordre de 140-170 Ko (sources divergentes) : à mesurer | secondaire | https://npmjs.com/package/@react-three/fiber |
| Lottie web | non trouvé dans cette passe (licence, poids) | - | - |
| View Transitions | (R) même document : Baseline « newly available » depuis octobre 2025 (Firefox 144). Inter-documents : Firefox partiel ou non confirmé. | officielle (web.dev) | https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available |
| Flutter / PostgreSQL / Supabase CLI / Playwright / React | non vérifiés dans cette passe. Un blog cite Flutter 3.44 et RN 0.86 en juillet 2026 : non fiable seul. | - | - |

**Analyse.** L'ADR-001 est à jour sur Next.js (16.x), Laravel 13 et Expo SDK 55, mais **Filament v5 existe** (l'ADR cite v4, qui reste supporté jusqu'au 2027-01-15, à confirmer). Un SDK Expo 56 est en beta : l'essai de pile (EP-05, EP-06, EP-08) doit épingler les versions. Aucune option n'a de licence bloquante ; GSAP est désormais gratuit, ce qui lève la réserve de l'ADR, sous réserve de lire le texte de licence (risque faible pour un site de concession, pas un outil d'animation).

## 2. Grille (1 à 5, 5 = le plus favorable ; « coût » 5 = le moins cher, « effort » 5 = le moins d'effort, « risque » 5 = le moins risqué)

| Option | Coût | Maturité | Adéquation | Effort d'intégration | Risque | Licence | Total /30 |
|---|---|---|---|---|---|---|---|
| A. Next.js (App Router) + Supabase + Expo, monorepo pnpm/Turborepo | 4 | 4 | 5 | 3 | 3 | 5 | **24** |
| B. Laravel 13 + Filament 4/5 (+ Inertia/React) sur Postgres + Expo | 4 | 5 | 4 | 3 | 4 | 5 | **25** |
| C. Nuxt ou SvelteKit + Supabase + Expo ou Flutter | 4 | 3 | 3 | 2 | 3 | 5 | **20** |

**Analyse des notes.** Notes de jugement, sans mesure propre. Le total de B dépasse d'un point celui de A : l'écart est dans le bruit et ne renverse pas l'ADR, car la grille BK-000 ne pèse pas « motion » ni « partage de types web et mobile », qui sont les critères décisifs de Moussa. Maturité de A à 4 : le rythme de publication de Next.js (une mineure tous les 2 mois, une version de sécurité mensuelle) est un coût de maintenance. Risque de A à 3 : voir §5 (RLS, sécurité Next.js). C est écarté : aucune source ne montre un avantage sur A pour ce projet, et il ajoute un écosystème de plus.

## 3. Par option

### A. Next.js + Supabase + Expo (option de l'ADR-001)
- **Points forts** : (1) un seul langage TypeScript et des types partagés entre web, mobile et `packages/core` ; (2) Supabase fournit Postgres, Auth, Storage, Queues (pgmq) et Cron (pg_cron) dans le même produit (source : https://supabase.com/docs/guides/queues, https://supabase.com/docs/guides/cron) ; (3) auto-hébergement possible de Next.js en Docker (source : https://nextjs.org/docs/app/guides/self-hosting), donc pas d'enfermement chez Vercel.
- **Faiblesses** : (1) la sécurité repose sur la RLS : des études 2025-2026 montrent des fuites massives quand elle manque (§5) ; (2) cadence de correctifs de sécurité Next.js soutenue, y compris une faille critique du protocole React Server Components (CVE-2025-66478, source : https://nextjs.org/blog/CVE-2025-66478.md, vue dans l'index du blog).
- **À retenir** : monorepo, `packages/core` pur, RLS testée dès le premier lot, versions épinglées.

### B. Laravel 13 + Filament + Expo
- **Points forts** : (1) back-office très rapide à produire (Filament) ; (2) support long de Laravel 13 (R) ; (3) profils Laravel/PHP et React visibles à Dakar sur Malt, Twine, Codeur (R, volume réel non trouvé).
- **Faiblesses** : (1) le site « motion » reste un second front (Inertia/React) avec un autre contrat de données ; (2) Supabase n'est plus un backend mais une simple base : on perd Auth, Storage et RLS comme pivot, ou on double les règles d'accès (Filament filtre côté application, voir §4).
- **À retenir** : c'est le repli prévu par l'ADR si les porteurs exigent une maintenance PHP. Le schéma Postgres et l'app Expo restent identiques.

### C. Nuxt / SvelteKit + Supabase + Expo ou Flutter
- **Points forts** : (1) même socle Supabase que A ; (2) SvelteKit léger pour un site rapide en 4G (affirmation générale, non sourcée ici).
- **Faiblesses** : (1) moins de composants de back-office et d'exemples assistés par IA qu'avec A (non mesuré) ; (2) Flutter casse le partage de types TypeScript avec le web.
- **À retenir** : rien de décisif ; pas de test à prévoir sauf si A échoue.

## 4. Points techniques demandés

**Multi-tenant par RLS.** Source (P) : Supabase recommande d'indexer les colonnes filtrées par les politiques, d'écrire `(select auth.uid())`, de préciser `to authenticated`, d'éviter les jointures dans les politiques (préférer un `in` sur un ensemble), d'utiliser des fonctions `security definer` pour les jointures, et de dupliquer le filtre côté client ; seul chiffre de la page : un scan séquentiel de 100 000 lignes à environ 171 ms (https://supabase.com/docs/guides/database/postgres/row-level-security-performance). Source (R, blogs) : mettre le tenant dans les claims JWT via un Auth Hook évite les sous-requêtes, mais le claim n'est frais qu'à l'émission du jeton (https://dev.to/publiflow/mastering-supabase-auth-and-row-level-security-for-multi-tenant-saas-34bf). Filament (R) : multi-tenancy en base partagée, utilisateur appartenant à plusieurs tenants, sans isolation par base ; la doc 3.x précise l'absence de garantie de sécurité (https://filamentphp.com/docs/4.x/users/tenancy). **Analyse** : pour `concession_id` sur chaque table (règle du projet), la RLS Postgres est plus forte qu'un filtre applicatif, car elle protège aussi l'app mobile et les accès directs ; elle vaut pour A et B (les migrations SQL sont communes). Le claim JWT n'est à retenir que si un test de charge le justifie ; pour 20 à 50 véhicules, un index `(concession_id, ...)` suffit probablement (hypothèse, à mesurer).

**Migration Postgres local vers Supabase.** Source (R) : flux `supabase link`, `db pull`, `db push`, `migration list` ; `db pull` compare à la pile locale et peut produire des instructions inattendues (ex. `DROP EXTENSION pg_net`) ; Supabase recommande `supabase db dump` plutôt que `pg_dump` brut (filtre schémas internes et rôles réservés) ; les rôles s'exportent à part (`--role-only`) et les **mots de passe des rôles LOGIN personnalisés ne sont pas inclus** ; l'environnement local n'a pas toutes les fonctions de la plateforme, et les réglages se font via le fichier de config (https://supabase.com/docs/guides/local-development/database-migrations ; https://supabase.com/docs/guides/local-development/overview). **Analyse** : le Postgres 17 Docker nu de `infra/` n'a ni les rôles `anon`, `authenticated`, `service_role`, ni le schéma `auth`, ni Storage : les politiques RLS qui s'y réfèrent échoueront en local. Deux voies : lancer la pile locale `supabase start` (Docker) comme base de dev, ou créer des rôles et un `auth.uid()` factices en local. À trancher en ADR (touche l'ADR-002 ; décision Moussa). Le stockage (buckets, politiques `storage.objects`) et les réglages Auth ne sont pas couverts par `pg_dump` : non vérifié page à page, à tester à l'essai.

**PDF côté serveur.** Source (R) : Supabase indique que Puppeteer en Edge Function est limité par la taille et propose un navigateur distant (https://supabase.com/docs/guides/functions/examples/screenshots) ; des blogs donnent `@react-pdf/renderer` (pur JS, environ 2 Mo, ne tourne pas sur runtimes edge) contre Puppeteer plus @sparticuz/chromium (lourd) (https://dev.to/iurii_rogulia/pdf-generation-on-the-server-puppeteer-vs-react-pdfrenderer-a-production-comparison-44cg). Temps annoncés contradictoires entre sources. **Analyse** : contrats et factures sobres : `@react-pdf/renderer` dans un Route Handler Node, stockage dans Supabase Storage et URL signée ; modèle HTML riche seulement si requis. Facture à numéro légal : règles fiscales à confirmer (hors périmètre).

**Files et tâches planifiées.** Source (R) : Supabase Queues (pgmq) et Cron (pg_cron), jobs de 10 minutes maximum, 8 simultanés recommandés, déclenchement d'Edge Functions toutes les 30 secondes (https://supabase.com/docs/guides/cron). **Analyse** : suffisant (rappels de créances, relances WhatsApp planifiées sans LLM en tâche de fond). En local Docker nu, pg_cron et pgmq sont à installer (non vérifié).

**Hors ligne mobile.** Source (P) : PowerSync (Expo) embarque SQLite et synchronise avec Postgres, les écritures suivent « dernier écrit gagne » par défaut ; en Expo Go l'adaptateur sql.js perd les données au redémarrage, l'usage de production demande OP-SQLite ou équivalent, donc un build de développement (https://expo.dev/blog/what-synced-in-app-sqlite-brings-to-expo-apps, 2025-08-28, plus de 12 mois mais moins de 18). Source (R) : SDK clients Apache 2.0 ; service PowerSync sous licence FSL (source disponible) ; édition cloud payante, tarifs divergents entre sites, **à confirmer** sur https://powersync.com/. Source (R) : ElectricSQL 1.0 (2025-03-17) ne gère que la lecture ; les écritures sont à fournir (https://electric-sql.com/docs/guides/writes). WatermelonDB : non trouvé (état de maintenance). **Analyse** : PowerSync est la voie la plus directe pour Expo + Supabase, mais ajoute un service et une licence non MIT. Pour une v1, un journal d'envoi local (photos et saisies en file) peut suffire sans sync bidirectionnelle : à décider selon les besoins terrain réels (Q posée à Moussa).

**Notifications push.** Source (R) : `expo-notifications` avec identifiants FCM V1 pour Android (https://docs.expo.dev/push-notifications/push-notifications-setup/). Plans EAS : Starter 19 USD/mois, Production 99 ou 199 USD/mois selon la source : **à confirmer** (https://expo.dev/pricing). **Analyse** : coût d'EAS (builds, mises à jour OTA) à budgéter ; l'OTA ne remplace pas les magasins pour le code natif.

**Hébergement pour 1, 10 et 50 concessions (tarifs à confirmer).** Source (P) : Supabase Free 0 USD (500 Mo de base, 5 Go de sortie) ; Pro à partir de 25 USD/mois, 8 Go de base par projet, 250 Go de sortie, 100 000 MAU, 100 Go de stockage ; calcul Micro 10 USD, Small 15 USD, Medium 60 USD par mois, crédit de 10 USD sur Pro (https://supabase.com/pricing.md). Free : projets mis en pause après une semaine d'inactivité (R, https://supabase.com/docs/guides/platform/billing-faq). Vercel : Hobby réservé à l'usage non commercial (R, https://vercel.com/docs/plans/hobby-plan) ; Pro environ 20 USD/mois par siège (R, chiffres divergents, https://vercel.com/pricing). VPS : un site léger tient sur un petit VPS (R, quelques USD/mois, https://nextjs.org/docs/app/guides/self-hosting). **Analyse (ordres de grandeur, non chiffrés avec certitude)** : modèle « un projet Supabase partagé, `concession_id` + RLS » : coût quasi fixe (Pro + calcul) de 1 à 50 concessions, la limite étant la taille de base et la charge ; modèle « un projet par concession » : coût et opérations proportionnels (Pro pour la production, donc 25 USD de base par organisation et du calcul par projet, détail à confirmer). Pas de région africaine : Paris ou Francfort ; **latence Dakar vers ces régions non trouvée, à mesurer à l'essai** (page 4G).

**Compétences à Dakar.** Source (R) : profils freelances Laravel/PHP, React et Next.js visibles sur Malt, Twine, Comeup, Codeur ; appels d'offres demandant React/Next.js plus Laravel ou Node pour le marché sénégalais ; **aucune donnée sur le volume ni les tarifs** (« non trouvé »). **Analyse** : le critère « PHP courant à Dakar » de l'ADR (3 pour A, 5 pour B) n'est ni confirmé ni infirmé ; le bassin React/Next.js existe. À valider auprès de recruteurs locaux.

## 5. Mise à l'épreuve de l'ADR-001

Source (R) : la RLS absente ou mal configurée est la cause récurrente de fuites sur Supabase ; Lovable 2025 (CVE-2025-48757, 170 projets, 303 points d'accès), Moltbook 2026 (Wiz), rapport UpGuard de septembre 2026 (environ 16 000 bases avec données personnelles exposées, organisations non nommées) ; les tables créées par SQL ou par API n'ont pas la RLS activée par défaut (https://techcrunch.com/2026/09/25/some-supabase-customers-are-publicly-exposing-reams-of-peoples-data-to-the-web/ ; https://www.upguard.com/labs/research/everything-everywhere-systemic-data-exposure-in-supabase-apps). Chiffres d'échantillons de tailles très inégales : indicatifs seulement.

**Analyse.**
1. L'ADR tient : aucun fait trouvé ne l'invalide.
2. Point à ajouter : un test automatisé qui échoue si une table du schéma `public` n'a pas la RLS, et qui interdit l'accès à `anon` (cohérent avec la règle « RLS testée »).
3. Point à corriger : l'ADR cite Filament v4 ; Filament v5 existe (option B).
4. Point à ajouter : stratégie de veille des correctifs Next.js (publication mensuelle, prochaine le 2026-12-15) : une mise à jour par mois fait partie du coût.
5. Point ouvert : la voie de développement local (Postgres nu ou `supabase start`) conditionne tout le chapitre « migration », à décider avant le premier lot de schéma.
6. Point ouvert : offline-first réel ou file d'envoi simple, avant de choisir PowerSync.
7. Motion : GSAP gratuit supprime l'obstacle de licence ; Motion et Lenis (MIT) restent la base sans risque. Three.js/R3F et Rive sont à réserver à une section précise (poids et batterie sur mobiles d'entrée de gamme, non mesurés ici). Les View Transitions inter-documents ne sont pas utilisables partout (Firefox partiel) : amélioration progressive seulement.

## 6. Recommandation

- **Option principale : A**, avec les ajouts 2 à 5 ci-dessus. Raison : partage de types et de validation entre web et mobile, Supabase comme cible, motion natif au web.
- **Alternative : B** (Laravel 13 + Filament 5 ou 4) si les porteurs exigent la maintenance PHP ; garder la RLS Postgres comme garde-fou commun.
- **Schéma d'architecture (texte)** : `apps/web` (Next.js : zone publique et zone back-office) et `apps/mobile` (Expo) appellent Supabase (Auth, Postgres+RLS, Storage) ; `packages/core` (règles pures) et `packages/db` (migrations SQL, types générés) sont partagés ; PDF dans un Route Handler Node vers Storage ; tâches via pgmq et pg_cron ; paramètres légaux dans la table sourcée `parametres_legaux`, jamais dans le code.

## 7. Risques et points à vérifier (liste courte)
- Fichiers LICENSE de Next.js, Expo, Filament, Lenis, Motion et texte complet de la licence GSAP : à lire dans les dépôts.
- Tarifs Supabase, Vercel, EAS, PowerSync, Rive : **à confirmer** à la date de décision.
- Latence Dakar vers Paris ou Francfort (Supabase) : à mesurer.
- Compatibilité Filament avec Laravel 13 : non trouvée.
- Lottie (licence, poids), WatermelonDB (maintenance), Flutter et autres versions : non trouvés.
- Sources de plus de 18 mois : aucune notable ; deux blogs de comparaison Flutter/RN sont à faible fiabilité.

## 8. Index des URL citées (toutes vues dans les résultats, consultation 2026-12-06)
https://nextjs.org/blog ; https://nextjs.org/support-policy ; https://nextjs.org/docs/app/guides/self-hosting ; https://nextjs.org/blog/CVE-2025-66478.md ; https://expo.dev/changelog/sdk-55 ; https://expo.dev/changelog/sdk-56-beta ; https://expo.dev/blog/what-synced-in-app-sqlite-brings-to-expo-apps ; https://docs.expo.dev/push-notifications/push-notifications-setup/ ; https://expo.dev/pricing ; https://laravel.com/docs/13.x/releases ; https://filamentphp.com/docs/4.x/users/tenancy ; https://filamentphp.com/docs/5.x/upgrade-guide ; https://filamentphp.com/docs/introduction/version-support-policy ; https://supabase.com/docs/guides/platform/regions ; https://supabase.com/pricing.md ; https://supabase.com/docs/guides/platform/billing-faq ; https://supabase.com/docs/guides/database/postgres/row-level-security-performance ; https://supabase.com/docs/guides/local-development/database-migrations ; https://supabase.com/docs/guides/local-development/overview ; https://supabase.com/docs/guides/queues ; https://supabase.com/docs/guides/cron ; https://supabase.com/docs/guides/functions/examples/screenshots ; https://dev.to/iurii_rogulia/pdf-generation-on-the-server-puppeteer-vs-react-pdfrenderer-a-production-comparison-44cg ; https://dev.to/publiflow/mastering-supabase-auth-and-row-level-security-for-multi-tenant-saas-34bf ; https://electric-sql.com/docs/guides/writes ; https://powersync.com/ ; https://www.gsap.com/pricing/ ; https://gsap.com/community/standard-license/ ; https://webflow.com/blog/gsap-becomes-free ; https://motion.dev/pricing ; https://github.com/darkroomengineering/lenis ; https://npmjs.com/package/lenis ; https://rive.app/runtimes ; https://rive.app/pricing ; https://npmjs.com/package/@react-three/fiber ; https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available ; https://vercel.com/docs/plans/hobby-plan ; https://vercel.com/pricing ; https://techcrunch.com/2026/09/25/some-supabase-customers-are-publicly-exposing-reams-of-peoples-data-to-the-web/ ; https://www.upguard.com/labs/research/everything-everywhere-systemic-data-exposure-in-supabase-apps

## 9. Essai de pile rejoué sur Docker (EP-01 à EP-04), 2026-12-06

Session auto-biz (lot BK-003). Conteneur jetable `postgres:17` (image locale, aucun téléchargement), mot de passe désactivé et port publié sur 127.0.0.1:54331 seulement, supprimé en fin d'essai. Scripts : `jaraaf/auto-biz/bekneeg/tests/essai-pile-sql/` (inchangés). Les résultats du 2026-12-05 (Postgres 16.15) sont ainsi confirmés sur la version cible.

| Id | Résultat | Preuve |
|---|---|---|
| EP-01 | OK | `select version()` rend PostgreSQL 17.11 ; `docker port` rend `5432/tcp -> 127.0.0.1:54331` ; `netstat` montre l'écoute sur 127.0.0.1 seulement. Le fichier `infra/docker-compose.yml` (127.0.0.1:54329) n'a pas été lancé : il demande `infra/.env` (secret, non lu). |
| EP-02 | OK | `pg_dump -s` avant et après `01_up.sql` puis `01_down.sql` : empreintes identiques (hors jeton `\restrict`). |
| EP-03 | OK | `02_tests.sql` : A ne voit que ses 2 véhicules ; écriture chez B refusée ; claim d'une concession non membre = 0 ligne ; location vers un véhicule d'une autre concession refusée (clé étrangère composée). |
| EP-04 | OK | chevauchement refusé ; contigu accepté ; créneau annulé réutilisable ; véhicule en maintenance refusé (R-11) ; VIN unique par concession (R-10). |
| EP-07 (base) | non rejoué | résultat du 2026-12-05 conservé (20 transactions concurrentes sans trou) ; le script ne produit pas de sortie propre à rejouer seul. |
| EP-05, 06, 08 | non lancés | exigent du code web et mobile : pas de code avant « GO codage ». À faire dans le lot ROAD-00. |
| EP-09 | non lancé | action en ligne (Moussa) ; repoussée par DEC-010 à la fin du projet. |

Limite : le Postgres nu a besoin de `00_compat_auth.sql` (rôles `anon`, `authenticated`, `service_role`, fonction `auth.uid()` factices) pour que la RLS se rejoue. Ce fichier est la voie de développement local proposée dans `docs/adr/ADR-001_amendement-1.md` ; il est à remplacer par les vrais rôles Supabase à l'intégration (DEC-010).

Conclusion du benchmark : ADR-001 (option A) confirmé, quatre ajustements proposés (amendement 1). Écart de grille A 24 contre B 25 : dans le bruit, la grille ne pèse ni le motion ni le partage de types, critères de Moussa.
