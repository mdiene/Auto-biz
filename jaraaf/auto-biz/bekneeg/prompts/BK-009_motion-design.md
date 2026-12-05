# BK-009 : motion design et outils visuels

Fiche : `../idees/BK-009.md`. Coller d'abord `BK-000_contexte-et-grille-commune.md`.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : constituer la boîte à outils motion design d'un site automobile premium et d'une app mobile, rapides sur 4G et accessibles.
Compare (version, licence exacte, poids gzip, compatibilité React/Next.js et React Native, courbe d'apprentissage, cas d'usage) :
- web : GSAP (+ ScrollTrigger, SplitText), Motion (motion.dev), Lenis, View Transitions API, CSS scroll-driven animations, Anime.js, Theatre.js, AutoAnimate ;
- formats : Lottie (dotLottie), Rive, vidéo (AV1/WebM/MP4, poster, lecture différée) ;
- 3D : Three.js, React Three Fiber + drei, Spline, model-viewer (glTF), 360° par séquence de photos ;
- mobile : Reanimated, Moti, Skia, Lottie et Rive pour React Native ; haptique.
Puis :
1. Les 20 motifs motion qui vendent une voiture (héros, révélation de la carrosserie, transition carte → fiche, galerie, 360°, compteurs, frise, filtres animés, chargement squelette, bouton WhatsApp…), avec l'outil adapté à chacun et son coût en performance.
2. Règles d'accessibilité (WCAG 2.2 : 2.2.2, 2.3.3), `prefers-reduced-motion`, durée et courbes recommandées.
3. Budget de performance : combien de Ko de JS motion acceptable, comment mesurer (INP, CLS, LCP).
4. Recommandation : pile motion minimale V1 et options V2.
Format : BK-000.
```

## 2. NotebookLM
Sources à ajouter : documentation GSAP (licence et ScrollTrigger), motion.dev, Lenis (README), MDN View Transitions et scroll-driven animations, Rive et LottieFiles (licences, runtimes), docs React Native Reanimated, WCAG 2.2 (2.2.2 et 2.3.3), web.dev (INP, CLS), `maquettes/site-public/index.html` du dépôt.
```
1. Pour chaque animation de la maquette v0, propose l'outil le plus léger qui la réalise, d'après les sources.
2. Quelles animations de la maquette posent un risque d'accessibilité ou de performance ?
3. Compare les licences de GSAP, Motion, Lenis, Rive et Lottie pour un produit SaaS revendu à plusieurs clients.
4. Écris une charte motion (durées, courbes, distances, règles) pour le design system.
Cite les sources. Français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie : tendances motion design web 2025-2026 dans l'automobile et le luxe (sites primés Awwwards, FWA, CSS Design Awards). Pour chaque tendance : exemples avec URL, technique, impact mesuré si publié, compatibilité mobile bas de gamme. Termine par 10 idées de motion originales pour un concessionnaire à Dakar (lumière, couleurs, culture locale), sans copier un site existant.
```

## 4. Perplexity ou ChatGPT
```
Dernière version, date et licence de : GSAP, Motion (motion.dev), Lenis, Rive runtime web, dotLottie web, Three.js, React Three Fiber, Theatre.js, React Native Reanimated, Moti. Tableau avec lien vers la release ou le LICENSE.
```

## Autres outils visuels à évaluer dans la même passe
Génération et retouche de visuels (détourage des photos de véhicules, fonds de studio cohérents), vidéo courte pour les réseaux (Remotion pour des vidéos de véhicules générées depuis la fiche), icônes (Lucide, Phosphor), typographies libres adaptées au français.
