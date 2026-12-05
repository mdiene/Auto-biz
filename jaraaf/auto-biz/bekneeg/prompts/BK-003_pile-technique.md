# BK-003 : pile technique (web, mobile, base de données, motion)

Fiche : `../idees/BK-003.md`. Décision liée : ADR-001, ADR-002, ADR-003 ; essai : `docs/cadrage/ESSAI_DE_PILE.md`.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : choisir la pile technique d'un produit SaaS multi-tenant (concessions automobiles) avec site public très animé, back-office riche, application mobile et Postgres local → Supabase.
Compare, avec versions actuelles, licences et dates de dernière version (fichier LICENSE et page releases) :
A. Next.js (App Router) + Supabase + Expo, monorepo Turborepo/pnpm.
B. Laravel 12/13 + Filament v4 (+ Inertia/React pour le site) sur Postgres, + Expo pour le mobile.
C. Nuxt ou SvelteKit + Supabase + Expo ou Flutter.
Points à traiter : multi-tenant par RLS (claims JWT, performance des politiques, index), migration Postgres local → Supabase (migrations, RLS, rôles, auth, storage ; ce que pg_dump ne migre pas), génération de PDF côté serveur, files d'attente et tâches planifiées, hors ligne mobile (WatermelonDB, PowerSync, ElectricSQL, SQLite + synchronisation maison), notifications push, coût d'hébergement pour 1, 10 et 50 concessions, compétences disponibles à Dakar.
Motion : GSAP (licence actuelle), Motion (ex-Framer Motion), Lenis, Three.js / React Three Fiber, Rive, Lottie, View Transitions API : licence, poids, cas d'usage.
Format : BK-000 + schéma d'architecture recommandé en texte.
```

## 2. NotebookLM
Sources à ajouter : documentation Supabase (Row Level Security, Local development, Database migrations, Storage access control), documentation Next.js (Authentication, Data Security), documentation Expo (offline, EAS Update), documentation Filament (multi-tenancy), README de PowerSync et ElectricSQL, ADR-001 à ADR-003 du dépôt.
```
1. À partir des sources, écris la procédure exacte pour développer sur un Postgres Docker local et déployer sur Supabase sans perdre la RLS ni les rôles. Liste les pièges.
2. Compare les approches multi-tenant documentées par Supabase et par Filament.
3. Quelles options de synchronisation hors ligne sont documentées pour Expo + Supabase, avec leurs limites ?
4. Les ADR proposés du dépôt sont-ils cohérents avec ces documentations ? Liste les contradictions.
Cite les sources. Français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie : retours d'expérience 2024-2026 (articles, conférences, post-mortems) d'entreprises qui ont construit un SaaS multi-tenant sur Supabase avec RLS, ou sur Laravel + Filament. Problèmes de performance, de sécurité, de coût, de migration hors de Supabase. Compare aussi Expo et Flutter pour une app de terrain avec photos hors ligne. Recommandation finale pour une petite équipe qui développe avec un assistant IA (Claude Code).
```

## 4. Perplexity ou ChatGPT
```
Donne la dernière version stable, la date de sortie et la licence de : Next.js, React, Expo SDK, React Native, Flutter, Laravel, Filament, Supabase CLI, PostgreSQL, GSAP, Motion (motion.dev), Lenis, Three.js, React Three Fiber, Rive runtime, Lottie web, Playwright. Tableau avec lien vers la page de release ou le fichier LICENSE.
```
