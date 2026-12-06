# BK-006 : benchmark application mobile (patron, terrain, chauffeurs, clients)

Date de rédaction : 2026-12-06. Consultation web : 2026-12-06 (toutes les sources ci-dessous). Grille : BK-000 (1 à 5 ; pour « coût » et « risque », 5 = favorable, c'est-à-dire peu coûteux et peu risqué).
Contexte : ADR-001 (accepté 2026-12-05) retient Expo dans un monorepo TypeScript ; ce benchmark vérifie ce choix contre PWA et Flutter. Tout chiffre tarifaire ou réglementaire : **à confirmer**.

Limites de cette passe : seules les recherches listées en section 6 ont été faites. Les apps Turo, Getaround, Sixt, Carvana, Cars24, Uber Driver, Yango/Heetch côté chauffeur, les apps primées et les guides HIG/Material n'ont **pas** été étudiés : « non trouvé / non traité » (à relancer via les prompts NotebookLM/Gemini de BK-006). Les parcours écran par écran de la mission ne sont pas livrés ici, seulement la stratégie de technologie.

## 1. Sources (ce que disent les sources)

| # | Fait rapporté | Source (URL, consultée le 2026-12-06) | Type |
|---|---|---|---|
| S1 | Sénégal, part des OS mobiles : novembre 2026 Android 73,09 % / iOS 26,91 %. Autres mois 2026 vus par le moteur de recherche : de 69 % à 78 % Android (résumé de recherche, non vérifié page par page) | https://gs.statcounter.com/os-market-share/mobile/senegal | Statistique web (trafic, non ventes) |
| S2 | SDK 55 : Nouvelle Architecture toujours active, React Native 0.83, expo-av retiré | https://expo.dev/changelog/sdk-55 ; https://docs.expo.dev/guides/new-architecture | Officielle |
| S3 | SDK 56 publié le 21 mai 2026 : RN 0.85, Hermes v1 par défaut, widgets iOS stables, Expo UI SwiftUI/Compose stable ; régression mémoire connue avec reanimated/worklets, corrigée en SDK 57 ; Expo Go SDK 56 absent des stores | https://expo.dev/changelog/sdk-56 | Officielle |
| S4 | Plans EAS : Free (builds limités basse priorité, mises à jour dans des limites mensuelles, pas de dépassement facturé), Starter 19 USD/mois, Production, Enterprise. Une autre page de recherche indique 1 000 utilisateurs actifs mensuels (Free), 3 000 (Starter), 50 000 (Production) ; nombre de builds : sources en conflit (15+15 ou 30) | https://docs.expo.dev/billing/plans/ ; https://expo.dev/pricing (non relue en détail) | Officielle ; tarifs **à confirmer** |
| S5 | Fleetio Go : hors ligne limité aux soumissions d'inspections, désactivé par défaut, l'app doit rester ouverte pour envoyer ; relevé de compteur annulé automatiquement s'il est hors séquence à l'envoi | https://help.fleetio.com/en_US/use-fleetio-go-offline | Officielle (aide produit, date non affichée) |
| S6 | PWA iOS : push seulement si la PWA est installée sur l'écran d'accueil ; pas de Background Sync ni Background Fetch dans Safari ; processus tué vite en arrière-plan ; abonnements push parfois perdus ; Safari 18.4 : Declarative Web Push | https://firt.dev/notes/pwa-ios/ ; https://www.magicbell.com/blog/pwa-ios-limitations-safari-support-complete-guide ; https://developer.apple.com/forums/thread/786360 | Blog et forum (pas de déclaration Apple 2026 trouvée) |
| S7 | Flutter vs React Native 2026 : opinions partagées ; Expo décrit comme voie par défaut de React Native ; avis « Flutter mieux pour hors ligne » venant d'un prestataire Flutter | https://shorebird.dev/blog/flutter-vs-react-native ; https://www.mobiloud.com/blog/flutter-vs-expo ; https://dev.to/geminate_solutions_9b6035/flutter-vs-react-native-in-2026-which-should-you-pick-2kk | Blogs commerciaux (biais) |
| S8 | Sénégal télécoms : couverture 4G 97 % de la population, 5G 39 %, 8,16 M d'utilisateurs uniques d'internet mobile (43 %) (GSMA, rapport publié fin 2025). ARTP T1 2025 : pénétration internet en lignes 116,90 % (lignes, pas personnes). Le prix du téléphone est cité comme frein principal à l'équipement | https://www.gsma.com/about-us/regions/africa/wp-content/uploads/2025/12/GSMA-Senegal-Report_FR.pdf ; https://fr.allafrica.com/stories/202507090203.html ; https://senego.com/senegal-75-dacces-a-internet-en-zone-rurale-mais-le-prix-du-telephone-est-le-principal-obstacle_2002891.html | Officielle sectorielle (GSMA), presse |
| S9 | Wave : environ 11 M de clients actifs au Sénégal (7,18 M réguliers), billets BRT achetables dans l'app depuis le 27 janvier 2025, paiement taxi par QR | https://www.osiris.sn/e-ticketing-dakar-mobilite-et-wave-modernisent-le-transport-public-avec-l.html ; https://african.business/2023/04/technology-information/senegal-is-experiencing-mobile-money-revolution-says-waves-west-africa-director (2023, plus de 18 mois) | Presse |
| S10 | Yango opère à Dakar ; autres acteurs : Heetch, Yassir. Aucune donnée d'adoption chauffeurs trouvée | https://qz.com/ride-hailing-apps-make-first-foray-into-senegal-1849460647 | Presse (ancienne, à dater) |
| S11 | Débit 4G réel, prix des téléphones les plus vendus, coût de la donnée au Sénégal | **non trouvé** | , |

## 2. Analyse

- A1 (S1) : Android domine (environ 70 à 78 % sur 2026), iOS pèse un quart, donc **les deux plateformes sont nécessaires** ; la part iOS (trafic web) surestime peut-être les ventes réelles d'appareils. Le patron utilise probablement un iPhone : à demander (Q à Moussa).
- A2 (S8) : couverture 4G élevée sur le papier, mais le débit réel n'est pas trouvé ; à traiter comme réseau instable : hors ligne obligatoire pour l'état des lieux photo (photos en file d'attente, envoi différé, compression avant envoi).
- A3 (S5) : même un leader (Fleetio Go) limite le hors ligne à un seul flux. Leçon : cibler le hors ligne sur 2 ou 3 flux (état des lieux, saisie prospect, frais chauffeur), avec résolution de conflit simple (dernier écrit gagne sauf finances) et résynchronisation au retour du réseau, sans exiger que l'app reste ouverte (via file persistante locale + tâche de fond Expo, **à tester**).
- A4 (S6) : une PWA est suffisante pour la consultation (patron) mais fragile pour caméra, file d'envoi en arrière-plan et notifications fiables sur iPhone. Pour les clients, la PWA est un bon premier canal (pas de store, WhatsApp comme canal principal).
- A5 (S2, S3) : Expo est actif (SDK 55 en Nouvelle Architecture, SDK 56 en mai 2026, SDK 57 déjà mentionné). Le rythme élevé de versions est un risque de maintenance : fixer une version, planifier une montée par semestre. Éviter Hermes v1 avec reanimated tant que SDK 57 n'est pas adopté (S3).
- A6 (S4) : plan Free EAS probablement suffisant pour 5 à 10 employés (moins de 1 000 utilisateurs actifs) ; un build local reste possible. Tarifs **à confirmer**.
- A7 (S7) : les comparatifs sont commerciaux ; Flutter n'est pas un mauvais choix, mais il casse le partage de types et de validation du monorepo TypeScript d'ADR-001 (S7 ne le contredit pas).
- A8 : motifs UX modernes demandés (feuilles modales, glisser, haptique, widgets, Live Activities, biométrie) : widgets iOS stables en SDK 56 (S3) ; Live Activities, haptique, biométrie : non vérifiés dans les docs Expo lors de cette passe, **à vérifier**.

## 3. Tableau noté (grille BK-000, 5 = favorable)

| Option | Coût | Maturité | Adéquation | Effort d'intégration | Risque | Licence | Total /30 |
|---|---|---|---|---|---|---|---|
| Expo (React Native, TypeScript) | 4 | 4 | 5 | 4 | 3 | 5 | 25 |
| PWA (Next.js, même code que le web) | 5 | 3 | 3 | 5 | 3 | 5 | 24 |
| Flutter (Dart) | 4 | 4 | 3 | 2 | 3 | 5 | 21 |

Notes : coût et licence selon S4 (à confirmer) ; Expo et React Native sont sous licence MIT, Flutter sous BSD (licences connues, **non revérifiées dans cette passe**). Notes subjectives de l'analyste, basées sur les sources S2 à S7.

Par public (analyse) :

| Public | Option principale | Alternative |
|---|---|---|
| (a) Patron : consultation, validations, alertes | Expo (notifications fiables, biométrie) | PWA en dépannage |
| (b) Terrain : état des lieux photo hors ligne, prospects | Expo | aucune (PWA trop fragile hors ligne sur iOS, S6) |
| (c) Chauffeurs : missions, navigation, frais | Expo (Android d'entrée de gamme, ouvrir la navigation dans Google Maps/Waze) | PWA pour une v0 |
| (d) Clients (plus tard) | PWA d'abord (zéro installation, lien WhatsApp) | Expo si besoin de push et d'ID fiable |

## 4. Par option : forces, faiblesses, ce qu'on retient

**Expo (React Native)**
- Forces : types et validation partagés avec le web (ADR-001) ; mises à jour OTA (EAS Update) sans repasser par les stores ; accès natif caméra, notifications, stockage.
- Faiblesses : montée de version fréquente (A5) ; poids et performance sur Android d'entrée de gamme **non mesurés**.
- À retenir : file d'attente locale persistante pour photos et saisies, un seul flux hors ligne à la fois au départ, version SDK épinglée.

**PWA**
- Forces : un seul code, pas de store, mise en ligne immédiate, bonne pour les clients.
- Faiblesses : push et tâches de fond limités sur iPhone (S6) ; pas de caméra guidée aussi fluide (non vérifié).
- À retenir : socle du site public et de l'espace client ; installable, avec mode hors ligne pour la consultation.

**Flutter**
- Forces : rendu uniforme, bon pour les UI très personnalisées (S7, source biaisée) ; performance reconnue.
- Faiblesses : nouveau langage (Dart), pas de partage de types avec le monorepo TypeScript.
- À retenir : alternative si l'essai Expo (EP-05/06/08) échoue sur Android d'entrée de gamme.

## 5. Recommandation

- **Principale** : confirmer Expo (ADR-001) pour patron, terrain et chauffeurs ; PWA pour les clients en première étape.
- **Alternative** : Flutter seulement si l'essai Expo montre un échec mesuré (fluidité sur Android bas de gamme, ou hors ligne photo).
- Propositions pour la file : (1) fiche d'essai « hors ligne photo » sur un Android d'entrée de gamme ; (2) question à Moussa sur les modèles de téléphones de l'équipe ; (3) relancer le prompt Gemini (débit 4G, prix des téléphones, leçons Wave/Yango) et le prompt NotebookLM sur les guides HIG et Material.

## 5 bis. Réponse de Moussa (2026-12-06)

Téléphones de l'équipe : **Android d'entrée de gamme en majorité, quelques iPhone**. Conséquence : Expo avec file d'envoi locale confirmé ; l'essai « hors ligne photo » se fait sur un Android d'entrée de gamme avant de figer l'état des lieux ; une PWA seule ne suffit pas sur le terrain (iPhone).

## 6. Risques et points à vérifier

- Parts Android/iOS : les statistiques web ne mesurent pas les ventes ; confirmer avec les téléphones réels de l'équipe (**à confirmer**).
- Tarifs EAS et nombre de builds en conflit entre sources (S4) : **à confirmer** sur la page de tarifs officielle avant tout engagement.
- Versions Expo : S3 recommande SDK 57 en cas de Hermes v1 ; revérifier la version courante avant l'essai.
- Aucune comparaison directe avec Turo, Getaround, Sixt, Carvana, Cars24, Uber Driver, Fleetio Go (UX) faite : non traité.
- Contrôle de licence et de coût de tout paquet ajouté (nouvelle dépendance = décision Moussa, REVIEW.md).
- Aucune donnée personnelle du projet n'a été transmise dans les requêtes ; aucun secret manipulé.

Recherches effectuées le 2026-12-06 : StatCounter Sénégal ; Expo SDK 55/56 ; plans EAS ; Fleetio Go hors ligne ; PWA iOS ; Flutter vs Expo ; ARTP/GSMA ; Wave et Yango. Les résumés de moteur ont été croisés avec les pages officielles quand elles ont pu être ouvertes (S1, S3, S4, S5).
