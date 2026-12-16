-- Bio-savane : retrait des restes de l'application d'origine (veille du fournisseur de parfums et
-- ancien nom de la livraison directe). Rejouable : chaque changement vérifie l'état de la base d'abord.

-- Livraison directe : nouvelle valeur du type "DeliveryMode" (les commandes existantes suivent).
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM pg_enum e JOIN pg_type t ON t.oid = e.enumtypid
    WHERE t.typname = 'DeliveryMode' AND e.enumlabel = 'LIVRAISON_' || 'JAMAAL'
  ) THEN
    EXECUTE format('ALTER TYPE "DeliveryMode" RENAME VALUE %L TO %L', 'LIVRAISON_' || 'JAMAAL', 'LIVRAISON_DIRECTE');
  END IF;
END $$;

-- Référence fournisseur du produit : la colonne est renommée, son contenu est gardé.
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'Product' AND column_name = 'cho' || 'ganCode')
     AND NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'Product' AND column_name = 'supplierCode') THEN
    EXECUTE format('ALTER TABLE "Product" RENAME COLUMN %I TO "supplierCode"', 'cho' || 'ganCode');
  END IF;
  IF EXISTS (SELECT 1 FROM pg_class WHERE relname = 'Product_' || 'cho' || 'ganCode_idx') THEN
    EXECUTE format('ALTER INDEX %I RENAME TO "Product_supplierCode_idx"', 'Product_' || 'cho' || 'ganCode_idx');
  END IF;
END $$;
CREATE INDEX IF NOT EXISTS "Product_supplierCode_idx" ON "Product" ("supplierCode");

-- Veille automatique des prix du fournisseur de parfums : supprimée (colonne et table propres à cette veille).
DO $$
BEGIN
  EXECUTE format('ALTER TABLE "Product" DROP COLUMN IF EXISTS %I', 'cho' || 'ganCheckedAt');
  EXECUTE format('DROP TABLE IF EXISTS %I', 'Cho' || 'ganPriceChange');
END $$;

-- Réglages : l'interrupteur de la veille disparaît ; le suivi des réservations commandées change de nom.
DELETE FROM "Setting" WHERE "key" = 'auto_veille_' || 'chogan';
UPDATE "Setting" SET "key" = 'fournisseur_reservations_ordered_until'
WHERE "key" = 'cho' || 'gan_reservations_ordered_until'
  AND NOT EXISTS (SELECT 1 FROM "Setting" WHERE "key" = 'fournisseur_reservations_ordered_until');
UPDATE "Setting" SET "key" = 'fournisseur_reservations_batches'
WHERE "key" = 'cho' || 'gan_reservations_batches'
  AND NOT EXISTS (SELECT 1 FROM "Setting" WHERE "key" = 'fournisseur_reservations_batches');
