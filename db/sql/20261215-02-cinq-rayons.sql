-- Bio-savane ne garde que cinq rayons : épicerie bio, huiles & beurres, jus & boissons (tisanes comprises),
-- cosmétiques naturels, compléments naturels. Rejouable.

-- Tisanes : les feuilles de moringa vont aux compléments, le reste (kinkéliba…) aux boissons.
UPDATE "Product" SET "category" = 'complement-alimentaire', "updatedAt" = now()
WHERE "category" = 'tisanes-plantes' AND "slug" = 'feuilles-de-moringa';
UPDATE "Product" SET "category" = 'jus-boissons', "updatedAt" = now()
WHERE "category" = 'tisanes-plantes';

-- Fruits & légumes : les deux produits de démonstration sont retirés s'ils n'ont jamais été commandés ;
-- tout autre produit de ce rayon passe à l'épicerie bio (rien n'est perdu).
DELETE FROM "Product" p
WHERE p."id" IN ('demo-mangues-kent', 'demo-panier-legumes')
  AND NOT EXISTS (SELECT 1 FROM "OrderItem" oi WHERE oi."productId" = p."id");
UPDATE "Product" SET "category" = 'epicerie-bio', "updatedAt" = now()
WHERE "category" = 'fruits-legumes';

-- Rayons enregistrés en base (si le back-office les a déjà créés).
DELETE FROM "Category" WHERE "slug" IN ('fruits-legumes', 'tisanes-plantes');
UPDATE "Category"
SET "description" = 'Bissap, bouye (pain de singe), gingembre, kinkéliba : jus, boissons et tisanes naturels, sans colorant ni conservateur.'
WHERE "slug" = 'jus-boissons' AND "description" LIKE 'Bissap, bouye (pain de singe), gingembre, ditakh%';
