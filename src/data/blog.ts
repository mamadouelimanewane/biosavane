export interface BlogPost {
  slug: string;
  title: string;
  date: string;
  excerpt: string;
  content: string[];
}

/** Articles de départ : à compléter depuis le back-office. */
export const blogPosts: BlogPost[] = [
  {
    slug: "pourquoi-choisir-le-bio",
    title: "Pourquoi choisir des produits biologiques ?",
    date: "2026-12-15",
    excerpt: "Santé, goût, environnement : ce que change le bio dans votre assiette et votre quotidien.",
    content: [
      "Les produits biologiques sont cultivés sans pesticides ni engrais chimiques de synthèse, ce qui préserve la qualité des sols et de l'eau.",
      "Ils gardent aussi le goût authentique des fruits, des légumes et des céréales, récoltés à maturité.",
      "Chez Bio-savane, nous travaillons avec des producteurs locaux pour vous proposer des produits sains, traçables et de saison.",
    ],
  },
  {
    slug: "les-tresors-du-baobab",
    title: "Les trésors du baobab",
    date: "2026-12-10",
    excerpt: "Pulpe, huile, feuilles : le baobab, arbre emblématique de la savane, est une source de bienfaits.",
    content: [
      "La pulpe du fruit du baobab, le pain de singe, est riche en vitamine C et en fibres : on en fait le jus de bouye.",
      "L'huile de baobab, pressée à froid, nourrit la peau et les cheveux secs.",
      "Les feuilles séchées (lalo) se cuisinent dans les sauces traditionnelles.",
    ],
  },
];
