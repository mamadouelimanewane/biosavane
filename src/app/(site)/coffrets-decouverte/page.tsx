import { getT } from "@/lib/i18n/server";
import type { Metadata } from "next";
import Link from "@/components/i18n/Link";
import { getGiftSets } from "@/lib/db-products";
import { ProductCard } from "@/components/ProductCard";

export async function generateMetadata(): Promise<Metadata> {
  const t = await getT();
  return { title: t("Coffrets découverte"), description: t("Coffrets Bio-savane : miel, huiles, tisanes et soins naturels réunis, à offrir ou à découvrir.") };
}

export const dynamic = "force-dynamic";

export default async function DiscoverySetsPage() {
  const t = await getT();
  const sets = await getGiftSets();
  return <div className="mx-auto max-w-7xl px-4 py-12 sm:px-6">
    <p className="text-xs font-semibold uppercase tracking-[0.2em] text-rose-dark">{t("Le rituel Bio-savane")}</p>
    <h1 className="mt-3 font-serif-display text-3xl font-semibold text-navy sm:text-4xl">{t("Coffrets découverte")}</h1>
    <p className="mt-4 max-w-2xl text-sm leading-7 text-navy/70">{t("Nos coffrets réunissent plusieurs produits bio et naturels : une belle façon de découvrir la gamme ou de faire un cadeau.")}</p>
    {sets.length ? <div className="mt-9 grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-4">{sets.map((product) => <ProductCard key={product.id} product={product}/>)}</div> : <div className="mt-9 rounded-2xl border border-line bg-white p-7"><p className="text-sm text-navy/70">{t("Les coffrets arrivent bientôt. Découvrez nos rayons en attendant.")}</p><div className="mt-4 flex flex-wrap gap-3"><Link href="/collections/epicerie-bio" className="rounded-full bg-navy px-5 py-3 text-sm font-semibold text-white">{t("Épicerie bio")}</Link><Link href="/collections/huiles-beurres" className="rounded-full border border-line px-5 py-3 text-sm font-semibold text-navy">{t("Huiles & beurres")}</Link></div></div>}
  </div>;
}
