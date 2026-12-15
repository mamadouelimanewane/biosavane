import { redirect } from "next/navigation";

/** Page héritée (parfumerie), sans objet pour Bio-savane : renvoie vers la gamme. */
export default function Page() {
  redirect("/collections");
}
