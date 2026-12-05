import Link from "next/link";
import { notFound } from "next/navigation";
import type { Metadata } from "next";
import { SiteFooter, SiteHeader } from "@/components/site-chrome";
import { FloatingWhatsApp, WhatsAppContactCard } from "@/components/whatsapp";
import { curriculum, getGradeBySlug, getLessonCards, getSemestersForGrade } from "@/lib/content";
import { accentOf, decodeParam } from "@/lib/site";

export function generateStaticParams() {
  return curriculum.grades.map((grade) => ({ grade: grade.slug }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ grade: string }>;
}): Promise<Metadata> {
  const { grade: gradeSlug } = await params;
  const grade = getGradeBySlug(decodeParam(gradeSlug));
  if (!grade) return { title: "صف غير موجود" };
  return {
    title: grade.name,
    description: grade.description,
  };
}

const SEMESTER_ART = [
  {
    badge: "🍂",
    gradient: "from-amber-400 via-orange-500 to-rose-500",
    hint: "وحدات الفصل الأول مع قواعده وإملائه",
  },
  {
    badge: "🌿",
    gradient: "from-emerald-400 via-teal-500 to-cyan-500",
    hint: "وحدات الفصل الثاني مع قواعده وإملائه",
  },
];

export default async function GradePage({ params }: { params: Promise<{ grade: string }> }) {
  const { grade: gradeSlug } = await params;
  const grade = getGradeBySlug(decodeParam(gradeSlug));
  if (!grade) notFound();

  const semesters = getSemestersForGrade(grade.slug);
  const lessonCards = semesters.map((semester) => ({
    semester,
    lessons: getLessonCards(grade.slug, semester.slug),
  }));
  const accent = accentOf(grade.accent);

  return (
    <div className="flex min-h-screen flex-col">
      <SiteHeader />

      <main className="flex-1">
        <section className="relative overflow-hidden">
          <div className={`absolute inset-0 bg-gradient-to-l ${accent.gradient} opacity-95`} />
          <div className="pattern-arabic absolute inset-0 opacity-40" aria-hidden="true" />
          <div className="relative mx-auto max-w-7xl px-4 py-12 text-white sm:px-6">
            <nav className="mb-4 flex items-center gap-2 text-xs font-bold text-white/80">
              <Link href="/" className="hover:text-white">
                الرئيسية
              </Link>
              <span>/</span>
              <span>{grade.name}</span>
            </nav>
            <div className="flex flex-wrap items-center gap-4">
              <span className="grid h-16 w-16 place-items-center rounded-2xl bg-white/20 text-3xl ring-1 ring-white/30">
                {accent.icon}
              </span>
              <div>
                <h1 className="text-3xl font-black sm:text-4xl">{grade.name}</h1>
                <p className="mt-1 max-w-2xl text-sm leading-7 text-white/85">{grade.description}</p>
              </div>
            </div>
          </div>
        </section>

        <section className="mx-auto max-w-7xl px-4 py-12 sm:px-6">
          <h2 className="mb-8 text-center text-2xl font-black text-slate-900">اختر الفصل الدراسي</h2>
          <div className="grid gap-8 lg:grid-cols-2">
            {lessonCards.map(({ semester, lessons }, index) => {
              const art = SEMESTER_ART[index] ?? SEMESTER_ART[0];
              return (
                <div key={semester.slug} className="card-soft relative overflow-hidden rounded-[2rem] p-6">
                  <div className={`absolute inset-x-0 top-0 h-1.5 bg-gradient-to-l ${art.gradient}`} />
                  <Link href={`/grade/${grade.slug}/${semester.slug}`} className="group block">
                    <div className="flex items-start justify-between gap-4">
                      <div className="flex items-center gap-4">
                        <span className={`grid h-14 w-14 place-items-center rounded-2xl bg-gradient-to-br ${art.gradient} text-2xl text-white shadow-lg`}>
                          {art.badge}
                        </span>
                        <div>
                          <h3 className="text-2xl font-black text-slate-900 group-hover:text-violet-700">
                            {semester.name}
                          </h3>
                          <p className="text-xs font-bold text-slate-500">{art.hint}</p>
                        </div>
                      </div>
                      <span className="rounded-full bg-slate-100 px-3 py-1 text-xs font-extrabold text-slate-700">
                        {semester.lessonCount} درس
                      </span>
                    </div>
                    <p className="mt-4 text-sm leading-7 text-slate-600">{semester.description}</p>
                    <div className="mt-4 flex flex-wrap gap-2 text-[11px] font-bold">
                      <span className="rounded-full bg-teal-100 px-3 py-1 text-teal-800">
                        {semester.unitCount} وحدة
                      </span>
                      <span className="rounded-full bg-amber-100 px-3 py-1 text-amber-800">
                        {semester.poemCount} قصيدة
                      </span>
                      <span className="rounded-full bg-violet-100 px-3 py-1 text-violet-800">قواعد وإملاء</span>
                      <span className="rounded-full bg-rose-100 px-3 py-1 text-rose-800">إعرابات</span>
                    </div>
                  </Link>

                  {lessons.length > 0 && (
                    <ul className="mt-5 space-y-2">
                      {lessons.slice(0, 4).map((lesson) => (
                        <li key={lesson.slug}>
                          <Link
                            href={`/lesson/${lesson.slug}`}
                            className="flex items-center justify-between gap-2 rounded-xl bg-white/70 px-3 py-2 text-sm font-semibold text-slate-700 transition hover:bg-violet-50 hover:text-violet-700"
                          >
                            <span className="truncate">{lesson.title}</span>
                            {lesson.isPoem && <span className="text-[10px] font-bold text-amber-600">شعر</span>}
                          </Link>
                        </li>
                      ))}
                      {lessons.length > 4 && (
                        <li className="pt-1 text-center text-xs font-bold text-violet-700">
                          <Link href={`/grade/${grade.slug}/${semester.slug}`}>
                            و{lessons.length - 4} دروس أخرى…
                          </Link>
                        </li>
                      )}
                    </ul>
                  )}

                  <Link
                    href={`/grade/${grade.slug}/${semester.slug}`}
                    className={`mt-6 flex items-center justify-center gap-2 rounded-2xl bg-gradient-to-l ${art.gradient} px-5 py-3 font-extrabold text-white shadow-lg transition hover:-translate-y-0.5`}
                  >
                    افتح {semester.name} <span aria-hidden="true">←</span>
                  </Link>
                </div>
              );
            })}
          </div>
        </section>

        <section className="mx-auto max-w-5xl px-4 pb-16 sm:px-6">
          <WhatsAppContactCard note="متابعة الطالب" />
        </section>
      </main>

      <FloatingWhatsApp />
      <SiteFooter />
    </div>
  );
}
