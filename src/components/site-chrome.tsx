import Link from "next/link";
import { CONTACT } from "@/lib/site";
import { WhatsAppGlyph } from "@/components/whatsapp";

const NAV = [
  { href: "/", label: "الرئيسية" },
  { href: "/grade/grade-5", label: "الصف الخامس" },
  { href: "/grade/grade-6", label: "الصف السادس" },
];

function BrandMark() {
  return (
    <span className="relative grid h-11 w-11 place-items-center rounded-2xl bg-gradient-to-br from-violet-600 via-fuchsia-600 to-amber-500 text-white shadow-lg shadow-violet-600/30">
      <span className="font-poem text-2xl font-bold leading-none">ض</span>
      <span className="absolute -bottom-1 -left-1 grid h-4 w-4 place-items-center rounded-full bg-white text-[9px] font-black text-violet-700">
        ٥٦
      </span>
    </span>
  );
}

export function SiteHeader() {
  return (
    <header className="no-print sticky top-0 z-40 border-b border-white/10 bg-gradient-to-l from-violet-700 via-indigo-700 to-teal-600 text-white shadow-lg shadow-violet-900/20">
      <div className="mx-auto flex max-w-7xl flex-wrap items-center gap-3 px-4 py-3 sm:px-6">
        <Link href="/" className="flex items-center gap-3">
          <BrandMark />
          <span className="flex flex-col leading-tight">
            <span className="text-lg font-extrabold">منصة اللغة العربية</span>
            <span className="text-[11px] font-semibold text-violet-100/90">
              الصفان الخامس والسادس — منهاج سوريا
            </span>
          </span>
        </Link>

        <nav className="order-3 flex w-full flex-wrap items-center gap-1.5 sm:order-2 sm:w-auto sm:ms-auto">
          {NAV.map((item) => (
            <Link
              key={item.href}
              href={item.href}
              className="rounded-full px-3 py-1.5 text-sm font-semibold text-white/90 transition hover:bg-white/15 hover:text-white"
            >
              {item.label}
            </Link>
          ))}
        </nav>

        <a
          href={`https://wa.me/${CONTACT.whatsapp}`}
          target="_blank"
          rel="noopener noreferrer"
          className="order-2 flex items-center gap-2 rounded-full bg-white/15 px-3 py-2 text-sm font-bold text-white ring-1 ring-white/25 transition hover:bg-[#25D366] hover:ring-[#25D366] sm:order-3"
        >
          <span className="grid h-7 w-7 place-items-center rounded-full bg-[#25D366]">
            <WhatsAppGlyph className="h-4 w-4" />
          </span>
          <span className="hidden xs:inline">{CONTACT.name}</span>
          <span className="font-mono" dir="ltr">
            {CONTACT.phone}
          </span>
        </a>
      </div>
    </header>
  );
}

export function SiteFooter() {
  return (
    <footer className="no-print relative mt-16 overflow-hidden bg-gradient-to-l from-violet-900 via-indigo-900 to-teal-900 text-white">
      <div className="pattern-arabic absolute inset-0 opacity-40" aria-hidden="true" />
      <div className="relative mx-auto grid max-w-7xl gap-8 px-4 py-12 sm:px-6 lg:grid-cols-[1.2fr_0.8fr_1fr]">
        <div className="space-y-3">
          <div className="flex items-center gap-3">
            <BrandMark />
            <div>
              <p className="text-lg font-extrabold">منصة منهاج اللغة العربية</p>
              <p className="text-sm text-violet-200">الصفان الخامس والسادس — القطر العربي السوري</p>
            </div>
          </div>
          <p className="max-w-md text-sm leading-7 text-violet-100/85">
            شرح واسع ومفصّل لكل درس، مع عناية خاصة بقسمي قواعد اللغة والإملاء، وإعرابات دقيقة،
            وشرح بيت بيت للقصائد، وتمارين حلولها تُظهرها بضغطة زر.
          </p>
        </div>

        <div className="space-y-2 text-sm">
          <p className="mb-3 text-base font-extrabold text-amber-300">روابط سريعة</p>
          {[
            { href: "/grade/grade-5/semester-1", label: "الخامس — الفصل الأول" },
            { href: "/grade/grade-5/semester-2", label: "الخامس — الفصل الثاني" },
            { href: "/grade/grade-6/semester-1", label: "السادس — الفصل الأول" },
            { href: "/grade/grade-6/semester-2", label: "السادس — الفصل الثاني" },
          ].map((link) => (
            <Link
              key={link.href}
              href={link.href}
              className="block w-fit rounded-lg px-2 py-1 text-violet-100/85 transition hover:bg-white/10 hover:text-white"
            >
              ← {link.label}
            </Link>
          ))}
        </div>

        <a
          href={`https://wa.me/${CONTACT.whatsapp}`}
          target="_blank"
          rel="noopener noreferrer"
          className="group relative flex flex-col gap-3 overflow-hidden rounded-3xl bg-white/10 p-5 ring-1 ring-white/25 transition hover:bg-[#25D366]"
        >
          <span className="absolute -left-8 -top-8 h-28 w-28 rounded-full bg-emerald-400/30 blur-2xl" aria-hidden="true" />
          <div className="flex items-center gap-3">
            <span className="grid h-14 w-14 place-items-center rounded-full bg-[#25D366] shadow-lg shadow-emerald-500/40">
              <WhatsAppGlyph className="h-8 w-8 text-white" />
            </span>
            <div className="leading-tight">
              <p className="text-xs text-emerald-50/90">إعداد ومتابعة</p>
              <p className="text-lg font-extrabold">{CONTACT.name}</p>
              <p className="font-mono text-base font-bold" dir="ltr">
                {CONTACT.phone}
              </p>
            </div>
          </div>
          <span className="w-fit rounded-full bg-black/20 px-4 py-1.5 text-xs font-bold transition group-hover:bg-white group-hover:text-emerald-800">
            💬 راسلنا على واتساب لأي استفسار أو ملاحظة
          </span>
        </a>
      </div>

      <div className="ornament-divider relative mx-auto max-w-7xl" />
      <p className="relative py-5 text-center text-xs font-semibold text-violet-200/80">
        © {new Date().getFullYear()} جميع الحقوق محفوظة — {CONTACT.name} · منصة تعليمية غير ربحية
      </p>
    </footer>
  );
}
