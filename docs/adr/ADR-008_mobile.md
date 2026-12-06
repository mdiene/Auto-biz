# ADR-008 : application mobile (technologie par public, hors ligne)

Statut : **proposé** le 2026-12-06 (lot BK-006). L'acceptation est une décision J (Jaraaf) ; une nouvelle dépendance (PowerSync) serait une décision de Moussa. Source : `jaraaf/auto-biz/bekneeg/benchmarks/BK-006_application-mobile.md` (S1 à S8 cités par numéro). Tout chiffre tarifaire : **à confirmer**.

## Contexte
ADR-001 retient Expo dans un monorepo TypeScript. Moussa précise (2026-12-06) que les téléphones de l'équipe sont des Android d'entrée de gamme en majorité, avec quelques iPhone. Les statistiques web donnent environ 70 à 78 % d'Android au Sénégal (S1) : les deux plateformes sont nécessaires. La couverture 4G est élevée sur le papier (S8), mais le débit réel n'est pas connu : le réseau est traité comme instable.

## Décision proposée
1. **Patron, terrain, chauffeurs** : Expo (React Native, TypeScript), qui partage les types et la validation du monorepo (ADR-001). Version du SDK épinglée, montée de version planifiée par semestre (S2, S3).
2. **Clients** : PWA d'abord (zéro installation, lien WhatsApp). Une PWA seule ne suffit pas sur le terrain : sur iPhone, push et tâches de fond sont limités (S6).
3. **Hors ligne** : file d'envoi locale persistante, sur deux ou trois flux seulement (état des lieux photo, saisie de prospect, frais chauffeur), ouverts un à un : même un produit établi (Fleetio Go) limite le hors ligne aux seules inspections (S5). Photos compressées avant envoi, envoi idempotent, conflit signalé et jamais écrasé en silence (règles `.claude/rules/mobile.md`). Le comportement en arrière-plan reste **à tester** avant de figer l'état des lieux.
4. **Essai avant de figer** : l'état des lieux hors ligne est essayé sur un Android d'entrée de gamme (essai hors ligne photo, hors périmètre de ce lot).

## Alternatives écartées
- **Flutter** : casse le partage de types avec le monorepo TypeScript ; reste l'alternative si l'essai Expo échoue de façon mesurée sur Android d'entrée de gamme (S7, sources biaisées).
- **PWA seule pour tous** : trop fragile hors ligne sur iPhone (S6).
- **PowerSync** (synchronisation hors ligne tierce, licence FSL d'après le tableau de bord, **non revérifiée**) : écartée à ce stade, car c'est une nouvelle dépendance et un service tiers. La reprendre est une décision de Moussa.

## Conséquences
Aucune dépendance nouvelle. Les lots ROAD-80 (socle et tableau de bord patron), ROAD-81 (état des lieux hors ligne) et ROAD-82 (chauffeurs) gardent leur découpage. Tarifs EAS et versions Expo : à confirmer avant tout engagement (S4).
