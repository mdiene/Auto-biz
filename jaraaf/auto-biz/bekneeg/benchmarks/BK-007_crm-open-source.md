# BK-007 : benchmark CRM open source (Twenty et alternatives)

Consultation : **2026-12-06**, par la session auto-biz (WebFetch, pages ouvertes). Règles BK-000 : « Source » = ce que dit la page, « Analyse » = interprétation ; tout tarif est « à confirmer ». Les pages GitHub lues par résumé automatique n'ont pas montré les sections Releases : **versions et dates de release non trouvées**, à relever avant toute décision d'intégration. Non consultés dans cette passe : SuiteCRM, Krayin, Odoo CRM Community (non vérifiés, aucun avis donné).

## 1. Constats par CRM

| CRM | Licence (source) | Pile / base | Multi-tenant | Autres constats | URL |
|---|---|---|---|---|---|
| Twenty | LICENSE lue : AGPLv3 pour l'essentiel, **fichiers `/* @license Enterprise */` sous licence commerciale** (usage en production avec abonnement Enterprise), paquets MIT (twenty-ui, SDK, CLI, `twenty-apps`), plus une « permission additionnelle section 7 » (Twenty Application Exception) dont j'ai lu le début seulement : portée exacte non établie | TypeScript, NestJS, PostgreSQL, Redis, React ; Docker Compose ; API REST et GraphQL, webhooks | espaces de travail (workspaces) évoqués, mécanisme non décrit sur les pages lues | 19 992 commits ; releases et contributeurs non lus | https://raw.githubusercontent.com/twentyhq/twenty/main/LICENSE ; https://github.com/twentyhq/twenty |
| Atomic CRM (Marmelab) | **MIT** (README) | React, shadcn, react-admin, **Supabase** ; Vite, Node 24 | non mentionné | pipeline Kanban, tâches avec rappels, notes ; traduction française non mentionnée | https://github.com/marmelab/atomic-crm |
| EspoCRM | AGPLv3 | PHP 8.4 ou plus, API REST ; MySQL, MariaDB ou PostgreSQL 15+ | non mentionné | traductions via POEditor | https://github.com/espocrm/espocrm |
| Frappe CRM | AGPL-3.0 | Frappe (Python), Vue 3 ; une installation par site | non mentionné (modèle un site par client) | Kanban, leads et deals, WhatsApp par application optionnelle, ERPNext ; la branche `main` n'est plus mise à jour après la v1.92 (versions 15 et 16 stables) | https://github.com/frappe/crm |

## 2. Grille (1 à 5, 5 = le plus favorable, notes de jugement)

| Scénario | Coût | Maturité | Adéquation | Effort | Risque | Licence | Total /30 |
|---|---|---|---|---|---|---|---|
| A. Twenty à côté, synchronisé par API | 3 | 4 | 2 | 2 | 2 | 2 | 15 |
| B. Module CRM intégré dans auto-biz, inspiré de Twenty et d'Atomic CRM | 4 | 3 | 5 | 3 | 4 | 5 | 24 |
| C. Fork d'un CRM AGPL (Twenty, Espo, Frappe) | 2 | 3 | 3 | 1 | 2 | 1 | 12 |

**Analyse.** A : deuxième base et double saisie ; l'AGPL impose de publier le code modifié servi à des tiers, et les fichiers Enterprise de Twenty exigent un abonnement en production ; pas de lien natif avec véhicule, vente, location. C cumule les contraintes de A et la maintenance d'un fork. B garde une base, la RLS par `concession_id` (ADR-002) et la règle du CDC « une fiche client unique pour ventes, locations et SAV ». Atomic CRM, en MIT et sur Supabase, est la référence la plus proche de notre pile : sa structure peut inspirer le modèle (contacts, deals, tâches, notes) ; **reprendre son code serait une nouvelle dépendance (J)** et n'est pas proposé ici.

## 3. Motifs d'UX à reprendre (sans code), d'après les fonctionnalités lues
1. Pipeline Kanban glisser-déposer. 2. Fiche unique avec chronologie (activités, notes, tâches, commentaires). 3. Tâches avec rappels. 4. Vues enregistrées avec filtres, tri, colonnes. 5. Détection de doublons à la création. 6. Appel et WhatsApp en un clic depuis la fiche. 7. Champs personnalisés limités (pas d'objets libres au MVP). Les 8 autres motifs attendus par le prompt demandent une démonstration de l'interface, non faite dans cette passe.

## 4. Recommandation et risques
Option principale : **B** (confirme la recommandation provisoire de la fiche). Alternative : A seulement si un porteur exige un CRM autonome tout de suite ; elle redevient une décision C (AGPL, service tiers). À vérifier avant ADR définitif : texte complet de la permission additionnelle de Twenty, dernière release, activité des dépôts, tarifs Twenty Enterprise.
