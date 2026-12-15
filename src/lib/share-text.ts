/**
 * Textes de partage d'un ou plusieurs produits (WhatsApp, statut, TikTok). Pur, testé.
 * Chaque lien porte le code du revendeur (?ref=) : la vente lui est attribuée.
 */
export type ShareItem = { slug: string; name: string; price?: number | null; choganCode?: string | null; inspiredBy?: string | null; multiFormat?: boolean };

/** Prix affiché : « à partir de 14 800 FCFA » quand le produit existe en plusieurs formats. Pur, testé. */
export const priceLabel = (price: number, multiFormat?: boolean) => `${multiFormat ? "à partir de " : ""}${price.toLocaleString("fr-FR")} FCFA`;

export const productLink = (origin: string, slug: string, refSlug: string | null, channel?: "whatsapp" | "tiktok" | "instagram" | "facebook") => {
  const params = new URLSearchParams();
  if (refSlug) params.set("ref", refSlug);
  if (channel) { params.set("utm_source", channel); params.set("utm_medium", "social"); params.set("utm_campaign", "revendeur"); }
  const query = params.toString();
  return `${origin}/produits/${slug}${query ? `?${query}` : ""}`;
};

const socialShopLink = (origin: string, refSlug: string | null, channel: "whatsapp" | "tiktok" | "instagram" | "facebook") => {
  const path = refSlug ? `/c/${refSlug}` : "/";
  return `${origin}${path}?utm_source=${channel}&utm_medium=social&utm_campaign=revendeur`;
};

const fcfa = (n: number) => `${n.toLocaleString("fr-FR")} FCFA`;

export function shareMessage(items: ShareItem[], origin: string, refSlug: string | null, channel: "whatsapp" | "tiktok" | "instagram" | "facebook" = "whatsapp"): string {
  if (!items.length) return "";
  if (channel === "facebook") {
    // Facebook : liens cliquables dans la publication, idéal pour convertir avec le lien produit/boutique
    const shop = socialShopLink(origin, refSlug, channel);
    if (items.length === 1) {
      const p = items[0];
      const link = productLink(origin, p.slug, refSlug, channel);
      return `🌸 Découvrez ${p.name}${p.inspiredBy ? ` (inspiré de ${p.inspiredBy})` : ""}${p.price ? ` à seulement ${priceLabel(p.price, p.multiFormat)}` : ""} !\n\n✨ Haute parfumerie Bio-savane Italie, tenue longue durée.\n🚚 Livraison express partout à Dakar et au Sénégal.\n\n👉 Commandez directement ici : ${link}\nOu contactez-moi par message privé ou sur WhatsApp ! 🌸\n\n#Bio-savane #Bio #ParfumDakar #Luxe #Dakar #Senegal`;
    }
    const lines = items.map((p) => `• ${p.name}${p.inspiredBy ? ` (inspiré de ${p.inspiredBy})` : ""}${p.price ? ` — ${priceLabel(p.price, p.multiFormat)}` : ""} : ${productLink(origin, p.slug, refSlug, channel)}`);
    return `🌸 Ma sélection Bio-savane 🌸\n\n${lines.join("\n")}\n\n🚚 Livraison rapide à domicile partout au Sénégal.\n👉 Visitez toute ma boutique : ${shop}\n\nContactez-moi en message privé ou sur WhatsApp pour commander ! ✨\n#Bio-savane #Bio #ParfumDakar #Senegal`;
  }
  if (channel === "instagram") {
    // Instagram : liens non cliquables dans la légende → on renvoie au lien de la bio, avec la boutique en clair.
    const names = items.map((p) => `${p.name}${p.price ? ` — ${priceLabel(p.price, p.multiFormat)}` : ""}`).join("\n");
    const shop = socialShopLink(origin, refSlug, channel);
    return `${names}\n✨ Parfums et soins Bio-savane au Sénégal.\n📩 Commande en message privé ou via le lien dans ma bio : ${shop.replace(/^https?:\/\//, "")}\n#Bio-savane #Bio #parfum #skincare #Dakar #Senegal`;
  }
  if (channel === "tiktok") {
    const names = items.map((p) => p.name).join(" · ");
    const shop = socialShopLink(origin, refSlug, channel);
    return `${names} ✨ Parfums et soins Bio-savane au Sénégal. Commande en message ou ici : ${shop}\n#Bio-savane #Bio #parfum #Dakar #Senegal`;
  }
  if (items.length === 1) {
    const p = items[0];
    return `${p.name}${p.inspiredBy ? ` (inspiré de ${p.inspiredBy})` : ""}${p.price ? ` — ${priceLabel(p.price, p.multiFormat)}` : ""}. Commande ici : ${productLink(origin, p.slug, refSlug, channel)}`;
  }
  const lines = items.map((p) => `• ${p.name}${p.price ? ` — ${priceLabel(p.price, p.multiFormat)}` : ""} : ${productLink(origin, p.slug, refSlug, channel)}`);
  return `Ma sélection Bio-savane ✨\n${lines.join("\n")}\nRépondez-moi pour commander !`;
}

/** « Vous gagnez ≈ 2 340 F » : commission estimée sur une vente au prix donné. */
export function estimatedGainLabel(price: number | null, ratePct: number): string {
  const gain = price && ratePct > 0 ? Math.round((price * ratePct) / 100) : 0;
  return gain ? `Vous gagnez ≈ ${fcfa(gain).replace(" FCFA", " F")}` : "";
}
