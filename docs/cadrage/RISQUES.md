# Registre des risques : auto-biz (brouillon G5)

| Id | Risque | Probabilité | Impact | Parade | Responsable |
|---|---|---|---|---|---|
| RSK-01 | Les porteurs tiennent à Laravel/MySQL (pile du CDC) | moyenne | moyen | ADR-001 avec option B (Laravel + Filament sur Postgres) ; décision en atelier avant G2 | Moussa |
| RSK-02 | Fuite de données entre concessions (RLS mal écrite) | faible | critique | Tests d'étanchéité obligatoires (R-01), lots C, `seetkat` | base-donnees, securite |
| RSK-03 | Réseau mobile irrégulier : site lent, état des lieux impossible | haute | haut | Budget de poids, images adaptatives, hors ligne mobile | designer, developpeur-mobile |
| RSK-04 | Accès API Orange Money lent ou contractuel | haute | moyen | aucun agrégateur ni API pour l'instant : saisie manuelle (DEC-009) | Moussa |
| RSK-05 | Réglementation mouvante (âge des véhicules importés, TVA, facture normalisée) | moyenne | haut | `parametres_legaux` sourcés, classe C, veille | conformite |
| RSK-06 | Contenus absents (photos pro, textes, logo) au moment du site | haute | moyen | Q5, séance photo planifiée, gabarits de prise de vue | Moussa + porteurs |
| RSK-07 | Dérive de périmètre (« encore une fonction ») | haute | haut | Règle du CDC : pas de module sans accord ; idées via Bëkk-néeg | orchestrateur |
| RSK-08 | Licences : GSAP (gratuit mais propriétaire), composants AGPL | moyenne | moyen | Vérification de licence à l'essai de pile ; préférer MIT (Motion, Lenis) | architecte |
| RSK-09 | Coûts d'hébergement et de messagerie (WhatsApp au message) | moyenne | moyen | Estimation dans BK-004/BK-005 ; plafonds et alertes | Moussa |
| RSK-10 | Adoption par l'équipe (5-10 personnes peu outillées) | moyenne | haut | Formation par rôle, écrans mobiles simples, démo à chaque module | redacteur |
| RSK-11 | Données personnelles (pièces d'identité) : non-conformité | moyenne | haut | Analyse `aegis-conformite-app` en G4, déclaration CDP à confirmer | conformite |
| RSK-12 | Dépendance à un seul fournisseur (Supabase) | faible | moyen | SQL standard, migrations portables, sauvegardes exportables (ADR-003) | architecte |
