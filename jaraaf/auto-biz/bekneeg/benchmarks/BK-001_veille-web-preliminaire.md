# BK-001 — Veille web préliminaire : plateforme concessionnaire auto (Sénégal)

- **Projet** : site public nouvelle génération + back-office (parc, ventes, locations, imports, CRM, SAV, finances, créances/dettes, documents) + app mobile + multi-tenant (réplicable) + Postgres local migrable vers Supabase.
- **Client cible** : concessionnaire VN/VO, location avec/sans chauffeur, importation, 20-50 véhicules, 5-10 employés.
- **Date de consultation de toutes les sources** : 2026-12-05.
- **Méthode** : WebSearch (mode standard), environ 45 requêtes. Tous les liens cités sont apparus tels quels dans un résultat de recherche.
- **Limite importante** : WebFetch a été bloqué par le réseau de la session (awwwards.com, webbyawards.com, sixt.fr, kolonell.com non résolus). Aucune page n'a donc été ouverte en entier : le contenu « source » vient des extraits et résumés renvoyés par le moteur de recherche. Il faut ouvrir chaque lien pour confirmer avant de citer un point dans un livrable client.
- **Convention** : « Source » = ce que dit le web, avec l'URL. « Analyse » = notre interprétation ou idée pour le projet. Tout chiffre (prix, taux, délai, réglementation) est marqué **(à confirmer)**.

---

## 1. Sites automobiles de référence

Légende technique : **confirmé** = la technique est citée par une source ; **probable** = déduction, à vérifier dans les DevTools.

### 1.1 Constructeurs et sites primés

**1. Maserati MC20 (page produit)**
- Source : https://webbyawards.com/crafted-with-code/maserati-mc20 ; https://www.awwwards.com/sites/maserati-mc20-product-page
- Remarquable : récit « scrolly-telling » en chapitres ; éléments interactifs (son moteur, portes papillon) ; outil pour « peindre » la voiture dans les 6 teintes extérieures directement dans la page. Nominé aux Webby (catégorie Car Sites & Car Culture), réalisé par MediaMonks ; Awwwards SOTD le 23/11/2020 (à confirmer).
- Technique : WebGL + Web Audio (confirmé par Webby).
- Analyse / idée : un chapitre « essai sonore » ou « couleur à la volée » sur 2-3 modèles phares, pas sur tout le stock.

**2. smart, configurateur 3D**
- Source : https://webbyawards.com/crafted-with-code/smart ; https://demodern.com/projects/smart-osw-konfigurator ; https://behance.com/gallery/112194193/Smart-Highend-3D-Car-Configurator-in-WebGL
- Remarquable : interface très épurée autour de la 3D ; langage visuel minimal.
- Technique : React, Styled Components, Redux, Three.js avec un reconciler proche de React Three Fiber (confirmé dans les extraits).
- Analyse / idée : c'est la référence la plus proche de notre stack possible (React + R3F). Une interface minimaliste autour d'un seul objet 3D.

**3. Ford M-Sport Raptor T1+ (Dakar 2025)**
- Source : https://www.awwwards.com/sites/ford-m-sport-raptor-t1 ; https://ryze.netlify.app/news/ryze-wins-site-of-the-day-at-awwwards-for-m-sport-raptor-website
- Remarquable : Awwwards SOTD (février 2025, note 7.28/10, à confirmer) ; site vitrine d'un véhicule de rallye-raid.
- Technique : non identifiée.
- Analyse / idée : l'univers « piste / Dakar » parle au public sénégalais (histoire du Paris-Dakar). Piste créative pour la direction artistique.

**4. Artificial Garage**
- Source : https://www.awwwards.com/sites/artificial-garage
- Remarquable : SOTD Awwwards (7.31/10, date non visible, à confirmer), projet auto orienté IA.
- Technique : non identifiée.
- Analyse : à ouvrir pour la moodboard.

**5. Dallara Stradale**
- Source : https://www.behance.net/gallery/81368383/Dallara-Stradale
- Remarquable : Website of the Day CSS Design Awards selon Behance (source secondaire, à confirmer) ; agence Alkemy.
- Analyse : seule référence CSSDA automobile trouvée. Il reste à explorer la catégorie sur cssdesignawards.com.

**6. Porsche (911 « Ever Ahead », Dream Machine)**
- Source : https://www.red-dot.org/project/the-new-911-ever-ahead-14858 ; https://tympanus.net/codrops/?p=113188 (Lusion) ; https://newsroom.porsche.com/en_AE/2024/company/porsche-consulting-german-design-winner-2025-37788.html
- Remarquable : vue 3D interactive de l'intérieur du 911 (Red Dot) ; livre numérique WebGL « Dream Machine » par Lusion (projet R&D) ; site Porsche Consulting primé German Design Award 2025 pour son motion design.
- Technique : WebGL (confirmé pour 911 et Lusion).
- Analyse / idée : une vue intérieure 360° (photo sphérique, plus légère que la 3D) suffit pour nos VO haut de gamme.

**7. Polestar**
- Source : https://www.polestar.com/global/news/how-to-configure-polestar-3/ ; https://johnkavanagh.co.uk/projects/polestar-cars/
- Remarquable : site décrit comme « highly animated and interactive » ; configurateur Polestar 2 sur desktop et mobile ; guide éditorial « comment configurer ».
- Technique : Gatsby (React/TypeScript) + WordPress headless (confirmé par un ancien développeur). Le moteur 3D n'est pas confirmé.
- Analyse / idée : modèle « CMS headless + front React » transposable (Next.js + CMS ou back-office maison).

**8. Rivian**
- Source : https://rivian.com/stories/r2-builder-live ; https://riviantrackr.com/news/rivians-new-3d-configurator-is-genuinely-impressive/ ; https://www.weareink.co.uk/work/rivian ; https://forum.bricksbuilder.io/t/how-to-change-css-value-based-on-scroll-position-on-the-page/28597
- Remarquable : configurateur 3D développé en interne (selon Rivian Tracker) ; page R2 dont les blocs changent de largeur et de fond selon le scroll ; typographie monumentale et photo d'aventure.
- Technique : GSAP seulement suggéré par un forum (probable, non confirmé).
- Analyse / idée : un bloc qui s'élargit au scroll pour révéler une photo plein écran est un effet peu coûteux et très « premium ».

**9. Lucid (Lucid Studio Live)**
- Source : https://aws.amazon.com/blogs/industries/zerolight-aws-and-lucid-create-a-whole-new-way-to-buy-cars ; https://zerolight.com/news/lucid-studio-live-users-twice-as-likely-to-reserve-lucid-air ; https://engineered.at/articles/the-lucid-motors-configurator-is-a-video-game-streaming-to-your-browser ; https://lucidowners.com/threads/new-configurator.5617
- Remarquable : rendu côté serveur (ray tracing) streamé en vidéo WebRTC ; selon ZeroLight, les utilisateurs 3D dépensent plus en options (chiffre à confirmer) ; le 3D aurait été retiré ensuite (forum, à confirmer).
- Technique : cloud streaming ZeroLight / WebRTC (confirmé).
- Analyse : **hors budget et hors contexte réseau** (un GPU par session, bande passante). À citer comme contre-exemple pour le Sénégal.

**10. BMW**
- Source : https://www.bmwgroupdesignworks.com/case-studies/bmw-configurator-making-digital-configuration-a-true-brand-experience/ ; https://aws.amazon.com/blogs/industries/the-evolution-of-bmw-groupss-3d-streaming-experience ; https://www.bmwblog.com/2025/06/30/bmw-new-3d-configurator/
- Remarquable : configurateur 3D en streaming (GPU par session) ; nouvelle version 2025 où l'on ouvre portes et hayon et passe du jour à la nuit.
- Technique : streaming 3D sur AWS (confirmé).
- Analyse / idée : le basculement jour/nuit est un bon effet, faisable en 2D avec deux jeux de photos et un fondu.

**11. Audi**
- Source : https://audi-mediacenter.com/en/press-releases/easily-create-the-audi-of-your-dreams-14195 ; https://www.marshall.co.uk/audi/news/audi-first-with-online-3d-configurator/
- Remarquable : premier configurateur 3D en ligne d'un constructeur (pilote A4, 2017, à confirmer) ; technologie issue du jeu vidéo.
- Analyse : repère historique, pas un modèle à copier.

**12. Tesla (Design Studio)**
- Source : https://www.tesla.com/en_GB/design ; https://ir.tesla.com/press-release/tesla-takes-auto-retail-high-tech-digital-design-studio
- Remarquable : tunnel de commande très court (modèle, couleur, jantes, intérieur, paiement) ; le Design Studio d'origine (2013) était en HTML5.
- Technique : non confirmée (la page a renvoyé une erreur au moteur).
- Analyse / idée : le **tunnel en une page avec récapitulatif collant** est le pattern à reprendre pour « réserver / acheter / louer ».

**13. BYD (Afrique / Moyen-Orient)**
- Source : https://www.byd.com/mea/news-list/byd-launches-3-models-in-the-sa.html ; https://www.byd.com/za/byd-launches-shark6-sealion6-sealion7-in-sounth-africa
- Remarquable : site régionalisé par pays (Kenya, Maroc, Nigeria, Afrique du Sud…) ; fiches de spécifications en PDF.
- Analyse : BYD est distribué au Sénégal via Loxea (CFAO, voir §2). C'est un concurrent VN direct pour l'électrique.

**Mercedes-Benz** : aucun résultat exploitable sur son site ou son configurateur. Reste à rechercher.

### 1.2 Marketplaces VO

**14. Carvana**
- Source : https://www.carvana.com/press/carvana-acquires-car360/ ; https://www.carvana.com/press/s/Carvana-Vehicles-Fact-Sheet.pdf ; https://clark.com/cars/carvana-review/
- Remarquable : visite 360° maison avec des **hotspots sur les défauts** ; principales imperfections annotées avant publication ; achat 100 % en ligne (financement, reprise, livraison ou retrait en « vending machine »).
- Technique : photographie propriétaire en studio + rachat de Car360 (vision 3D).
- Analyse / idée : **la transparence sur les défauts** (points cliquables sur la photo) est la fonctionnalité VO la plus forte et la plus simple à transposer.

**15. Cars24**
- Source : https://www.cars24.com/car-truth ; https://www.cars24.com/article/what-cars24-300-point-inspection-report-includes ; https://cars24.ae/faq
- Remarquable : rapport d'inspection noté point par point (300, 200 ou 120+ points selon la page, à confirmer) ; vue 360° (site Émirats) ; rapport visible dans l'app 30 min après l'inspection (à confirmer).
- Analyse / idée : un **rapport d'inspection standardisé et public** par véhicule (checklist + photos), généré depuis le back-office.

**16. Spinny (Inde)**
- Source : https://www.spinny.com/blog/spinny360-interactive-experience/
- Remarquable : viewer 360° interactif présenté comme une première dans le secteur.
- Analyse : un benchmark de viewer 360° à tester sur mobile 3G/4G.

**17. Carwow (UK)**
- Source : https://www.carwow.co.uk/blog/how-to-buy-a-car-with-carwow-0140 ; https://www.carwow.co.uk/part-exchange
- Remarquable : on configure la voiture, puis les concessionnaires envoient des offres que l'on compare ; ils ne peuvent pas contacter l'acheteur en direct ; service « vendre ma voiture » avec enchères de concessionnaires.
- Analyse / idée : pour le multi-tenant, une vitrine commune où plusieurs concessionnaires répondent est une piste de phase 2.

**18. Autotrader UK**
- Source : https://help.autotrader.co.uk/hc/en-gb/articles/9831718888733-What-does-Good-price-mean ; https://www.autotrader.co.uk/partners/retailer/terms-and-conditions/price-indicator ; https://www.autotrader.co.uk/partners/retailer/valuations
- Remarquable : **indicateur de prix** (Great / Good / Fair / Higher / Lower) calculé chaque jour contre une valuation ; « No analysis » si les données manquent.
- Analyse / idée : en interne, une aide à la fixation du prix VO à partir de nos propres ventes et des annonces observées. En public, à manier avec prudence.

**19. Aramisauto (France)**
- Source : https://www.aramisauto.com/comment-ca-marche/ ; https://www.aramisauto.com/produits-et-services/meilleur-prix-reprise-garanti/ ; https://www.aramisauto.com/produits-et-services/livraison-a-domicile/
- Remarquable : estimation de reprise en ligne gratuite puis prix ferme après expertise, valable 7 jours ; livraison à domicile ; 30 jours satisfait ou remboursé et garantie 12 mois (chiffres à confirmer).
- Analyse / idée : **parcours « reprise » en 3 étapes** (estimation indicative, expertise, offre ferme datée) à intégrer au CRM.

### 1.3 Loueurs

**20. Sixt**
- Source : https://www.sixt.com/help-center/articles/how-does-sixt-digital-check-in-work/ ; https://www.sixt.com/help-center/articles/what-is-skip-the-counter-mobile-check-in-and-what-do-i-need/ ; https://corporate.sixt.com/sixt-app-corporate-rates ; https://www.sixt.fr/location-voiture/senegal/dakar
- Remarquable : check-in mobile (permis vérifié + moyen de paiement), QR code ou PIN pour récupérer la clé en boîte à clés ; contrat numérique créé automatiquement ; clé virtuelle dans l'app ; à Dakar, 2 agences proposent un service avec chauffeur (à confirmer).
- Analyse / idée : **pré-check-in en ligne** (photo du permis et de la pièce d'identité, signature) pour réduire le temps au comptoir.

**21. Turo**
- Source : https://turo.com/us/en/car-rental/united-states/host-hub/updates/summer-2026-host-release ; https://turo.com/us/en/car-rental/united-states/host-hub/updates/three-updates-coming-soon ; https://help.turo.com/en_us/trip-photos-guide-or-hosts-BkKcBEeN5.md
- Remarquable : photos horodatées et géolocalisées liées au trajet, capture hors ligne en cours de développement ; photos du compteur au départ et au retour qui calculent automatiquement le supplément kilométrique ; tarification dynamique (marché, demande, saisonnalité).
- Analyse / idée : **état des lieux photo hors ligne** avec horodatage et calcul automatique des kilomètres. C'est exactement ce dont l'app mobile a besoin.

**22. Getaround**
- Source : https://apps.apple.com/us/app/getaround/id492238016
- Remarquable : 8 photos imposées au départ et au retour pour rattacher les dommages à la bonne location ; un avis signale un envoi lent avec une mauvaise couverture réseau.
- Analyse : confirme qu'il faut une **file d'envoi hors ligne** (l'envoi des photos ne doit pas bloquer la remise du véhicule).

**Synthèse §1 (analyse)** : la 3D temps réel streamée (Lucid, BMW) est hors de portée. Le meilleur ratio impact/coût pour nous : (a) un storytelling au scroll sur la page d'accueil et 2-3 fiches phares (GSAP/Motion + vidéo), (b) une galerie photo + 360° avec hotspots de défauts (Carvana), (c) un rapport d'inspection public (Cars24), (d) un tunnel court avec récapitulatif collant (Tesla), (e) un parcours reprise (Aramis), (f) un pré-check-in de location et un état des lieux photo (Sixt, Turo).

---

## 2. Acteurs Sénégal / Afrique de l'Ouest

| Acteur | Type | Source | Ce qui est observé |
|---|---|---|---|
| CFAO Mobility Sénégal (Toyota) | Concession VN | https://www.cfaogroup.com/en/mobility-en/cfao-mobility/ ; https://au-senegal.com/cfao-mobility,6944.html | Toyota (Hilux, Land Cruiser Prado) ; offre « Toyota Protect » avec SalamAllianz (nov. 2025, source LinkedIn, à confirmer) |
| Loxea (filiale CFAO) | VN électrique BYD | https://pp.cfaogroup.com/wp-content/uploads/2024/07/cp-cfao_byd_senegal_fr-vdef.pdf ; https://apanews.net/senegal-loxea-launches-out-and-out-electric-cars | Distribution BYD 100 % électrique à Dakar |
| La Sénégalaise de l'Automobile | Concession VN/VO + location + atelier | https://au-senegal.com/la-senegalaise-de-l-automobile,3664.html | Se présente comme leader, 40 ans d'activité (à confirmer) ; offre complète comparable à celle de notre client |
| Auto24 | Marketplace / revendeur VO | https://www.seneweb.com/fr/news/8/auto24-africa-la-revolution-du-marche-de-l-occasion-en-afrique_n_460857.html ; https://techcabal.com/2023/09/28/auto24-expansion/ ; https://au-senegal.com/auto24-sn,6795.html | Né en Côte d'Ivoire, au Sénégal depuis sept. 2023 ; véhicules révisés et garantis ; reprise ; financement via partenaires |
| CoinAfrique | Petites annonces généralistes | https://www.afrik.com/comment-coinafrique-revolutionne-le-secteur-des-petites-annonces ; https://www.osiris.sn/Autocheck-acquiert-CoinAfrique-et.html | Lancé en 2015 ; racheté par Autochek (2022) ; chiffres d'audience anciens (à confirmer) |
| Expat-Dakar | Petites annonces | (pas de page officielle dans les résultats) ; https://www.leparking.fr/voiture-occasion/changan-cs75-senegal.html | Audience annoncée de 500 000 visiteurs uniques et 40 000 annonces par mois dans une offre d'emploi (à confirmer) |
| Senauto | Annonces auto | cité par https://kolonell.com/fr/blog/vente-voiture-occasion-senegal-plateformes-2026 | Cité avec CoinAfrique et Expat-Dakar parmi les 3 plateformes qui structurent le marché VO (page non ouverte) |
| Carmudi | Annonces auto | https://osiris.sn/lancement-de-carmudi-le-site-d-annonces-automobiles-s-installe-au-senegal.html | Lancement en 2014 ; activité actuelle non vérifiée |
| Jiji / Cars45 | Marketplace + inspection | https://techpoint.africa/news/jiji-reportedly-acquires-cars45/ ; https://techpoint.africa/news/cars45-launches-in-ghana-and-kenya | Inspection de 200 points (à confirmer) ; Nigeria, Ghana, Kenya ; **aucune présence au Sénégal trouvée** |
| Sixt Dakar | Loueur international | https://www.sixt.fr/location-voiture/senegal/dakar ; https://www.sixt.fr/location-voiture/senegal/dakar/aeroport-dakar/ | Agences en ville et à l'aéroport ; service avec chauffeur ; réservation et modification en ligne |
| Avis Dakar | Loueur international | https://www.avis.fr/services-avis/location-voiture/afrique/senegal/dakar/aeroport-de-dakar | Agence à l'aéroport |
| Leila Prestige Cars | Loueur local premium | https://www.au-senegal.com/-leila-prestige-cars-.html?lang=fr | Avec ou sans chauffeur, 4x4 de luxe, minibus, réservation 24h/24 et 7j/7 annoncée |
| Sénégal Transport Solutions | Loueur local | https://au-senegal.com/senegal-transports-solutions,6904.html | Avec ou sans chauffeur, chauffeurs multilingues |
| Dakar Auto Prestation | Loueur local | https://au-senegal.com/dakar-auto-prestation,1228.html?utm_campain=1228 | Fiche annuaire uniquement |
| DiscoverCars, Kayak, VIP Cars | Comparateurs | https://www.discovercars.com/fr/senegal ; https://www.kayak.fr/location-voiture-Dakar.28457.cars.ksp ; https://www.vipcars.com/fr/car-rental/senegal/dakar | Tarifs « à partir de » affichés (à confirmer) ; surtout sans chauffeur |

**Contexte réglementaire import**
- Source : https://lesoleil.sn/actualites/economie/le-senegal-releve-a-10-et-15-ans-la-limite-dage-des-vehicules-doccasion-importes-decret/ ; https://fr.allafrica.com/stories/202508010485.html ; https://senego.com/douanes-les-voitures-de-2016-risquent-darriver-apres-la-fin-de-2026_2024111.html ; https://www.trade.gov/country-commercial-guides/senegal-automobiles-and-automotive-parts
- Ce que disent les sources : décret n° 2025-1752 (24/10/2025). Limite d'âge des VO importés portée de 8 à 10 ans pour les véhicules particuliers et utilitaires légers, 15 ans pour les camions et le transport collectif (à confirmer). Pas de disposition transitoire selon Senego : un véhicule de 2016 arrivé après le 31/12/2026 risque d'être refusé (à confirmer).
- Analyse : le module Import doit **calculer l'âge réglementaire à la date d'arrivée prévue** et alerter. La règle doit être paramétrable par pays (multi-tenant).

**Analyse concurrentielle (à valider en ouvrant les sites)**
- **Ce qu'ils font bien** : les marketplaces (CoinAfrique, Expat-Dakar, Senauto) concentrent l'audience VO. Auto24 vend de la confiance (révision, garantie, reprise). CFAO et Loxea s'appuient sur des marques fortes et des partenariats (assurance).
- **Ce qui semble faible** (hypothèses issues des résultats) : les loueurs locaux sont visibles surtout par des fiches d'annuaire (au-senegal.com) et des devis manuels, avec peu de réservation en ligne pour la location avec chauffeur (aucun tarif trouvé). Les plateformes d'annonces exposent aux arnaques (mot-clé relevé par Kolonell). Aucun acteur local trouvé ne propose de rapport d'inspection public ni d'état des lieux numérique.
- **Concurrence réelle du client** : (1) les annonces de particuliers et de revendeurs sur CoinAfrique, Expat-Dakar et Senauto pour le VO ; (2) Auto24 pour le VO « de confiance » ; (3) CFAO/Toyota, Loxea/BYD et La Sénégalaise de l'Automobile pour le VN ; (4) Sixt et Avis pour la location aéroport ; les petits loueurs locaux pour la location avec chauffeur.
- **Positionnement possible** : le « VO de confiance » et la « location avec chauffeur réservable en ligne et payable en mobile money » sont les deux trous visibles.

---

## 3. Logiciels DMS et location

Sources :
- Keyloop : https://keyloop.com/blog/retailers/a-guide-to-dealer-management-systems ; https://keyloop.com/products/keyloop-autoline-dms ; https://autosphere.ca/dealerships/2026/04/23/keyloop-launches-sales-hub-to-boost-canadian-dealer-efficiency/ ; https://www.rfp.wiki/vendors/keyloop-dms
- CDK / DealerSocket : https://dealersocket.com/crm ; https://dealer.solera.com/products/dealersocket/ ; https://www.g2.com/compare/cdk-crm-vs-dealersocket-vs-dealertrack-dms
- Pinewood : https://www.pinewoodtech.com/news/pinnacle-rebrand ; https://sourceforge.net/software/product/Pinewood-DMS/
- HQ Rental Software : https://marketplace.geotab.com/partner/hq-rental-software/ ; https://www.capterra.com/p/156984/HQ-Rental-Software/
- Rent Centric : https://www.autorentalnews.com/news/rent-centric-integrates-remote-start-feature ; https://www.getapp.com/rental-software/a/rent-centric
- Fleetio : https://www.fleetio.com/features ; https://www.fleetio.com/faq ; https://techradar.com/reviews/fleetio
- Odoo Fleet : https://www.odoo.com/app/fleet ; https://www.odoo.com/documentation/18.0/applications/hr/fleet/service.html
- Reynolds & Reynolds : aucun détail fonctionnel trouvé.

**Tableau fonctionnalités × outils** (✔ = cité par une source ; ~ = partiel, via module complémentaire ou intégration ; ? = non trouvé ; — = hors périmètre)

| Fonctionnalité | Keyloop | CDK / DealerSocket | Pinewood | HQ Rental | Rent Centric | Fleetio | Odoo Fleet |
|---|---|---|---|---|---|---|---|
| Stock / parc temps réel | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| Reprise (trade-in) + valuation | ✔ (intégration de cotes tierces, 3 reprises max dans Autoline) | ✔ | ? | — | — | — | — |
| Financement / F&I / leasing | ✔ | ✔ (menus F&I) | ✔ (F&I, leasing, buy-here-pay-here) | — | — | — | ~ (contrats de leasing) |
| CRM + devis multicanal (email, SMS, portail) | ✔ (Sales Hub) | ✔ | ✔ (base clients) | ~ | ? | — | ~ (CRM Odoo séparé) |
| Desking / structuration du deal | ✔ | ✔ | ? | — | — | — | — |
| Vente en ligne (digital retailing) | ~ | ✔ | ? | — | — | — | — |
| Signature électronique | ✔ (Sales Hub) | ? | ? | ✔ | ? | — | ~ (module Sign) |
| Inspection photo / dommages | ? | ? | ? | ✔ (app mobile : photos, scan ID, dommages) | ? | ✔ (inspections hors ligne) | — |
| État des lieux numérique départ/retour | — | — | — | ✔ | ✔ (contrat ouvert/fermé en 1 min) | — | — |
| GPS / télématique | — | — | — | ✔ (module ; avis mitigés) | ✔ (matériel propre, démarrage à distance) | ~ (via Samsara, Geotab…) | ? |
| Accès sans clé (keyless) | — | — | — | ? | ✔ (ancien, RFID) | — | — |
| Portail client self-service | ~ | ✔ | ? | ✔ | ? | — | ~ |
| Gestion des cautions | — | — | — | ? (documenté pour RentHQ via Stripe, produit distinct) | ? | — | — |
| Tarification dynamique | — | — | — | ? | ? | — | — |
| Maintenance préventive / ordres de travail | ✔ (atelier) | ✔ (service) | ✔ (service) | ✔ | ? | ✔ | ✔ (services, alertes) |
| Coûts par véhicule / TCO | ? | ? | ? | ? | ? | ✔ | ✔ |
| Comptabilité (GL, clients, fournisseurs) | ✔ | ✔ | ✔ | ? | ? | — | ✔ (Odoo Compta) |
| Gestion documentaire | ? | ? | ✔ | ✔ (contrats) | ? | ~ | ~ |
| API publique | ? | ? | ✔ | ? | ? | ✔ | ✔ |

**Analyse : fonctionnalités souvent absentes d'un cahier des charges de base et à ajouter**
1. **Reprise** : fiche véhicule repris, estimation, expertise, offre ferme datée, intégration au deal (Keyloop, Aramis).
2. **Financement** : simulateur de mensualités, dossier de crédit partenaire (banque, SFD), suivi de l'acceptation.
3. **Inspection photo standardisée** : checklist + photos + défauts géolocalisés sur un schéma du véhicule, publiables sur la fiche VO.
4. **État des lieux numérique** départ/retour : photos horodatées, carburant, kilométrage, signature des deux parties, mode hors ligne.
5. **Signature électronique** des bons de commande, contrats de location et PV de livraison (DocuSeal, voir §4).
6. **Cautions** : empreinte, encaissement ou restitution, retenues justifiées par l'état des lieux. En mobile money, l'empreinte n'existe pas : il faut un dépôt remboursable (payout Wave ou agrégateur).
7. **GPS / télématique** : intégration d'un boîtier tiers (position, kilométrage, alertes) plutôt que développement maison.
8. **Tarification dynamique** de la location (saison, durée, demande), à garder simple au départ : grilles + règles.
9. **Location avec chauffeur** : planning des chauffeurs, affectation, heures, frais de mission (absent des logiciels anglo-saxons étudiés).
10. **Portail client** : contrats, factures, échéancier, documents du véhicule.
11. **Coût complet par véhicule** (achat, import, dédouanement, préparation, entretien) pour connaître la marge réelle VO et la rentabilité location (Fleetio, Odoo).
12. **Import** : suivi du dossier (achat à l'étranger, transitaire, navire, port de Dakar, douane, immatriculation) avec contrôle de la limite d'âge.

---

## 4. Paiements et services locaux

| Service | Source | Disponibilité API / documentation observée | Analyse |
|---|---|---|---|
| **Wave (Checkout, Payout)** | https://docs.wave.com/checkout ; https://docs.wave.com/business ; https://docs.wave.com/payout | Doc officielle publique. Création de session de paiement puis redirection vers l'URL Wave ; clés gérées dans le Wave Business Portal (sandbox et production séparés, droits par API) ; liste blanche d'IP ; webhooks signés (selon les bibliothèques communautaires) ; Payout API pour les décaissements ; devise XOF | Prioritaire. Le Payout permet de **rembourser les cautions** |
| **Orange Money Web Payment** | https://developer.orange.com/apis/om-webpay ; https://developer.orange.com/apis/om-webpay/faq | Page officielle sur Orange Developer. Accès via compte développeur + contrat marchand (procédure à confirmer) ; endpoints et URL contradictoires selon les guides tiers ; webhook non fiable selon un intégrateur (à confirmer), donc vérification du statut côté serveur | Prévoir une **vérification serveur** du statut, sans se fier au retour navigateur |
| **PayDunya** | https://jentic.com/apis/paydunya.com/paydunya-disbursement ; https://www.cbinsights.com/company/paydunya | API de décaissement (Orange Money, Wave, Free Money…). Rachat par Peach Payments (avril 2025, à confirmer). Agrément BCEAO comme établissement de paiement (à confirmer) | Agrégateur candidat (un contrat, plusieurs wallets) |
| **CinetPay** | https://kolonell.com/fr/blog/paydunya-intouch-cinetpay-comparatif-2026 (comparatif tiers) | Doc officielle non trouvée dans les résultats. Présenté comme adapté au multi-pays UEMOA | Intéressant si le multi-tenant vise d'autres pays UEMOA |
| **PayTech** | https://kolonell.com/en/blog/paydunya-cinetpay-paytech-aggregator-comparison-senegal-2026 (comparatif tiers) | Doc officielle non trouvée. Recommandé pour le Sénégal seul par un intégrateur | Comparer le contrat et le support |
| **InTouch** | https://www.cbinsights.com/compare/intouch1-vs-paydunya | Agréé comme établissement de monnaie électronique (à confirmer). Délais d'intégration contradictoires selon les sources | À évaluer |
| **dLocal** | https://docs.dlocal.com/api-documentation/payins-api-reference/payment-methods/senegal | Documentation des moyens de paiement Sénégal | Piste pour la clientèle diaspora ou internationale (import) |
| **WhatsApp Business Platform (Cloud API)** | https://developers.facebook.com/docs/whatsapp/pricing ; https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing | Doc officielle Meta. Facturation au message délivré depuis le 01/07/2025, par catégorie (marketing, utility, authentication, service) et par pays ; nouvelles grilles annoncées pour août et octobre 2026 (tarifs à confirmer sur la page Meta) | Canal n°1 pour les confirmations de réservation, rappels d'échéance et relances de créances (templates « utility ») |
| **SMS Sénégal (Orange)** | https://developer.orange.com/apis/sms-sn ; https://developer.orange.com/apis/sms-sn/pricing ; https://developer.orange.com/apis/sms-sn/terms-and-conditions | API officielle « SMS Senegal » v2.0, collection Postman, exemples de code ; achat par bundles (tarif à confirmer) ; plafond de dépense par numéro selon les CGU | Repli si WhatsApp échoue, et pour les OTP |

**Signature électronique (complément au §3)**
- Source : https://github.com/docusealco/docuseal ; https://www.docuseal.com/on-premises ; https://verdocs.com/blog/docuseal-vs-documenso
- Ce que disent les sources : DocuSeal est open source sous AGPL-3.0 et auto-hébergeable ; l'API et l'intégration embarquée demandent une licence Pro (prix par utilisateur et par document, à confirmer). L'AGPL peut obliger à ouvrir le code en cas d'intégration dans un produit propriétaire.
- Analyse : vérifier la licence avant tout choix ; Documenso est l'alternative à comparer. La valeur légale de la signature électronique au Sénégal reste à vérifier.

**Analyse §4** : prévoir une **couche « PaymentProvider » abstraite** (Wave direct + 1 agrégateur), activable par tenant, avec webhooks, rapprochement automatique et vérification serveur. Aucun tarif ou commission n'est fiable à ce stade : il faut demander des devis officiels.

---

## 5. Stack moderne (2025-2026)

| Outil | Rôle | Dernière version vue | Licence | Source |
|---|---|---|---|---|
| Next.js | Site public + back-office (React) | 16 (21/10/2025) ; billets 16.1 à 16.4 vus | MIT (à confirmer) | https://nextjs.org/blog/next-16 ; https://nextjs.org/blog/next-16-4 |
| Laravel | Back-end PHP | 13 (17/03/2026, PHP 8.3+, sécurité jusqu'à T1 2028, à confirmer) | MIT (à confirmer) | https://laravel.com/docs/13.x/releases ; https://laravel-news.com/laravel-13-released |
| Filament | Back-office admin Laravel (Livewire) | v4 stable (12/08/2025), v4.1 vue ; v4.3 citée par un starter kit | MIT (à confirmer) | https://laravel-news.com/filament-v4-is-stable ; https://laravel-news.com/filament-v41-is-here |
| Supabase | Postgres managé + Auth + RLS + Storage | — | Apache 2.0 (à confirmer) | https://supabase.com/docs/guides/platform/migrating-to-supabase/postgres ; https://supabase.com/docs/guides/auth/auth-hooks/custom-access-token-hook |
| Expo / React Native | App mobile | SDK 55 (25/02/2026, RN 0.83) ; SDK 56 annoncé avec RN 0.85 | MIT (à confirmer) | https://expo.dev/changelog/sdk-55 ; https://expo.dev/changelog/sdk-56-beta |
| Flutter | App mobile (alternative) | 3.50 (11/11/2026) selon docs.flutter.dev | BSD-3 (à confirmer) | https://docs.flutter.dev/release/whats-new.md ; https://flutter.dev/blog/whats-new-in-flutter-3-38 |
| GSAP (+ ScrollTrigger, SplitText) | Motion, scroll | 3.13 (plugins bonus intégrés) | Licence « No Charge » propriétaire, gratuite y compris en usage commercial depuis le 30/04/2025 | https://webflow.com/blog/gsap-becomes-free ; https://gsap.com/blog/3-13/ ; https://open.windriver.com/info/uni-license-list/licenses/gsap-standard-no-charge-2025.html |
| Motion (ex-Framer Motion) | Animations React | 14.14.0 vu sur unpkg | MIT | https://github.com/motiondivision/motion ; https://unpkg.com/framer-motion@14.14.0/README.md |
| Lenis | Smooth scroll | 1.3.27 vu sur jsDelivr | MIT | https://cdn.jsdelivr.net/npm/lenis@1.3.27/README.md ; https://npmjs.com/package/lenis |
| Three.js | 3D WebGL/WebGPU | r186 (sept. 2026, WebGPU, Gaussian splatting) | MIT (à confirmer) | https://cgworld.jp/flashnews/01-202610-Threejs-r186.html ; https://www.github.com/mrdoob/three.js/releases |
| React Three Fiber | Three.js en React | v9 (compatible React 19), 9.8.2 vue | MIT (à confirmer) | https://r3f.docs.pmnd.rs/tutorials/v9-migration-guide ; https://newreleases.io/project/npm/@react-three/fiber/release/9.8.2 |
| Rive | Animations interactives à états | runtimes open source | Runtimes MIT ; format propriétaire ; export en offre payante | https://rive.app/docs/runtimes ; https://rive.app/blog/rive-as-a-lottie-alternative |
| Lottie / dotLottie | Animations vectorielles | runtimes dotLottie (ThorVG) | Standard ouvert (licence des runtimes à confirmer) | https://lottiefiles.com/blog/dotlottie/how-dotlottie-runtimes-solve-lottie.md |

**Points clés Supabase (source : docs officielles listées ci-dessus + https://supabase.com/docs/guides/database/postgres/custom-claims-and-role-based-access-control-rbac + https://supabase.com/docs/guides/troubleshooting/pg_dump-fails-with-query-would-be-affected-by-row-level-security-policy-1d5783.md)**
- Migration Postgres vers Supabase par pg_dump/restore. **L'état RLS des tables et les rôles ne sont pas migrés** : il faut les réactiver et les recréer. Options recommandées par des guides tiers : `--no-owner --no-acl`, connexion en mode session (pas le pooler transactionnel).
- Multi-tenant : un Custom Access Token Hook injecte `tenant_id` dans le JWT et les politiques RLS comparent ce claim à la colonne `tenant_id`. Les docs déconseillent `security definer` sur le hook ; il faut des droits explicites pour `supabase_auth_admin`.

**Analyse : recommandation préliminaire (à trancher en atelier)**
- **Option A, tout TypeScript** : Next.js (site + back-office) + Expo (mobile) + Postgres. Un seul langage, partage de types et de logique avec le mobile, RLS Supabase exploitable directement. Le site motion profite de l'écosystème React (Motion, R3F, Lenis, GSAP).
- **Option B, Laravel 13 + Filament v4** pour le back-office, Next.js pour le site, Expo pour le mobile. Back-office CRUD très rapide à produire, mais deux langages, et la RLS Supabase est moins naturelle (l'isolation se fait côté Laravel).
- **Postgres local puis Supabase** : écrire dès le départ le schéma avec `tenant_id` partout + RLS + migrations versionnées (SQL) pour que la bascule ne soit qu'un pg_dump/restore + réactivation RLS. Éviter les dépendances Supabase-only (auth.*, storage) dans le cœur métier, ou les simuler en local (Supabase CLI).
- **Mobile** : Expo si l'option A est retenue (même équipe, même langage). Flutter n'a de sens que si l'équipe est déjà Dart.
- **Motion** : GSAP (ScrollTrigger) + Lenis pour le storytelling ; Motion pour les micro-interactions React ; R3F uniquement pour 1-2 modèles phares ; Lottie/Rive pour les icônes et états. Imposer `prefers-reduced-motion`, des vidéos compressées et un chargement différé (réseau mobile sénégalais).

---

## 6. Synthèse

### 6.1 Dix fonctionnalités différenciantes recommandées
1. **Fiche VO « transparence »** : galerie + 360° avec défauts annotés (hotspots) et rapport d'inspection public (Carvana, Cars24).
2. **Paiement mobile natif** Wave + Orange Money (via agrégateur) pour l'acompte de réservation VO, la caution et le paiement de la location.
3. **Réservation en ligne de la location avec chauffeur** : choix du véhicule et de la durée, chauffeur affecté, devis instantané. C'est le principal trou du marché local observé.
4. **Pré-check-in location** : permis et pièce d'identité téléversés, signature électronique, contrat généré (Sixt).
5. **État des lieux photo hors ligne** sur l'app staff : horodatage, kilométrage et carburant, calcul automatique des suppléments (Turo, Getaround).
6. **Parcours reprise** : estimation indicative, expertise, offre ferme datée, rattachée au deal (Aramis, Keyloop).
7. **Suivi d'import transparent** pour le client final : étapes du véhicule (achat, navire, port, douane, immatriculation), avec contrôle automatique de la limite d'âge réglementaire.
8. **WhatsApp comme canal transactionnel** : confirmations, rappels d'échéance, relances de créances, partage de fiche véhicule.
9. **Coût complet et marge réelle par véhicule** (achat, import, préparation, entretien), avec tableau de bord de créances et dettes.
10. **Storytelling scroll accessible** sur l'accueil et 2-3 modèles phares (GSAP/Lenis), avec un mode « mouvement réduit » et une version légère pour la 3G.

### 6.2 Cinq risques
1. **Performance réseau / mobile** : la 3D et la vidéo lourdes pénalisent les utilisateurs mobiles. Le contre-exemple est le streaming Lucid/BMW (GPU par session).
2. **Intégration Orange Money** : procédure contractuelle, endpoints contradictoires selon les sources, webhooks incertains. Cela peut retarder la mise en production des paiements.
3. **Licences** : AGPL (DocuSeal) dans un produit multi-tenant commercial ; GSAP sous licence propriétaire gratuite (pas OSS) ; format Rive propriétaire.
4. **Multi-tenant et RLS** : une erreur de politique peut exposer les données d'un concessionnaire à un autre ; et la RLS n'est pas migrée par pg_dump.
5. **Réglementation mouvante** (limite d'âge à l'import, valeur légale de la signature électronique, protection des données personnelles CDP Sénégal) qui impose une configuration par tenant et une veille.

### 6.3 Ce qui reste à vérifier
- Ouvrir chaque URL de ce document (WebFetch bloqué dans cette session) : contenus, dates, notes Awwwards, mentions techniques.
- Ajouter awwwards.com, cssdesignawards.com, webbyawards.com et sixt.fr aux domaines autorisés, ou les vérifier manuellement.
- Sites officiels non trouvés : Expat-Dakar, Senauto, CoinAfrique (rubrique auto), Auto24 Sénégal, CFAO Mobility Sénégal, Jiji Sénégal. Il faut aussi faire un audit UX réel (mobile, vitesse, paiement, WhatsApp).
- Mercedes-Benz, Cazoo, Reynolds & Reynolds : pas de donnée exploitable.
- Documentation officielle et grilles tarifaires de PayDunya, CinetPay, PayTech, InTouch, Wave (commissions) et Orange Money (contrat marchand) : demander des devis.
- Grille WhatsApp pour le Sénégal (catégorie utility) sur la page Meta ; tarifs SMS Orange actuels.
- Texte intégral du décret n° 2025-1752 et procédures douanières (Douanes sénégalaises).
- Valeur juridique de la signature électronique et obligations CDP (données personnelles) au Sénégal.
- Licences exactes de Next.js, Laravel, Filament, Expo, Flutter, Three.js, R3F et Supabase (fichiers LICENSE des dépôts).
- Disponibilité au Sénégal de boîtiers GPS / télématique compatibles (Geotab ou intégrateurs locaux).
