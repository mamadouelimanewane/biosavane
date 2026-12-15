import Image from "next/image";

/** Logo Bio-savane entier (baobab, soleil, nom), 883×830. `height` est la hauteur affichée en pixels. */
const RATIO = 883 / 830;

export function BrandLogo({ height = 80, priority = false, className = "" }: { height?: number; priority?: boolean; className?: string }) {
  const width = Math.round(height * RATIO);
  return (
    <Image
      src="/logo/biosavane-logo.png"
      alt="Bio-savane"
      width={width}
      height={height}
      priority={priority}
      sizes={`${Math.ceil(width * 1.5)}px`}
      className={`shrink-0 object-contain ${className}`}
      style={{ width, height }}
    />
  );
}

/** Même logo en <img> simple, pour les contenus exportés en image (reçu PNG via html-to-image). */
export function BrandLogoPlain({ height = 60 }: { height?: number }) {
  // eslint-disable-next-line @next/next/no-img-element
  return <img src="/logo/biosavane-logo.png" alt="Bio-savane" style={{ height, width: Math.round(height * RATIO), objectFit: "contain", flexShrink: 0 }} />;
}
