/**
 * search-ai.ts
 * Expansion de requête par l'IA (Google Gemini Flash) : quand la recherche classique donne peu
 * ou pas de résultats, l'IA analyse la phrase en langage naturel pour en extraire les bons mots-clés.
 */
import { generateContent, geminiConfigured, textOf } from "./ai/gemini";

type Expansion = {
  keywords: string[];    // Mots-clés optimisés pour la recherche (noms propres, codes, marques)
  corrected: string;     // Requête reformulée en clair
  confident: boolean;    // L'IA est-elle sûre de l'interprétation ?
};

const SYSTEM_PROMPT = `Tu es un assistant expert des produits Bio-savane, boutique de produits biologiques et naturels du Sénégal.
Bio-savane vend de l'épicerie bio (miel, fonio, céréales locales), des fruits et légumes, des huiles et beurres végétaux (karité, baobab, coco), des jus naturels (bissap, bouye, gingembre), des tisanes et plantes (kinkéliba, moringa) et des cosmétiques naturels (savon noir, beurre de karité).
Ton rôle est d'analyser une requête utilisateur en langage naturel et d'extraire les mots-clés pertinents pour une recherche dans un catalogue de produits. Comprends les demandes en français et en wolof sénégalais (y compris les formulations transcrites sans accents) et réponds avec des mots-clés français présents dans le catalogue.

Réponds TOUJOURS avec ce JSON exact :
{
  "keywords": ["mot1", "mot2", ...],
  "corrected": "requête reformulée",
  "confident": true/false
}

Exemples :
- "jus de pain de singe" → keywords: ["bouye", "baobab", "jus"], corrected: "jus de bouye"
- "quelque chose pour la peau sèche" → keywords: ["karité", "beurre", "peau"], corrected: "beurre de karité peau sèche"
- "feuilles pour la tisane du matin" → keywords: ["kinkéliba", "tisane"], corrected: "tisane kinkéliba"
- "miel naturel du pays" → keywords: ["miel"], corrected: "miel"
- "huile pour les cheveux" → keywords: ["huile", "cheveux", "coco", "baobab"], corrected: "huile cheveux"
`;

// Cache simple en mémoire pour éviter les appels API répétés sur la même requête (500 entrées max)
const expandCache = new Map<string, Expansion>();

export async function expandQueryWithAI(query: string): Promise<Expansion | null> {
  if (!geminiConfigured()) return null;

  const cacheKey = query.toLowerCase().trim();
  if (expandCache.has(cacheKey)) return expandCache.get(cacheKey)!;

  try {
    const content = await generateContent({
      system: SYSTEM_PROMPT,
      contents: [{ role: "user", parts: [{ text: `Requête : "${query.slice(0, 80)}"` }] }],
      temperature: 0.2,
      maxOutputTokens: 1024,
      json: true,
      thinking: "minimal",
      timeoutMs: 7000,
    });
    const parsed = JSON.parse(textOf(content)) as Expansion;
    if (!Array.isArray(parsed.keywords) || !parsed.keywords.length) return null;
    parsed.keywords = parsed.keywords.filter((k) => typeof k === "string").slice(0, 8);

    if (expandCache.size > 500) expandCache.clear();
    expandCache.set(cacheKey, parsed);
    return parsed;
  } catch (e) {
    // La recherche classique reste affichée ; l'erreur est journalisée pour être visible.
    console.error("[search-ai]", e instanceof Error ? e.message : e);
    return null;
  }
}
