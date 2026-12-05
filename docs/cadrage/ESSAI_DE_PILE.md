# Protocole d'essai de pile (porte G1)

Écrit avant l'essai, comme l'exige la méthode. L'essai se fait dans un dossier jetable `essais/` (non fusionné), après réponse à Q1.

## Objectif
Vérifier en 2 à 3 jours que la pile proposée (ADR-001 option A) tient les exigences critiques, et comparer avec l'option B si les porteurs la demandent.

## Cas d'essai

| Id | Cas | Commande / méthode | Critère de réussite |
|---|---|---|---|
| EP-01 | Postgres local | `docker compose -f infra/docker-compose.yml up -d` puis `psql -h 127.0.0.1 -p 54329 -U autobiz -c 'select version()'` | Postgres 17, écoute 127.0.0.1 seulement (`ss -ltn` ne montre pas 0.0.0.0:54329) |
| EP-02 | Migrations au format Supabase rejouées en local | appliquer 2 migrations de test + retour arrière | aller-retour sans erreur, schéma identique avant/après |
| EP-03 | Isolation multi-concession | 2 concessions, 2 utilisateurs, requêtes croisées avec RLS (simulation de `auth.uid()` et claim `concession_id`) | 0 ligne visible de l'autre concession, test automatisé |
| EP-04 | Non-chevauchement des locations | contrainte `EXCLUDE USING gist` sur (véhicule, période) | l'insertion qui chevauche échoue |
| EP-05 | Site public Next.js : page catalogue de 50 véhicules | Lighthouse mobile (4G lente simulée) | LCP < 2,5 s, accessibilité ≥ 95 |
| EP-06 | Motion | défilement doux + révélations + `prefers-reduced-motion` | 60 i/s sur un téléphone moyen, animations coupées si réduit |
| EP-07 | PDF facture | génération serveur d'une facture FCFA avec numérotation | PDF lisible, numéro séquentiel sans trou sous 20 générations concurrentes |
| EP-08 | Expo : écran état des lieux hors ligne | mode avion, 8 photos, reprise du réseau | synchronisation complète, aucune photo perdue |
| EP-09 | Portabilité vers Supabase | `supabase db push` sur un projet de test **créé par Moussa** | mêmes tests EP-02 à EP-04 verts (action en ligne : Moussa) |

## Résultats (2026-12-05, partie base de données)

Environnement : conteneur cloud sans Docker ; Postgres **16.15** (le compose prévoit 17) en cluster jetable, 127.0.0.1:54330. Scripts conservés : `jaraaf/auto-biz/bekneeg/tests/essai-pile-sql/`.

| Id | Résultat | Preuve |
|---|---|---|
| EP-01 | **OK** (avec réserve) | écoute `0100007F:D43A` (127.0.0.1:54330) seulement ; Docker non disponible ici, compose validé par `docker compose config` (`host_ip: 127.0.0.1`) ; à rejouer sur le Docker de Moussa |
| EP-02 | **OK** | schéma identique avant et après `01_up.sql` + `01_down.sql` (diff vide hors jeton `\restrict` aléatoire de pg_dump) |
| EP-03 | **OK après correction** | A voit 2 véhicules, 0 de B ; écriture chez B refusée ; claim de concession non membre = 0 ligne ; **faille trouvée puis corrigée** (voir ci-dessous) |
| EP-04 | **OK** | chevauchement refusé (`exclusion_violation`) ; location contiguë acceptée ; créneau d'une réservation annulée réutilisable |
| R-10 | **OK** | même VIN accepté dans deux concessions, refusé dans la même |
| R-11 | **OK** | véhicule en maintenance non louable (déclencheur) |
| EP-07 (base) | **OK** | 20 transactions concurrentes → `FAC-2026-00001` à `00020`, sans trou ni doublon (compteur verrouillé par ligne) ; génération du PDF non testée |
| EP-05, 06, 08, 09 | non lancés | attendent Q1 (pile) et, pour EP-09, un projet Supabase créé par Moussa |

### Leçon de l'essai (importante)
La RLS seule ne suffit pas. Une location de la concession A pouvait pointer vers un véhicule de B : la clé étrangère simple ignore la RLS, et un contrôle par déclencheur qui « lit » le véhicule ne le voit pas sous RLS, donc ne bloque rien. Le premier test le déclarait OK à tort (même code d'erreur pour le contrôle et pour l'assertion d'échec).
Corrections retenues : (1) **clés étrangères composées** `(concession_id, x_id) → (concession_id, id)` sur toute relation entre tables métier ; (2) déclencheurs de contrôle en `security definer` ; (3) assertions de test avec un code d'erreur propre. Reportées dans `REVIEW.md` (R-05) et ADR-002.

## Grille de décision
Coût, maturité, adéquation au projet, effort d'intégration, risque, licence ; note de 1 à 5, pondération à fixer avec Moussa. Résultat : `jaraaf/auto-biz/bekneeg/benchmarks/BK-003_pile.md` et mise à jour de l'ADR-001.
