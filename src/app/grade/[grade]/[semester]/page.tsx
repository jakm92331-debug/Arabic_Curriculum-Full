import Link from "next/link";
import { notFound } from "next/navigation";
import type { Metadata } from "next";
import { SiteFooter, SiteHeader } from "@/components/site-chrome";
import { FloatingWhatsApp, WhatsAppContactCard } from "@/components/whatsapp";
import {
  curriculum,
  getLessonCards,
  getSemesterBySlugs,
  getUnitsForSemester,
  titleMatchesPlanned,
} from "@/lib/content";
import { accentOf, assetPath, decodeParam, linesOf } from "@/lib/site";

export function generateStaticParams() {
  return curriculum.semesters.map((semester) => ({
    grade: semester.gradeSlug,
    semester: semester.slug,
  }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ grade: string; semester: string }>;
}): Promise<Metadata> {
  const { grade: gradeSlug, semester: semesterSlug } = await params;
  const data = getSemesterBySlugs(decodeParam(gradeSlug), decodeParam(semesterSlug));
  if (!data) return { title: "فصل غير موجود" };
  return {
    title: `${data.grade.name} — ${data.semester.name}`,
    description: data.semester.description,
  };
}

export default async function SemesterPage({
  params,
}: {
  params: Promise<{ grade: string; semester: string }>;
}) {
  const { grade: gradeSlug, semester: semesterSlug } = await params;
  const data = await getSemesterBySlugs(decodeParam(gradeSlug), decodeParam(semesterSlug));
  if (!data) notFound();

  const lessons = getLessonCards(data.grade.slug, data.semester.slug);
  const unitRows = getUnitsForSemester(data.grade.slug, data.semester.slug);

  const accent = accentOf(data.grade.accent);

  const unitCards = unitRows.map((unit) => {
    const planned = linesOf(unit.description);
    const unitLessons = lessons.filter((lesson) => lesson.unitTitle === unit.title);

    return {
      ...unit,
      heading: planned[0] ?? "",
      plannedLessons: planned.slice(1),
      lessons: unitLessons,
    };
  });

  /** حالة كل درس من خريطة الوحدة: مضاف فعلاً (✅) أم مخطط له (🕓) */
  const lessonState = (unitLessons: { title: string }[], item: string) =>
    unitLessons.some((lesson) => titleMatchesPlanned(lesson.title, item));

  const curriculumBoards: Record<string, { image: string; title: string; hint: string }> = {
    "grade-5/semester-1": {
      image: assetPath("/images/grade5/semester1/curriculum-index.svg"),
      title: "فهرس المنهاج — الصف الخامس / الفصل الأول",
      hint: "لوحة مرئية مرتبة للوحدات والدروس كما بدأت إضافتها داخل المنصة.",
    },
    "grade-5/semester-2": {
      image: assetPath("/images/grade5/semester2/curriculum-index.svg"),
      title: "فهرس المنهاج — الصف الخامس / الفصل الثاني",
      hint: "لوحة مرئية مرتبة للوحدات والدروس الخاصة بالفصل الثاني.",
    },
  };

  const board = curriculumBoards[`${data.grade.slug}/${data.semester.slug}`] ?? null;

  return (
    <div className="flex min-h-screen flex-col">
      <SiteHeader />

      <main className="flex-1">
        <section className="relative overflow-hidden">
          <div className={`absolute inset-0 bg-gradient-to-l ${accent.gradient} opacity-95`} />
          <div className="pattern-arabic absolute inset-0 opacity-40" aria-hidden="true" />
          <div className="relative mx-auto max-w-7xl px-4 py-12 text-white sm:px-6">
            <nav className="mb-4 flex flex-wrap items-center gap-2 text-xs font-bold text-white/80">
              <Link href="/" className="hover:text-white">
                الرئيسية
              </Link>
              <span>/</span>
              <Link href={`/grade/${data.grade.slug}`} className="hover:text-white">
                {data.grade.name}
              </Link>
              <span>/</span>
              <span>{data.semester.name}</span>
            </nav>
            <h1 className="text-3xl font-black sm:text-4xl">
              {data.grade.name} — {data.semester.name}
            </h1>
            <p className="mt-2 max-w-3xl text-sm leading-7 text-white/85">{data.semester.description}</p>
            <div className="mt-4 flex flex-wrap gap-2 text-[11px] font-bold">
              <span className="rounded-full bg-white/20 px-3 py-1">{unitCards.length} وحدات</span>
              <span className="rounded-full bg-white/20 px-3 py-1">{lessons.length} درس متاح</span>
              <span className="rounded-full bg-white/20 px-3 py-1">
                {lessons.reduce((sum, lesson) => sum + lesson.exerciseCount, 0)} تمرين
              </span>
              <span className="rounded-full bg-white/20 px-3 py-1">محتوى الدروس الفعلي فقط</span>
            </div>
          </div>
        </section>

        <section className="mx-auto max-w-7xl px-4 py-12 sm:px-6">
          {board && (
            <div className="card-soft mb-10 overflow-hidden rounded-[2rem] p-4 sm:p-6">
              <div className="mb-5 flex items-center gap-3">
                <span className={`grid h-11 w-11 place-items-center rounded-2xl bg-gradient-to-br ${accent.gradient} text-xl text-white shadow-lg ${accent.glow}`}>
                  🗺️
                </span>
                <div>
                  <h2 className="text-xl font-black text-slate-900">{board.title}</h2>
                  <p className="text-xs font-semibold text-slate-500">{board.hint}</p>
                </div>
              </div>
              <div className="overflow-hidden rounded-[1.5rem] border border-violet-100 bg-white">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={board.image} alt={board.title} className="w-full" />
              </div>
            </div>
          )}

          {unitCards.length === 0 ? (
            <div className="card-soft mx-auto max-w-2xl rounded-[2rem] p-10 text-center">
              <span className="text-5xl">📚</span>
              <h2 className="mt-4 text-2xl font-black text-slate-900">لا توجد وحدات في هذا الفصل بعد</h2>
              <p className="mt-3 text-sm leading-8 text-slate-600">
                عند إضافة محتوى الفصل ستظهر كل وحدة في بطاقة مستقلة وبداخلها دروسها المشروحة.
              </p>
            </div>
          ) : (
            <div className="grid gap-8 xl:grid-cols-2">
              {unitCards.map((unit, unitIndex) => (
                <article
                  key={`${unit.title}-${unit.orderIndex}`}
                  className="card-soft group relative overflow-hidden rounded-[2rem] p-6 transition hover:-translate-y-1.5"
                >
                  <div className={`absolute inset-x-0 top-0 h-1.5 bg-gradient-to-l ${accent.gradient}`} />
                  <div
                    className={`absolute -left-12 -top-12 h-44 w-44 rounded-full bg-gradient-to-br ${accent.gradient} opacity-15 blur-3xl transition group-hover:opacity-25`}
                    aria-hidden="true"
                  />

                  <div className="relative flex items-start justify-between gap-4">
                    <div className="flex items-center gap-4">
                      <span
                        className={`grid h-16 w-16 place-items-center rounded-2xl bg-gradient-to-br ${accent.gradient} text-2xl font-black text-white shadow-lg ${accent.glow}`}
                      >
                        {unitIndex + 1}
                      </span>
                      <div>
                        <h2 className="text-xl font-black leading-8 text-slate-900">{unit.title}</h2>
                        {unit.heading && (
                          <p className="text-xs font-bold text-slate-500">{unit.heading}</p>
                        )}
                      </div>
                    </div>
                    <span className={`shrink-0 rounded-full ${accent.chip} px-3 py-1 text-xs font-extrabold`}>
                      {unit.lessons.length === 0 ? "لا درس بعد" : unit.lessons.length === 1 ? "درس واحد" : `${unit.lessons.length} دروس`}
                    </span>
                  </div>

                  {unit.plannedLessons.length > 0 && (
                    <div className="relative mt-5 rounded-2xl bg-gradient-to-l from-white to-slate-50 p-4 ring-1 ring-slate-100">
                      <p className="mb-2 text-xs font-black text-slate-500">خريطة الدروس داخل الوحدة</p>
                      <div className="flex flex-wrap gap-2">
                        {unit.plannedLessons.map((item, index) => {
                          const published = lessonState(unit.lessons, item);
                          return (
                            <span
                              key={`${unit.title}-${index}`}
                              className={`rounded-full px-3 py-1 text-xs font-extrabold ${
                                published
                                  ? "bg-emerald-100 text-emerald-800"
                                  : "bg-slate-100 text-slate-600"
                              }`}
                            >
                              {published ? "✅" : "🕓"} {item}
                            </span>
                          );
                        })}
                      </div>
                    </div>
                  )}

                  {unit.lessons.length > 0 ? (
                    <div className="relative mt-6 space-y-4">
                      <p className="text-sm font-black text-slate-800">الدروس المتاحة الآن</p>
                      <div className="grid gap-4">
                        {unit.lessons.map((lesson) => (
                          <Link
                            key={lesson.slug}
                            href={`/lesson/${lesson.slug}`}
                            className="rounded-[1.5rem] border border-violet-100 bg-white p-5 shadow-sm transition hover:border-violet-300 hover:bg-violet-50/40"
                          >
                            <div className="flex items-start justify-between gap-3">
                              <div>
                                <div className="flex flex-wrap gap-1.5 text-[10px] font-bold">
                                  <span className={`rounded-full ${accent.chip} px-2 py-0.5`}>
                                    {lesson.lessonType}
                                  </span>
                                  {lesson.hasGrammar && (
                                    <span className="rounded-full bg-teal-100 px-2 py-0.5 text-teal-700">
                                      قواعد
                                    </span>
                                  )}
                                  {lesson.hasDictation && (
                                    <span className="rounded-full bg-amber-100 px-2 py-0.5 text-amber-800">
                                      إملاء
                                    </span>
                                  )}
                                  {lesson.hasIrab && (
                                    <span className="rounded-full bg-rose-100 px-2 py-0.5 text-rose-700">
                                      إعرابات
                                    </span>
                                  )}
                                </div>
                                <h3 className="mt-3 text-lg font-black leading-8 text-slate-900">
                                  {lesson.title}
                                </h3>
                                {lesson.subtitle && (
                                  <p className="mt-1 text-sm leading-7 text-slate-600">{lesson.subtitle}</p>
                                )}
                              </div>
                              <span className="shrink-0 rounded-full bg-violet-100 px-3 py-1 text-xs font-extrabold text-violet-700">
                                {lesson.exerciseCount} تمرين
                              </span>
                            </div>
                            <div className="mt-4 flex items-center justify-between">
                              <span className="text-xs font-bold text-slate-500">
                                شرح موسّع + حلول مخفية + إعرابات دقيقة
                              </span>
                              <span className="text-sm font-extrabold text-violet-700">افتح الدرس ←</span>
                            </div>
                          </Link>
                        ))}
                      </div>
                    </div>
                  ) : (
                    <div className="relative mt-6 rounded-[1.5rem] border border-dashed border-slate-300 bg-white/70 p-5">
                      <p className="text-sm font-black text-slate-700">لا يوجد درس منشور من هذه الوحدة بعد.</p>
                      <p className="mt-2 text-xs leading-7 text-slate-600">
                        ستظهر دروس هذه الوحدة هنا تباعاً بعد إدخال صورها وشرحها داخل المنصة.
                      </p>
                    </div>
                  )}
                </article>
              ))}
            </div>
          )}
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
