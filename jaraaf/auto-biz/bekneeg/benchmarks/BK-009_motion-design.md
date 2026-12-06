# BK-009 : benchmark motion design et outils visuels

Consultation : **2026-12-06** (session auto-biz). Sources : pages ouvertes par WebFetch (P) ou reprises du benchmark BK-003 §1, où elles étaient marquées (R) (à revérifier). Poids et tarifs : à confirmer à la date de décision. Rien n'a été mesuré sur téléphone : les performances mobiles restent à mesurer à l'essai EP-06.

## 1. Constats

| Outil | Licence | Poids / usage | Source |
|---|---|---|---|
| Motion (motion.dev, React) | MIT ; certaines API Motion+ sous licence propre (R, BK-003) | (P) composant `motion` environ 33 Ko ; `LazyMotion` + `m` un peu plus de 5 Ko au rendu initial, `domAnimation` +24 Ko ; `useAnimate` mini 3,3 Ko (Rollup, Webpack un peu plus) | https://motion.dev/docs/react-reduce-bundle-size |
| Lenis (défilement doux) | (P) MIT, darkroom.engineering | (P) « quelques Ko », sans dépendance ; `respectReducedMotion` vrai par défaut : lissage coupé, `scrollTo` instantané | https://github.com/darkroomengineering/lenis |
| GSAP | (P) licence « Standard No Charge » : usage commercial couvert, plugins (SplitText, MorphSVG) inclus ; interdit pour des outils d'animation visuels concurrents de Webflow ; Webflow peut modifier la licence (versions antérieures restent utilisables) | non lu | https://gsap.com/community/standard-license/ |
| Three.js / React Three Fiber | MIT (R, BK-003) | R3F environ 50 Ko gzip, Three.js 140-170 Ko selon sources (R) | BK-003 §1 |
| Rive | runtimes MIT ; export de production via plan payant (R, BK-003) | non mesuré | BK-003 §1 |
| Lottie | non trouvé (licence, poids) | - | - |
| View Transitions | Baseline « newly available » même document ; inter-documents partiel sous Firefox (R, BK-003) | natif, 0 Ko | BK-003 §1 |
| CSS natif (animations, `animation-timeline`, `prefers-reduced-motion`) | - | 0 Ko ; la maquette v0 l'utilise déjà | maquettes/ |

**Analyse.** GSAP gratuit ne bloque plus la licence pour un site de concession (usage permis) ; le risque porte sur un futur outil de création d'animations pour les clients, que le produit n'a pas prévu : point à reconfirmer auprès de l'éditeur si ce produit apparaît. La base sans risque reste Motion + Lenis (MIT, légers). 3D temps réel : écartée en V1 (DEC-005 proposé, hors périmètre du PRD) ; Three.js ou Rive seulement pour une section précise après mesure sur téléphone d'entrée de gamme.

## 2. Grille (1 à 5, jugement)

| Option | Coût | Maturité | Adéquation | Effort | Risque | Licence | Total /30 |
|---|---|---|---|---|---|---|---|
| A. CSS natif + Motion (chargé à la demande) + Lenis | 5 | 4 | 5 | 4 | 5 | 5 | 28 |
| B. A + GSAP pour les scènes complexes | 5 | 5 | 4 | 3 | 4 | 3 | 24 |
| C. A + 3D (R3F) ou Rive | 3 | 3 | 2 | 2 | 2 | 4 | 16 |

## 3. Recommandation
**A**, B seulement pour une scène que A ne tient pas. Règles : durées et courbes en jetons du design system (ROAD-05) ; `prefers-reduced-motion` respecté partout (EX-031) ; budget : LCP mobile 4G < 2,5 s (EX-030). À vérifier : poids réels après build, version stable de Motion et Lenis, texte de licence de Motion+.
