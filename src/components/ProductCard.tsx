"use client";

import { useT, usePrice, useLocale } from "@/components/i18n/LocaleProvider";
import Link from "@/components/i18n/Link";
import { ArrowUpRight } from "lucide-react";
import type { Product } from "@/data/types";
import { ProductVisual } from "./ProductVisual";
import { StarRating } from "./StarRating";
import { startingPrice } from "@/lib/price-from";

export function ProductCard({ product }: { product: Product }) {
  const t = useT();
  const formatPrice = usePrice();
  const locale = useLocale();
  const priceLabel = product.testerPrice
    ? `${t("Échantillon")} · ${formatPrice(product.testerPrice)}`
    : `${t("À partir de")} ${formatPrice(startingPrice(product.regularPrice, product.volumes) ?? 0)}`;
  return <Link href={`/produits/${product.slug}`} className="group block focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#8e634b]">
    <div className="relative aspect-square overflow-hidden rounded-2xl border border-[#ece4cf] bg-white transition duration-300 group-hover:border-[#c9b98f] group-hover:shadow-[0_10px_30px_-18px_rgba(27,46,20,0.45)]">
      <ProductVisual product={product} fit="cover" className="h-full w-full transition duration-700 ease-out group-hover:scale-[1.035]" sizes="(max-width: 640px) 46vw, (max-width: 1024px) 30vw, 22vw"/>
      {!product.badge && product.inStock === false && <span className="absolute left-2 top-2 rounded-full bg-[#fdfcf7]/95 px-2 py-0.5 text-[8px] sm:px-2.5 sm:py-1 sm:text-[9px] font-semibold uppercase tracking-[0.12em] text-[#8a5a2b] shadow-sm sm:left-3 sm:top-3">{t("Sur commande")}</span>}
      {product.badge && <span className="absolute left-3 top-3 bg-[#fdfcf7]/90 px-2.5 py-1.5 text-[8px] font-semibold uppercase tracking-[0.15em] text-[#1f5a1c] backdrop-blur-sm">{product.badge === "bestseller" ? t("La signature") : product.badge === "nouveau" ? t("Nouveauté") : t("Épuisé")}</span>}
      <span aria-hidden="true" className="absolute bottom-3 right-3 flex h-9 w-9 translate-y-2 items-center justify-center rounded-full bg-[#fdfcf7] text-navy opacity-0 shadow-sm transition duration-300 group-hover:translate-y-0 group-hover:opacity-100 group-focus-visible:translate-y-0 group-focus-visible:opacity-100"><ArrowUpRight size={17}/></span>
    </div>
    <div className="pt-3.5">
      {product.family && <p className="truncate text-[9px] font-medium uppercase tracking-[0.14em] text-[#8a5a2b]">{product.family}</p>}
      <h3 className="mt-1 font-serif-display text-[15px] font-medium leading-snug text-[#1b2e14] sm:text-lg">{product.name}</h3>
      {product.supplierCode || product.number ? (
        <p className="mt-0.5 text-[11px] text-navy/60 sm:text-xs">
          {product.supplierCode ? <>{t("Code")} <span className="font-semibold text-navy/80">{product.supplierCode}</span></> : null}
          {product.supplierCode && product.number ? " · " : null}
          {product.number ? <>{t("Fiche")} {product.number}</> : null}
        </p>
      ) : null}
      {product.inspiredBy ? (
        <p className="mt-1 line-clamp-2 text-[11px] leading-5 text-[#8a5a2b] sm:text-xs">
          {t("Inspiré de")} <span className="font-semibold">{product.inspiredBy}</span>{product.inspiredBrand ? ` · ${product.inspiredBrand}` : ""}
        </p>
      ) : (
        <p className="mt-1 line-clamp-2 text-[11px] leading-5 text-navy/60 sm:text-xs">{product.shortDescription}</p>
      )}
      {product.reviewCount > 0 && <div className="mt-2"><StarRating rating={product.rating} count={product.reviewCount}/></div>}
      <p className="mt-2 text-[11px] font-semibold uppercase tracking-[0.08em] text-[#1f5a1c] sm:text-xs">{priceLabel}</p>
      {product.inStock === false ? null : product.inStock && (locale === "fr" || locale === "it") ? (
        <p className="mt-1.5 text-[11px] font-medium text-emerald-800 sm:text-xs">{t("Disponible à Dakar")}</p>
      ) : null}
    </div>
  </Link>;
}
