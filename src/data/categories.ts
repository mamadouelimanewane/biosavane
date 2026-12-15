import { Category } from "./types";

/**
 * Rayons de départ de Bio-savane. Ils sont recopiés dans la base au premier lancement, puis se gèrent
 * depuis le back-office (Admin › Catégories) : libellés, descriptions, ordre, nouveaux rayons.
 */
export const categories: Category[] = [
  {
    slug: "epicerie-bio",
    label: "Épicerie bio",
    navLabel: "Épicerie",
    description: "Céréales, farines, miel, épices et produits du terroir, cultivés sans pesticides de synthèse.",
    accent: "navy",
  },
  {
    slug: "fruits-legumes",
    label: "Fruits & légumes bio",
    navLabel: "Fruits & légumes",
    description: "Fruits et légumes de saison, issus de producteurs locaux engagés dans l'agriculture biologique.",
    accent: "rose",
  },
  {
    slug: "huiles-beurres",
    label: "Huiles & beurres végétaux",
    navLabel: "Huiles & beurres",
    description: "Karité, baobab, coco, moringa : huiles et beurres purs, pressés à froid, pour la cuisine et le soin.",
    accent: "navy",
  },
  {
    slug: "jus-boissons",
    label: "Jus & boissons naturels",
    navLabel: "Jus & boissons",
    description: "Bissap, bouye (pain de singe), gingembre, ditakh : des boissons naturelles, sans colorant ni conservateur.",
    accent: "rose",
  },
  {
    slug: "tisanes-plantes",
    label: "Tisanes & plantes",
    navLabel: "Tisanes",
    description: "Kinkéliba, moringa, citronnelle, menthe : plantes séchées et infusions pour le bien-être au quotidien.",
    accent: "navy",
  },
  {
    slug: "cosmetiques-naturels",
    label: "Cosmétiques naturels",
    navLabel: "Cosmétiques",
    description: "Savons, crèmes et soins à base d'ingrédients naturels et biologiques, pour le visage, le corps et les cheveux.",
    accent: "rose",
  },
  {
    slug: "complement-alimentaire",
    label: "Compléments naturels",
    navLabel: "Compléments",
    description: "Poudres et compléments d'origine naturelle (moringa, baobab, spiruline) pour une alimentation équilibrée.",
    accent: "navy",
  },
];

export function getCategory(slug: string): Category | undefined {
  return categories.find((c) => c.slug === slug);
}
