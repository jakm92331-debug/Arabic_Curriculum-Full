import type { Metadata } from "next";
import type { ReactNode } from "react";
import "./globals.css";
import { CONTACT } from "@/lib/site";

export const metadata: Metadata = {
  title: {
    default: "منصة منهاج اللغة العربية | الصفان الخامس والسادس",
    template: "%s | منصة اللغة العربية",
  },
  description:
    "منصة تعليمية تفاعلية لمنهاج اللغة العربية للصفين الخامس والسادس في سوريا: شرح مفصّل، قواعد، إملاء، إعرابات، وتمارين محلّلة. إعداد المهندس سومر شاهين.",
  keywords: [
    "اللغة العربية",
    "الصف الخامس",
    "الصف السادس",
    "منهاج سوريا",
    "قواعد",
    "إملاء",
    "إعراب",
  ],
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="ar" dir="rtl">
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link
          href="https://fonts.googleapis.com/css2?family=Cairo:wght@300;400;600;700;900&family=Amiri:ital,wght@0,400;0,700;1,400&display=swap"
          rel="stylesheet"
        />
        <meta name="theme-color" content="#6d28d9" />
        <meta name="author" content={CONTACT.name} />
      </head>
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
