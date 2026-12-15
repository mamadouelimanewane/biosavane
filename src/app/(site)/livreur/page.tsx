import { redirect } from "next/navigation";

/** Lien à partager aux livreurs (www.biosavane.sn/livreur) : application Bio-savane Livreur, à installer, puis inscription. */
export default function LivreurEntryPage() {
  redirect("/admin/livreur");
}
