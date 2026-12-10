import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Продажи — Avenue Sales Audit",
  description: "Аналитическая витрина продаж клининговой компании «Авеню»",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="ru"><body>{children}</body></html>;
}
