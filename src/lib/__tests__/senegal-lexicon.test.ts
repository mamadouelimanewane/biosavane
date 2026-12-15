import { test } from "node:test";
import assert from "node:assert/strict";
import { asksSkinLightening, SENEGAL_LANGUAGE_GUIDE, senegalSearchTerms } from "../ai/senegal-lexicon";
import { shopSystemPrompt } from "../ai/shop-assistant";
import { whatsappSystemPrompt } from "../ai/whatsapp-sales";

test("vocabulaire sénégalais → mots du catalogue", () => {
  assert.deepEqual(senegalSearchTerms("Dama bëgg bouye bu neex pour sama jabar"), ["baobab"]);
  assert.deepEqual(senegalSearchTerms("am nga kinkeliba ?"), ["kinkéliba"]);
  assert.deepEqual(senegalSearchTerms("du nebedaye en poudre"), ["moringa"]);
  assert.deepEqual(senegalSearchTerms("lait de toilette et kaani"), ["savon", "karité"]);
  assert.deepEqual(senegalSearchTerms("un produit pour mes mèches"), ["huile"]);
  assert.deepEqual(senegalSearchTerms("un jus de jinjer"), ["gingembre"]);
  assert.deepEqual(senegalSearchTerms("un panier petit-déjeuner"), []);
});

test("demande de produit éclaircissant repérée", () => {
  assert.ok(asksSkinLightening("am nga khessal ?"));
  assert.ok(asksSkinLightening("crème pour éclaircir la peau"));
  assert.ok(!asksSkinLightening("crème hydratante visage"));
});

test("le guide couvre wolof, montants en dërëm, adresses et SMS, dans les deux conseillères", () => {
  for (const s of ["ñaari junni", "10 000", "dërëm", "Parcelles", "kmb", "Maalekum salaam", "Wave", "Tabaski", "Khessal"]) assert.ok(SENEGAL_LANGUAGE_GUIDE.includes(s), s);
  assert.ok(shopSystemPrompt().includes("ñaari junni"));
  assert.ok(whatsappSystemPrompt({ phone: "221770000000", origin: "https://www.biosavane.sn" }).includes("ñaari junni"));
});

import { REPLY_LANGUAGE_RULE, WOLOF_REPLIES } from "../ai/senegal-lexicon";

test("wolof suspendu : les conseillères comprennent le wolof mais répondent en français", () => {
  assert.equal(WOLOF_REPLIES, false);
  assert.match(REPLY_LANGUAGE_RULE, /tu réponds en français/);
  assert.ok(shopSystemPrompt().includes(REPLY_LANGUAGE_RULE));
  const wa = whatsappSystemPrompt({ phone: "221770000000", origin: "https://www.biosavane.sn" });
  assert.ok(wa.includes(REPLY_LANGUAGE_RULE));
  assert.ok(!/réponds en wolof/.test(wa));
  assert.ok(!wa.includes("en français ou en wolof"));
});
