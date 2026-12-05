# Contexte et grille communs à tous les prompts de benchmark auto-biz

À coller **en tête** de chaque prompt (Claude, NotebookLM, Gemini, Perplexity, ChatGPT) si l'outil n'a pas déjà ce contexte.

---

**Contexte du projet.** Je prépare une plateforme numérique pour un concessionnaire automobile au Sénégal (Dakar) : vente de véhicules neufs et d'occasion, location avec ou sans chauffeur, importation de véhicules (Europe, Dubaï, USA, Asie). Parc de 20 à 50 véhicules, 5 à 10 employés. Trois produits sur une même base : (1) un site public de dernière génération (motion design, très moderne, rapide sur mobile 4G, accessible) ; (2) un back-office de gestion (parc, ventes, locations, importations, clients, prospection, SAV, caisse, créances, dettes, avoirs, documents et contrats, personnel, tableaux de bord) ; (3) une application mobile (patron, équipe terrain, chauffeurs, puis clients). Le système doit être réplicable pour d'autres concessionnaires (multi-tenant, marque blanche). Base PostgreSQL locale (Docker) en développement, Supabase en production. Monnaie : FCFA. Paiements locaux : espèces, banque, Wave, Orange Money. Canal client principal : WhatsApp.

**Grille commune de notation (1 à 5 par critère) :** coût, maturité, adéquation au projet (Sénégal, petite concession, réplicable), effort d'intégration, risque, licence.

**Format de sortie attendu :**
1. Tableau des options notées selon la grille (une ligne par option, une colonne par critère, total).
2. Pour chaque option : 3 points forts, 2 faiblesses, ce qu'on peut en retenir pour notre projet.
3. Recommandation argumentée (1 option principale, 1 alternative).
4. Risques et points à vérifier.
5. Sources : URL complète, date de publication ou de consultation, type (officielle, presse, blog, forum). Sépare clairement « source » (ce que dit la source) et « analyse » (ton interprétation).

**Règles :** n'invente aucune URL ni aucun chiffre ; tout chiffre réglementaire, fiscal ou tarifaire doit citer une source officielle datée, sinon écris « à confirmer ». Signale quand une information date de plus de 18 mois.
