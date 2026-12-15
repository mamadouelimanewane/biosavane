import { test } from "node:test";
import assert from "node:assert/strict";
import { welcomeMessage, welcomeTemplateVars } from "../whatsapp/welcome";
import { buildMetaPayload } from "../whatsapp/meta";

test("message de bienvenue : prénom, parrain, lien personnel et bouton", () => {
  const m = welcomeMessage({ name: "Awa Diop", slug: "awa-diop", sponsorName: "Fatou Ndiaye" }, "https://biosavane.vercel.app");
  assert.match(m.text, /^Bienvenue chez Bio-savane, Awa !/);
  assert.match(m.text, /équipe de Fatou Ndiaye/);
  assert.match(m.text, /https:\/\/biosavane\.vercel\.app\/c\/awa-diop/);
  assert.deepEqual(m.cta, { label: "Installer l'application", url: "https://biosavane.vercel.app/admin/installer" });
  assert.match(m.text, /Installez l'application Bio-savane .*\/admin\/installer/);
});

test("sans parrain ni lien : message cohérent et aucun lien d'activation", () => {
  const m = welcomeMessage({ name: "Moussa", slug: null, sponsorName: null }, "");
  assert.match(m.text, /revendeur officiel Bio-savane/);
  assert.doesNotMatch(m.text, /undefined|null|reset-password|token/);
});

test("modèle dédié : une variable par champ, sans retour à la ligne", () => {
  const vars = welcomeTemplateVars({ name: "Awa Diop", slug: "awa-diop", sponsorName: null }, "https://biosavane.vercel.app");
  assert.deepEqual(vars, ["Awa", "Bio-savane", "https://biosavane.vercel.app/c/awa-diop"]);
  const p = buildMetaPayload("221770000000", "texte complet", { template: "bienvenue_revendeur", templateVars: ["Awa", "Fatou\nNdiaye", "https://x.sn/c/awa"] }, "biosavane_alerte", "fr") as {
    type: string;
    template: { name: string; components: { parameters: { text: string }[] }[] };
  };
  assert.equal(p.type, "template");
  assert.equal(p.template.name, "bienvenue_revendeur");
  assert.deepEqual(p.template.components[0].parameters.map((x) => x.text), ["Awa", "Fatou Ndiaye", "https://x.sn/c/awa"]);
  // Sans variables : comportement d'origine (tout le texte dans {{1}}).
  const old = buildMetaPayload("221770000000", "Bonjour A", {}, "biosavane_alerte", "fr") as { template: { components: { parameters: unknown[] }[] } };
  assert.equal(old.template.components[0].parameters.length, 1);
});

import { installInviteMessage } from "../whatsapp/install-invite";
test("revendeur déjà inscrit : lien d'installation de l'application", () => {
  const m = installInviteMessage("Fatou Ndiaye", "https://www.biosavane.sn");
  assert.match(m.text, /^Bonjour Fatou/);
  assert.match(m.text, /https:\/\/www\.biosavane\.sn\/admin\/installer/);
  assert.deepEqual(m.cta, { label: "Installer l'application", url: "https://www.biosavane.sn/admin/installer" });
  assert.match(installInviteMessage("Ali", "https://x", "livreur").text, /espace livreur/);
});
