# ADR-006 : CRM (modules M5 clients et M6 prospection)

Statut : **accepté** le 2026-12-06 par Jaraaf (ticket T-20261206-1800-adr006-crm-option-b, réponse A). Proposé le 2026-12-06 (lot BK-007). Source : `jaraaf/auto-biz/bekneeg/benchmarks/BK-007_crm-open-source.md`.

## Contexte
Le CDC impose une fiche client unique pour ventes, locations et SAV. Twenty, EspoCRM et Frappe CRM sont sous AGPLv3 (Twenty : plus des fichiers Enterprise sous licence commerciale) ; Atomic CRM est sous MIT, sur Supabase.

## Décision proposée
**Option B** : module CRM intégré à auto-biz (tables `clients`, `prospects`, tâches, notes, chronologie, avec `concession_id` et RLS), en s'inspirant des motifs d'UX de Twenty et d'Atomic CRM, sans reprise de code. Réalisation par ROAD-06 (fiche client minimale, doublons) puis ROAD-33 (pipeline, tâches, conversion).

## Alternatives écartées
A (Twenty synchronisé) : deuxième base, double saisie, AGPL et fichiers Enterprise, aucun lien natif avec le parc. C (fork AGPL) : maintenance et obligations de publication.

## Conséquences
Aucune nouvelle dépendance. Reprendre du code d'Atomic CRM (MIT) exigerait une décision J. Tout retour vers A ou C est une décision C (AGPL, service tiers).
