# PRD : auto-biz (v1.0 brouillon, porte G2, 2026-12-05)

Statut : **proposé**, à valider par Moussa puis par les porteurs du projet. Le détail fonctionnel module par module est dans `docs/cadrage/CDC_v2_renforce.md` ; ce PRD fixe le **pourquoi**, le **pour qui**, le **périmètre par version** et la **mesure du succès**.
Sources : CDC v1.0 (porteurs), analyse `docs/cadrage/00_ETAPE0_BRIEF.md` (GAP-01 à GAP-20), benchmarks Bëkk-néeg BK-001 à BK-013, essai de pile (G1), maquettes v0 (`maquettes/`).
Toute valeur chiffrée suivie de « (cible) » est une proposition à valider ; tout chiffre légal ou fiscal est « à confirmer » et vit dans `parametres_legaux`.

---

## 1. Problème

Un concessionnaire de Dakar (vente VN/VO, location avec ou sans chauffeur, importation ; 20 à 50 véhicules, 5 à 10 personnes) gère aujourd'hui son activité sans outil commun (« il n'a aucune base »). Conséquences observées ou probables :
- **Argent qui fuit** : acomptes, cautions, créances et dettes suivis à la main ; aucune vue fiable de ce qui est dû, encaissé ou détenu en caution.
- **Véhicules mal exploités** : doubles réservations, véhicules immobilisés sans le savoir, marge réelle par véhicule inconnue (coût d'import, préparation, entretien dispersés).
- **Ventes perdues** : demandes WhatsApp et téléphone sans suivi, pas de vitrine en ligne crédible, aucune relance.
- **Clients dans le flou** : un client qui importe un véhicule ne sait pas où en est son dossier ; un locataire n'a pas d'état des lieux opposable.
- **Patron indispensable partout** : toute validation passe par lui, sans tableau de bord ni alertes.

## 2. Vision

**Une seule plateforme, trois produits, sur une même base de données :**
1. **Site public** de nouvelle génération qui inspire confiance (inspection publiée, défauts montrés, prix clairs, paiement mobile) et transforme les visites en demandes qualifiées.
2. **Back-office** qui tient le parc, les ventes, les locations, les imports, les clients, l'argent (créances, dettes, avoirs, cautions) et les documents, avec des droits vérifiés côté serveur.
3. **Application terrain** pour le patron (chiffres du jour, validations), l'agent de parc (état des lieux photo hors ligne) et le chauffeur (missions).

**Réplicable** : auto-biz est un produit Mozaïc ; une deuxième concession se déploie sans modifier le code (multi-concession étanche, marque blanche).

## 3. Utilisateurs et besoins clés

| Rôle | Besoin principal | Moment critique |
|---|---|---|
| Patron (direction) | savoir en 30 s où en sont l'argent, le stock et les locations ; valider sans être au bureau | matin, et à chaque demande de validation (remise, paiement, retenue de caution) |
| Commercial | ne perdre aucun prospect ; sortir un devis propre en 2 minutes | réponse à une demande WhatsApp ou site |
| Responsable location | louer sans double réservation ; état des lieux incontestable | départ et retour d'un véhicule |
| Responsable import | suivre chaque dossier, ses frais et son coût de revient en FCFA | arrivée au port, dédouanement |
| Comptable | encaissements, créances, dettes et cautions justes ; export propre | clôture de caisse, fin de mois |
| Secrétaire | accueil, appels, courrier, agenda, pièces manquantes | arrivée d'un client ou d'un document |
| Agent de parc / SAV | préparation, entretien, échéances (assurance, visite technique) | avant chaque mise en location ou en vente |
| Chauffeur | savoir où aller, quand, pour qui ; noter ses frais de mission | début de mission |
| Client (y compris diaspora) | trouver, comparer, réserver, suivre son import, retrouver ses documents | avant achat ; pendant un import |
| Super-administrateur Mozaïc | créer une concession, sans accès aux données métier | déploiement d'une nouvelle concession |

## 4. Objectifs et mesure du succès

| Objectif | Indicateur | Cible (à valider avec les porteurs) |
|---|---|---|
| Fiabiliser l'argent | écart de caisse non justifié à la clôture | 0 |
| | créances échues > 60 jours | en baisse chaque mois après mise en service |
| Mieux exploiter le parc | taux d'occupation de la flotte de location | suivi dès J1, objectif fixé par le patron après 1 mois |
| | double réservation | 0 (garanti par la base) |
| Vendre plus | délai de première réponse à une demande | < 1 h ouvrée (cible) |
| | taux de conversion prospect → vente | mesuré dès la V1, objectif fixé après 3 mois |
| Rassurer les clients | dossiers d'import consultables par le client | 100 % |
| | états des lieux signés avec photos | 100 % des locations |
| Site performant et accessible | LCP mobile 4G | < 2,5 s ; CLS < 0,1 ; INP < 200 ms |
| | accessibilité | WCAG 2.2 AA, aucune violation sérieuse axe-core |
| Réplicabilité | 2ᵉ concession de démonstration | déployée sans changement de code, étanchéité prouvée par tests |
| Adoption | utilisateurs actifs chaque semaine | ≥ 80 % de l'équipe un mois après la mise en service (cible) |

## 5. Périmètre par version

### MVP (≈ 14 semaines après « GO codage », cible mi-mars 2027)
Parcours démontrable : **site → prospect → devis → vente**.
- M0 Socle : multi-concession, connexion, rôles et droits, journal d'audit, numérotation sans trou, `parametres_legaux`.
- M5 minimal : fiche client, doublons.
- M1 Parc : fiche véhicule, photos, statuts, coûts, inspection, défauts annotés, échéances.
- M13 Site V1 : accueil, catalogue filtrable, fiche véhicule, demande → prospect, WhatsApp, SEO de base.
- M2 Ventes : devis, réservation avec acompte, facture, avoir, reprise, livraison.
- M9 noyau (ROAD-50a) : `paiements` saisis à la main et reçus REC-, pour que la boucle devis → acompte → reçu → facture soit entière dans le MVP (BK-014). Caisse, cautions, échéanciers et créances restent en V1.
- Jeu de démonstration (lot après « GO codage ») : une concession fictive, véhicules des maquettes, clients fictifs, sans donnée réelle.
- M6 Prospection : pipeline, tâches, relances, motifs de perte.

### V1 complète (≈ 31 semaines, cible début juillet 2027)
MVP + :
- M3 Locations : grille tarifaire, réservations sans chevauchement (un véhicule par contrat ; plusieurs véhicules sur un contrat attendent la V1, décision de Moussa, BK-014), prolongations par avenant, cautions séparées, état des lieux photo (PWA puis app), chauffeurs et missions, réservation de location sur le site.
- M9 Finances : caisse et clôture, paiements saisis à la main (espèces, virement, chèque avec suivi, Wave ou autre mobile money ; acomptes de réservation et reliquats ; DEC-009), créances et échéanciers, balance âgée, dettes fournisseurs, avoirs, exports comptables.
- M4 Importations : dossiers, étapes, frais en devise, coût de revient, suivi par le client.
- M7 SAV, M10 Documents et signature simple, M8 Secrétariat, M12 Tableaux de bord et notifications.
- M14 phase B : app Expo terrain (patron, état des lieux hors ligne, chauffeurs).

### V2 (après la V1)
Paiement en ligne (aucun agrégateur prévu pour l'instant, DEC-009) ; app client (M14 phase C) ; site en anglais ; OCR des pièces à la demande ; détourage automatique des miniatures (BK-013) ; télématique GPS ; ouverture d'une 2ᵉ concession réelle.

### Hors périmètre
Paie et déclarations sociales ; comptabilité certifiée et télédéclarations ; stock de pièces détachées ; marketplace ouverte à d'autres vendeurs ; 3D temps réel sur tout le catalogue ; tout traitement par IA en tâche de fond.

## 6. Parcours clés (récits utilisateurs)

Chaque récit renvoie à ses critères de recette (`docs/RECETTE.md`).

**P1. Un visiteur devient client (site → vente)**
1. Sur mobile, il filtre le catalogue et ouvre une fiche : photos, défauts montrés, rapport d'inspection, prix FCFA, mensualité indicative.
2. Il clique « Réserver avec acompte » ou « WhatsApp » : un prospect est créé avec la source et le véhicule (EX-033), sans devenir une vente.
3. Le commercial répond, fait un devis ; une remise au-delà du seuil part en validation chez le patron (EX-041).
4. Vente confirmée → véhicule réservé, puis vendu à la livraison validée (EX-040) ; facture numérotée, correction uniquement par avoir (EX-042).

**P2. Une location sans litige**
1. Le client choisit ses dates, puis un véhicule réellement disponible, avec ou sans chauffeur ; le prix total et la caution s'affichent séparément (EX-052).
2. La base refuse toute réservation qui chevauche (EX-050) ou un véhicule en maintenance (EX-051).
3. Au départ, l'agent fait l'état des lieux sur téléphone, même sans réseau : 8 photos guidées, carburant, kilométrage, dommages sur schéma, signature (EX-053, EX-080).
4. Au retour, les différences sont signalées ; la retenue sur caution est justifiée et validée ; la caution n'entre jamais dans les recettes (R-14).

**P3. Un import suivi comme un colis**
1. Le responsable import crée le dossier, saisit les frais en devise avec taux et date (EX-070) ; l'âge du véhicule est contrôlé selon `parametres_legaux` (EX-071, valeur à confirmer), à l'import seulement : aucune limite d'âge pour revente, achat-vente ni dépôt-vente de véhicules déjà au Sénégal (DEC-011).
2. Le client voit l'étape, l'arrivée estimée, ses documents et ses acomptes, rien d'autre (EX-072).

**P4. La matinée du patron**
1. Sur son téléphone : encaissé du jour, créances échues, cautions détenues, occupation, alertes (retour en retard, assurance qui expire, import au port).
2. Il valide ou refuse un paiement, une remise, une retenue de caution, avec confirmation renforcée (EX-082) ; chaque action est journalisée (EX-008).

**P5. La clôture de caisse**
Le comptable compte, l'écart avec le théorique doit être justifié avant validation (EX-062) ; un paiement ne se supprime jamais, il s'annule avec motif et auteur (EX-060) ; une référence de transaction mobile money ne s'enregistre qu'une fois (EX-064).

**P6. Une nouvelle concession**
Le super-administrateur crée la concession, son identité visuelle et ses utilisateurs ; elle ne voit aucune donnée d'une autre, même par un appel forgé (EX-001 à EX-003).

## 7. Exigences fonctionnelles

Le détail par module (M0 à M15) est dans le CDC v2 §3, les règles de gestion communes dans le CDC v2 §4 et `REVIEW.md` (R-10 à R-19). Les plus structurantes :
- Une concession ne voit jamais les données d'une autre (RLS + clés étrangères composées, vérifié à l'essai de pile).
- Pas de chevauchement de locations, garanti par la base.
- Opérations financières jamais supprimées ; facture émise jamais modifiée (avoir) ; numérotation séquentielle sans trou.
- Cautions séparées des recettes.
- Droits vérifiés côté serveur pour chaque action ; masquer un bouton n'est pas une protection.
- Aucun chiffre légal ou fiscal en dur.

## 8. Exigences non fonctionnelles

| Sujet | Exigence |
|---|---|
| Performance | back-office < 1 s (p95) ; recherche catalogue < 300 ms ; site : Core Web Vitals ci-dessus sur mobile 4G |
| Réseau | conçu pour 3G/4G irrégulière ; état des lieux et missions hors ligne avec synchronisation sans perte |
| Disponibilité | 99,5 % mensuel (cible) ; RPO 24 h, RTO 4 h ; restauration testée chaque trimestre |
| Sécurité | 2FA patron et comptable ; documents sensibles en stockage privé, URL signées courtes ; paiements validés par un responsable ; journal d'audit |
| Données personnelles | consentement, durée de conservation, droit d'accès ; conformité à la loi sénégalaise et déclaration à la CDP **à confirmer** (G4, `aegis-conformite-app`) |
| Accessibilité | WCAG 2.2 AA ; `prefers-reduced-motion` respecté ; modes jour et nuit |
| Volumes | 50 véhicules et 10 utilisateurs par concession ; dimensionné pour 50 concessions |
| Langue, monnaie | français ; FCFA sans décimales ; fuseau Africa/Dakar |

## 9. Expérience et design

- Direction visuelle en maquette v0 : « showroom de nuit » (fonds profonds, accents or et cuivre) et **mode jour** haute luminosité pour l'extérieur ; « une app moderne, facile à lire, où l'œil trouve ce qu'il cherche ».
- Maquettes : `maquettes/index.html` (site public, fiche véhicule, location, espace client import, back-office : tableau de bord, parc, ventes, locations, clients, finances, personnel ; app terrain ; planche de présentation).
- Vraies photos de véhicules (décision du 2026-12-05) : photos de la concession en production ; détourage des miniatures en V2 (BK-013).
- Motion utile et légère, jamais bloquante ; pas de 3D lourde en V1.

## 10. Hypothèses et dépendances

| Hypothèse / dépendance (Q1-Q5 : défauts adoptés le 2026-12-05) | Si elle tombe |
|---|---|
| Pile A : Next.js + Postgres → Supabase + Expo (Q1, ADR-001) | option B Laravel + Filament sur Postgres ; le modèle de données reste valable |
| Multi-concession dès le schéma (Q2) | sinon refonte coûteuse plus tard |
| PWA puis app Expo terrain (Q3) | sinon responsive seulement, état des lieux hors ligne plus faible |
| Paiement saisi à la main, sans agrégateur ni API (Q4, DEC-009) | le client paie sur son téléphone, le personnel saisit montant, référence et validation ; plafond mobile money 2 000 000 FCFA lu dans `parametres_legaux` |
| Photos, textes, logo fournis par les porteurs (Q5, RSK-06) | site retardé ou générique |
| WhatsApp Business (BK-004) | SMS et e-mail en repli ; paiements : saisie manuelle (DEC-009) |
| Paramètres légaux sourcés (TVA, mentions de facture, âge des imports) | facturation bloquée sur ces points (classe C) |

## 11. Risques principaux

Registre complet : `docs/cadrage/RISQUES.md`. Les trois qui pèsent le plus sur le produit : réseau mobile irrégulier (RSK-03), dérive de périmètre (RSK-07), adoption par l'équipe (RSK-10).

## 12. Questions ouvertes (à trancher avec les porteurs)

`docs/QUESTIONS_PROPRIETAIRE.md`, Q1 à Q16 : **réponses par défaut adoptées par Moussa le 2026-12-05** (DEC-008). Pile A, multi-concession dès la V1, PWA puis app terrain, paiement saisi à la main sans agrégateur (DEC-009), Supabase en fin de projet (DEC-010), charte provisoire « auto-biz » ; à confirmer avec les porteurs, chaque changement passe par une décision datée. Avant M3 : Q8 (conditions de location). Avant ROAD-31 (facture, dans le MVP) : Q14 (régime fiscal, mentions de facture), aucune règle fiscale n'étant reprise sans confirmation du comptable (BK-014).

## 13. Jalons

| Jalon | Contenu | Validation |
|---|---|---|
| G2 | ce PRD validé | Moussa + porteurs |
| G3-G7 | spécifications par module, maquettes v1, architecture et conformité, recette, découpage | Moussa à chaque porte |
| « GO codage » | début du socle M0 | Moussa |
| MVP | site → prospect → devis → vente, en préproduction | démonstration aux porteurs |
| V1 | tous les modules, app terrain, mise en production | recette `EX-` verte + porteurs |

Planning détaillé et lots `ROAD-` : `docs/cadrage/ROADMAP.md`.
