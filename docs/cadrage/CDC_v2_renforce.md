# auto-biz : cahier des charges renforcé (v2.0, brouillon)

Base : « Auto Business Manager » v1.0 (source, conservée telle quelle). Ce document ajoute, corrige et précise. Statut : **proposition**, à valider avec Moussa et les porteurs du projet (porte G2).
Légende : **[v1]** repris du CDC d'origine · **[+]** ajout · **[≠]** modification · « à confirmer » = chiffre ou règle non sourcé officiellement.

---

## 1. Vision

**[v1]** Centraliser vente, location (avec ou sans chauffeur) et importation dans un outil unique, utilisable sur ordinateur, tablette et téléphone.
**[+]** Trois produits sur une même base de données :
1. **Site public nouvelle génération** : la vitrine commerciale, rapide, animée, accessible, qui génère des demandes qualifiées (achat, location, import, reprise).
2. **Back-office de gestion** : parc, ventes, locations, imports, clients, SAV, finances (créances, dettes, avoirs), documents, personnel, tableaux de bord.
3. **Application mobile** : patron (alertes, validations), terrain (état des lieux photo hors ligne, chauffeurs, commerciaux), puis clients.

**[+]** **Réplicable** : la plateforme est un produit (« auto-biz ») qu'on peut déployer pour d'autres concessionnaires : une base, plusieurs concessions isolées (multi-tenant), marque blanche (logo, couleurs, domaine, modèles de documents).

## 2. Utilisateurs et permissions

**[v1]** 9 profils : patron/administrateur, secrétaire, commercial, responsable location, responsable importation, responsable SAV/parc, comptable, chauffeur, client. Permissions par fonctionnalité et action (consulter, créer, modifier, valider, annuler).
**[+]** Profils ajoutés : **super-administrateur plateforme** (Mozaïc : crée les concessions, jamais d'accès aux données métier sans demande tracée) ; **garage partenaire** (accès limité aux dossiers SAV qui lui sont confiés) ; **déposant** (propriétaire d'un véhicule en dépôt-vente : suit son véhicule).
**[+]** Matrice rôle × module × action livrée en M0, modifiable par le patron. Validation à deux niveaux pour les actions sensibles (remise au-delà d'un seuil, annulation de paiement, retenue sur caution).
**[+]** Multi-agences : une concession peut avoir plusieurs agences ; un employé est rattaché à une ou plusieurs agences.

## 3. Modules

Ordre révisé (voir `ROADMAP.md`) : **M0 → M5 minimal → M1 → M13 V1 → M2 → M3 → M9 → M4 → M6 → M7 → M10 → M8 → M12 → M14**. M11 est absorbé dans M0 pour l'essentiel.

### M0 — Socle plateforme [+]
- Concessions (tenants), agences, paramètres (identité visuelle, coordonnées, devise, fuseau Africa/Dakar, langue).
- Authentification (e-mail + mot de passe, lien magique, OTP SMS en option), double facteur pour patron et comptable.
- Rôles, permissions, validation à deux niveaux, journal d'audit (qui, quoi, quand, avant/après).
- Numérotation des documents par concession et par type (DEV-, FAC-, AV-, REC-, CTR-), séquentielle, sans trou.
- Table `parametres_legaux` (taux, plafonds, mentions) : chaque ligne a une source officielle, une date d'effet et la décision de Moussa ; valeurs « à confirmer » tant que non validées.
- Référentiels : marques, modèles, catégories de location, moyens de paiement, devises et taux.
- Jeu de données de démonstration fictif (pour les tests et les démonstrations aux porteurs).

### M1 — Parc automobile [v1 + compléments]
- **[v1]** Fiche véhicule (marque, modèle, année, VIN, immatriculation, kilométrage, carburant, transmission, couleur, état), photos et documents, provenance (achat local, import, dépôt-vente, partenaire), prix d'acquisition, coûts, coût de revient, prix de vente, statuts (en préparation, disponible, réservé, en vente, en location, en maintenance, vendu, retiré), historique, blocage des affectations incompatibles.
- **[+]** Usage : vente, location ou les deux ; catégorie de location.
- **[+]** Galerie ordonnée avec photo principale, **vue 360° extérieur** (série de photos) et **défauts annotés** (photo + position + description) publiés sur le site.
- **[+]** **Rapport d'inspection** (checklist de points de contrôle, notes, photos) publiable sur la fiche du site.
- **[+]** Échéances par véhicule : assurance, visite technique, vignette/taxe, carte grise (dates d'expiration, alertes).
- **[+]** **Coût complet** par véhicule : acquisition + import + préparation + entretien + sinistres − revenus de location → marge réelle.
- **[+]** Dépôt-vente : déposant, prix plancher, commission, mandat signé, reversement.
- **[+]** Équipements et options (liste à cocher), fiche technique, QR code de la fiche (pour l'affichage en showroom).
- Règle : VIN unique par concession ; changement de statut historisé ; un véhicule vendu ou retiré n'est plus proposé.

### M2 — Ventes [v1 + compléments]
- **[v1]** Demande d'achat, devis (prix, remise autorisée, validité, conditions), étapes (demande → négociation → devis → réservation → paiement → contrat → livraison), acomptes et solde, PDF (devis, facture, reçu, contrat), livraison (date, kilométrage, documents remis), commissions.
- **[+]** **Reprise (trade-in)** : estimation du véhicule du client (photos, état, kilométrage, cote proposée), déduite du prix ; le véhicule repris entre dans le parc en « préparation ».
- **[+]** **Simulateur de financement** et suivi des dossiers de crédit auprès des partenaires (banque, leasing) : statut seulement, pas de calcul de taux réglementé dans le code.
- **[+]** Réservation avec acompte et date limite ; libération automatique du véhicule à l'expiration (notification avant).
- **[+]** Bon de livraison signé (signature tactile sur tablette), check-list de livraison, documents remis (carte grise, clés, carnet).
- **[+]** Mutation de carte grise : suivi des étapes et pièces (à confirmer selon la procédure en vigueur).
- **[+]** Factures et **avoirs** : un avoir annule ou réduit une facture, jamais de modification de facture émise.
- Règle : vente confirmée → véhicule réservé, puis vendu après validation de la livraison.

### M3 — Locations [v1 + compléments]
- **[v1]** Avec ou sans chauffeur, calendrier de disponibilité, réservation (client, véhicule, dates/heures, destination, tarif), tarifs journaliers / hebdomadaires / forfaits, caution, avance, solde, frais supplémentaires, contrat, reçu, état des lieux (photos, observations), prolongations, retards, pénalités, annulations, remboursements, affectation du chauffeur.
- **[+]** Grille tarifaire par catégorie : jour, semaine, mois, week-end, forfait aéroport, forfait mariage/événement, forfait « intérieur du pays » ; saisonnalité (Tabaski, Magal, fin d'année, à paramétrer par le patron).
- **[+]** Kilométrage inclus et prix du km supplémentaire, politique carburant (plein/plein), zones autorisées, franchise d'assurance, âge et ancienneté de permis minimaux, conducteur additionnel.
- **[+]** Contrôle du client : pièce d'identité et permis photographiés, date d'expiration du permis, **liste de vigilance** (impayés, sinistres).
- **[+]** **État des lieux numérique** départ et retour sur mobile, hors ligne : photos guidées (8 angles), niveau carburant, kilométrage, dommages sur un schéma du véhicule, signature du client ; comparaison automatique départ/retour.
- **[+]** Planning des chauffeurs (missions, disponibilités, frais de mission) ; application chauffeur.
- **[+]** Contrainte d'exclusion en base sur (véhicule, période) ; temps tampon de préparation entre deux locations.
- Règle : la caution est suivie à part des recettes ; restitution ou retenue justifiée et validée.

### M4 — Importations [v1 + compléments]
- **[v1]** Dossier (fournisseur, pays d'origine, véhicule), commande, facture, devise, taux de change, étapes (commandé → préparation → expédié → en transit → arrivé au port → dédouanement → réceptionné ou annulé), frais (transport, assurance, transit, douane, manutention), documents (facture, connaissement, documents douaniers), coût de revient en FCFA, réception, alertes de retard et de dépassement de budget.
- **[+]** **Contrôle de l'âge du véhicule** à l'importation selon la réglementation en vigueur (la veille web signale un décret de 2025 qui fixerait la limite à 10 ans pour les véhicules particuliers : **à confirmer** sur source officielle, valeur dans `parametres_legaux`). S'applique **à l'import seulement** : aucune limite d'âge pour la revente, l'achat-vente et le dépôt-vente de véhicules déjà au Sénégal (DEC-011).
- **[+]** **Import à la demande pour un client** : le client commande un véhicule, verse un acompte, suit les étapes sur son espace (comme un suivi de colis).
- **[+]** Transitaire et numéro de dossier en douane ; numéro de conteneur et lien de suivi du transporteur.
- **[+]** Estimateur de coût d'import (outil interne et, si validé, simulateur public avec mention « estimation non contractuelle »).
- Règle : le coût de revient conserve la devise d'origine, le taux et sa date, le détail des frais.

### M5 — Clients (CRM) [v1 + compléments]
- **[v1]** Fiche particulier ou entreprise, doublons (téléphone, e-mail, identifiants), historique (achats, locations, demandes, paiements, rendez-vous, réclamations), commercial référent, notes, relances, recherche, espace client limité à ses données.
- **[+]** **Livré en deux temps** : fiche minimale avant M2 (identité, contacts, pièces), enrichissements ensuite.
- **[+]** Téléphone au format international (+221), WhatsApp comme canal principal ; consentement marketing et canal préféré.
- **[+]** Clients de la diaspora (achat ou import à distance) : pays de résidence, fuseau, paiement à distance.
- **[+]** Solde client consolidé (factures − avoirs − encaissements) et cautions en cours.

### M6 — Prospection [v1 + compléments]
- **[v1]** Prospects (téléphone, site, WhatsApp, visite), commercial responsable, étapes (nouveau → contacté → intéressé → négociation → converti / perdu), tâches et rappels, besoins, devis, conversion sans ressaisie, objectifs par commercial, motifs de perte.
- **[+]** Capture automatique des demandes du site et des formulaires (source, page, campagne).
- **[+]** Bouton WhatsApp de la fiche véhicule → prospect créé avec le véhicule concerné.
- **[+]** Vue « pipeline » glisser-déposer ; délai de première réponse mesuré.
- Règle : prospect actif = un responsable + une prochaine action datée.

### M7 — SAV et maintenance [v1 + compléments]
- **[v1]** Dossier lié à client/véhicule/vente/location, réclamation, priorité, statuts, responsable, échanges, diagnostic, intervention (interne ou garage partenaire), pièces, coûts, garanties, entretiens planifiés (vidange, révision, pneus, batterie, assurance, contrôle technique), kilométrage et échéances, information du client.
- **[+]** Sinistres de location : constat, photos, franchise, refacturation au client, suivi assureur.
- **[+]** Portail garage partenaire (devis, photos, facture).
- **[+]** Rappels d'entretien automatiques aux clients acheteurs (fidélisation).

### M8 — Secrétariat [v1]
- Appels, visiteurs, courriers, agenda, tâches, dossiers, pièces manquantes, échéances, historique. **[+]** Prise de rendez-vous en ligne (essai, visite, estimation de reprise) synchronisée avec l'agenda.
- Règle : le secrétariat ne valide jamais seul une opération financière ou commerciale soumise au patron.

### M9 — Finances, créances, dettes et avoirs [≠ étendu]
- **[v1]** Recettes (ventes, locations, prestations), dépenses par catégorie et par véhicule/dossier, paiements complets/partiels, soldes et créances, moyens de paiement (espèces, banque, Wave, Orange Money, autre), cautions séparées, dépenses d'import, reçus, rapports journaliers/mensuels/annuels, annulations restreintes et piste d'audit.
- **[+]** **Caisse** : ouverture, encaissements, décaissements, clôture journalière avec comptage et écart justifié.
- **[+]** **Créances clients** : échéanciers de paiement (vente à tempérament), relances automatiques (WhatsApp/SMS/e-mail, modèles validés), **balance âgée** (0-30, 31-60, 61-90, +90 jours).
- **[+]** **Dettes fournisseurs** : factures fournisseurs (import, garages, transitaires), échéances, paiements, solde par fournisseur.
- **[+]** **Avoirs** : avoirs clients (remboursement, geste commercial, annulation) liés à une facture ; avoirs fournisseurs.
- **[+]** Paiements saisis à la main, sans agrégateur ni API (DEC-009) : le client paie sur son téléphone (Wave ou autre), le personnel saisit montant, référence et capture, un responsable valide ; un paiement = une référence de transaction unique. Rapprochement avec le relevé en import de fichier.
- **[+]** Achat de véhicule : espèces, virement ou chèque ; **suivi des chèques** (reçu, déposé, encaissé, impayé). Acomptes de réservation et reliquats par vente ; plafond mobile money de 2 000 000 FCFA par transaction directe lu dans `parametres_legaux`.
- **[+]** Export comptable (CSV/Excel) au format attendu par le cabinet comptable ; plan de comptes simplifié paramétrable.
- **[v1]** Règle : outil de gestion interne, ne remplace ni un logiciel comptable certifié ni les obligations fiscales. Tout taux (TVA, retenues) vit dans `parametres_legaux` (classe C).

### M10 — Documents et contrats [v1 + compléments]
- **[v1]** Centralisation, classement (catégorie, dossier, date, confidentialité), PDF depuis modèles validés, consultation selon droits, expirations (assurance, permis, documents), versions, modèles à l'identité de l'entreprise.
- **[+]** **Signature électronique simple** (tactile ou lien OTP) des devis, contrats, états des lieux ; valeur juridique au Sénégal **à confirmer** (loi sur les transactions électroniques).
- **[+]** Envoi des PDF par WhatsApp/e-mail avec lien signé à durée limitée.
- **[+]** OCR des pièces d'identité et cartes grises (option V2, traitement à la demande, jamais en tâche de fond par un LLM).
- Règle : aucune pièce sensible accessible par URL publique non protégée.

### M11 — Personnel et accès [v1, en grande partie dans M0]
- Comptes, fiches, rôles et permissions, activation/suspension, tâches, disponibilités des chauffeurs, absences et congés (optionnel), journal des connexions et opérations sensibles, validations du patron.
- **Hors périmètre** : paie, cotisations, bulletins (classe C, autre produit Mozaïc si besoin).

### M12 — Tableaux de bord, rapports et notifications [v1 + KPI]
- **[v1]** Vue patron, tableaux par rôle, filtres, graphiques, rapports PDF/Excel, notifications internes, rappels e-mail/SMS/WhatsApp, alertes sur téléphone.
- **[+]** KPI proposés : stock (nombre, valeur, âge moyen, véhicules > 90 jours), ventes (CA, marge, panier, taux de conversion prospect → vente, délai de vente), location (taux d'occupation par véhicule et par catégorie, revenu par jour disponible, jours d'immobilisation), import (dossiers en cours, retard moyen, écart budget), finances (encaissements du jour, créances échues, dettes à payer sous 7 jours, cautions détenues), SAV (dossiers ouverts, délai de résolution), commercial (activité, objectifs, délai de première réponse).
- **[+]** Résumé quotidien du patron (notification à heure fixe, généré par requêtes, pas par un LLM).

### M13 — Site public nouvelle génération [+]
Détail des fonctions et de la direction visuelle : voir §5.

### M14 — Application mobile [+]
- **Phase A, PWA** (back-office installable, notifications) dès les premiers modules.
- **Phase B, app Expo « terrain »** : patron (tableau de bord, validations, alertes), état des lieux hors ligne, chauffeurs (missions, navigation, frais), commerciaux (prospects, photos de reprise).
- **Phase C, app client** : catalogue, favoris, réservations, suivi d'import, documents, paiements.
- Authentification biométrique, notifications push, mode hors ligne, mises à jour à distance.

### M15 — Intégrations [+]
- Paiement : aucune intégration ni agrégateur pour l'instant (DEC-009) ; saisie manuelle (M9). Les pistes de BK-004 (Wave Business, PayDunya, Flutterwave) restent en réserve.
- Messagerie : WhatsApp Business API (facturation au message, à confirmer), SMS, e-mail transactionnel.
- Cartographie (agences, missions chauffeur), calendrier (iCal), export comptable.
- Option V2 : télématique GPS des véhicules de location.

## 4. Règles de gestion communes [v1 + ajouts]
1. **[v1]** Identifiant interne unique et VIN unique si renseigné.
2. **[v1]** Un véhicule vendu n'est plus proposé à la vente ni à la location.
3. **[v1]** Un véhicule en maintenance ou indisponible n'est pas réservable.
4. **[v1]** Pas de chevauchement de réservations sur un même véhicule. **[+]** Garanti par contrainte en base.
5. **[v1]** Toute vente et toute location sont rattachées à un client.
6. **[v1]** Tout paiement conserve montant, date, mode, auteur, opération. **[+]** Référence de transaction unique pour le mobile money.
7. **[v1]** Cautions suivies séparément des recettes.
8. **[v1]** Opérations financières jamais supprimées librement : correction ou annulation tracée. **[+]** Une facture émise ne se modifie pas : avoir.
9. **[v1]** Documents sensibles réservés aux utilisateurs autorisés.
10. **[v1]** Changements importants consignés dans un journal d'activité.
11. **[+]** Les données d'une concession ne sont jamais visibles d'une autre (RLS testée).
12. **[+]** Aucun chiffre légal ou fiscal en dur : table sourcée, valeurs « à confirmer » tant que non validées.
13. **[+]** Les demandes du site ne deviennent des ventes ou locations confirmées qu'après validation interne. **[v1 §5]**

## 5. Site public nouvelle génération (M13) [≠ très étendu]

### Pages et fonctions
- **Accueil** : héros animé (véhicule phare, accroche, recherche rapide « Acheter / Louer / Importer »), sélection du moment, avantages (inspection, garantie, livraison, paiement mobile), avis clients, chiffres clés, appel WhatsApp.
- **Catalogue vente** : filtres instantanés (marque, modèle, prix, année, kilométrage, carburant, boîte, places), tri, comparaison jusqu'à 3 véhicules, favoris sans compte, partage WhatsApp.
- **Fiche véhicule** : galerie plein écran, vue 360°, défauts annotés, rapport d'inspection, fiche technique, historique (import, entretien), prix FCFA et mensualité indicative, boutons « Réserver avec acompte », « Demander un essai », « Proposer ma reprise », « WhatsApp ».
- **Location** : choix des dates d'abord, puis véhicules réellement disponibles, avec ou sans chauffeur, prix total calculé, options (siège enfant, conducteur additionnel), demande de réservation.
- **Importation** : parcours guidé (budget, modèle, pays), estimateur de coût, étapes expliquées, suivi de dossier pour le client.
- **Reprise** : estimation en ligne (photos + infos) → rendez-vous d'expertise.
- **Espace client** : réservations, contrats, factures, suivi d'import, documents, SAV.
- **À propos, agences, contact, FAQ, mentions légales, politique de confidentialité.**

### Direction visuelle et motion (à valider sur maquette)
- Esthétique « showroom de nuit » : fonds profonds, lumière chaude, typographie large, photos détourées, beaucoup d'air.
- Motion : révélations au défilement, parallaxe légère sur le véhicule héros, compteurs animés, transitions de page fluides, micro-interactions sur les filtres et les cartes ; défilement doux (type Lenis).
- Pas de 3D temps réel lourde en V1 (inadaptée aux réseaux mobiles et aux coûts) : 360° par photos, vidéo courte compressée. 3D (Three.js) en option sur un modèle phare seulement.
- Toute animation désactivée si `prefers-reduced-motion`.

### Exigences
- Performance : LCP < 2,5 s sur mobile 4G moyen, poids initial < 200 Ko de JS critique, images AVIF/WebP responsives, chargement différé.
- Accessibilité WCAG 2.2 AA.
- SEO : pages véhicules indexables, données structurées (Vehicle, Car, Offer, AutoDealer), plan du site, SEO local (Dakar et villes), partage social (Open Graph).
- Langues : français (V1), anglais (V2).
- Mesure d'audience respectueuse de la vie privée, bannière de consentement.

## 6. Utilisation sur ordinateur, tablette, téléphone [v1 + mobile]
**[v1]** Interfaces adaptées (menu latéral et tableaux sur ordinateur ; cartes, boutons larges, formulaires simplifiés sur téléphone ; confirmation renforcée des actions sensibles ; session protégée).
**[+]** PWA installable, puis applications mobiles (M14). Fonctionnement dégradé hors ligne pour l'état des lieux et les missions.

## 7. Exigences techniques et non fonctionnelles [≠]

| Sujet | v1 | v2 proposé |
|---|---|---|
| Pile | Laravel 12, PHP 8.2, MySQL, Blade, Bootstrap 5 | **Proposé** (ADR-001) : TypeScript de bout en bout, Next.js (site + back-office), Expo (mobile), Postgres (Docker local) → Supabase (production). Alternative : Laravel + Filament sur Postgres. Décision Q1. |
| Base | MySQL | PostgreSQL 17 local (127.0.0.1), migrations SQL compatibles Supabase, RLS par concession (ADR-002, ADR-003) |
| Volumes | — | 50 véhicules, 10 utilisateurs par concession ; dimensionné pour 50 concessions, 5 000 véhicules, 50 000 photos |
| Temps de réponse | — | pages back-office < 1 s (p95) ; recherche catalogue < 300 ms côté serveur |
| Disponibilité | hébergement fiable, HTTPS | 99,5 % mensuel visé ; RPO 24 h (sauvegarde quotidienne chiffrée + point dans le temps si offre Supabase le permet), RTO 4 h ; restauration testée chaque trimestre |
| Sécurité | auth, autorisations, CSRF, hachage | + RLS, 2FA patron/comptable, URL signées pour documents, limitation de débit, journal d'audit, paiements validés par un responsable, revue `securite` à chaque lot C |
| Données personnelles | — | conformité à la loi sénégalaise sur les données personnelles et déclaration à la CDP (à confirmer), consentement, durée de conservation, droit d'accès |
| Réseau | connexion requise | conçu pour 3G/4G irrégulière : pages légères, images adaptatives, hors ligne mobile |
| Tests | — | unitaires, intégration SQL/RLS, E2E web (Playwright), recette par module (`EX-`) |
| Maintenance | Git, migrations, doc | + CI (lint, types, tests), environnements local / préproduction / production, mise en ligne par Moussa |

## 8. Méthode [v1 + Mozaïc]
**[v1]** Un module à la fois : cadrage → conception → développement → tests → validation utilisateur → clôture (« MODULE X TERMINÉ »).
**[+]** Appliquée avec la méthode Mozaïc : portes G0-G7, lots Tabax (150-400 lignes, porte, relecture, preuve), supervision Jaraaf, décisions R/S/J/C. Un module = plusieurs lots `ROAD-`. Démonstration aux porteurs à la fin de chaque module.

## 9. Critères d'acceptation globaux [v1 + ajouts]
**[v1]** Connexion ordinateur et téléphone ; interfaces lisibles ; fonctions autorisées seulement ; modules communicants ; traçabilité vente/location/import ; PDF lisibles ; pas de double affectation ; rapports cohérents ; sauvegardes et restauration testées.
**[+]** Étanchéité entre concessions prouvée par tests ; site public au-dessus des seuils de performance et d'accessibilité ; état des lieux mobile fonctionnel hors ligne ; une deuxième concession de démonstration déployée sans modification de code (preuve de réplicabilité).

## 10. Points à confirmer
Voir `docs/QUESTIONS_PROPRIETAIRE.md` (Q1 à Q16).

## 11. Hors périmètre V1
Paie et déclarations sociales ; comptabilité certifiée et télédéclarations ; stock de pièces détachées ; marketplace ouverte à d'autres vendeurs ; 3D temps réel sur tout le catalogue ; tout traitement IA en tâche de fond.
