export interface Review {
  name: string;
  rating: number;
  text: string;
}

/** Avis de démonstration : à remplacer par les vrais avis des clients Bio-savane. */
export const reviews: Review[] = [
  { name: "Khadija", rating: 5, text: "Le beurre de karité est d'une pureté incroyable, ma peau l'adore." },
  { name: "Ibrahima", rating: 5, text: "Le jus de bouye a le vrai goût de celui de ma grand-mère. Livré bien frais." },
  { name: "Aminata", rating: 4, text: "Livraison rapide, produits bien emballés. Je recommande le kinkéliba." },
  { name: "Cheikh", rating: 5, text: "Enfin des produits bio locaux de qualité, je suis devenu client régulier." },
];
