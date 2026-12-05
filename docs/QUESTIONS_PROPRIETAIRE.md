# Questions pour Moussa et les porteurs du projet

Chaque question a une réponse par défaut, appliquée si rien n'est dit avant la porte indiquée. Répondre en une ligne : « Q1 : A ; Q2 : défaut ».

**Décision de Moussa du 2026-12-05 : « Applique default ». Les réponses par défaut de Q1 à Q16 sont adoptées.** Elles restent révisables avec les porteurs ; un changement passe par une nouvelle décision datée. Q9 et Q14 (classe C) : le défaut ne fixe aucun chiffre ; les taux restent « à confirmer » dans `parametres_legaux`.

## Bloquantes pour G1-G2 (à trancher avec les porteurs)

| # | Question | Options | Défaut | Porte |
|---|---|---|---|---|
| Q1 | Pile technique : le CDC impose Laravel 12 / MySQL / Blade / Bootstrap. On garde ? | A : Next.js + Supabase (Postgres) + Expo (TypeScript de bout en bout) · B : Laravel 12 + Inertia/React + Filament sur Postgres · C : pile du CDC telle quelle (MySQL) | **A** (voir ADR-001) ; B si l'équipe de maintenance future est PHP | G1 |
| Q2 | Produit réplicable dès la V1 ? | A : multi-concession dans le schéma dès le départ, une seule concession activée · B : mono-concession, refonte plus tard | **A** | G2 |
| Q3 | Application mobile | A : PWA pour le back-office + app Expo « terrain » (patron, commerciaux, chauffeurs, état des lieux) en phase 2, app client en phase 3 · B : tout en app native dès la V1 · C : responsive seulement (CDC v1) | **A** | G2 |
| Q4 | Paiement en ligne (acompte de réservation par Wave / Orange Money) | A : V2 via agrégateur · B : V1 · C : jamais (encaissement en agence) | **A** ; en V1 lien de paiement manuel et saisie du mode | G2 |
| Q5 | Identité : nom commercial, logo, charte, nombre d'agences | — | charte provisoire « auto-biz », une agence, Dakar | G3 |

## À confirmer avant le module concerné (CDC v1 §10, complété)

| # | Sujet | Défaut proposé |
|---|---|---|
| Q6 | Véhicules propres, dépôt-vente ou les deux | les deux, avec commission de dépôt-vente paramétrable |
| Q7 | Garage interne ou partenaires | partenaires, garage interne activable |
| Q8 | Conditions de location : caution, kilométrage inclus, carburant, zones (Dakar, régions, hors Sénégal), âge et ancienneté du permis | paramètres par catégorie de véhicule, valeurs saisies par le patron |
| Q9 | Chauffeurs : salariés ou prestataires ; per diem et heures | hors périmètre paie (classe C) ; on trace seulement les missions et les frais de mission |
| Q10 | Politique de garantie (VO, VN) | durée et kilométrage paramétrables par véhicule |
| Q11 | Moyens de paiement acceptés | espèces, virement, chèque, Wave, Orange Money, Free Money |
| Q12 | Règles de commission des commerciaux | % de la marge, validé par le patron ; calcul indicatif, pas de paie |
| Q13 | Pays d'origine des imports (Europe, Dubaï, USA, Japon, Chine) et devises | EUR, USD, AED ; table de taux saisie avec date et source |
| Q14 | Facturation : régime fiscal (TVA ou non), mentions obligatoires, facture normalisée | à valider avec le comptable ; tout taux dans `parametres_legaux` (classe C) |
| Q15 | Langues du site | français ; anglais en V2 ; wolof pour les messages WhatsApp/audio en option |
| Q16 | Hébergement : données au Sénégal exigées ? | Supabase région UE la plus proche + sauvegardes chiffrées ; à valider avec la CDP |
