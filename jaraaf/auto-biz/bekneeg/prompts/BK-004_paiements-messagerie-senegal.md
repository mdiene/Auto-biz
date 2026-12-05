# BK-004 : paiements mobile money, WhatsApp, SMS au Sénégal

Fiche : `../idees/BK-004.md`. Tous les tarifs et commissions sont « à confirmer » par devis.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : choisir comment encaisser (acompte de réservation, caution de location, solde) et notifier les clients au Sénégal.
Compare : Wave (API Checkout, Payout, webhooks), Orange Money (Web Payment / API marchand), Free Money, et les agrégateurs PayDunya, CinetPay, PayTech, InTouch, Paystack (si disponible au Sénégal), Flutterwave, Stripe (disponibilité réelle au Sénégal).
Pour chacun : documentation publique (URL), modes supportés, processus d'ouverture de compte marchand (pièces, délai), webhooks et signature, remboursement et paiement sortant (restitution de caution), environnement de test, commissions publiées (sinon « sur devis »), règlement (délai, banque), retours d'expérience de développeurs.
Messagerie : WhatsApp Business Platform (Cloud API, modèles de messages, catégories et tarification par message au Sénégal, fournisseurs BSP), SMS (Orange SMS API, autres), e-mail transactionnel.
Format : BK-000 + architecture recommandée (paiement idempotent, rapprochement, gestion des échecs).
```

## 2. NotebookLM
Sources à ajouter : documentation développeur Wave, documentation Orange Developer (Orange Money Web Payment, SMS API Sénégal), documentation PayDunya, CinetPay, PayTech, page tarifaire WhatsApp Business de Meta.
```
1. Pour chaque fournisseur, résume le flux de paiement de bout en bout et le format du webhook.
2. Lequel permet de rembourser ou de payer un client (restitution de caution) par API ?
3. Quelles exigences de sécurité (signature, IP, secret) sont imposées ?
4. Quelles catégories de messages WhatsApp utiliserions-nous (confirmation de réservation, rappel d'échéance, relance d'impayé, partage de fiche véhicule) et comment sont-elles facturées ?
Cite les sources. Français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie sur l'état du paiement mobile au Sénégal en 2025-2026 : parts de marché Wave / Orange Money / Free Money, usages pour les gros montants (acompte de véhicule de plusieurs millions de FCFA), plafonds de transaction, régulation BCEAO, risques de fraude, solutions des concessionnaires et loueurs locaux. Donne les plafonds et commissions uniquement avec une source officielle datée.
```

## 4. Perplexity ou ChatGPT
```
Quels plafonds de transaction et de solde s'appliquent aujourd'hui aux comptes Wave et Orange Money (particuliers et marchands) au Sénégal ? Un acompte de 2 000 000 FCFA est-il possible en une fois ? Sources officielles datées uniquement.
```
