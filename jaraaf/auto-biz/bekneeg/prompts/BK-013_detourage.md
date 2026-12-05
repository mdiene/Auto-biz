# BK-013 : prompts de recherche, détourage des photos de véhicules

Grille commune : `BK-000_contexte-et-grille-commune.md` (coût, maturité, adéquation, effort d'intégration, risque, licence). Format de sortie : tableau d'options notées sur 5, recommandation, risques, sources datées.

## Recherche approfondie Claude / Gemini

> Je conçois la plateforme d'un concessionnaire automobile au Sénégal (20 à 50 véhicules, photos prises au smartphone au parc, en plein soleil). Je veux détourer automatiquement la photo principale de chaque véhicule pour produire des miniatures sur fond uniforme (catalogue web, back-office, app mobile), avec validation humaine avant publication et conservation de l'original.
> Compare en 2026 : rembg et ses modèles (U²-Net, ISNet, BiRefNet, autres), les modèles de segmentation exécutés dans le navigateur (ONNX Runtime Web, WebGPU, Transformers.js), les API en ligne (remove.bg, Photoroom, Cloudinary, Clipdrop ou autres) et le détourage manuel en studio.
> Pour chaque option : licence exacte du code ET des poids du modèle, coût à 500 puis 5 000 images par mois, temps de traitement sur CPU 2 vCPU sans GPU, qualité sur véhicules (vitres, jantes, véhicule blanc sur fond clair, ombres), floutage des plaques possible, données envoyées à un tiers ou non, maturité (dernière version, activité du dépôt).
> Donne aussi : comment les grands sites d'annonces automobiles présentent les miniatures détourées (sans copier), et les erreurs fréquentes.
> Sortie : tableau noté, recommandation pour un serveur Node.js ou Python modeste, risques, sources avec date.

## NotebookLM (carnet « Workflow vibe coding »)

Sources à ajouter : pages de licence et README de rembg, BiRefNet, ONNX Runtime Web ; tarifs publics des API de détourage ; un article comparatif récent.
> À partir de ces sources, quelles options de détourage de photos de véhicules sont utilisables commercialement sans contamination de licence, et lesquelles imposent d'envoyer les photos à un tiers ? Cite chaque source.

## Perplexity

> background removal car photos 2026 comparison rembg BiRefNet remove.bg Photoroom license commercial use cost per image CPU speed
