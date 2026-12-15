import { getT } from "@/lib/i18n/server";
import { ArrowRight, HandHeart, Leaf, ShieldCheck, Sprout, Truck } from "lucide-react";
import Link from "@/components/i18n/Link";
import { HomeCarousel } from "@/components/HomeCarousel";
import { AllRanges } from "@/components/AllRanges";
import { getHomeSlides, withResolvedImages } from "@/lib/home-carousel";
import { SearchBanner } from "@/components/SearchBanner";
import { CategorySection } from "@/components/CategorySection";
import { BioRayons } from "@/components/BioRayons";
import { BlogSection } from "@/components/BlogSection";
import { getBestsellers } from "@/lib/db-products";
import { getLiveOffers } from "@/lib/offers-public";
import { toOfferCard } from "@/lib/offer-card-data";
import { OfferCard } from "@/components/OfferCard";

export const dynamic = "force-dynamic";

/** Engagements Bio-savane (page d'accueil). */
const commitments = [
  { icon: Sprout, title: "Cultivé sans pesticides de synthèse", text: "Des produits issus de l'agriculture biologique et de cueillettes sauvages, respectueuses des sols." },
  { icon: HandHeart, title: "Producteurs et coopératives d'ici", text: "Apiculteurs du Saloum, maraîchers des Niayes, coopératives de femmes du karité : nous achetons au juste prix." },
  { icon: Leaf, title: "Simples et traçables", text: "Des compositions courtes, sans colorant ni conservateur ajouté, et l'origine de chaque produit indiquée." },
];

export default async function Home() {
  const t = await getT();
  const [epicerie, huiles, boissons, cosmetiques, complements, slides, offers] = await Promise.all([
    getBestsellers("epicerie-bio", 4),
    getBestsellers("huiles-beurres", 4),
    getBestsellers("jus-boissons", 4),
    getBestsellers("cosmetiques-naturels", 4),
    getBestsellers("complement-alimentaire", 4),
    getHomeSlides().then((all) => withResolvedImages(all.filter((s) => s.active))),
    getLiveOffers().catch(() => []),
  ]);

  return <>
    <HomeCarousel slides={slides}/>

    <section aria-label={t("Les engagements Bio-savane")} className="border-b border-[#ece4cf] bg-[#fdfcf7]">
      <div className="mx-auto grid max-w-7xl grid-cols-2 divide-[#ece4cf] px-5 sm:px-8 lg:grid-cols-4 lg:divide-x lg:px-12">
        <div className="flex items-center justify-center gap-3 py-4 sm:py-5"><Leaf size={16} className="text-[#2d7a28]"/><span className="text-[9px] uppercase tracking-[0.15em] text-navy/70">{t("100 % biologique et naturel")}</span></div>
        <div className="flex items-center justify-center gap-3 py-4 sm:py-5"><HandHeart size={16} className="text-[#2d7a28]"/><span className="text-[9px] uppercase tracking-[0.15em] text-navy/70">{t("Producteurs locaux")}</span></div>
        <div className="flex items-center justify-center gap-3 py-4 sm:py-5"><Truck size={16} className="text-[#2d7a28]"/><span className="text-[9px] uppercase tracking-[0.15em] text-navy/70">{t("Livraison à domicile")}</span></div>
        <div className="flex items-center justify-center gap-3 py-4 sm:py-5"><ShieldCheck size={16} className="text-[#2d7a28]"/><span className="text-[9px] uppercase tracking-[0.15em] text-navy/70">{t("Paiement Wave & Orange Money")}</span></div>
      </div>
    </section>

    <BioRayons/>

    {offers.length > 0 && (
      <section aria-label={t("Offres du moment")} className="mx-auto max-w-7xl px-5 py-10 sm:px-8 lg:px-12">
        <div className="flex flex-wrap items-end justify-between gap-3">
          <div>
            <p className="text-xs font-semibold uppercase tracking-[0.2em] text-ia">{t("Offres du moment")}</p>
            <h2 className="mt-2 font-serif-display text-2xl font-semibold text-navy sm:text-3xl">{t("Paniers et coffrets bio")}</h2>
          </div>
          <Link href="/offres" className="text-sm font-semibold text-ia-dark hover:underline">{t("Toutes les offres →")}</Link>
        </div>
        <div className="mt-6 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">{offers.slice(0, 3).map((o) => <OfferCard key={o.id} offer={toOfferCard(o)}/>)}</div>
      </section>
    )}

    <CategorySection title={t("L'épicerie bio")} href="/collections/epicerie-bio" products={epicerie}/>

    <section className="relative overflow-hidden bg-[#1b2e14] px-5 py-16 text-[#f6f2e6] sm:px-8 lg:px-12 lg:py-20">
      <div aria-hidden="true" className="pointer-events-none absolute -right-24 -top-24 h-80 w-80 rounded-full bg-[#e9b030]/20 blur-3xl" />
      <div className="relative mx-auto max-w-7xl">
        <p className="luxury-eyebrow text-[#e9b030]">{t("Nos engagements")}</p>
        <h2 className="mt-3 max-w-2xl font-serif-display text-3xl font-medium leading-tight sm:text-4xl">{t("Du champ à votre table, sans détour.")}</h2>
        <div className="mt-10 grid gap-8 sm:grid-cols-3">
          {commitments.map(({ icon: Icon, title, text }) => (
            <div key={title}>
              <span className="flex h-12 w-12 items-center justify-center rounded-full bg-[#e9b030]/15 text-[#e9b030]"><Icon size={22}/></span>
              <h3 className="mt-4 font-serif-display text-xl">{t(title)}</h3>
              <p className="mt-2 text-sm leading-7 text-[#f6f2e6]/75">{t(text)}</p>
            </div>
          ))}
        </div>
      </div>
    </section>

    <CategorySection title={t("Huiles & beurres végétaux")} href="/collections/huiles-beurres" products={huiles}/>
    <CategorySection title={t("Jus & boissons naturels")} href="/collections/jus-boissons" products={boissons}/>

    <SearchBanner/>

    <CategorySection title={t("Cosmétiques naturels")} href="/collections/cosmetiques-naturels" products={cosmetiques}/>
    <CategorySection title={t("Compléments naturels")} href="/collections/complement-alimentaire" products={complements}/>

    <section className="bg-[#f2ede0] px-5 py-16 sm:px-8 lg:px-12 lg:py-20">
      <div className="mx-auto grid max-w-7xl gap-7 md:grid-cols-[1fr_auto] md:items-end">
        <div><p className="luxury-eyebrow">{t("Le plaisir d’offrir")}</p><h2 className="mt-3 max-w-xl font-serif-display text-3xl font-medium leading-tight text-navy sm:text-4xl">{t("Offrez le meilleur de la savane.")}</h2><p className="mt-4 max-w-xl text-sm leading-7 text-navy/65">{t("Nos coffrets réunissent miel, huiles, tisanes et soins naturels, à offrir ou à se faire livrer.")}</p></div>
        <Link href="/coffrets-decouverte" className="inline-flex min-h-12 items-center justify-center gap-3 border border-navy px-6 text-[10px] font-semibold uppercase tracking-[0.16em] text-navy transition hover:bg-navy hover:text-white">{t("Découvrir les coffrets")}<ArrowRight size={15}/></Link>
      </div>
    </section>

    <AllRanges/>
    <BlogSection/>
  </>;
}
