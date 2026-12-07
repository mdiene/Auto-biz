# BK-002 : couverture du CDC v2 face aux DMS et logiciels de location

Complète BK-001 §3 (non repris ici). Consultation de toutes les sources : **2026-12-06**. Les pages ont été ouvertes et lues par résumé automatique (WebFetch) : à relire avant toute citation à un client.

## 1. Sources (ce que dit la page, sans interprétation)

- **S1** HQ Rental, FAQ : https://boost.hqrentalsoftware.com/faq. Amendes liées à une réservation ou un véhicule ; comptes entreprise ; location longue durée à échéances récurrentes ; devis converti en réservation ; frais de retard ; réaffectation d'un véhicule sur le calendrier ; agents tiers ; péages, télématique, tarification dynamique, coupons, multi-canal.
- **S2** Odoo 18, Rental : https://www.odoo.com/documentation/18.0/applications/sales/rental.html. Coût de retard, temps tampon, durée minimale, jours sans départ ni retour, signature avant confirmation, reçu de départ et de retour.
- **S3** Rently, module amendes : https://rentlysoft.com/en/fines-module. Amende datée avec pièce, doublons bloqués, conducteur retrouvé par le contrat actif, débit automatique de carte, notification du client.
- **S4** Dealer Solutions, cycle d'un dépôt-vente : https://help.dealersolutions.com.au/Accounting/the_lifecycle_of_a_consignment.htm. Mandat (prix net minimal, commission, autres frais) ; remise en état refacturée au déposant ou absorbée ; compte séparé ; reversement ; retour du véhicule invendu.
- **S5** Dealer Solutions, relevé au déposant : https://help.dealersolutions.com.au/Accounting/net_selling_price.htm. Relevé imprimable : vente, commission détaillée, montant dû au déposant.
- **S6** vAuto iRecon : https://www.vauto.com/irecon/. Plan de remise en état par véhicule, tâches, approbation ligne par ligne, délais d'approbation, délai jusqu'à la mise en vente.
- **S7** Keyloop Autoline : https://keyloop.com/products/keyloop-autoline-dms. Planification des essais, parc d'essai, retour du client après essai, reprise, réclamations.
- **S8** Infor RESRENT : https://docs.infor.com/resrent/12.x/en-us/resrentolh/hop1534184386702.html. Échange de véhicule pendant la location ; statuts « en location » et « en retard ».
- **S9** Tomorrow's Journey, aide : https://tomorrows-journey.helpscoutdocs.com/article/216-exchanging-a-vehicle. Échange = nouvelle réservation liée à l'originale, prix, durée et kilométrage ajustables.
- **S10** Odoo 18, Fleet : https://www.odoo.com/documentation/18.0/applications/hr/fleet.html. Accidents et réparations du parc, alerte de fin de contrat, analyse des coûts par véhicule et par conducteur.
- **S11** Frazer : https://frazer.com/frazer-products. DMS véhicules d'occasion avec financement et rapports ; rien lu sur le dépôt-vente.

## 2. Ajouts proposés (analyse)

| Module | Fonctionnalité | Couvert par CDC v2 | Avis | Version | Source |
|---|---|---|---|---|---|
| M3 | Contraventions : saisie manuelle, conducteur retrouvé par date et heure, refacturation, retenue sur caution validée | non (CDC v2 §3 M3 : « frais supplémentaires » seulement) | retenir | V1 | S3 https://rentlysoft.com/en/fines-module ; S1 https://boost.hqrentalsoftware.com/faq |
| M3 | Remplacement du véhicule en cours de location (panne, accident) : état des lieux des deux véhicules, contrat lié | non (CDC v2 §3 M3 ; schéma : un véhicule par location) | retenir | V1 | S8 https://docs.infor.com/resrent/12.x/en-us/resrentolh/hop1534184386702.html ; S9 https://tomorrows-journey.helpscoutdocs.com/article/216-exchanging-a-vehicle |
| M3, M5 | Client entreprise : payeur distinct du conducteur, bon de commande ; facture groupée plus tard | partiel (CDC v2 §3 M5 : fiche entreprise) | retenir | V1 (groupée V2) | S1 https://boost.hqrentalsoftware.com/faq |
| M3, M9 | Location longue durée : échéancier de facturation récurrente | partiel (CDC v2 §3 M3 : tarif au mois ; §3 M9 : échéanciers pour la vente seule) | retenir | V1 | S1 https://boost.hqrentalsoftware.com/faq |
| M3 | Devis de location converti en réservation sans ressaisie | partiel (CDC v2 §3 M2 : devis de vente ; statut « option » au schéma) | retenir | V1 | S1 https://boost.hqrentalsoftware.com/faq |
| M3 | Règle de retard paramétrable : tolérance, tarif horaire, plafond journalier (tolérance et plafond : proposition) | partiel (CDC v2 §3 M3 : « retards, pénalités » ; aucun champ au tarif) | retenir | V1 | S2 https://www.odoo.com/documentation/18.0/applications/sales/rental.html |
| M3 | Durée minimale et jours sans départ ni retour | non (CDC v2 §3 M3 : tarifs sans cette règle) | retenir | V1 | S2 https://www.odoo.com/documentation/18.0/applications/sales/rental.html |
| M1 | Dépôt-vente : frais refacturés au déposant (préparation, annonce) déduits du reversement | partiel (CDC v2 §3 M1 : commission seule) | retenir, à arbitrer | V1 | S4 https://help.dealersolutions.com.au/Accounting/the_lifecycle_of_a_consignment.htm |
| M1, M10 | Relevé de vente et de reversement remis au déposant (PDF) | partiel (CDC v2 §3 M1 : « reversement ») | retenir | V1 | S5 https://help.dealersolutions.com.au/Accounting/net_selling_price.htm |
| M1 | Fin de mandat sans vente : alerte, restitution signée, état du véhicule | partiel (CDC v2 §3 M1 : provenance dépôt-vente ; date de fin de mandat au schéma) | retenir | V1 | S4 https://help.dealersolutions.com.au/Accounting/the_lifecycle_of_a_consignment.htm |
| M1 | Préparation avant vente : tâches, coût approuvé, jours jusqu'à « disponible » (réutiliser tâches et coûts) | partiel (CDC v2 §3 M1 : statut « en préparation », coûts) | retenir | V1 | S6 https://www.vauto.com/irecon/ |
| M2, M8 | Registre d'essai : véhicule, permis contrôlé, kilométrage départ et retour, avis du client | partiel (CDC v2 §5 : « Demander un essai » ; §3 M8 : rendez-vous) | retenir | V1 | S7 https://keyloop.com/products/keyloop-autoline-dms |
| M7 | Sinistre hors location (essai, mission, parc) | partiel (CDC v2 §3 M7 : sinistres de location ; schéma lié à `locations`) | retenir | V1 | S10 https://www.odoo.com/documentation/18.0/applications/hr/fleet.html |
| M3, M6 | Apporteur d'affaires en location (hôtel, agence) et sa commission | non (CDC v2 §3 M2 : commissions en vente ; §3 M3 et M6 : aucun apporteur) | retenir si les porteurs le pratiquent | V2 | S1 https://boost.hqrentalsoftware.com/faq |
| M15 | Amendes détectées dans des bases publiques et débit automatique de carte | non (CDC v2 §3 M3 et M15) | écarter (aucun agrégateur, DEC-009 ; pas de base sénégalaise vérifiée) | - | S3 https://rentlysoft.com/en/fines-module |
| M15 | Péages automatiques, tarification dynamique, coupons, distribution multi-canal | non (CDC v2 §3 M3 : saisons seules ; §3 M15) | écarter (échelle ; marketplace hors périmètre) | - | S1 https://boost.hqrentalsoftware.com/faq |
| M1 | Priorisation de la préparation par IA et cotes de marché (analyse : non lu dans le résumé de S6) | non (CDC v2 §3 M1 ; PRD §5 hors périmètre) | écarter (IA hors périmètre) | - | S6 https://www.vauto.com/irecon/ |

Points à porter au schéma (analyse, à arbitrer par `base-donnees` et Moussa, classe C si migration ou RLS) :
- `reversements_deposants` impose `reverse = prix - commission` : la déduction de frais y est impossible en l'état.
- Le remplacement de véhicule respecte « un véhicule par contrat » (BK-014) s'il crée une location liée à la première.
- Aucune date d'entrée au parc dans `vehicules` : l'ajouter, car `created_at` fausse l'âge du stock à la reprise de données.

Grille commune (produits cités, repères seulement, aucun à intégrer) :

| Critère | Odoo (Rental, Fleet) | Autres (HQ, Rently, Dealer Solutions, vAuto, Keyloop, Infor, Tomorrow's Journey, Frazer) |
|---|---|---|
| Coût | à confirmer | à confirmer |
| Maturité | documentation versionnée | produits commerciaux, non testés |
| Adéquation | partielle : ni chauffeur ni import lus | partielle : chaque outil couvre un seul métier |
| Effort d'intégration | élevé (second système) | sans objet : inspiration fonctionnelle seulement |
| Risque | double saisie | contenu lu par résumé, marchés étrangers |
| Licence | à confirmer | propriétaire présumée, à confirmer |

## 3. Indicateurs du tableau de bord du patron (analyse ; sous-ensemble de M12)

| # | Indicateur (calcul) | Donnée source (`docs/SCHEMA_DONNEES.md`) |
|---|---|---|
| 1 | Encaissé du jour (validé, non annulé, hors cautions) | `paiements` : `montant_fcfa`, `paye_le`, `valide_le`, `annule_le` |
| 2 | Créances échues par tranche d'âge | `v_creances_agees` |
| 3 | Dettes échues et à échoir sous 7 jours | `v_dettes_a_payer` (`factures_fournisseurs.echeance`) |
| 4 | Cautions détenues | `v_cautions_detenues` (`cautions_mouvements`) |
| 5 | Taux d'occupation (jours loués / jours louables) | `v_occupation_location` (`locations.periode`, `vehicules.usage`, `evenements` pour la maintenance) |
| 6 | Retours en retard (fin dépassée, encore en cours) | `locations.statut`, `locations.periode`, `location_avenants` |
| 7 | Véhicules en stock depuis plus de 90 jours et valeur (dépôt-vente comptés à part, hors valeur) | `v_stock`, `vehicules.prix_achat_fcfa` ; date d'entrée manquante (voir §2) |
| 8 | Marge réelle des ventes du mois (dépôt-vente : commission seule) | `v_marges_vehicules`, `vehicule_couts`, `ventes.livree_le` |
| 9 | Délai de première réponse à un prospect (interactions sortantes seules ; prospects sans réponse affichés à part avec leur ancienneté) | `prospects.created_at`, première `interactions.created_at` |
| 10 | Imports en retard et écart au budget | `dossiers_import` (`arrivee_estimee`, `etape`, `budget_fcfa`), `import_frais.montant_fcfa` |

## 4. Limites

- Pas de matrice exhaustive à 60 fonctionnalités ni de volet africain demandés par le prompt BK-002 : seul l'écart avec le CDC v2 a été cherché.
- Pages non obtenues : Fleetio (refus 403), Reynolds & Reynolds (page vide), Odoo 19 et dépôts Odoo (vide ou 404). CDK, Pinewood, DealerCenter, Rent Centric, Booqable non rouverts.
- Aucune source trouvée sur la location avec chauffeur ni sur l'import de véhicules : leur couverture reste à valider avec les porteurs.
- « Couvert » est jugé sur le CDC v2, le PRD §5 et le schéma brouillon, pas sur un produit. Une absence sur une page ne prouve pas l'absence dans le produit.
- Aucun coût de développement estimé. Contraventions, mandat de dépôt-vente et refacturation : règles juridiques à confirmer.
