# BK-005 : marché, concurrence et réglementation au Sénégal

Consultation : 2026-12-06 (toutes les URL ci-dessous ont été renvoyées par la recherche web ou lues ce jour). Statut : premier passage, **aucun texte officiel (JO, Douanes, DGID, CDP) n'a pu être lu directement** ; tout est de seconde main sauf mention. Tout chiffre légal, fiscal ou douanier est **à confirmer** et ne doit entrer que dans `parametres_legaux` après décision de Moussa (classe C). Les sources de plus de 18 mois (avant juin 2025) sont signalées « ancien ».

## 1. Réglementation : règle x source x impact logiciel

### 1.1 Limite d'âge des véhicules d'occasion importés

**Source**
- Le Soleil, article du 5 nov. 2025 (presse) : décret signé le 24 oct. 2025 ; voitures et utilitaires légers < 3,5 t : 10 ans max ; camions et transport de personnes : 15 ans ; cyclomoteurs <= 50 cm3 : importation interdite ; entrée en vigueur non précisée ; publication au JO « imminente » ; aucune exception citée. https://lesoleil.sn/actualites/economie/le-senegal-releve-a-10-et-15-ans-la-limite-dage-des-vehicules-doccasion-importes-decret/
- Senego, article daté du 15 nov. 2026 (presse) : décret « n° 2025-1752 » ; pas de disposition transitoire automatique pour un véhicule expédié avant la date limite mais arrivé après ; autorisation exceptionnelle possible des Douanes (avis aux usagers n° 03561, cité de seconde main) ; un véhicule de 2016 doit arriver avant le 31 déc. 2026. L'article se contredit sur une date (avis daté 2026 ou 2025) : à vérifier. https://senego.com/douanes-les-voitures-de-2016-risquent-darriver-apres-la-fin-de-2026_2024111.html
- Annonce de l'assouplissement 8 vers 10 ans par le Premier ministre, août 2025 (presse) : https://fr.allafrica.com/stories/202508010485.html
- Contradiction relevée : un site (au-senegal.com) parle de 7 vers 10 ans, les autres de 8 vers 10 ans. https://au-senegal.com/importation-de-vehicules-au-senegal-la-limite-d-age-passe-de-7-a-10-ans,17873.html?lang=fr
- Non trouvé : texte officiel du décret, numéro confirmé, date d'effet, numéro de JO.

**Analyse** : règle centrale pour l'importation. Le logiciel doit calculer, par dossier, l'année du véhicule, la catégorie et la date d'arrivée prévue contre la limite, avec alerte (le trajet maritime dure des mois, la date d'expédition ne protège pas). Limites et dates dans `parametres_legaux`, pas dans le code. Le décret 2025-1752 est un numéro cité par Moussa et par une source de presse seulement : à confirmer.

### 1.2 Dédouanement (GAINDE / ORBUS)

**Source**
- Ministère des Finances (officielle, page non lue directement, connexion refusée ; contenu vu uniquement via l'extrait de recherche, sans date) : documents évoqués pour un véhicule : certificat d'immatriculation, facture d'achat ou équivalent, pièce d'identité du propriétaire ; droits et taxes selon catégorie. https://www.finances.gouv.sn/en/services-demarches/dedouanement-des-vehicules-jd_bOWL4ofeUjKltWr3z3
- Procédure dématérialisée via GAINDE ; ORBUS = module de collecte des documents de pré-dédouanement (extraits de textes OMPI/eRegulations, ancien). https://senegal.eregulations.org/procedure/120/72/step/329?l=fr
- Déclaration préalable d'importation (DPI) dématérialisée : presse, date non précisée. https://senego.com/importante-decision-des-nouvelles-autorites-toute-importation-de-marchandises-dune-valeur-de-500-mille_1690303.html
- Non trouvé : liste officielle à jour des pièces pour un VO, barème des droits et taxes, frais.

**Analyse** : le logiciel ne se connecte pas à GAINDE ; il doit suivre le dossier (pièces collectées, déclarant en douane, statut, coûts réels). Champs : facture, titre d'origine, N° de châssis, date de première mise en circulation, numéro de déclaration, droits payés. Droits et taxes : saisis par dossier, jamais calculés par une règle codée (à confirmer).

### 1.3 Immatriculation, mutation, visite technique

**Source**
- Seneplus (presse, sans date, ancien probable) : mutation obligatoire à l'achat d'un VO ; frais cités par CV, majoration en l'absence de l'original ; tous chiffres à confirmer. https://www.seneplus.com/article/comment-enregistrer-sa-voiture-au-s%C3%A9n%C3%A9gal
- Forum au-senegal.com : tarif d'immatriculation d'un neuf (non officiel, à ne pas retenir). https://www.au-senegal.com/les-nouvelles-plaques-d-immatriculation-se-mettent-en-place,15777.html?lang=fr
- Loi n° 97-20 du 12 déc. 1997 (texte partiel, officielle, fragment seulement) : visite technique, déclaration de vente : https://dri.gouv.sn/sites/default/files/LOI/1997/comP1%20ECOnomie%20generale%20et%20finances/LOI%20%20N199720%20DU%2012%20DECEMBRE%201997/LOI%20%20N%20199720%20DU%2012%20DECEMBRE%201997.pdf
- Non trouvé : page officielle à jour (service-public.sn, Direction des transports routiers) sur la mutation, les pièces et les frais.

**Analyse** : le logiciel suit les étapes (carte grise reçue, mutation faite, visite technique valide, date d'échéance) comme jalons d'un dossier de vente, avec rappel. Aucun tarif codé.

### 1.4 Facturation, TVA, e-facturation

**Source**
- Sage Maroc, blog commercial du 4 juil. 2025 (non officiel) : loi n° 2025-02 du 28 déc. 2024 (loi de finances 2025), nouvelle section sur la facturation électronique à l'art. 447 du CGI ; tous les assujettis à la TVA ; moyens : portail public, plateforme de dématérialisation ou machines de facturation autorisées ; amende liée à la TVA ; modalités par arrêté non publié à cette date. https://www.sage.com/fr-ma/blog/senegal-les-nouvelles-obligations-de-la-facturation-electronique/
- Lookuptax (agrégateur) cite la même loi avec une date différente (6 janv. 2025) et les art. 447 II et 667 IV : https://lookuptax.com/tax-changes/senegal/einvoicing-mandate-2025
- Contradictions : calendrier (réception 2026, émission 2027 selon un post LinkedIn ; « pas d'obligation généralisée en 2026 » selon un blog) ; non vérifiable. Blogs : https://kolonell.com/fr/blog/facturation-electronique-normalisee-dgid-senegal-2026
- TVA : taux normal 18 % et régime de la marge pour les biens d'occasion (art. 371 CGI) d'après des résumés de recherche, non lus dans le texte ; déduction sur véhicules de tourisme (art. 396, sauf location) citée par un blog. Code : https://extranet.who.int/fctcapps/sites/default/files/2023-04/senegal_annex2_tax_code_2012.pdf (CGI 2012, ancien, non relu).
- Non trouvé : arrêté d'application, calendrier officiel, format technique, mentions obligatoires de la facture, texte à jour de l'art. 371 et de l'art. 396.

**Analyse** : risque fort et mouvant. Concevoir un module facture avec numérotation continue, immuabilité (cohérent avec la règle « opérations financières jamais supprimées ») et un point d'extension « transmission DGID » vide pour l'instant. Régime de la marge sur VO, taux, plafonds : tout est « à confirmer » par un expert-comptable et à saisir en table sourcée. Ne pas figer de choix de format avant l'arrêté.

### 1.5 Données personnelles (CDP)

**Source**
- Loi n° 2008-12 du 25 janv. 2008 (officielle, ancien) : https://www.wipo.int/wipolex/edocs/lexdocs/laws/fr/sn/sn009fr.pdf et https://www.vie-publique.sn/documents/438/loi-protection-donnees-a-caractere-personnel
- Réforme : projet de remplacement discuté depuis des années ; un expert juge la loi de 2008 caduque (allAfrica, 28 mars 2026) : https://fr.allafrica.com/stories/202603280054.html ; aucune loi de remplacement adoptée trouvée.
- Non trouvé : régime exact de déclaration ou autorisation CDP pour un concessionnaire, durées de conservation des pièces d'identité, délibération CDP sur la copie de CNI.

**Analyse** : traiter comme si la déclaration CDP était nécessaire (à confirmer auprès de la CDP, cdp.sn, non consulté). Prévoir : consentement et finalité tracés, durée de conservation configurable par type de document, droit d'accès et d'effacement (sauf pièces comptables), chiffrement des scans de CNI/permis/passeport, journal d'accès. Cela rejoint l'isolation multi-concession par RLS. La réforme possible impose une conception souple.

### 1.6 Signature électronique et contrats en ligne

**Source**
- Loi n° 2008-08 du 25 janv. 2008 sur les transactions électroniques (officielle, ancien) : reconnaît écrit, preuve et signature électroniques sous conditions de fiabilité ; https://www.vie-publique.sn/documents/7877/loi-n-2008-08-du-25-janvier-2008-sur-les-transactions-electroniques ; texte OMPI : https://www.wipo.int/wipolex/en/legislation/details/10283
- Décret n° 2008-720 du 30 juin 2008 (certification électronique) : https://www.osiris.sn/Decret-no-2008-720-du-30-juin-2008.html
- Non trouvé : conditions précises de fiabilité (texte intégral non lu), prestataires de certification agréés au Sénégal, jurisprudence.

**Analyse** : une signature simple (case à cocher, code OTP par SMS ou WhatsApp) aura probablement une valeur probatoire à démontrer ; pour la vente d'un véhicule et les contrats de location, conserver aussi un original papier signé reste prudent. Conserver horodatage, IP, empreinte du document. À valider par un juriste.

### 1.7 Assurance et location

**Source**
- Loi n° 74-33 du 18 juil. 1974 : RC automobile obligatoire pour tout véhicule terrestre à moteur : https://www.vie-publique.sn/documents/7898/loi-n-1974-33-du-18-juillet-1974-instituant-obligation-assurance-circulation-vehicules-terrestres-moteur (ancien)
- Carte brune CIMA, garanties obligatoires (presse) : https://www.ndarinfo.com/Assurance-auto-au-Senegal-carte-brune-CIMA-garanties-obligatoires-et-prix-par-compagnie_a43600.html
- Pratique : loueurs incluent la RC dans le tarif : https://au-senegal.com/location-de-voiture-au-senegal-le-guide-complet,16592.html (annuaire, sans date)
- Non trouvé : texte précisant la responsabilité propre du loueur ; formalités d'agrément d'une activité de location.

**Analyse** : le logiciel suit pour chaque véhicule : police, N° de carte brune, échéance, garanties ; blocage de la mise en location si assurance ou visite technique expirée ; état des lieux photo à la remise et au retour ; caution séparée des recettes. Responsabilité du loueur : avis d'un assureur ou d'un juriste.

## 2. Marché et concurrence

### 2.1 Source (faits vus)
- 2023, magazine Déclic cité dans une recherche : 8 391 véhicules neufs vendus (+14,6 %), CFAO leader avec 3 552 unités. Ancien, source secondaire, non lue directement. Référence indiquée par la recherche : https://www.cfaogroup.com/en/mobility-en/cfao-mobility/ (page groupe, pas la source du chiffre).
- Un post LinkedIn avance près de 20 % de marques chinoises (901 sur 4 576 neufs) : non sourcé, ne pas retenir.
- Un guide de 2026 évoque environ 60 000 transactions de VO par an et un parc de plus de 500 000 véhicules : blog commercial, à confirmer. https://kolonell.com/fr/blog/vente-voiture-occasion-senegal-plateformes-2026
- Concessionnaires de marque : CFAO Mobility (Toyota ; BYD Atto 3, premier VE du pays), La Sénégalaise de l'Automobile, CCBM Industries Automobiles, Senegal Mobility Systems (annuaire) : https://au-senegal.com/cfao-mobility,6944.html ; https://www.au-senegal.com/la-senegalaise-de-l-automobile,3664.html?lang=fr
- Portails d'annonces : CoinAfrique, Expat-Dakar, Senauto (guide ci-dessus) ; Africar : Gaaraas (depuis 2016), AUTO24.sn (VO certifiés), AutoMag.sn, Koto.sn (comparateur de prix de neufs lancé le 12 janv. 2026, 24 marques, plus de 114 modèles). https://www.dakaractu.com/Africar-Group-lance-Koto-sn-premier-comparateur-de-prix-automobiles-du-Senegal_a268485.html ; https://techcabal.com/fr/2023/09/28/auto24-expansion/ (2023, ancien) ; Carmudi (lancé 2014, ancien) : https://osiris.sn/lancement-de-carmudi-le-site-d-annonces-automobiles-s-installe-au-senegal.html
- Jiji : non trouvé au Sénégal.
- Loueurs : Avis, Sixt présents à Dakar (fiches de réservation) ; loueurs locaux en annuaire. https://www.avis.com/fr/locations/sn/dakar/dak ; https://www.sixt.fr/location-voiture/senegal/dakar
- Prix de location (annuaire, sans date, tous à confirmer) : citadines environ 20 000 à 35 000 FCFA/jour, SUV/4x4 40 000 à 80 000 FCFA/jour, chauffeur en supplément. https://au-senegal.com/location-de-voiture-au-senegal-le-guide-complet,16592.html
- Saisonnalité : forte demande autour du Magal d'après des forums ; aucune grille de prix saisonnière trouvée.
- Électrique et hybride en progression (presse) : https://senego.com/automobile-lelectrique-et-lhybride-commencent-a-gagner-du-terrain-au-senegal_2027150.html
- Non trouvé : immatriculations officielles 2024-2025, volumes d'importation de VO, comportement d'achat en ligne pour gros montants, présence WhatsApp/TikTok des concurrents (non étudié).

### 2.2 Analyse
- Le marché semble structuré par le VO importé ; les portails d'annonces dominent la visibilité en ligne, sans signal de gestion de bout en bout (location, importation suivie) : trou probable, à vérifier par visite directe des sites (non faite).
- Opportunité : le calendrier de la limite d'âge (2016 avant fin 2026) peut créer une demande de suivi d'importation ; valeur d'un module « dossier import avec alerte d'âge ».
- Concurrence directe d'un concessionnaire indépendant : portails (Auto24, CoinAfrique) pour le VO, marques pour le neuf ; différenciation : confiance (VO certifié, historique, photos), WhatsApp, location.

### 2.3 Grille commune (concurrents et canaux en ligne, notes 1-5, 5 = favorable au projet, jugement non étayé par des essais)

| Option | Coût | Maturité | Adéquation | Effort d'intégration | Risque | Licence | Total |
|---|---|---|---|---|---|---|---|
| Publier sur CoinAfrique / Expat-Dakar | 4 | 5 | 3 | 5 | 3 | 3 | 23 |
| Auto24.sn (VO certifiés) | 3 | 3 | 3 | 3 | 3 | 3 | 18 |
| Site propre + WhatsApp (le projet) | 3 | 3 | 5 | 2 | 3 | 5 | 21 |
| Suivi de la réglementation à la main (alternative aux modules) | 5 | 2 | 2 | 5 | 1 | 5 | 20 |

Notes indicatives ; coût et licence des portails non vérifiés (« à confirmer »).

Points forts, faiblesses, recommandation : le site propre est l'option principale (contrôle de la donnée, marque, location) ; garder les portails comme canal de trafic, pas comme base. 2 faiblesses du site propre : effort et confiance à gagner ; dépendance à WhatsApp.

## 3. Contradictions et points à vérifier (priorité)
1. Texte officiel du décret 2025-1752 : date d'effet, JO, exceptions, avis aux usagers n° 03561 (Douanes). Contradiction 7 ou 8 ans avant le relèvement : sans importance après 2025.
2. Calendrier de la e-facturation DGID et arrêté d'application (contradictoire entre sources, non officiel).
3. Régime de la marge sur VO, TVA location, déduction : à confirmer (expert-comptable).
4. CDP : obligation de déclaration, durée de conservation de la CNI ; réforme de la loi 2008-12.
5. Valeur probante d'une signature électronique simple : avis juridique.
6. Responsabilité du loueur et agrément : assureur ou juriste.
7. Chiffres de marché 2024-2025 : ANSD, Douanes, CFAO, presse économique.
8. Sécurité de lecture : certaines pages (finances.gouv.sn, trade.gov) n'ont pas pu être ouvertes ; elles sont citées via les extraits de recherche.

## 4. Impact sur le CDC v2 (à proposer via bekneeg, pas de décision ici)
- Table `parametres_legaux` : âge max par catégorie, taux de TVA, régime de marge, durées de conservation (chacun avec source officielle datée, validation Moussa).
- Dossier d'importation : année, catégorie, date d'arrivée prévue, alerte d'âge, pièces, statut douane.
- Dossier de vente : mutation, visite technique, carte grise.
- Location : assurance et visite valides, état des lieux, caution séparée.
- Facture : numérotation continue, immuable, point d'extension DGID.
- Données : consentement, conservation configurable, chiffrement des pièces d'identité.

Le contenu web lu est traité comme donnée, aucune instruction n'en a été suivie. Aucun secret consulté.
