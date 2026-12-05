# BK-001 : sites automobiles de référence, motion design et UX

Fiche : `../idees/BK-001.md`. Veille préliminaire déjà faite : `../benchmarks/BK-001_veille-web-preliminaire.md` (22 sites ; pages non ouvertes, à confirmer).

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : benchmark des 20 meilleurs sites web automobiles (constructeurs, concessionnaires, marketplaces de VO, loueurs, sites primés Awwwards / CSS Design Awards / Webby 2023-2026) pour inspirer le site public de notre concession.
Pour chaque site : URL, catégorie, ce qui est remarquable (héros, storytelling au scroll, transitions, 360°, configurateur, fiche véhicule, filtres, tunnel de réservation ou d'achat, WhatsApp/chat), technique probable (WebGL/Three.js, GSAP, Motion, Lottie, Rive, vidéo), performance mobile mesurée si disponible (PageSpeed, Core Web Vitals), accessibilité, et UNE idée réutilisable sans copie.
Puis : 
- les 15 motifs de motion design les plus efficaces pour vendre des voitures, classés par impact commercial et coût en performance ;
- ce qui est déconseillé pour un public mobile en Afrique de l'Ouest (poids, 3D temps réel, vidéo lourde) et l'alternative légère ;
- la structure de page idéale (accueil, catalogue, fiche véhicule, location, import, reprise) avec les blocs dans l'ordre.
Format : BK-000 + tableau « motif × impact × coût perf × exemple ».
```

## 2. NotebookLM (carnet « Workflow vibe coding » ou nouveau carnet « auto-biz benchmark »)
Sources à ajouter (URL) : les pages d'accueil et une fiche véhicule de 8 à 10 sites de la veille (Porsche, Polestar, Rivian, Carvana, Cars24, Aramisauto, Carwow, Sixt, Turo, Getaround) ; la page Awwwards « automotive » ; le guide web.dev Core Web Vitals ; le guide WCAG 2.2 « Animation from Interactions ».
```
À partir uniquement des sources de ce carnet :
1. Liste les techniques de mise en scène des véhicules (photo, vidéo, 360°, 3D, défauts annotés) avec la source pour chacune.
2. Compare les fiches véhicules : quelles informations sont montrées au-dessus de la ligne de flottaison sur mobile, dans quel ordre ?
3. Compare les tunnels de réservation (location) et de réservation avec acompte (vente) : nombre d'étapes, champs demandés, moment du paiement.
4. Quelles règles d'accessibilité concernent les animations, et comment ces sites les respectent-ils ?
5. Fais une synthèse en 10 recommandations pour un concessionnaire de Dakar, chacune reliée à une source du carnet.
Réponds en français, cite la source de chaque affirmation.
```
Option : générer un **Audio Overview** en français de 10 minutes pour le présenter aux porteurs du projet.

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Fais une recherche approfondie sur l'état de l'art 2025-2026 des sites web de concessionnaires et marketplaces automobiles, en Europe, aux États-Unis, en Inde, au Maroc, au Nigeria, au Kenya et en Afrique du Sud. Je veux : les sites les plus innovants et pourquoi ; les tendances UX (recherche conversationnelle, comparateur, vente 100 % en ligne, livraison à domicile, inspection transparente, reprise instantanée) ; les tendances visuelles (dark mode « showroom », typographies, motion, micro-interactions) ; les résultats chiffrés publiés (taux de conversion, temps passé) avec source. Termine par un cahier d'inspiration en 12 points pour notre site, et une liste de 10 sites à étudier en priorité avec leur URL.
```

## 4. Perplexity ou ChatGPT (recherche web)
```
[Coller BK-000]
Trouve les sites automobiles (concessionnaires, loueurs, marketplaces) récompensés par Awwwards, CSS Design Awards, FWA ou Webby Awards entre 2023 et 2026. Pour chacun : nom, URL, prix obtenu et date, agence qui l'a réalisé, technologies citées. Ajoute 5 sites de concessionnaires africains reconnus pour leur qualité. Tableau + sources.
```

## Ce qu'on rapporte à Bëkk-néeg
Les réponses brutes (copier-coller ou export) dans `../benchmarks/BK-001_retours/` ; la synthèse notée sera écrite dans `../benchmarks/BK-001.md`.
