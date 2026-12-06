# BK-005 : vérification d'affirmations fiscales reçues (source non confirmée)

**Q14 reste ouverte ; aucune valeur n'entre dans parametres_legaux ; avis du comptable requis (DEC-013).**

Tout chiffre ci-dessous (légal, fiscal, douanier) est **à confirmer**, même sous un verdict « confirmé » : ce verdict dit seulement qu'une source officielle ouverte le dit à la date de son édition.

## Sources ouvertes (consultation 2026-12-06)

- **S1** CGI annoté, DGID, « mis à jour Janvier 2025 » : https://www.dgid.sn/storage/docs/CGI-2025.pdf (pages ciblées, pas le code entier ; n° de page cités).
- **S2** DGID, page « Lois et règlements » (tableau de taux, pas un texte de loi ; lue via un résumé automatique de la page) : https://www.dgid.sn/loi-reglement
- **S3** Douanes, FAQ « Comment dédouaner un véhicule ? » (non datée ; chemin du fichier en 2026/07) : https://douanes.sn/wp-content/uploads/2026/07/FAQ-Comment-dedouaner-un-veihicule.pdf
- **S4** Appui non officiel, cabinet Cabex, sur la loi n° 2025-17 : https://cabex.sn/en/la-loi-n2025-17-du-27-septembre-2025-un-defi-dequilibre-entre-objectif-budgetaire-justice-fiscale-et-transformation-digitale/

**Limite majeure** : S1 est antérieur à la loi n° 2025-17 (septembre 2025). Le texte de cette loi, la LFI 2026 et la LFR 2026 n'ont pas été lus (JO injoignable ou fichier trop lourd). Un verdict peut donc être périmé.

## Tableau

| id | affirmation | verdict | ce que dit la source | analyse | URL ouverte | date |
|---|---|---|---|---|---|---|
| A1 | Régime du réel au-delà de 50 000 000 FCFA HT de chiffre d'affaires annuel (CGI art. 56 et suivants). | **contredit** | S1 art. 130 (p. 66) : personnes physiques, réel simplifié entre 50 et 100 millions **TTC** ; réel normal au-delà de 100 millions TTC (p. 66). Art. 26 et 28 (p. 24) : personnes morales, simplifié sous 100 millions TTC, normal au-dessus. Art. 56 (p. 41) : majorations non déductibles du revenu global. | Mauvais article, TTC et non HT, et le seuil de 50 millions ne vaut pas pour une société, qui relève du réel quel que soit son chiffre d'affaires. La forme juridique de la concession est à connaître. | S1 | 2026-12-06 |
| A2 | Assujettissement à la TVA : CGI (Loi 2012-31 du 31/12/2012) art. 352 et suivants. | **confirmé** | S1 art. 352 (p. 157) : opérations imposables (livraisons, services, importations) ; art. 354 (p. 159) : notion d'assujetti. | Référence exacte ; l'assujetti est défini à l'art. 354. | S1 | 2026-12-06 |
| A3 | TVA au taux de 18 % sur le prix total HT d'un véhicule neuf (art. 369). | **confirmé** | S1 art. 369 (p. 184) : taux de 18 % ; art. 364 (p. 182-183) : base = contrepartie, impôts et taxes compris sauf la TVA, frais accessoires compris. S2 : 18 %. | La base inclut donc les autres taxes et les frais accessoires, pas seulement le prix du véhicule. Exonérations éventuelles non examinées. | S1, S2 | 2026-12-06 |
| A4 | Taxe spécifique de 10 % sur les véhicules de tourisme de puissance >= 13 CV (art. 439 à 440). | **contredit** | S1 p. 208-209 : le titre du chapitre mentionne encore « >= 13 chevaux », mais l'art. 439 vise les véhicules de tourisme sans condition de puissance ; art. 440 : 10 %. S2 : « véhicules importés » 10 %, art. 439-440, mesure de la loi 2025-17. S4 : tous les véhicules importés. | Le seuil de 13 CV n'est pas dans le corps de l'article. Champ actuel (import seul ? utilitaires ? ventes locales ? neuf et occasion ?) **non vérifié** faute du texte de la loi 2025-17. | S1, S2, S4 | 2026-12-06 |
| A5 | Occasion : TVA sur la marge si acquis d'un non-assujetti, d'un assujetti exonéré ou d'un négociant sous la marge, sans déduction d'amont (art. 366). | **contredit** (article) | S1 art. 371 (p. 185) : les trois cas d'acquisition, base = prix de vente HT moins prix d'achat. Art. 366 (p. 183) : base des redevables au réel simplifié. | Les trois cas sont confirmés, à l'**art. 371**. « Sans déduction d'amont » : non lu en toutes lettres à l'art. 371 (**non vérifié** ; art. de la déduction non lus). Facture : art. 447-I-5 (p. 212) exige la référence au régime de la marge. | S1 | 2026-12-06 |
| A6 | Occasion achetée avec TVA déductible : TVA sur le prix total HT. | **confirmé** | S1 art. 371-5 (p. 185) : reventes hors marge au régime normal, avec droit à déduction ; base générale à l'art. 364. | Cohérent avec A5. Les restrictions de déduction sur véhicules de tourisme (art. 396 cité par BK-005) restent à vérifier. | S1 | 2026-12-06 |
| A7 | Import : droits de douane, TVA à l'importation 18 %, taxe spécifique 10 % si >= 13 CV (art. 353, 367, 369, 439-440). | **contredit** | S1 art. 353 (p. 159) : TVA sur option (agriculteurs, transport public) ; art. 367 (p. 183) : base à la contribution globale unique ; art. 368 (p. 184) : base import = valeur en douane + droits et taxes, hors enregistrement et TVA. S3 : droits de douane, TVA 18 %, accises 10 % sur certaines catégories, sans mention de CV, plus redevances et prélèvements. | Principe (droits + TVA + taxe) plausible, mais deux articles faux et condition de 13 CV non retrouvée. La liste est incomplète (autres prélèvements). La FAQ affiche encore une limite d'âge de 8 ans (voir BK-005 §1.1) : elle semble périmée, ses taux ne sont pas à reprendre. Ses intertitres de tableaux sont mal placés. | S1, S3 | 2026-12-06 |
| A8 | Dépôt-vente en mandat transparent : seule la commission est soumise à la TVA 18 % (art. 352, 364). | **non vérifié** | S1 art. 352-1-c (p. 157) : la transmission d'un bien en vertu d'un **contrat de commission** à l'achat ou à la vente est assimilée à une livraison de bien. Art. 370-5 (p. 185) : « seule la commission » est écrit pour les agences de voyages. Art. 365-2-b (p. 183) : débours d'un intermédiaire hors base. | Aucun texte général lu sur le mandataire au nom d'autrui. Risque : si la concession agit en son propre nom (commissionnaire), la TVA peut porter sur le prix entier. La qualification dépend du contrat et de la facture. | S1 | 2026-12-06 |
| A9 | La concession en mandat n'a pas la vente du véhicule dans son chiffre d'affaires. | **non vérifié** | Rien trouvé dans les pages lues. | Question comptable autant que fiscale ; même dépendance qu'A8 (mandat ou commission). Effet possible sur les seuils d'A1. | S1 (https://www.dgid.sn/storage/docs/CGI-2025.pdf, p. 157 et 182-185 parcourues sans résultat) | 2026-12-06 |

## Conséquences pour le projet (analyse, aucune décision)

- Ne rien coder : régime TVA (normal, marge, commission) à porter par dossier de vente, taux et seuils en table sourcée après avis du comptable.
- Prévoir la nature du mandat (au nom du déposant ou au nom de la concession) comme donnée du dossier de dépôt-vente.

## Questions précises pour le comptable

1. Forme juridique de la concession et régime applicable (seuils TTC des art. 26, 28, 130) ; la loi 2025-17, la LFI ou la LFR 2026 les ont-elles modifiés ?
2. Taxe des art. 439-440 depuis la loi 2025-17 : quels véhicules (import ou vente locale, tourisme ou tous, neuf ou occasion), et un seuil de puissance subsiste-t-il ?
3. Occasion au régime de la marge (art. 371) : quelle déduction est interdite, comment traiter les frais de remise en état et une marge négative, quelle mention sur la facture ?
4. Dépôt-vente : quel contrat et quelle facturation pour n'imposer que la commission, au regard de l'art. 352-1-c ; qu'inscrit-on au chiffre d'affaires ?
5. Import : droits et prélèvements en vigueur par catégorie, et qu'est-ce qui est déductible ou entre dans le coût de revient (TVA import, taxe de 10 %) ?
