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

## Grille de décision
Coût, maturité, adéquation au projet, effort d'intégration, risque, licence ; note de 1 à 5, pondération à fixer avec Moussa. Résultat : `jaraaf/auto-biz/bekneeg/benchmarks/BK-003_pile.md` et mise à jour de l'ADR-001.
