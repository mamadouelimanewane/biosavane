-- Bio-savane : les cinq rayons enregistrés en base s'ils n'y sont pas encore (la page d'un rayon
-- répondait « introuvable » quand la table était vide). Un rayon déjà modifié dans l'admin est gardé.
INSERT INTO "Category" ("id", "slug", "label", "navLabel", "description", "accent", "position") VALUES
  ('rayon-epicerie-bio', 'epicerie-bio', 'Épicerie bio', 'Épicerie', 'Céréales, farines, miel, épices et produits du terroir, cultivés sans pesticides de synthèse.', 'navy', 0),
  ('rayon-huiles-beurres', 'huiles-beurres', 'Huiles & beurres végétaux', 'Huiles & beurres', 'Karité, baobab, coco, moringa : huiles et beurres purs, pressés à froid, pour la cuisine et le soin.', 'navy', 1),
  ('rayon-jus-boissons', 'jus-boissons', 'Jus & boissons naturels', 'Jus & boissons', 'Bissap, bouye (pain de singe), gingembre, kinkéliba : jus, boissons et tisanes naturels, sans colorant ni conservateur.', 'rose', 2),
  ('rayon-cosmetiques-naturels', 'cosmetiques-naturels', 'Cosmétiques naturels', 'Cosmétiques', 'Savons, crèmes et soins à base d''ingrédients naturels et biologiques, pour le visage, le corps et les cheveux.', 'rose', 3),
  ('rayon-complement-alimentaire', 'complement-alimentaire', 'Compléments naturels', 'Compléments', 'Poudres et compléments d''origine naturelle (moringa, baobab, spiruline) pour une alimentation équilibrée.', 'navy', 4)
ON CONFLICT ("slug") DO NOTHING;
