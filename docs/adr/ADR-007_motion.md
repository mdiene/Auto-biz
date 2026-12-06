# ADR-007 : boîte à outils motion du site public et de l'app

Statut : **accepté** le 2026-12-06 par Jaraaf (ticket T-20261206-1815-adr007-motion, réponse A). Proposé le 2026-12-06 (lot BK-009). Source : `jaraaf/auto-biz/bekneeg/benchmarks/BK-009_motion-design.md`.

## Décision proposée
Option A : CSS natif d'abord, Motion (licence MIT, import à la demande : `LazyMotion`) pour les transitions d'état, Lenis (MIT) pour le défilement doux ; View Transitions en amélioration progressive. Pas de 3D temps réel en V1. GSAP : autorisé seulement pour une scène précise, après mesure, la licence « No Charge » couvrant ce site mais pas un éventuel outil visuel d'animation vendu aux concessions.

## Conséquences
Motion et Lenis sont de nouvelles dépendances de `apps/web` : leur ajout se décide en J au lot ROAD-05. Jetons de durée et de courbe dans `packages/ui`. Chaque animation a une variante réduite testée.
