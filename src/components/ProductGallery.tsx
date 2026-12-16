"use client";

import { useT } from "@/components/i18n/LocaleProvider";
import Image from "next/image";
import { useState } from "react";
import { Play } from "lucide-react";
import { isVideoUrl } from "@/lib/media";

/** Photo principale + vignettes cliquables (plusieurs photos, ex. import Bio-savane, et vidéos du produit). */
export function ProductGallery({ photos, alt }: { photos: string[]; alt: string }) {
  const t = useT();
  const [index, setIndex] = useState(0);
  const current = photos[Math.min(index, photos.length - 1)];
  return (
    <div className="w-full min-w-0">
      <div className="relative aspect-square w-full overflow-hidden rounded-3xl border border-[#ece4cf] bg-white">
        {isVideoUrl(current) ? (
          <video key={current} src={current} controls playsInline preload="metadata" aria-label={t("{alt} — vidéo", { alt })} className="h-full w-full bg-black object-contain" />
        ) : (
          <Image key={current} src={current} alt={index === 0 ? alt : t("{alt} — photo {v1}", { alt, v1: index + 1 })} fill sizes="(max-width: 1024px) 100vw, 54vw" className="h-full w-full object-cover" priority={index === 0} />
        )}
      </div>
      <div className="mt-3 flex gap-2 overflow-x-auto" role="group" aria-label={t("Photos du produit")}>
        {photos.map((src, i) => (
          <button
            key={src}
            type="button"
            onClick={() => setIndex(i)}
            aria-label={isVideoUrl(src) ? t("Voir la vidéo ({v0} sur {length})", { v0: i + 1, length: photos.length }) : t("Afficher la photo {v0} sur {length}", { v0: i + 1, length: photos.length })}
            aria-current={i === index}
            className={`relative h-16 w-16 shrink-0 overflow-hidden rounded-lg border bg-white transition sm:h-20 sm:w-20 ${i === index ? "border-navy ring-2 ring-navy/20" : "border-line hover:border-navy/50"}`}
          >
            {isVideoUrl(src) ? (
              <>
                <video src={`${src}#t=0.1`} muted playsInline preload="metadata" className="h-full w-full object-cover" aria-hidden="true" />
                <span className="absolute inset-0 flex items-center justify-center bg-black/30 text-white"><Play size={20} fill="currentColor" /></span>
              </>
            ) : (
              <Image src={src} alt="" fill sizes="80px" className="object-cover" />
            )}
          </button>
        ))}
      </div>
    </div>
  );
}
