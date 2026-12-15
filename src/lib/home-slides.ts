/**
 * Diapositives du carrousel d'accueil : types, thèmes, valeurs par défaut et contrôle.
 * Pur (sans base de données) : utilisable dans le navigateur.
 */
export interface HeroSlide {
  id: string;
  /** Petit titre au-dessus du slogan (« Nouveauté », « Soins visage »…). */
  eyebrow: string;
  /** Slogan principal. Le texte entre *astérisques* est mis en valeur. */
  title: string;
  subtitle: string;
  ctaLabel: string;
  /** Lien du bouton : /collections/…, /produits/…, ou une adresse complète. */
  href: string;
  /** Visuel. Vide : photo d'un produit de la gamme visée par le lien. */
  image: string;
  /** Couleur du fond (thème) : nuit, rose, sable, vert, bordeaux. */
  theme: SlideTheme;
  active: boolean;
}

export const SLIDE_THEMES = {
  nuit: { label: "Nuit", from: "#1b2e14", to: "#2d7a28", accent: "#e9b030", text: "#fbf7f0" },
  rose: { label: "Rose poudré", from: "#6b3a35", to: "#a96a5e", accent: "#f6dcd3", text: "#fff8f5" },
  sable: { label: "Sable", from: "#3c3227", to: "#7a6650", accent: "#ecd9b8", text: "#fdf8ef" },
  vert: { label: "Vert", from: "#173a30", to: "#2f6150", accent: "#cfe5c9", text: "#f5fbf3" },
  bordeaux: { label: "Bordeaux", from: "#3d1424", to: "#6e2a40", accent: "#efc7c9", text: "#fff6f6" },
} as const;
export type SlideTheme = keyof typeof SLIDE_THEMES;

export const MAX_SLIDES = 10;

export const DEFAULT_SLIDES: HeroSlide[] = [
  {
    id: "bio",
    eyebrow: "Bio-savane",
    title: "Le meilleur de la savane, *au naturel.*",
    subtitle: "Produits biologiques et naturels du Sénégal, cultivés sans pesticides de synthèse et livrés chez vous.",
    ctaLabel: "Découvrir l'épicerie bio",
    href: "/collections/epicerie-bio",
    image: "/video/savane.mp4",
    theme: "nuit",
    active: true,
  },
  {
    id: "huiles-beurres",
    eyebrow: "Huiles & beurres",
    title: "Karité, baobab, moringa : *purs et pressés à froid.*",
    subtitle: "Des huiles et beurres végétaux pour la cuisine, la peau et les cheveux.",
    ctaLabel: "Voir les huiles",
    href: "/collections/huiles-beurres",
    image: "/images/rayons/huiles-beurres.jpg",
    theme: "sable",
    active: true,
  },
  {
    id: "jus-boissons",
    eyebrow: "Jus & boissons",
    title: "Bissap, bouye, gingembre : *le goût d'ici.*",
    subtitle: "Des boissons naturelles, sans colorant ni conservateur.",
    ctaLabel: "Voir les boissons",
    href: "/collections/jus-boissons",
    image: "/images/rayons/jus-boissons.jpg",
    theme: "bordeaux",
    active: true,
  },
  {
    id: "complements",
    eyebrow: "Compléments naturels",
    title: "Moringa, baobab, spiruline : *en poudre, au naturel.*",
    subtitle: "Poudres et compléments d'origine naturelle, à ajouter aux jus, plats et bouillies.",
    ctaLabel: "Voir les compléments",
    href: "/collections/complement-alimentaire",
    image: "/images/rayons/complement-alimentaire.jpg",
    theme: "vert",
    active: true,
  },
  {
    id: "cosmetiques",
    eyebrow: "Cosmétiques naturels",
    title: "Prendre soin de soi, *naturellement.*",
    subtitle: "Savons, crèmes et soins aux ingrédients naturels, pour le visage, le corps et les cheveux.",
    ctaLabel: "Voir les cosmétiques",
    href: "/collections/cosmetiques-naturels",
    image: "/images/rayons/cosmetiques-naturels.jpg",
    theme: "rose",
    active: true,
  },
];

const text = (v: unknown, max: number) => (typeof v === "string" ? v.trim().slice(0, max) : "");

/** Contrôle et nettoie un carrousel (données du formulaire ou de la base). */
export function normalizeSlides(raw: unknown): HeroSlide[] {
  if (!Array.isArray(raw)) return DEFAULT_SLIDES;
  const out: HeroSlide[] = [];
  for (const [i, r] of raw.slice(0, MAX_SLIDES).entries()) {
    if (!r || typeof r !== "object") continue;
    const s = r as Record<string, unknown>;
    const title = text(s.title, 90);
    if (!title) continue;
    let href = text(s.href, 300) || "/";
    if (!/^\/(?!\/)/.test(href) && !/^https:\/\//i.test(href)) href = "/";
    const image = text(s.image, 500);
    const theme = (typeof s.theme === "string" && s.theme in SLIDE_THEMES ? s.theme : "nuit") as SlideTheme;
    out.push({
      id: text(s.id, 40).replace(/[^\w-]/g, "") || `slide-${i + 1}`,
      eyebrow: text(s.eyebrow, 40),
      title,
      subtitle: text(s.subtitle, 220),
      ctaLabel: text(s.ctaLabel, 40) || "Découvrir",
      href,
      image: /^https:\/\//i.test(image) || image.startsWith("/") ? image : "",
      theme,
      active: s.active !== false,
    });
  }
  return out;
}

/** Gamme visée par un lien « /collections/slug ». */
export function categoryFromHref(href: string): string | null {
  const m = href.match(/^\/collections\/([\w-]+)/);
  return m ? m[1] : null;
}

