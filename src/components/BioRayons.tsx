import { getT } from "@/lib/i18n/server";
import Image from "next/image";
import Link from "@/components/i18n/Link";
import { ArrowRight } from "lucide-react";
import { getCategories } from "@/lib/db-categories";

/** Visuels des rayons Bio-savane (public/images/rayons). Un rayon sans visuel garde un fond uni. */
const VISUELS = new Set(["epicerie-bio", "huiles-beurres", "jus-boissons", "cosmetiques-naturels", "complement-alimentaire"]);

/** « Nos rayons » : grande grille illustrée de la page d'accueil. */
export async function BioRayons() {
  const t = await getT();
  const rayons = (await getCategories()).slice(0, 5);
  if (!rayons.length) return null;
  return (
    <section aria-labelledby="nos-rayons" className="mx-auto max-w-7xl px-5 py-14 sm:px-8 lg:px-12 lg:py-20">
      <div className="mb-8 flex flex-wrap items-end justify-between gap-4">
        <div>
          <p className="luxury-eyebrow">{t("Produits biologiques et naturels")}</p>
          <h2 id="nos-rayons" className="mt-2 font-serif-display text-3xl font-medium text-navy sm:text-4xl">{t("Nos rayons")}</h2>
        </div>
        <Link href="/collections" className="editorial-link">{t("Toute la gamme")} <ArrowRight size={15}/></Link>
      </div>
      <ul className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {rayons.map((c, i) => (
          <li key={c.slug} className={i === 0 ? "sm:col-span-2 sm:row-span-2" : ""}>
            <Link href={`/collections/${c.slug}`} className="group relative block h-full min-h-56 overflow-hidden rounded-3xl bg-[#f2ede0]">
              {VISUELS.has(c.slug) && (
                <Image src={`/images/rayons/${c.slug}.jpg`} alt="" fill sizes={i === 0 ? "(max-width: 640px) 100vw, 50vw" : "(max-width: 640px) 100vw, 25vw"} className="object-cover transition duration-700 group-hover:scale-105" />
              )}
              <span className="absolute inset-0 bg-gradient-to-t from-[#13210e]/95 via-[#1b2e14]/55 to-[#1b2e14]/0" />
              <span className="absolute inset-x-0 bottom-0 p-5 text-white sm:p-6">
                <span className={`block font-serif-display leading-tight drop-shadow-[0_1px_8px_rgba(0,0,0,0.45)] ${i === 0 ? "text-3xl" : "text-xl"}`}>{t(c.label)}</span>
                {i === 0 && <span className="mt-2 block max-w-md text-sm leading-6 text-white/80">{t(c.description)}</span>}
                <span className="mt-3 inline-flex items-center gap-2 text-[10px] font-semibold uppercase tracking-[0.16em] text-[#e9b030]">{t("Découvrir")} <ArrowRight size={13}/></span>
              </span>
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
}
