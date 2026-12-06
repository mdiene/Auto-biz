# Registre des décisions : auto-biz

Statuts : proposé · accepté (date + décideur) · refusé · remplacé. Seules les décisions acceptées s'appliquent.

| Id | Sujet | Proposition | Statut | Décideur | Réf. |
|---|---|---|---|---|---|
| DEC-001 | Réutiliser l'ossature du CDC v1.0 et la renforcer plutôt que la réécrire | CDC v2 en couches [v1]/[+]/[≠] | proposé | Moussa | `CDC_v2_renforce.md` |
| DEC-002 | Ajouter M0 socle, M13 site public, M14 mobile, M15 intégrations ; étendre M9 (créances, dettes, avoirs) | oui | proposé | Moussa + porteurs | GAP-01, 03, 04, 07 |
| DEC-003 | Ordre des modules : M0 → M5 minimal → M1 → M13 → M2 → … | oui | proposé | Moussa | GAP-02 |
| DEC-004 | Paie et déclarations sociales hors périmètre | oui | proposé | Moussa | GAP-17 |
| DEC-005 | Aucune 3D temps réel lourde en V1 sur le site ; 360° par photos | oui | proposé | Moussa | BK-001 |
| DEC-006 | CRM : module intégré inspiré de Twenty (UX), plutôt qu'un CRM AGPL séparé | option B de BK-007 | accepté 2026-12-06 (ADR-006) | Jaraaf (J), Moussa si AGPL | `jaraaf/auto-biz/bekneeg/idees/BK-007.md` |
| DEC-007 | Graphify : tester sur une copie avant toute installation dans le dépôt | programme BK-008 | accepté 2026-12-06 : essai sur copie, dossiers sensibles exclus, diff relu avant reprise (ticket Graphify, réponse A de Moussa) | Moussa (C) | `jaraaf/auto-biz/bekneeg/tests/BK-008_outillage.md` |
| ADR-001 | Pile technique | TypeScript : Next.js + Expo + Postgres/Supabase | accepté 2026-12-05 | Moussa (défaut Q1) | `docs/adr/ADR-001_pile-technique.md` |
| ADR-002 | Multi-concession (multi-tenant) | colonne `concession_id` + RLS, une base partagée | accepté 2026-12-05 | Moussa (défaut Q2) | `docs/adr/ADR-002_multi-concession.md` |
| ADR-003 | Base locale et migration vers Supabase | migrations SQL Supabase rejouées sur Postgres Docker local | accepté 2026-12-05 | Moussa (suite de Q1) | `docs/adr/ADR-003_postgres-local-vers-supabase.md` |
| DEC-008 | Réponses par défaut aux questions Q1 à Q16 | « Applique default » | accepté 2026-12-05 | Moussa | `docs/QUESTIONS_PROPRIETAIRE.md` |
| DEC-009 | Paiements : aucun agrégateur ni API de paiement pour l'instant. Le client paie sur son téléphone (Wave ou autre mobile money) ; le personnel saisit le montant, la référence et la validation. Achat de véhicule : espèces, virement ou chèque, avec suivi des chèques. Acomptes de réservation et reliquats par Wave. Plafond mobile money de 2 000 000 FCFA par transaction directe, déclaré par Moussa : valeur lue dans `parametres_legaux` (source « Moussa », à confirmer), jamais codée en dur | « ON INTEGRE PAS POUR LE MOMENT LES AGREGATEUR » | accepté 2026-12-06 | Moussa | BK-004 (Wave direct et agrégateurs écartés pour la V1) |
| DEC-010 | Supabase : travail 100 % local ; l'intégration Supabase se fait quand tout est terminé, pour éviter des mises à jour. Les migrations restent compatibles Supabase (ADR-003) ; la question des rôles `anon`/`authenticated`/`service_role` est repoussée à cette intégration | « ON TRAVAIL EN LOCAL » | accepté 2026-12-06 | Moussa | ADR-003, BK-003 |
| DEC-011 | Limite d'âge des véhicules : s'applique à l'importation seulement. Les véhicules déjà au Sénégal (revente, achat-vente, dépôt-vente par nos services) n'ont aucune limite d'âge. L'alerte d'âge ne concerne que le dossier d'import | « IL NY PAS DE LIMITE » | accepté 2026-12-06 | Moussa | BK-005 (règle d'âge à confirmer auprès des Douanes) |
| DEC-012 | BK-014 intégré : reversements au déposant, avenants de prolongation, régime fiscal par véhicule (valeurs à confirmer, Q14), mode et référence sur les mouvements de caution, paiements et reçus au MVP (ROAD-50a), jeu de démonstration (ROAD-95). `location_vehicules` (plusieurs véhicules par contrat) attend la V1 : le MVP garde un véhicule par contrat. Aucune affirmation fiscale de l'analyse externe n'est reprise | consigne de Moussa à la session auto-biz (réponse A au ticket BK-014) | accepté 2026-12-06 | Moussa | `docs/SCHEMA_DONNEES.md`, `docs/PRD.md` §5, `docs/cadrage/ROADMAP.md` |
| ADR-001a | Amendement 1 de l'ADR-001 : Filament v4 ou v5, fichier de compatibilité RLS locale, test de garde RLS, veille Next.js mensuelle | option A | accepté 2026-12-06 | Jaraaf (points 1, 4), Moussa (points 2, 3) | `docs/adr/ADR-001_amendement-1.md` |
| ADR-006 | CRM intégré (option B) | module M5/M6 maison, sans reprise de code | accepté 2026-12-06 | Jaraaf (J) | `docs/adr/ADR-006_crm.md` |
| ADR-007 | Boîte à outils motion : CSS natif, Motion, Lenis | option A ; dépendances ajoutées au lot ROAD-05 par un nouveau ticket J | accepté 2026-12-06 | Jaraaf (J) | `docs/adr/ADR-007_motion.md` |
| ADR-008 | Application mobile : Expo pour patron, terrain et chauffeurs ; PWA pour les clients ; hors ligne par file d'envoi locale | option A ; PowerSync écarté à ce stade (nouvelle dépendance, décision de Moussa) | proposé 2026-12-06 | Jaraaf (J) | `docs/adr/ADR-008_mobile.md` |
| DEC-013 | Q14 (régime fiscal) : on attend la confirmation du comptable ; ROAD-31 reste fermé tant que Q14 n'est pas tranchée ; aucune valeur fiscale écrite | option A du ticket Q14 | accepté 2026-12-06 | Moussa (C) | `docs/QUESTIONS_PROPRIETAIRE.md` Q14 |
