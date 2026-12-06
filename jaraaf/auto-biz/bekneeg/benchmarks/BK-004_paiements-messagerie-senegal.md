# BK-004 : paiements mobile money, WhatsApp, SMS au Sénégal

Date de consultation de toutes les sources : 2026-12-06. Rédigé par recherche web réelle (Claude). Grille BK-000 : notes 1 à 5, 5 = le plus favorable (coût bas, forte maturité, bonne adéquation, effort faible, risque faible, licence sans contrainte). Total sur 30.
Règle : tout chiffre légal, fiscal ou tarifaire ci-dessous est **à confirmer** (devis ou source officielle datée). Les pages de développeurs non lues (403, PDF illisible, délai dépassé) sont signalées « non vérifié ».

## 1. Sources (ce que dit la source)

Officielles (éditeur ou régulateur) :
- S1 Wave, Checkout API : https://docs.wave.com/checkout (consulté 2026-12-06). POST /v1/checkout/sessions, clé API en Bearer, champs amount/currency/error_url/success_url/client_reference ; XOF sans décimales ; `wave_launch_url` à ouvrir dans le navigateur (pas en webview) ; session expirée après 30 min par défaut ; remboursement POST /v1/checkout/sessions/:id/refund (rejouer ne crée pas de second remboursement) ; clé liée à un seul portefeuille business, créée par un Admin du Business Portal ; signature de requête optionnelle (HMAC-SHA256, 5 min) ; liste blanche d'IP possible. Aucune mention de bac à sable : exemples en clés `prod`. Aucune clé d'idempotence décrite pour le Checkout.
- S2 Wave, Webhooks : https://docs.wave.com/webhook (2026-12-06). Événements `checkout.session.completed`, `checkout.session.payment_failed`, `merchant.payment_received`, etc. En-tête `Wave-Signature: t=<horodatage>,v1=<signature>`, HMAC-SHA256 sur horodatage + corps brut, rejet au-delà de 5 min ; variante « secret partagé » en Bearer (moins sûre). Relances jusqu'à 3 jours ; livraison non garantie (doublons, désordre) : dédoublonner par `id`. Réponse 2xx sous 5 s, HTTPS. Liste blanche de 16 IP + nouvelle plage 87.192.0.0/19 à partir d'octobre 2026. Secret affiché une seule fois. Testeur de webhook dans le portail.
- S3 Wave, Payout API : https://docs.wave.com/payout (2026-12-06). En-tête `Idempotency-Key` obligatoire ; portefeuille et bénéficiaire dans le même pays (exemples Sénégal/XOF) ; le bénéficiaire n'a pas besoin de compte Wave ; frais renvoyés dans `fee`, barème non donné ; annulation POST /v1/payout/:id/reverse dans les 3 jours, une seule fois ; limite mensuelle du bénéficiaire (`recipient-limit-exceeded`) ; vérification du bénéficiaire désactivée par défaut, sur justification de conformité.
- S4 Wave, vue d'ensemble : https://docs.wave.com/business (2026-12-06). Produits : Balance & Reconciliation, Checkout, Payout, Aggregated Merchants, Webhooks. Compte Wave Business requis. Pays supportés, frais, bac à sable : non indiqués sur la page.
- S5 Orange Money Web Payment : https://developer.orange.com/apis/om-webpay (2026-12-06). Disponible pour les marchands de plusieurs pays dont le Sénégal. Souscription en boutique Orange du pays, marchand officiellement enregistré, KYA, pièces locales (registre du commerce ou équivalent). Client : mot de passe temporaire par USSD saisi sur l'écran de paiement. Test avant mise en production possible (le mot « sandbox » n'apparaît pas). URL de notification, remboursement, tarifs : non traités par la page. Page FAQ https://developer.orange.com/apis/om-webpay/faq : délai dépassé, non vérifiée.
- S6 Orange SMS Sénégal, tarifs : https://developer.orange.com/apis/sms-sn/pricing (2026-12-06). Forfaits payés en crédit ou Orange Money : 100 SMS pour 2 000 FCFA (30 j), 500 pour 7 500 (90 j), 1 000 pour 12 000 (180 j), 5 000 pour 50 000, 20 000 pour 80 000, 60 000 pour 200 000 (sans expiration pour les plus gros). Tout à confirmer. Autres pages (même site) : /apis/sms-sn/terms-and-conditions, /apis/sms-sn/api-reference (vues seulement en résultat de recherche, non lues).
- S7 Meta, tarification WhatsApp Business Platform : https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing.md (2026-12-06). Facturation par message délivré, par catégorie (marketing, utilité, authentification, service) et par pays du destinataire ; depuis le 1er juillet 2025 plus de tarification par conversation. Du 1er octobre 2026 : 1 000 messages de service gratuits par mois et par numéro, messages d'utilité en fenêtre ouverte facturés. Fenêtre de service de 24 h ; entrée gratuite via publicité Click-to-WhatsApp (jusqu'à 7 jours). Le Sénégal (+221) n'est pas nommé : il relève de la zone « Reste de l'Afrique ». Montants non donnés sur la page ; 16 devises, pas de XOF. Changements de tarif possibles les 1er janv., avril, juillet, octobre ; nouveaux tarifs au 1er janvier 2027 annoncés.
- S8 Flutterwave, mobile money francophone : https://developer.flutterwave.com/docs/francophone (2026-12-06, via résultat de recherche, page non lue en entier). Sénégal XOF : Orange Money et Wave listés ; Free Money listé sur la page de transfert https://developer.flutterwave.com/docs/mobile-money/.
- S9 Stripe, pays pris en charge : https://stripe.com/global (2026-12-06, lue). Le Sénégal n'y figure pas ; seuls Côte d'Ivoire, Ghana, Kenya, Nigeria, Afrique du Sud apparaissent comme « Extended network » (renvoi vers Paystack).
- S10 CinetPay, annexe transferts : https://docs.cinetpay.com/api/1.0-en/transfert/annexe et checkout : https://docs.cinetpay.com/api/1.0-en/checkout/tableau (2026-12-06, via résultat de recherche). Transfert Sénégal : Orange (OMSN), Free (FREESN) ; Wave listé en Côte d'Ivoire (WAVECI) ; encaissement : code WAVESN (Wave Sénégal, confirmation par QR) et Orange Money SN (OTP). Wave Sénégal en transfert : non trouvé.
- S11 BCEAO, communiqué du 2 octobre 2026 : https://www.bceao.int/sites/default/files/2026-10/Communiqu%C3%A9%20du%202%20octobre%202026.pdf (PDF scanné, texte non extrait : contenu non vérifié). Consulté 2026-12-06 : seules les métadonnées (2 octobre 2026) sont lisibles.
- S12 PayTech, résumé de documentation : https://doc.paytech.sn/PayTech.pdf (2026-12-06, PDF illisible : non vérifié). Document de 2021 selon un résumé secondaire, donc **plus de 18 mois**.

Presse, blogs, tiers (fiabilité moindre) :
- T1 Osiris, 31 octobre 2026 : https://www.osiris.sn/mobile-money-dans-l-uemoa-ce-que-change-reellement-le-doublement-des-plafonds.html (presse, lue). Instruction BCEAO n°020 du 8 octobre 2026 (modifie l'instruction n°008-05-2015), en vigueur le 2 novembre 2026 : avoirs par client identifié et par émetteur de 2 à 4 millions FCFA ; rechargements cumulés par mois de 10 à 15 millions FCFA ; plafond par transaction non fixé par l'instruction (défini par chaque émetteur et la PI-SPI) ; dépassement possible sur demande de l'émetteur à la BCEAO ; distributeurs et accepteurs professionnels exemptés. PI-SPI : gratuité jusqu'à 8 000 FCFA cumulés par jour, puis frais plafonnés à 0,8 % hors taxes. Tout à confirmer.
- T2 AllAfrica : https://fr.allafrica.com/stories/202610170024.html et Daba Finance : https://dabafinance.com/fr/nouvelles/la-bceao-releve-les-plafonds-de-monnaie-electronique-2026-10-09 (presse, vues en résultat de recherche) : mêmes chiffres 4 et 15 millions, communiqué du 2 octobre 2026 imposant la PI-SPI pour les transactions interopérables.
- T3 Kolonell (prestataire d'intégration, blogs 2026) : https://kolonell.com/en/blog/orange-money-senegal-api-integration-step-by-step-2026 et https://kolonell.com/fr/blog/wave-frais-1-pourcent-vraie-marge-marchand-senegal-2026 et https://kolonell.com/fr/blog/paydunya-sdk-complete-integration-tutoriel-2026. Affirmations contradictoires d'un billet à l'autre (points d'accès Orange, pas de webhook fiable, délai de validation 5 à 10 jours ouvrés, frais Wave « 1 % » avec seuils différents, PayDunya 2,5 % Orange/Wave et 3 % Free Money, pas d'API de remboursement PayDunya mai 2026). Source commerciale : aucune de ces valeurs n'est retenue.
- T4 Jentic, listing PayDunya Disbursement : https://jentic.com/apis/paydunya.com/paydunya-disbursement (agrégateur, vu en résultat). Payout vers Orange Money, Wave, Free Money et portefeuille PayDunya ; points d'accès /disburse/get-invoice, /submit-invoice, /check-status. Site officiel https://developers.paydunya.com : HTTP 403, non vérifié.
- T5 Presse Flutterwave Sénégal : https://thepaypers.com/payments/news/flutterwave-gains-a-payment-institution-licence-in-senegal (presse, vue en résultat) : licence d'établissement de paiement au Sénégal. Date non vue.
- T6 useinvent.com : https://www.useinvent.com/whatsapp-pricing/senegal (tiers, résultat de recherche). Marketing 0,0225 USD par message délivré ; utilité et authentification à partir de 0,0040 USD. Non confirmé par Meta : à confirmer.
- T7 Paystack : annonce https://paystack.com/blog/news-updates/civ-rwanda-egypt-beta cite Côte d'Ivoire, Égypte, Rwanda, pas le Sénégal ; un blog Kolonell de mai 2026 affirme le contraire, sans source Paystack. Disponibilité au Sénégal : non confirmée.

## 2. Analyse

### 2.1 Plafonds et gros montants (acompte de 2 000 000 FCFA)
Analyse. Les plafonds BCEAO (T1, T2) visent les avoirs et rechargements des clients particuliers par émetteur, pas la transaction. Un acompte de 2 millions est donc probablement possible en un paiement, sous réserve des plafonds propres à chaque opérateur (non trouvés, officiellement) et de la limite mensuelle du bénéficiaire notée par Wave (S1, S3). Le compte marchand de la concession relève des « accepteurs professionnels » exemptés selon T1, mais cela vient d'une seule source de presse : à confirmer par écrit auprès de Wave et d'Orange. Pour la restitution de caution, la limite mensuelle du client bénéficiaire peut bloquer le versement (`recipient-limit-exceeded`). Prévoir un repli : virement bancaire ou espèces.

### 2.2 Grille des options de paiement

| Option | Coût | Maturité | Adéquation | Effort | Risque | Licence | Total /30 |
|---|---|---|---|---|---|---|---|
| Wave Business (Checkout + Payout + Webhooks) | 4 | 4 | 5 | 4 | 3 | 4 | 24 |
| Orange Money Web Payment direct | 3 | 3 | 4 | 2 | 3 | 3 | 18 |
| PayDunya | 3 | 3 | 4 | 3 | 3 | 4 | 20 |
| CinetPay | 3 | 3 | 3 | 3 | 3 | 4 | 19 |
| PayTech | 3 | 2 | 3 | 3 | 3 | 4 | 18 |
| Flutterwave | 3 | 4 | 3 | 3 | 3 | 4 | 20 |
| Paystack (Sénégal) | 2 | 2 | 1 | 3 | 2 | 4 | 14 |
| Stripe | 1 | 5 | 1 | 4 | 2 | 4 | 17 |
| Free Money / InTouch en direct | non trouvé | non trouvé | non trouvé | non trouvé | non trouvé | non trouvé | non noté |

Notes d'évaluation (analyse, jugement du rédacteur, pas des faits sourcés). Les notes de coût reposent sur l'absence de barème officiel : « 3 » signifie « inconnu, à confirmer par devis ». Les notes de maturité sont limitées par la documentation réellement lue : Wave (S1 à S3) lue et précise ; Orange (S5) lue en partie ; PayDunya, CinetPay, PayTech, Flutterwave lus en résultats de recherche seulement. Stripe est noté 1 en adéquation car S9 n'indique pas le Sénégal.

### 2.3 Par option
**Wave Business.** Forts : documentation claire (S1 à S3) ; webhook signé par HMAC avec horodatage (S2) ; Payout idempotent, avec annulation sous 3 jours, adapté à la restitution de caution (S3). Faibles : pas de bac à sable documenté (S1, S4), donc tests en production avec de petits montants ; barème des frais non publié (T3 contradictoire). Retenir : un seul fournisseur couvre acompte, solde et restitution ; une clé par portefeuille, donc une clé par concession (multi-tenant : chaque concession ouvre son compte Wave Business).
**Orange Money direct.** Forts : acceptation largement répandue au Sénégal ; API officielle (S5) ; pas d'intermédiaire. Faibles : contrat en boutique et pièces à fournir (S5), documentation publique incomplète sur notification, remboursement, tarifs (S5). Retenir : à traiter après Wave, ou via un agrégateur qui l'embarque.
**PayDunya.** Forts : un seul contrat pour Wave, Orange Money, Free Money (T3, à vérifier) ; API de décaissement annoncée (T4). Faibles : documentation officielle non lue (403) ; remboursement par API non confirmé. Retenir : agrégateur principal à tester si la concession veut un guichet unique.
**CinetPay.** Forts : tableau des codes par pays (S10) ; API de transfert. Faibles : transfert Wave Sénégal non trouvé (S10) ; documentation consultée en version 1.0 anglaise, possiblement incomplète.
**PayTech.** Forts : opérateur sénégalais ; notification IPN (résumé secondaire). Faibles : seule documentation lue = résumé de 2021 (S12), plus de 18 mois ; PDF officiel illisible ici.
**Flutterwave.** Forts : documentation anglaise riche, Wave/Orange/Free au Sénégal (S8) ; licence au Sénégal (T5). Faibles : frais et règlement vers un compte local à confirmer ; dépendance à un tiers étranger.
**Paystack, Stripe.** Stripe : Sénégal absent de la liste officielle (S9), donc à écarter pour encaisser localement. Paystack : disponibilité Sénégal non confirmée (T7).

### 2.4 Messagerie
- WhatsApp Cloud API (S7). Catégories prévues : confirmation de réservation, rappel d'échéance, relance d'impayé = utilité (facturée depuis le 1er octobre 2026 hors fenêtre de 24 h, tarif par message à confirmer) ; promotions = marketing (plus cher) ; réponses dans la fenêtre de service de 24 h = service (1 000 gratuits par mois et par numéro depuis le 1er octobre 2026). Partage de fiche véhicule : gratuit s'il répond à un message du client dans la fenêtre. Ordre de grandeur non officiel : 0,004 USD (utilité) et 0,0225 USD (marketing) (T6), à confirmer sur la grille Meta. Fournisseurs de solutions (BSP) : non évalués dans cette passe (non trouvé).
- SMS Orange Sénégal (S6) : 100 SMS = 2 000 FCFA, soit 20 FCFA le SMS pour le petit forfait, tarif à confirmer. Utile comme repli pour code ou rappel d'échéance.
- E-mail transactionnel : non traité dans cette passe (non trouvé).
Analyse : WhatsApp en canal principal, SMS en repli, conformément au contexte BK-000. Les messages sortants hors fenêtre exigent des modèles approuvés par Meta : prévoir le délai d'approbation. Aucun appel LLM en tâche de fond dans le produit (règle projet) : les messages sont des modèles fixes déclenchés par évènement.

### 2.5 Recommandation
- Principale : Wave Business en direct (Checkout + Webhooks + Payout) pour acompte, solde et restitution de caution ; une clé par concession.
- Alternative : PayDunya (ou Flutterwave) comme agrégateur couvrant aussi Orange Money et Free Money, après lecture de leur documentation officielle et devis.
- Orange Money en direct : lancer la démarche en parallèle (délai de contrat inconnu), pas en première version.
- Banque et espèces restent des modes manuels rapprochés dans le back-office.

### 2.6 Architecture recommandée (proposition)
1. Une table `paiements` par tentative : `concession_id`, montant en FCFA entier, `client_reference` (Wave : champ prévu) = identifiant interne unique, statut (en attente, réussi, échoué, annulé), identifiant fournisseur.
2. Le statut ne change que sur webhook vérifié : signature HMAC sur le corps brut, rejet au-delà de 5 min, liste blanche d'IP, dédoublonnage par `id` d'événement (S2).
3. Rapprochement : tâche déterministe (pas de LLM) qui interroge le fournisseur pour les paiements en attente après 30 min (durée de session Wave, S1), plus relevé quotidien (Balance & Reconciliation, S4).
4. Payout : une clé d'idempotence stable par restitution (S3), exécution après validation humaine ; états `processing/succeeded/failed/reversed` suivis ; échec par limite du bénéficiaire = bascule vers virement ou espèces.
5. Cautions séparées des recettes ; opérations jamais supprimées, corrections tracées (règles du projet).
6. Secrets Wave (clé API, secret de webhook affiché une fois) hors du dépôt, par concession.
7. Écriture sur le Checkout : pas de clé d'idempotence documentée (S1) : prévenir les doublons en réutilisant la session ouverte pour la même réservation.

## 3. Risques et points à vérifier
- Aucun bac à sable Wave documenté : confirmer auprès du support Wave (S1, S4).
- Barème des frais Wave, Orange, agrégateurs : « à confirmer » par devis ; les blogs divergent (T3).
- Plafonds par transaction et exemption des professionnels : confirmer par écrit (T1 seule source) ; texte de l'instruction n°020 et communiqué du 2 octobre 2026 à lire (S11 illisible ici).
- Statut de l'activité de la concession (collecte de cautions) au regard de la réglementation : à confirmer par un conseil juridique ; non traité.
- Documentation non lue : developers.paydunya.com (403), doc.paytech.sn (PDF), page FAQ Orange (délai). À relire à la main.
- Wave Sénégal en transfert via CinetPay : non trouvé.
- Meta : tarif Sénégal exact et mise à jour du 1er janvier 2027 à confirmer sur la grille officielle (S7).
- Informations de plus de 18 mois : S12 (2021).
- Stripe et Paystack : disponibilité à revérifier sur les pages officielles avant exclusion définitive.
