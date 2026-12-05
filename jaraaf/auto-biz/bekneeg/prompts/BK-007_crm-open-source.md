# BK-007 : CRM open source (Twenty et alternatives)

Fiche : `../idees/BK-007.md`. Coller d'abord `BK-000_contexte-et-grille-commune.md`.

## 1. Claude (recherche approfondie)
```
[Coller BK-000]
Mission : évaluer les CRM open source pour le module clients et prospection d'une plateforme de concessionnaire automobile multi-concession (Postgres / Supabase, Next.js, Expo).
Compare au minimum : Twenty (twenty.com, github.com/twentyhq/twenty), Atomic CRM (Marmelab, react-admin + Supabase), EspoCRM, SuiteCRM, Krayin (Laravel), Odoo CRM (Community), Frappe CRM, et tout CRM open source récent bien noté.
Pour chacun : licence exacte (lire le fichier LICENSE, préciser AGPL / GPL / MIT et l'effet pour un SaaS vendu à plusieurs concessionnaires), pile technique, base de données, multi-tenant natif ou non, API (REST, GraphQL, webhooks), objets personnalisables, pipeline, timeline d'interactions, tâches et relances, intégration WhatsApp, application mobile, traduction française, activité du dépôt (dernière release, contributeurs), auto-hébergement.
Puis trois scénarios notés : A intégrer tel quel à côté de notre base (synchronisation), B s'en inspirer pour un module intégré, C forker. Pour chacun : effort, risque juridique, risque de double saisie, coût d'exploitation.
Termine par les 15 motifs d'UX de Twenty (ou du meilleur) à reprendre dans notre CRM, décrits sans code.
Format : BK-000.
```

## 2. NotebookLM
Sources à ajouter : https://twenty.com/fr, le README et le fichier LICENSE de github.com/twentyhq/twenty, docs.twenty.com (self-hosting, API, data model), la page du catalogue Interoperable Europe sur Twenty, la documentation d'Atomic CRM, la documentation d'EspoCRM, `docs/cadrage/CDC_v2_renforce.md` (M5, M6).
```
1. Décris le modèle de données de Twenty (objets, champs personnalisés, relations) et compare-le aux besoins des modules M5 et M6 du CDC v2.
2. Que permet exactement la licence de Twenty si on l'héberge pour plusieurs clients payants, avec ou sans modification ?
3. Liste ce qui manque à Twenty pour une concession automobile (véhicule, vente, location, caution, import) et ce qu'il faudrait ajouter.
4. Quels écrans et interactions de Twenty sont les plus utiles à reproduire (sans code) dans notre back-office ?
Cite les sources. Français.
```

## 3. Gemini (Deep Research)
```
[Coller BK-000]
Recherche approfondie : retours d'expérience 2024-2026 sur Twenty CRM en production (performance, stabilité, mises à jour, multi-workspace, API), et sur les CRM open source utilisés par des concessionnaires ou loueurs automobiles. Compare au coût de HubSpot, Pipedrive et Zoho pour 10 utilisateurs. Recommandation pour une petite concession sénégalaise et pour un éditeur qui veut revendre la solution à d'autres concessions.
```

## 4. Perplexity ou ChatGPT
```
Licence exacte de Twenty CRM (twentyhq/twenty) en 2026 : texte du fichier LICENSE, permission additionnelle de l'AGPL, paquets sous MIT, offre commerciale ou « enterprise ». Dernière version publiée et date. Sources.
```
