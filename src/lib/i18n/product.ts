import type { Product } from "@/data/types";
import type { Locale } from "./config";
import { familyIt, noteIt } from "./notes-it";
import { familyAr, noteAr } from "./notes-ar";
import { familyEn, noteEn } from "./notes-en";
import { demoText } from "./demo-products";

/** Phrases types des fiches importées du catalogue fournisseur, traduites quand aucun texte italien n'est saisi. */
const GENERIC: [RegExp, string][] = [
  [/\. Produit Bio-savane, distribué au Sénégal par Bio-savane\.$/, ". Prodotto Bio-savane, distribuito in Senegal da Bio-savane."],
  [/\. Produit Bio-savane\.$/, ". Prodotto Bio-savane."],
  [/ Format : ([^.]+)\.$/, " Formato: $1."],
  [/^Produit officiel de la gamme Bio-savane, distribué au Sénégal par Bio-savane, revendeur officiel de la marque Bio-savane \(Italie\)\.$/, "Prodotto ufficiale della gamma Bio-savane, distribuito in Senegal da Bio-savane, rivenditore ufficiale del marchio Bio-savane (Italia)."],
  [/^Extrait de parfum concentré à 30 %\.$/, "Estratto di profumo concentrato al 30 %."],
];

export function genericIt(text: string): string {
  return GENERIC.reduce((s, [re, to]) => s.replace(re, to), text);
}

/** Mêmes phrases types en arabe. */
const GENERIC_AR: [RegExp, string][] = [
  [/\. Produit Bio-savane, distribué au Sénégal par Bio-savane\.$/, ". منتج Bio-savane، توزّعه Bio-savane في السنغال."],
  [/\. Produit Bio-savane\.$/, ". منتج Bio-savane."],
  [/ Format : ([^.]+)\.$/, " الحجم: $1."],
  [/^Produit officiel de la gamme Bio-savane, distribué au Sénégal par Bio-savane, revendeur officiel de la marque Bio-savane \(Italie\)\.$/, "منتج رسمي من مجموعة Bio-savane، توزّعه في السنغال Bio-savane، الموزّع الرسمي لعلامة Bio-savane (إيطاليا)."],
  [/^Extrait de parfum concentré à 30 %\.$/, "مستخلص عطر مركّز بنسبة 30٪."],
];

export function genericAr(text: string): string {
  return GENERIC_AR.reduce((s, [re, to]) => s.replace(re, to), text);
}

/** Mêmes phrases types en anglais (version gambienne). */
const GENERIC_EN: [RegExp, string][] = [
  [/\. Produit Bio-savane, distribué au Sénégal par Bio-savane\.$/, ". Bio-savane product, distributed in Senegal and The Gambia by Bio-savane."],
  [/\. Produit Bio-savane\.$/, ". Bio-savane product."],
  [/ Format : ([^.]+)\.$/, " Size: $1."],
  [/^Produit officiel de la gamme Bio-savane, distribué au Sénégal par Bio-savane, revendeur officiel de la marque Bio-savane \(Italie\)\.$/, "Official product from the Bio-savane range, distributed in Senegal and The Gambia by Bio-savane, official reseller of the Bio-savane brand (Italy)."],
  [/^Extrait de parfum concentré à 30 %\.$/, "Perfume extract concentrated at 30%."],
];

export function genericEn(text: string): string {
  return GENERIC_EN.reduce((s, [re, to]) => s.replace(re, to), text);
}

/** Fiche produit dans la langue voulue : textes italiens saisis (sinon français), notes et famille traduites ; en arabe, phrases types, notes et famille. */
export function localizeProduct<P extends Product>(p: P, locale: Locale): P {
  if (locale === "ar" || locale === "en") {
    // Pas encore de texte arabe ou anglais saisi en base : phrases types, notes et famille traduites, sinon le français.
    const [base, note, family] = locale === "ar" ? [genericAr, noteAr, familyAr] : [genericEn, noteEn, familyEn];
    // Anglais : produits de démonstration Bio-savane traduits (nom et textes).
    const generic = (s: string) => (locale === "en" ? demoText(s, "en") : undefined) ?? base(s);
    const notes = (l?: string[]) => (l ? l.map(note) : l);
    return {
      ...p,
      name: locale === "en" ? demoText(p.name, "en") ?? p.name : p.name,
      shortDescription: generic(p.shortDescription),
      longDescription: p.longDescription.map(generic),
      family: p.family ? family(p.family) : p.family,
      topNotes: notes(p.topNotes),
      heartNotes: notes(p.heartNotes),
      baseNotes: notes(p.baseNotes),
    };
  }
  if (locale !== "it") return p;
  const notes = (l?: string[]) => (l ? l.map(noteIt) : l);
  return {
    ...p,
    name: demoText(p.name, "it") ?? p.name,
    shortDescription: p.shortDescriptionIt?.trim() ? p.shortDescriptionIt : demoText(p.shortDescription, "it") ?? genericIt(p.shortDescription),
    longDescription: p.longDescriptionIt?.length ? p.longDescriptionIt : p.longDescription.map((s) => demoText(s, "it") ?? genericIt(s)),
    family: p.family ? familyIt(p.family) : p.family,
    topNotes: notes(p.topNotes),
    heartNotes: notes(p.heartNotes),
    baseNotes: notes(p.baseNotes),
  };
}
