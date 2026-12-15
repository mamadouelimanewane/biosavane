import { getT } from "@/lib/i18n/server";
import Link from "@/components/i18n/Link";

export async function AnnouncementBar() {
  const t = await getT();
  return <div className="bg-[#1b2e14] px-4 py-2.5 text-center text-[9px] font-medium uppercase tracking-[0.19em] text-white/85 sm:text-[10px]">
    <span className="text-[#e9b030]">Bio-savane</span><span className="mx-2 text-[#e9b030]/65">✦</span> {t("Produits biologiques et naturels du Sénégal")} <span className="mx-2 hidden text-[#e9b030]/65 sm:inline">·</span><Link href="/collections" className="ml-1 text-[#e9b030] underline-offset-4 transition hover:underline">{t("Découvrir la gamme")}</Link>
  </div>;
}