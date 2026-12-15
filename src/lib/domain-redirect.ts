/**
 * Ancienne adresse biosavane.vercel.app → domaine officiel www.biosavane.sn (redirection permanente).
 * Seulement les pages consultées (GET / HEAD) : les webhooks (Wave, Meta, Versus), les tâches et les
 * appels d'API restent servis sur l'ancienne adresse, rien ne casse pendant la transition. Pur, testé.
 */
// Bio-savane : aucune redirection tant que le nom de domaine n'est pas en service (sinon
// l'adresse Vercel renverrait vers un domaine inexistant). Le jour venu : ["biosavane.vercel.app"].
export const LEGACY_HOSTS: string[] = [];
export const OFFICIAL_HOST = "www.biosavane.sn";

export function legacyRedirect(host: string | null, method: string, pathname: string, search: string): string | null {
  if (!host || !LEGACY_HOSTS.includes(host.toLowerCase().split(":")[0])) return null;
  if (method !== "GET" && method !== "HEAD") return null;
  if (pathname.startsWith("/api/") || pathname.startsWith("/_next/") || pathname === "/admin/sw.js") return null;
  return `https://${OFFICIAL_HOST}${pathname}${search}`;
}
