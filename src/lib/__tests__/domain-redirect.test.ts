import { test } from "node:test";
import assert from "node:assert/strict";
import { legacyRedirect } from "../domain-redirect";

test("Bio-savane : pas de redirection tant que le domaine n'est pas en service", () => {
  assert.equal(legacyRedirect("biosavane.vercel.app", "GET", "/produits/miel", "?ref=awa"), null);
  assert.equal(legacyRedirect("www.biosavane.sn", "GET", "/", ""), null);
});
