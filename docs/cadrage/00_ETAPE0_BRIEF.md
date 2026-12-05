# Étape 0 : analyse du cahier des charges « Auto Business Manager » v1.0

Date : 2026-12-05. Source : PDF de 17 pages remis à Moussa (« Cahier des charges fonctionnel et technique », version 1.0, document de cadrage initial).
Lecture seule. Aucun code. Attend le feu vert G0 de Moussa.

## 1. Ce qui a été trouvé

| Élément | Constat |
|---|---|
| Dépôt `auto-biz` | vide (aucun commit) au 2026-12-05 |
| `CLAUDE.md`, `docs/`, `.claude/agents/` | rien avant cette session |
| Trousse Tabax / Jaraaf | absente du conteneur cloud (pas de `C:\IT-Mozaic`, pas de PowerShell) |
| Maquette ou site existant du client | aucun (« il n'a aucune base ») |
| Outils disponibles | Docker, psql, Node 22, PHP, Composer |

## 2. Résumé du CDC v1.0 (source)

- Entreprise : vente VN/VO, location avec ou sans chauffeur, importation. Parc 20 à 50 véhicules, 5 à 10 personnes.
- Supports : ordinateur, tablette, téléphone (application web responsive, **pas d'application à installer**).
- Pile envisagée : Laravel 12, PHP 8.2+, MySQL, Blade, Bootstrap 5, JavaScript.
- 9 profils : patron/administrateur, secrétaire, commercial, responsable location, responsable importation, responsable SAV/parc, comptable, chauffeur, client. Permissions configurables par action (consulter, créer, modifier, valider, annuler).
- 12 modules livrés un par un, dans l'ordre : 1 parc, 2 ventes, 3 locations, 4 importations, 5 CRM, 6 prospection, 7 SAV et maintenance, 8 secrétariat, 9 finances, 10 documents et contrats, 11 personnel et accès, 12 tableaux de bord et notifications.
- Site public (§5, 5 lignes) : accueil, véhicules à vendre et à louer, service d'importation, fiches, devis, réservation, assistance, contact, connexion client.
- 10 règles de gestion communes (§6), exigences non fonctionnelles (§7), méthode « un module à la fois » en 6 étapes (§8), 9 critères d'acceptation (§9), points à confirmer (§10).

## 3. Analyse

### Points forts
- Découpage clair en modules avec une règle de gestion et des livrables par module.
- Règles métier saines : VIN unique, non-chevauchement, cautions séparées des recettes, opérations financières jamais supprimées, documents sensibles protégés, permissions côté serveur.
- Méthode de validation stricte, compatible avec Tabax (un lot = spécifié, développé, testé, validé).
- Réalisme : le module financier ne prétend pas remplacer un logiciel comptable certifié.

### Notes
- **Clarté : 7/10.** Le périmètre fonctionnel est lisible et bien structuré.
- **« Un agent autonome pourrait-il l'implémenter ? » : 4/10.** Il manque le modèle de données, les cas limites, les écrans, les volumes, les règles de calcul (prix de location, commissions, pénalités), les intégrations et toute la partie site public.

### Angles morts et écarts (GAP-)

| Id | Écart | Gravité | Correction proposée | Agent |
|---|---|---|---|---|
| GAP-01 | Le site public n'existe pas dans le plan des 12 modules (5 lignes au §5, aucun module, aucun ordre) alors que c'est la vitrine commerciale | haute | Module M13 « Site public nouvelle génération » avec lots dédiés | orchestrateur, designer |
| GAP-02 | Ordre des modules incohérent : ventes (M2) et locations (M3) exigent un client rattaché, mais le CRM arrive en M5 | haute | Socle M0 + fiche client minimale avant les ventes | orchestrateur |
| GAP-03 | Aucun module « socle » : authentification, rôles, permissions, journal d'audit, paramètres, numérotation des documents sont dispersés dans M11 (avant-dernier) alors que tout en dépend | haute | Module M0 « Socle plateforme » en premier | architecte |
| GAP-04 | Pas d'application mobile (« sans installer obligatoirement une application ») alors que le besoin terrain (état des lieux photo hors ligne, chauffeurs, alertes patron) l'appelle | moyenne | PWA d'abord, app Expo « terrain » ensuite (Q3) | architecte |
| GAP-05 | Mono-entreprise implicite : pas de multi-agences ni de réplicabilité pour d'autres concessionnaires | haute (objectif de Moussa) | Multi-concession dans le schéma dès M0 (ADR-002) | base-donnees |
| GAP-06 | MySQL imposé alors que la cible est Postgres local puis Supabase | haute | ADR-001 et ADR-003 | architecte |
| GAP-07 | Créances, dettes fournisseurs et avoirs non traités (seulement « soldes et créances ») | haute | M9 étendu : avoirs, dettes fournisseurs, échéanciers, relances, balance âgée | orchestrateur |
| GAP-08 | Aucune fiscalité : TVA, mentions de facture, numérotation inaltérable, facture normalisée | haute | Table `parametres_legaux` sourcée, validation du comptable (Q14), classe C | conformite |
| GAP-09 | Protection des données personnelles absente (pièces d'identité, permis, téléphones) | haute | Conformité à la loi sénégalaise sur les données personnelles (à confirmer avec la CDP), consentement, conservation, registre | conformite |
| GAP-10 | Paiement en ligne et mobile money seulement « enregistrés », pas encaissés | moyenne | Intégration agrégateur en V2 (Q4) | architecte |
| GAP-11 | Location : pas de règles de kilométrage inclus, carburant, franchise, zones, âge du conducteur, liste noire, contrôle du permis | moyenne | Paramètres par catégorie (Q8) | orchestrateur |
| GAP-12 | Reprise (trade-in) et dépôt-vente cités en provenance, sans processus | moyenne | Processus de reprise et de dépôt-vente dans M1/M2 | orchestrateur |
| GAP-13 | Aucun indicateur défini pour le tableau de bord du patron | moyenne | Liste de KPI (CDC v2 §M12) | redacteur |
| GAP-14 | Non fonctionnel flou : pas de volumes, temps de réponse, RPO/RTO, budget d'hébergement, réseau mobile faible | moyenne | Exigences chiffrées (CDC v2 §7) | architecte |
| GAP-15 | Accessibilité, SEO, performance du site public non mentionnés | moyenne | WCAG 2.2 AA, SEO local, Core Web Vitals | designer |
| GAP-16 | Aucune stratégie de tests ni de données de démonstration | moyenne | Plan de recette `EX-`, jeu de données fictif | testeur |
| GAP-17 | Chauffeurs : disponibilités et missions, mais rien sur frais de mission et per diem (risque de glisser vers la paie) | basse | Hors paie (classe C) ; frais de mission seulement | orchestrateur |
| GAP-18 | Pas de gestion des pièces détachées ni du stock garage | basse | Hors V1, à confirmer (Q7) | — |
| GAP-19 | Notifications WhatsApp/SMS « après configuration » sans fournisseur ni coût | basse | Benchmark BK-004 | chercheur |
| GAP-20 | Pas de marque, de charte ni de contenus (photos, textes) | moyenne | Q5 ; direction visuelle à valider sur maquette v0 | designer |

## 4. Cinq questions (avec réponse par défaut)

Voir `docs/QUESTIONS_PROPRIETAIRE.md`, Q1 à Q5 : pile technique, réplicabilité, application mobile, paiement en ligne, identité.

## 5. Recommandation

Garder l'ossature du CDC v1.0 (modules, règles, méthode), mais la renforcer : socle M0, CRM minimal avant les ventes, site public M13, mobile M14, finances étendues (avoirs, dettes), multi-concession, pile Postgres/Supabase. Version proposée : `CDC_v2_renforce.md`.
