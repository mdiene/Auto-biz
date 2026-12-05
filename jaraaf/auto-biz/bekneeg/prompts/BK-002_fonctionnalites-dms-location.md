# BK-002 : fonctionnalités des logiciels de concession (DMS) et de location

Fiche : `../idees/BK-002.md`.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : établir la liste exhaustive des fonctionnalités d'un système de gestion de concession automobile (DMS) et d'un logiciel de location de véhicules, pour vérifier que notre cahier des charges n'oublie rien.
Étudie au moins : Keyloop, CDK Global, DealerSocket, Reynolds & Reynolds, Pinewood (Pinnacle), DealerCenter, Frazer (VO indépendants), HQ Rental Software, Rent Centric, Rentall, Booqable, Fleetio, Odoo (Fleet, Sales, Rental), et 2 solutions africaines si elles existent.
Produis :
1. Une matrice « fonctionnalité × outil » (au moins 60 fonctionnalités regroupées : stock et parc, ventes, reprise, financement, F&I, location, état des lieux, cautions, chauffeurs, import, CRM et prospection, SAV et atelier, finances, créances, dettes, avoirs, documents et e-signature, rapports, portail client, intégrations).
2. Pour chaque fonctionnalité : indispensable, utile ou superflue pour une concession de 20 à 50 véhicules au Sénégal, avec justification.
3. Les 15 indicateurs (KPI) qu'un patron de concession suit chaque jour et chaque mois, avec leur formule.
4. Les règles métier pièges (chevauchement de réservations, cautions, coût de revient d'import, commissions, dépôt-vente) et comment ces outils les traitent.
Format : BK-000.
```

## 2. NotebookLM
Sources à ajouter : pages produit et documentation publique de Keyloop, Pinewood, HQ Rental Software, Rent Centric, Fleetio, Odoo Fleet/Rental ; le CDC v1.0 (PDF) et `docs/cadrage/CDC_v2_renforce.md` du dépôt.
```
Compare le cahier des charges (CDC v1.0 et CDC v2) avec les fonctionnalités décrites dans les autres sources.
1. Fais la liste des fonctionnalités présentes dans les logiciels du marché et absentes de notre CDC v2.
2. Fais la liste de celles du CDC v2 qui sont plus ambitieuses que le marché (risque de complexité).
3. Pour la location : décris étape par étape le processus de réservation, départ, retour, clôture tel que le font ces logiciels, et compare-le à notre module M3.
4. Pour l'état des lieux : quelles données, photos et signatures sont collectées ?
Cite la source de chaque point. Réponds en français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie : comment les concessionnaires et loueurs de véhicules en Afrique de l'Ouest francophone (Sénégal, Côte d'Ivoire, Mali, Burkina, Guinée) et au Maroc gèrent-ils aujourd'hui leur activité (Excel, logiciels locaux, ERP, Odoo, logiciels internationaux) ? Quelles douleurs reviennent (impayés, cautions, suivi des chauffeurs, importations, documents) ? Existe-t-il des éditeurs africains de DMS ou de logiciels de location ? Donne noms, URL, prix publics, clients cités. Conclus sur l'opportunité d'un produit réplicable (SaaS) pour ce marché.
```

## 4. Perplexity ou ChatGPT
```
[Coller BK-000]
Liste les logiciels de gestion de location de voitures utilisés en Afrique (Sénégal, Côte d'Ivoire, Maroc, Nigeria, Kenya) et leurs prix publics. Liste aussi les fonctionnalités « état des lieux numérique » et « gestion des cautions » proposées par HQ Rental, Rent Centric, Booqable et Rentall. Tableau + sources.
```
