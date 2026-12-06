# Plan de recette : auto-biz (brouillon G6, 2026-12-05)

Chaque critère `EX-` est vérifiable par une commande, un test automatisé ou une démonstration notée. Un module n'est « TERMINÉ » (règle du CDC v1 §8) que si tous ses `EX-` sont verts et que les porteurs l'ont validé en démonstration.
Automatisation : SQL (pgTAP ou scripts d'assertion, modèle dans `jaraaf/auto-biz/bekneeg/tests/essai-pile-sql/`), tests unitaires de `packages/core`, E2E Playwright (bureau 1440 px, mobile 390 px, `--trace off`), Lighthouse et axe-core pour le site.

## Transversal (toutes les livraisons)

| Id | Critère | Vérification |
|---|---|---|
| EX-001 | Une concession ne lit ni n'écrit aucune donnée d'une autre, sur toutes les tables | test SQL par table (RLS + clés composées, R-01, R-05) |
| EX-002 | Un claim de concession dont l'utilisateur n'est pas membre ne donne accès à rien | test SQL |
| EX-003 | Chaque action protégée est refusée côté serveur sans le droit, même si l'appel est forgé | E2E : appel direct de l'API avec un rôle insuffisant → 403 |
| EX-004 | Toute migration a un retour arrière ; aller-retour sans écart de schéma | script CI (modèle EP-02) |
| EX-005 | Aucun secret dans le dépôt | analyse de secrets en CI |
| EX-006 | Pages bureau et mobile sans débordement ni erreur console | E2E captures 1440 / 390 |
| EX-007 | Accessibilité : aucune violation axe-core de niveau sérieux ou critique | axe-core en E2E |
| EX-008 | Actions sensibles journalisées (auteur, date, avant/après) | test : action → ligne dans le journal |
| EX-009 | Sauvegarde puis restauration complètes sur une base vide | procédure jouée et chronométrée (RTO ≤ 4 h) |

## M0 Socle
| Id | Critère |
|---|---|
| EX-010 | Le patron crée un utilisateur, lui donne un rôle, le suspend ; l'utilisateur suspendu ne peut plus se connecter |
| EX-011 | 2FA obligatoire pour patron et comptable |
| EX-012 | Numérotation DEV/FAC/AV/REC/CTR séquentielle par concession et par année, sans trou sous 20 créations concurrentes (modèle EP-07) |
| EX-013 | Un paramètre légal sans source ni date d'effet est refusé ; valeur « à confirmer » signalée à l'écran |

## M1 Parc
| Id | Critère |
|---|---|
| EX-020 | VIN unique par concession (même VIN accepté dans une autre concession) |
| EX-021 | Changement de statut historisé (auteur, date, ancien, nouveau) |
| EX-022 | Véhicule vendu ou retiré absent du site et des propositions de vente et de location |
| EX-023 | Coût complet = acquisition + import + préparation + entretien − revenus de location, recalculé à chaque opération |
| EX-024 | Alerte 30 jours avant l'expiration de l'assurance et de la visite technique |

## M13 Site public
| Id | Critère |
|---|---|
| EX-030 | LCP < 2,5 s, CLS < 0,1, INP < 200 ms en profil mobile 4G simulé, sur accueil, catalogue, fiche |
| EX-031 | Animations coupées avec `prefers-reduced-motion`, contenu lisible sans JavaScript d'animation |
| EX-032 | Filtrer 50 véhicules : résultat affiché en < 300 ms |
| EX-033 | Une demande (devis, essai, réservation, reprise) crée un prospect avec source et véhicule, sans devenir une vente |
| EX-034 | Données structurées valides (Vehicle, Offer, AutoDealer) ; plan du site généré |

## M2 Ventes
| Id | Critère |
|---|---|
| EX-040 | Vente confirmée → véhicule « réservé », puis « vendu » seulement après validation de la livraison |
| EX-041 | Remise au-delà du seuil → validation du patron obligatoire |
| EX-042 | Une facture émise ne se modifie pas ; correction par avoir lié à la facture |
| EX-043 | Reprise : le véhicule repris entre au parc « en préparation », sa valeur est déduite du prix |
| EX-044 | Devis, facture, reçu et contrat PDF lisibles, numérotés, à l'identité de la concession |
| EX-045 | Dépôt-vente : le reversement au déposant = prix de vente − commission ; seule la commission est un chiffre d'affaires et entre dans la marge du véhicule (BK-014) |

## M3 Locations
| Id | Critère |
|---|---|
| EX-050 | Deux locations qui se chevauchent sur un même véhicule sont refusées par la base (modèle EP-04) |
| EX-051 | Véhicule en maintenance, vendu ou retiré non réservable |
| EX-052 | Prix calculé selon la grille (jour, semaine, forfait, chauffeur, options) ; caution séparée des recettes |
| EX-053 | État des lieux départ/retour avec photos et signature ; différences signalées automatiquement |
| EX-054 | Retard : pénalité calculée selon le paramètre, validée avant facturation |
| EX-055 | Prolongation d'une location par avenant (ex. jour vers semaine) : refusée si elle chevauche une autre location du véhicule, la base restant seule garante (BK-014) |
| EX-056 | **V1** : plusieurs véhicules sur un même contrat, sans chevauchement par véhicule (reporté, le MVP garde un véhicule par contrat) |

## M9 Finances
| Id | Critère |
|---|---|
| EX-060 | Un paiement n'est jamais supprimé ; annulation avec motif et auteur |
| EX-061 | Solde client = factures − avoirs − encaissements, identique dans la fiche client et dans le rapport |
| EX-062 | Clôture de caisse : écart entre théorique et compté justifié avant validation |
| EX-063 | Balance âgée des créances (0-30, 31-60, 61-90, +90) cohérente avec les échéances |
| EX-064 | Une référence de transaction mobile money ne peut être enregistrée qu'une fois |
| EX-065 | Un chèque suit ses statuts (reçu, déposé, encaissé, impayé, annulé) ; il n'est jamais supprimé ; le paiement n'est compté encaissé qu'à l'encaissement |
| EX-066 | Pour une vente ou une réservation : acomptes (Wave ou autre mode), reliquat restant et solde cohérents dans la fiche et dans le rapport |
| EX-067 | Le plafond mobile money par transaction est lu dans `parametres_legaux` (source, date) ; un montant supérieur est refusé avec un message ; aucune valeur en dur |
| EX-068 | Un paiement saisi à la main (montant, référence, capture) n'est compté qu'après validation par un responsable ; la saisie et la validation sont journalisées |
| EX-069 | Une caution encaissée en espèces ou par mobile money apparaît au rapprochement de caisse mais jamais dans le chiffre d'affaires ; la même référence de transaction est refusée entre un paiement et une caution (BK-014) |

## M4 Importations
| Id | Critère |
|---|---|
| EX-070 | Coût de revient en FCFA = somme des composantes ; devise, taux et date du taux conservés |
| EX-071 | Contrôle d'âge du véhicule selon `parametres_legaux` (valeur à confirmer) avec message clair ; ne s'applique qu'à l'import : revente, achat-vente et dépôt-vente de véhicules déjà au Sénégal sans limite d'âge (DEC-011) |
| EX-072 | Le client voit l'étape de son dossier et rien d'autre |

## M14 Mobile
| Id | Critère |
|---|---|
| EX-080 | État des lieux complet en mode avion (8 photos), synchronisé sans perte au retour du réseau |
| EX-081 | Un conflit de synchronisation est signalé, jamais écrasé en silence |
| EX-082 | Validation patron depuis le téléphone avec confirmation renforcée |

Modules M5, M6, M7, M8, M10, M12 : critères à écrire à l'ouverture de leurs spécifications (G3), à partir des règles de gestion du CDC v2.
