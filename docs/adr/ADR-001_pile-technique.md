# ADR-001 : pile technique

Statut : **accepté** le 2026-12-05 par Moussa (« Applique default » : Q1 option A). Révisable si l'essai de pile web et mobile (EP-05, EP-06, EP-08) échoue.

## Contexte
Le CDC v1.0 envisage Laravel 12 / PHP 8.2 / MySQL / Blade / Bootstrap 5, sans application mobile. Les besoins de Moussa : site public de dernière génération avec motion design, back-office, application mobile moderne, Postgres local puis Supabase, produit réplicable. Versions vues par la veille web du 2026-12-05 (à revérifier à l'essai) : Next.js 16.x, Laravel 13, Filament v4, Expo SDK 55, Flutter 3.x.

## Options

| Critère (1-5) | A : Next.js + Expo + Postgres/Supabase (TypeScript) | B : Laravel + Filament (+ Inertia/React) sur Postgres, mobile Expo | C : pile du CDC (Laravel, Blade, Bootstrap, MySQL) |
|---|---|---|---|
| Site public motion / moderne | 5 | 3 | 2 |
| Back-office rapide à produire | 3 | 5 (Filament) | 3 |
| Mobile (code et types partagés) | 5 | 3 | 1 |
| Cible Supabase (RLS, auth, stockage) | 5 | 3 | 1 (MySQL) |
| Réplicabilité multi-concession | 4 | 4 | 3 |
| Productivité avec Claude Code | 5 | 4 | 3 |
| Compétences locales de maintenance (PHP courant à Dakar) | 3 | 5 | 5 |
| Coût d'hébergement | 4 | 4 | 4 |
| **Total** | **34** | **31** | **22** |

## Décision proposée
**Option A** : monorepo TypeScript (pnpm + Turborepo) :
- `apps/web` : Next.js (App Router) pour le site public **et** le back-office (deux zones, même code d'accès aux données).
- `apps/mobile` : Expo (React Native), partage des types et de la validation.
- `packages/db` : migrations SQL au format Supabase, types générés ; `packages/ui` : design system ; `packages/core` : règles métier pures et testées.
- Données : Postgres 17 en Docker (local), Supabase en préproduction/production (Postgres, Auth, Storage, RLS).
- Motion : bibliothèques sous licence MIT de préférence (Motion, Lenis) ; GSAP seulement si sa licence est acceptée.

Option B si les porteurs exigent une équipe de maintenance PHP : le schéma Postgres, la RLS et l'app Expo restent les mêmes.

## Conséquences
- Le CDC v2 §7 remplace la pile v1 (après accord).
- Tous les invariants critiques sont aussi des contraintes SQL, ce qui protège les deux options.
- L'option C est déconseillée : MySQL contredit la cible Supabase.
