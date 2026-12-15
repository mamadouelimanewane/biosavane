# Bio-savane

Boutique en ligne et back-office de Bio-savane : produits biologiques et naturels (épicerie bio,
fruits et légumes, huiles et beurres végétaux, jus naturels, tisanes, cosmétiques naturels),
vendus au Sénégal (prix en FCFA) en direct et via un réseau de revendeurs.

Application issue d'une copie complète du code de JAMAAL, **sans aucune donnée** de JAMAAL :
catalogue, clients, commandes, revendeurs, images, documents, numéros et identifiants Meta ont été retirés.

Next.js 16 (App Router) · React 19 · TypeScript · Tailwind CSS v4 · Zustand ·
Prisma 7 + PostgreSQL (Neon) · NextAuth v5 · déployé sur Vercel.

## Ce que fait l'application

- **Boutique publique** : catalogue par collections, fiche produit (notes olfactives, volumes),
  recherche, quiz parfum, favoris, panier, commande, suivi de livraison, avis, blog, parrainage,
  candidature revendeur, page personnelle de chaque revendeur (`/c/<slug>`).
- **Back-office** (`/admin`) avec trois rôles :
  - **ADMIN** : commandes, produits, stocks, clients, revendeurs, candidatures, coupons,
    comptabilité, statistiques, livreurs, blog, annonces, Centre WhatsApp, réglages ;
  - **CONSULTANT** (revendeur) : ventes, clients, filleuls, gains, kit marketing, profil ;
  - **LIVREUR** : livraisons et partage de position.
- **Paiement** : Wave, Orange Money, Stripe et paiement à la livraison (`PAYMENT.md`).
- **WhatsApp** : application installable (PWA), connexion par lien, envoi de messages
  (Meta / 360dialog / Twilio).

## Catalogue

Le catalogue démarre **vide** : les produits se créent depuis le back-office (`/admin/produits`),
avec photos, formats, prix et stock. Les rayons de départ (`src/data/categories.ts`) sont recopiés
en base au premier lancement, puis se modifient dans Admin › Catégories.

Certains écrans hérités de JAMAAL concernent la parfumerie (Parfum ADN, Skin Advisor, import Chogan,
liste de prix fournisseur) : ils restent disponibles dans le code mais ne sont plus dans le menu du site.

## Démarrage

```bash
npm install          # génère aussi le client Prisma
npm run dev          # http://localhost:3000
```

Variables d'environnement principales (`.env`, jamais commité) :

| Variable | Rôle |
|---|---|
| `DATABASE_URL` / `DATABASE_URL_UNPOOLED` | base PostgreSQL (Neon) |
| `AUTH_SECRET` | secret NextAuth |
| `NEXT_PUBLIC_SITE_URL` | domaine public (liens WhatsApp, sitemap, aperçus) |
| `WAVE_*`, `ORANGE_MONEY_*`, `STRIPE_*` | paiement (voir `PAYMENT.md`) |
| `WHATSAPP_*` | envoi WhatsApp |
| `WAVE_PAYOUT_API_KEY` | versement des commissions sur Wave (clé « Payout » Wave Business) |
| `GOOGLE_AI_API_KEY` | IA Gemini : assistant du back-office (`/admin/assistant`) et recherche en langage naturel (clé gratuite sur aistudio.google.com) |
| `AI_PROVIDER`, `AI_API_KEY` | fournisseur IA alternatif compatible OpenAI : DeepSeek, Mistral, OpenAI, OpenRouter ou Groq ; Gemini peut servir de secours |
| `NEXT_PUBLIC_META_PIXEL_ID` | Identifiant du Pixel Meta (facultatif). Alimente PageView, ViewContent, AddToCart, InitiateCheckout et Purchase ; flux catalogue public à déclarer dans Meta Commerce Manager : `/api/meta/catalog`. |
| `GEMINI_MODEL` | modèle Gemini (facultatif, défaut `gemini-flash-latest`) |


L’intégration directe Orange Money Kwingo 2 (encaissements et versements Cash-In) reste désactivée
jusqu’à validation de la documentation technique et des identifiants de production. Le paiement
Orange via Versus reste soumis à sa configuration existante.

## Base de données

Le schéma est décrit dans `prisma/schema.prisma`.

**Premier déploiement (base Neon vide)** : `scripts/db-migrate.mjs` (lancé par `npm run build`
sur Vercel) détecte la base vide et crée toute la structure depuis `db/schema/initial.sql`
(tables, types, index, sans aucune donnée). Ensuite, créez les comptes de départ :

```bash
DATABASE_URL="…" SEED_ADMIN_PASSWORD="…" npx tsx prisma/seed.ts
```

(comptes `admin@biosavane.com`, `consultant@biosavane.com`, `livreur@biosavane.com` ; changez les
mots de passe avec les variables `SEED_*_PASSWORD`, ou depuis le back-office après connexion).

**Mises à jour suivantes** : chaque fichier de `db/sql/` est appliqué une seule fois, au
déploiement Vercel. Le suivi est dans la table `_biosavane_sql`. Pour changer la base :

1. modifiez `prisma/schema.prisma` ;
2. ajoutez un nouveau fichier `db/sql/AAAAMMJJ-NN-description.sql`, **additif et rejouable**
   (`IF NOT EXISTS`…) : il s'applique aussi lors des prévisualisations, qui partagent la base ;
3. ne modifiez jamais un fichier déjà appliqué (le déploiement s'arrête) : créez-en un nouveau.

En local : `npm run db:migrate` crée la structure (base vide) puis applique les scripts sur la base de votre `.env`.

## Mise en route de Bio-savane

1. **Base** : créez une base Neon, puis mettez `DATABASE_URL` et `DATABASE_URL_UNPOOLED` dans Vercel.
2. **Vercel** : importez ce dépôt (projet `biosavane`), ajoutez `AUTH_SECRET` et `NEXT_PUBLIC_SITE_URL`
   (par exemple `https://biosavane.vercel.app` tant qu'il n'y a pas de nom de domaine).
3. **Comptes** : lancez le seed ci-dessus une fois.
4. **Réglages** (back-office) : numéro WhatsApp, informations légales (Comptabilité › Réglages),
   moyens de paiement, rayons, page d'accueil.
5. **Facultatif** : `GOOGLE_AI_API_KEY` (conseillère Jamila et assistant), clés Wave / Orange Money,
   `NEXT_PUBLIC_META_PIXEL_ID` et `META_CATALOG_ID` (comptes Meta de Bio-savane).
6. **Nom de domaine** : une fois en service, mettez-le dans `NEXT_PUBLIC_SITE_URL` et, si vous
   voulez rediriger l'adresse Vercel, dans `LEGACY_HOSTS` (`src/lib/domain-redirect.ts`).

## Structure

- `src/app/(site)/` — pages publiques ; `src/app/(admin)/admin/` — back-office
- `src/app/api/` — exports, webhooks de paiement et WhatsApp, suivi de commande
- `src/lib/actions/` — actions serveur (chaque action vérifie le rôle avec `requireAdmin`,
  `requireStaff`… ; les fonctions internes non protégées restent hors des fichiers `"use server"`)
- `src/proxy.ts` — attribution revendeur (`?ref=`) et protection des routes `/admin`
- `src/lib/ai/` — assistant IA (client Gemini, outils de lecture filtrés selon le rôle)
- `src/lib/rate-limit.ts` — limitation de débit partagée (table `RateLimitBucket`)
- `src/lib/business-model.ts` — modèle économique (prix, commissions, paiements, versements)
- `src/lib/payouts/` — commissions par commande et versements sur wallet Wave / Orange Money
- `src/lib/network.ts` — chaîne Bio-savane → Leader → Parrain direct → Consultant (vendeur final, ne parraine pas) et limite de filleuls
- `src/lib/stock.ts`, `src/lib/inventory-report.ts` — stocks par format (70 / 30 / 15 ml…) : ventes, annulations
  (remise en stock unique), réceptions, inventaires et pertes tracés dans `StockMovement` ; Admin > Stocks
  (tableau, réception / inventaire en lot, historique, export Excel)
- `npm test` (tests du moteur de recherche et des stocks) ; `npm run test:db` sur une base de test (`DATABASE_URL`)
- `src/lib/delivery.ts`, `src/lib/delivery-engine.ts` — livraison : frais selon la distance au dépôt,
  étapes géolocalisées, code de remise, part du livreur ; cartes Leaflet / OpenStreetMap
  (`src/components/maps/DeliveryMap.tsx`)
- `src/components/` — composants de la boutique et du back-office
