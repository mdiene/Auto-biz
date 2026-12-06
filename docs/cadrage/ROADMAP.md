# Feuille de route et tableau de travail : auto-biz (brouillon G7)

Hypothèses : Moussa + sessions Claude Code (méthode Tabax, lots parallèles en worktrees quand les chemins sont disjoints) ; validation par les porteurs à la fin de chaque module ; début S1 = semaine du 2026-12-07 ; une semaine de pause en fin d'année. Durées = estimations à revoir après l'essai de pile (G1).

## Vue d'ensemble

| Phase | Semaines | Contenu | Jalon |
|---|---|---|---|
| P0 Cadrage | S1-S3 | G0-G7 : benchmarks, essai de pile, PRD, specs, maquettes, ADR, recette, lots | « GO codage » |
| P1 Fondations | S4-S6 | M0 socle (multi-concession, auth, rôles, audit, numérotation, paramètres), M5 fiche client minimale | démo : connexion, rôles, 2 concessions étanches |
| P2 Parc + vitrine | S7-S10 | M1 parc, M13 site public V1 (accueil, catalogue, fiche, contact, WhatsApp) | **site public en préproduction** |
| P3 Commerce | S11-S14 | M2 ventes (devis, réservation, facture, avoir, reprise), M6 prospection | **MVP démontrable** : site → prospect → devis → vente |
| P4 Location | S15-S18 | M3 locations, état des lieux (PWA), chauffeurs ; site : réservation de location | démo location de bout en bout |
| P5 Argent | S19-S21 | M9 caisse, créances, dettes, avoirs, balance âgée, exports | démo clôture de caisse |
| P6 Import + SAV | S22-S25 | M4 importations (suivi client), M7 SAV et maintenance | démo dossier d'import |
| P7 Pilotage | S26-S28 | M10 documents et signatures, M8 secrétariat, M12 tableaux de bord et notifications | tableau de bord patron |
| P8 Mobile (parallèle) | S20-S30 | M14 phase B : app Expo terrain (patron, état des lieux hors ligne, chauffeurs) | app en test interne |
| P9 Mise en service | S29-S31 | recette complète, reprise des données, formation, préproduction puis production (Moussa) | mise en ligne |
| Marketing (parallèle, `gewel`) | S4-S31 | marque (S4-S6), textes et SEO du site (S7-S10), calendrier éditorial et modèles WhatsApp (S9), plan de lancement (S28-S31) | marque validée par les porteurs |
| V2 | après S31 | app client (M14 C), anglais, OCR, GPS, 2ᵉ concession | |

Repères : **MVP ≈ 14 semaines** (mi-mars 2027) ; **V1 complète ≈ 31 semaines** (début juillet 2027).

## Lots (ROAD-)

| Id | Lot | Module | Classe | Dépend de | Agent |
|---|---|---|---|---|---|
| ROAD-00 | Monorepo, outillage, CI, Postgres local, harnais de tests | — | courant | ADR-001 | architecte, executant |
| ROAD-01 | Schéma socle : concessions, agences, utilisateurs, rôles, permissions + RLS | M0 | **C** | ROAD-00 | base-donnees |
| ROAD-02 | Authentification, sessions, 2FA | M0 | **C** | ROAD-01 | developpeur-web, securite |
| ROAD-03 | Journal d'audit, numérotation des documents, `parametres_legaux` | M0 | **C** | ROAD-01 | base-donnees |
| ROAD-04 | Écrans d'administration : concession, agences, utilisateurs, matrice des droits | M0 | courant | ROAD-02 | developpeur-web |
| ROAD-05 | Design system (jetons, composants, motion) | — | courant | maquettes validées | designer |
| ROAD-06 | Fiche client minimale + détection de doublons | M5 | courant | ROAD-01 | base-donnees, developpeur-web |
| ROAD-10 | Schéma parc (véhicules, photos, documents, statuts, historique, coûts) | M1 | **C** | ROAD-01 | base-donnees |
| ROAD-11 | Écrans parc : liste, fiche, galerie, statuts | M1 | courant | ROAD-10 | developpeur-web |
| ROAD-12 | Inspection, défauts annotés, 360°, échéances | M1 | courant | ROAD-11 | developpeur-web |
| ROAD-13 | Dépôt-vente, reversements au déposant (commission seule en recette) et coût complet | M1 | courant | ROAD-11 | developpeur-web |
| ROAD-20 | Site public : accueil + motion | M13 | courant | ROAD-05 | designer, developpeur-web |
| ROAD-21 | Site public : catalogue, filtres, comparateur | M13 | courant | ROAD-10 | developpeur-web |
| ROAD-22 | Site public : fiche véhicule, demande → prospect | M13 | courant | ROAD-21, ROAD-06 | developpeur-web |
| ROAD-23 | SEO, données structurées, performance, accessibilité | M13 | courant | ROAD-22 | developpeur-web, testeur |
| ROAD-30 | Ventes : devis, étapes, réservation | M2 | courant | ROAD-11, ROAD-06 | developpeur-web |
| ROAD-31 | Factures, avoirs, reçus, PDF (Q14 tranchée avant ouverture) | M2 | **C** | ROAD-03, ROAD-50a | developpeur-web, base-donnees |
| ROAD-32 | Reprise (trade-in), livraison signée | M2 | courant | ROAD-30 | developpeur-web |
| ROAD-33 | Prospection : pipeline, tâches, conversion | M6 | courant | ROAD-22 | developpeur-web |
| ROAD-40 | Schéma locations (un véhicule par contrat) + avenants de prolongation + contrainte d'exclusion + tarifs | M3 | **C** | ROAD-10 | base-donnees |
| ROAD-41 | Réservations, calendrier, contrats, cautions | M3 | courant | ROAD-40 | developpeur-web |
| ROAD-42 | État des lieux numérique (PWA, photos, signature) | M3 | courant | ROAD-41 | developpeur-web |
| ROAD-43 | Chauffeurs et missions ; réservation de location sur le site | M3/M13 | courant | ROAD-41 | developpeur-web |
| ROAD-50a | Paiements saisis à la main, validation, reçus REC-, référence de transaction unique (MVP) | M9 | **C** | ROAD-03, ROAD-06 | base-donnees, developpeur-web |
| ROAD-50b | Caisse et clôture, cautions (avec mode, référence, session de caisse), chèques | M9 | **C** | ROAD-50a, ROAD-40 | base-donnees, developpeur-web |
| ROAD-95 | Jeu de démonstration (concession fictive, véhicules des maquettes, 2 locations dont une prolongée) | — | **C** (base) | ROAD-50a, ROAD-41 | base-donnees |
| ROAD-51 | Créances, échéanciers, relances, balance âgée | M9 | courant | ROAD-50b | developpeur-web |
| ROAD-52 | Dettes fournisseurs, avoirs fournisseurs, exports | M9 | courant | ROAD-50b | developpeur-web |
| ROAD-60 | Importations : dossiers, étapes, frais, coût de revient | M4 | **C** | ROAD-10, ROAD-03 | base-donnees, developpeur-web |
| ROAD-61 | Suivi d'import côté client | M4/M13 | courant | ROAD-60 | developpeur-web |
| ROAD-62 | SAV, garanties, entretiens, sinistres | M7 | courant | ROAD-10 | developpeur-web |
| ROAD-70 | Documents, modèles, signature électronique | M10 | courant | ROAD-31 | developpeur-web |
| ROAD-71 | Secrétariat, agenda, rendez-vous en ligne | M8 | courant | ROAD-06 | developpeur-web |
| ROAD-72 | Tableaux de bord, KPI, rapports, notifications | M12 | courant | tous | developpeur-web |
| ROAD-80 | App Expo : socle, connexion, tableau de bord patron | M14 | courant | ROAD-02 | developpeur-mobile |
| ROAD-81 | App Expo : état des lieux hors ligne | M14 | courant | ROAD-42 | developpeur-mobile |
| ROAD-82 | App Expo : chauffeurs et missions | M14 | courant | ROAD-43 | developpeur-mobile |
| ROAD-90 | Recette, reprise de données, formation, mise en service | — | **C** (mise en ligne) | tous | testeur, redacteur |

Chaque lot reçoit sa spécification Tabax (10 lignes courant, 30 lignes C) au moment de son ouverture.

## Tableau de travail de la semaine en cours (S1, cadrage)

| Tâche | Qui | Échéance | Statut |
|---|---|---|---|
| Lire le brief Étape 0 et donner le feu vert G0 | Moussa | S1 | à faire |
| Atelier porteurs : Q1 à Q5 | Moussa + porteurs | S1 | à faire |
| Lancer les prompts BK-001 à BK-006 (NotebookLM, Gemini, Claude) | Moussa | S1 | à faire |
| Installer Tabax / Jaraaf / agents sur le poste | Moussa | S1 | à faire |
| Essai de pile selon `ESSAI_DE_PILE.md` | session Claude | S2 | prêt à lancer après Q1 |
| PRD v1 à partir du CDC v2 et des benchmarks | orchestrateur | S2 | à faire |
| Maquettes v1 (site, back-office, mobile) | designer | S2-S3 | v0 livrée |
| ADR acceptés, plan de recette, découpage final | orchestrateur | S3 | à faire |
