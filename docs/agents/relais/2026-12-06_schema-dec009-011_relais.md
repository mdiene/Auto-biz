# Relais : schéma de données, DEC-009 à DEC-011 (2026-12-06)

- Fichier modifié : `docs/SCHEMA_DONNEES.md` seulement (aucune migration, ni infra/ ni db/).
- Section 7 : `paiements` (saisi_par, valide_par, valide_le, capture_document_id), table `cheques`, règles de paiement, vue `v_soldes_operations`.
- Section 1 : clé `plafond_mobile_money_fcfa` dans `parametres_legaux` (2 000 000 FCFA, source Moussa, à confirmer).
- Section 6 : contrôle d'âge sur `dossiers_import` seul (DEC-011). Table des contraintes : 4 lignes ajoutées.
- Aucune mention de webhook ou d'agrégateur dans ce fichier (déjà le cas avant).
- PNG périmés : 01-socle-m0-m11, 06-importations-et-sav-m4-m7, 07-finances-m9.
- Point à valider : `check (valide_par <> saisi_par)` est une proposition de l'agent, pas une décision.
