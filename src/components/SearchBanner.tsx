"use client";

import { useT } from "@/components/i18n/LocaleProvider";
import { ArrowRight, Search } from "lucide-react";
import { useSearchStore } from "@/lib/search-store";

const IDEAS = ["Sauvage", "Baccarat Rouge 540", "Black Opium", "Vanille", "001M"];

/** Grande barre de recherche de la page d'accueil : ouvre la recherche instantanée. */
export function SearchBanner() {
  const tr = useT();
  const open = useSearchStore((s) => s.open);

  return (
    <section className="mx-auto max-w-7xl px-4 py-8 sm:px-6 sm:py-12">
      <div className="relative overflow-hidden rounded-[28px] bg-[#1b2e14] px-5 py-8 text-[#f1eee2] sm:px-12 sm:py-12">
        <div aria-hidden="true" className="pointer-events-none absolute -right-24 -top-24 h-72 w-72 rounded-full bg-[#c9a24a]/20 blur-3xl" />
        <p className="text-[10px] font-semibold uppercase tracking-[0.28em] text-[#ecc6a6]">{tr("Un parfum en tête ?")}</p>
        <h2 className="mt-2 font-serif-display text-2xl sm:text-4xl">{tr("Retrouvez votre fragrance")}</h2>
        <p className="mt-2 max-w-xl text-sm leading-6 text-[#f1eee2]/75">{tr("Tapez le nom d'un grand parfum, une marque, une note ou un code produit : les résultats s'affichent pendant que vous écrivez.")}</p>
        <button
          type="button"
          onClick={() => open()}
          className="group mt-6 flex w-full items-center gap-3 rounded-2xl bg-[#fdfcf7] px-4 py-4 text-left shadow-[0_18px_40px_-18px_rgba(0,0,0,.6)] transition hover:ring-2 hover:ring-[#c9a24a] sm:px-6 sm:py-5"
        >
          <Search size={22} className="shrink-0 text-[#8a5a2b]" />
          <span className="flex-1 truncate font-serif-display text-lg text-navy/45 sm:text-2xl">{tr("Sauvage, Dior, vanille, 001M…")}</span>
          <span className="hidden items-center gap-2 rounded-xl bg-[#1b2e14] px-5 py-2.5 text-sm font-semibold text-white sm:flex">{tr("Rechercher")} <ArrowRight size={16} /></span>
        </button>
        <div className="mt-4 flex flex-wrap gap-2">
          {IDEAS.map((t) => (
            <button key={t} type="button" onClick={() => open(t)} className="rounded-full border border-[#f1eee2]/25 px-3.5 py-1.5 text-xs text-[#f1eee2]/85 transition hover:border-[#ecc6a6] hover:text-white">
              {t}
            </button>
          ))}
        </div>
      </div>
    </section>
  );
}
