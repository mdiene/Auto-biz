---
paths:
  - "apps/web/**"
  - "packages/ui/**"
  - "maquettes/**"
---

# Règles : interface web (site public et back-office)

- Accessibilité WCAG 2.2 AA : contraste, focus visible, navigation clavier, libellés de formulaires, textes alternatifs.
- Toute animation respecte `prefers-reduced-motion` et ne bloque jamais la lecture du contenu.
- Site public : budget par page (HTML+CSS+JS critiques < 200 Ko compressés, images AVIF/WebP responsives), test sur profil mobile 4G lent.
- Prix affichés en FCFA, séparateur de milliers espace insécable (« 12 500 000 FCFA »).
- Aucune reprise de code, d'image ou de maquette d'un site benchmarké.
- Permissions vérifiées côté serveur ; l'interface ne fait que refléter.
- Vérifier chaque écran par capture (bureau 1440 px et mobile 390 px) avant de déclarer un lot terminé.
