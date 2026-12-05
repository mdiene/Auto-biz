# BK-006 : application mobile (patron, terrain, chauffeurs, clients)

Fiche : `../idees/BK-006.md`.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : définir l'application mobile la plus moderne possible pour : (a) le patron (tableau de bord, validations, alertes) ; (b) l'équipe terrain (état des lieux photo hors ligne, reprise, prospects) ; (c) les chauffeurs (missions, navigation, frais) ; (d) plus tard les clients (catalogue, réservations, suivi d'import, documents, paiement).
Étudie les applications de référence : Turo, Getaround, Sixt, Carvana, Cars24, Uber Driver, Yango/Heetch (chauffeurs à Dakar), Fleetio Go, Wave (paiement), et 3 apps primées (Apple Design Awards, Google Play Best of) pour leurs motifs UX.
Produis : parcours écran par écran pour (a), (b), (c) ; motifs UX modernes (feuilles modales, actions par glissement, haptique, widgets, Live Activities, notifications riches, biométrie) ; contraintes Android d'entrée de gamme et réseau faible ; stratégie hors ligne ; recommandation PWA vs Expo vs Flutter pour chaque public.
Format : BK-000.
```

## 2. NotebookLM
Sources à ajouter : guides Apple Human Interface Guidelines (Navigation, Sheets, Haptics), Material Design 3 (Navigation, Motion), documentation Expo (Camera, ImagePicker, offline, notifications, EAS Update), pages produit Fleetio Go et Getaround Connect.
```
1. Décris l'écran idéal d'état des lieux d'un véhicule (photos guidées, dommages, signature) en respectant ces guides.
2. Quels motifs de navigation conviennent à une app patron (consultation rapide) et à une app chauffeur (une tâche à la fois) ?
3. Quelles API Expo couvrent chaque besoin, et leurs limites hors ligne ?
Cite les sources. Français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie : usages du smartphone au Sénégal en 2025-2026 (parts Android/iOS, gammes de prix, débit 4G réel, coût de la donnée), et leçons des apps qui marchent à Dakar (Wave, Yango, Expat-Dakar, Jumia). Qu'est-ce qui rend une app adoptée par des employés peu habitués au numérique ? Recommandations concrètes de conception.
```

## 4. Perplexity ou ChatGPT
```
Quelles sont les parts de marché Android et iOS au Sénégal en 2025-2026 et les modèles de téléphones les plus vendus ? Sources datées (StatCounter, ARTP, GSMA).
```
