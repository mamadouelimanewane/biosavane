import type { Metadata, Viewport } from "next";
import { PwaRegister } from "@/components/admin/PwaRegister";
import "../../globals.css";

export const metadata: Metadata = {
  title: "Back-office Bio-savane",
  robots: { index: false, follow: false },
  // Application installable (écran d'accueil) pour les consultants et livreurs
  manifest: "/revendeur.webmanifest",
  icons: { apple: "/icons/v2/biosavane-apple-180.png" },
  appleWebApp: { capable: true, title: "Bio-savane", statusBarStyle: "default" },
};

export const viewport: Viewport = { themeColor: "#1f5a1c" };

export default function AdminRootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="fr" className="h-full antialiased">
      <body className="min-h-full bg-cream font-sans text-foreground">
        {/* L'invite d'installation peut arriver avant le chargement de la page : on la garde pour le bouton « Installer ». */}
        <script dangerouslySetInnerHTML={{ __html: "window.addEventListener('beforeinstallprompt',function(e){e.preventDefault();window.__biosavaneInstall=e;window.dispatchEvent(new Event('biosavane-install-ready'));});" }} />
        {children}
        <PwaRegister />
      </body>
    </html>
  );
}
