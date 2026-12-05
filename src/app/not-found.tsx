import Link from "next/link";
import { SiteFooter, SiteHeader } from "@/components/site-chrome";
import { FloatingWhatsApp } from "@/components/whatsapp";

export default function NotFound() {
  return (
    <div className="flex min-h-screen flex-col">
      <SiteHeader />
      <main className="grid flex-1 place-items-center px-4 py-20">
        <div className="card-soft max-w-lg rounded-[2rem] p-10 text-center">
          <span className="text-6xl">🧭</span>
          <h1 className="mt-4 text-3xl font-black text-slate-900">الصفحة غير موجودة</h1>
          <p className="mt-3 text-sm leading-8 text-slate-600">
            يبدو أن الرابط الذي تبحث عنه غير متوفر. عُد إلى الصفحة الرئيسية واختر صفّك وفصلك.
          </p>
          <div className="mt-6 flex flex-wrap justify-center gap-3">
            <Link
              href="/"
              className="rounded-2xl bg-gradient-to-l from-violet-600 to-fuchsia-600 px-5 py-3 font-extrabold text-white shadow-lg shadow-violet-500/30"
            >
              الصفحة الرئيسية
            </Link>
            <Link
              href="/grade/grade-5"
              className="rounded-2xl bg-white px-5 py-3 font-extrabold text-violet-700 ring-1 ring-violet-200"
            >
              الصف الخامس
            </Link>
            <Link
              href="/grade/grade-6"
              className="rounded-2xl bg-white px-5 py-3 font-extrabold text-teal-700 ring-1 ring-teal-200"
            >
              الصف السادس
            </Link>
          </div>
        </div>
      </main>
      <FloatingWhatsApp />
      <SiteFooter />
    </div>
  );
}
