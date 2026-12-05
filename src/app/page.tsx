import Link from "next/link";
import { SiteFooter, SiteHeader } from "@/components/site-chrome";
import { FloatingWhatsApp, WhatsAppContactCard } from "@/components/whatsapp";
import { getGradeCards, getPlatformStats, getRecentLessons } from "@/lib/content";
import { accentOf } from "@/lib/site";

const FEATURES = [
  {
    icon: "📖",
    title: "شرح واسع ومفصّل",
    text: "كل درس يُشرح بأسلوب مبسّط ومتدرّج: تمهيد، أفكار عامة، شرح فكرة فكرة، ومعانٍ دقيقة للكلمات.",
    color: "from-violet-500 to-fuchsia-500",
  },
  {
    icon: "🧩",
    title: "قواعد اللغة",
    text: "قاعدة القاعدة، خطوات تطبيقها، شواهد نحوية محلّلة، وتنبيهات على الأخطاء الشائعة.",
    color: "from-teal-500 to-emerald-500",
  },
  {
    icon: "✍️",
    title: "الإملاء",
    text: "همزتا الوصل والقطع، التنوين، التاء المربوطة والمفتوحة، وكل موضوع إملائي بأمثلة كثيرة.",
    color: "from-amber-500 to-orange-500",
  },
  {
    icon: "🔍",
    title: "إعرابات دقيقة",
    text: "جُمل مختارة من كل درس تُعرب كلمةً كلمة بإعراب كامل ودقيق، وللقصائد إعراب الأبيات كاملة.",
    color: "from-rose-500 to-pink-500",
  },
  {
    icon: "🎼",
    title: "شرح الأبيات",
    text: "في دروس القصائد: شرح كل بيت بأسلوب صحيح، مع المعنى الجملي وشرح المفردات والصور الفنية.",
    color: "from-sky-500 to-indigo-500",
  },
  {
    icon: "🎯",
    title: "تمارين بحلول مخفية",
    text: "تحت كل تمرين زر «إظهار الجواب» ليجرب الطالب بنفسه قبل الاطلاع على الحل النموذجي.",
    color: "from-purple-500 to-cyan-500",
  },
];

export default function HomePage() {
  const grades = getGradeCards();
  const stats = getPlatformStats();
  const recent = getRecentLessons(6);

  return (
    <div className="flex min-h-screen flex-col">
      <SiteHeader />

      <main className="flex-1">
        {/* Hero */}
        <section className="relative overflow-hidden">
          <div className="pattern-arabic absolute inset-0 opacity-70" aria-hidden="true" />
          <div className="absolute -top-16 right-1/4 h-56 w-56 animate-float rounded-full bg-violet-400/30 blur-3xl" aria-hidden="true" />
          <div className="absolute -bottom-10 left-1/4 h-56 w-56 animate-float rounded-full bg-teal-400/30 blur-3xl" style={{ animationDelay: "1.5s" }} aria-hidden="true" />

          <div className="relative mx-auto max-w-7xl px-4 py-14 sm:px-6 lg:py-20">
            <div className="grid items-center gap-10 lg:grid-cols-[1.35fr_0.65fr]">
              <div className="space-y-6 text-center lg:text-right">
                <span className="inline-flex items-center gap-2 rounded-full bg-white/80 px-4 py-1.5 text-xs font-bold text-violet-700 ring-1 ring-violet-200">
                  ✨ منصة تعليمية سورية — شرح لا يكتفي بالنقل بل يفهّم
                </span>
                <h1 className="text-balance text-4xl font-black leading-[1.5] text-slate-900 sm:text-5xl lg:text-6xl">
                  منهاج <span className="gradient-text">اللغة العربية</span>
                  <br />
                  للصفّين الخامس والسادس
                </h1>
                <p className="mx-auto max-w-2xl text-base leading-8 text-slate-700 lg:mx-0 lg:text-lg">
                  اختر صفّك، ثم الفصل الدراسي، وابدأ رحلة الدرس: شرح مفصّل، مفردات، قواعد اللغة،
                  الإملاء، إعرابات دقيقة، وفي القصائد شرح بيتٍ بيت — مع تمارين حلولها تظهر عند
                  الطلب.
                </p>
                <div className="flex flex-wrap items-center justify-center gap-3 lg:justify-start">
                  {grades.map((grade) => {
                    const accent = accentOf(grade.accent);
                    return (
                      <Link
                        key={grade.slug}
                        href={`/grade/${grade.slug}`}
                        className={`group relative overflow-hidden rounded-2xl bg-gradient-to-l ${accent.gradient} px-6 py-3 text-white shadow-lg ${accent.glow} transition hover:-translate-y-1`}
                      >
                        <span className="absolute inset-0 bg-white/0 transition group-hover:bg-white/10" />
                        <span className="relative flex items-center gap-2 font-extrabold">
                          <span className="text-xl">{accent.icon}</span>
                          {grade.name}
                          <span className="rounded-full bg-white/25 px-2 py-0.5 text-xs">
                            {grade.lessonCount} درس
                          </span>
                        </span>
                      </Link>
                    );
                  })}
                </div>
              </div>

              <div className="space-y-4">
                <WhatsAppContactCard note="إعداد وإشراف" />
                <div className="card-soft rounded-3xl p-5">
                  <p className="mb-3 text-sm font-extrabold text-violet-700">أرقام المنصة</p>
                  <dl className="grid grid-cols-2 gap-3 text-center text-sm">
                    {[
                      { label: "درس مشروح", value: stats.lessonCount },
                      { label: "قاعدة نحوية", value: stats.grammarCount },
                      { label: "موضوع إملائي", value: stats.dictationCount },
                      { label: "إعراب مُفصّل", value: stats.irabCount },
                    ].map((item) => (
                      <div key={item.label} className="rounded-2xl bg-gradient-to-br from-violet-50 to-teal-50 p-3">
                        <dt className="text-[11px] font-semibold text-slate-500">{item.label}</dt>
                        <dd className="text-2xl font-black text-violet-700">{item.value}</dd>
                      </div>
                    ))}
                  </dl>
                </div>
              </div>
            </div>
          </div>
          <div className="ornament-divider mx-auto max-w-7xl" />
        </section>

        {/* بطاقتا الصفين */}
        <section className="mx-auto max-w-7xl px-4 py-14 sm:px-6">
          <div className="mb-8 text-center">
            <h2 className="text-3xl font-black text-slate-900">اختر صفّك</h2>
            <p className="mt-2 text-slate-600">بطاقتان لصفّين، وضمن كل صف بطاقتان للفصلين الأول والثاني.</p>
          </div>

          <div className="grid gap-8 lg:grid-cols-2">
            {grades.map((grade) => {
              const accent = accentOf(grade.accent);
              return (
                <Link
                  key={grade.slug}
                  href={`/grade/${grade.slug}`}
                  className="group card-soft relative overflow-hidden rounded-[2rem] p-7 transition hover:-translate-y-2"
                >
                  <div className={`absolute inset-x-0 top-0 h-1.5 bg-gradient-to-l ${accent.gradient}`} />
                  <div className={`absolute -left-12 -top-12 h-40 w-40 rounded-full bg-gradient-to-br ${accent.gradient} opacity-15 blur-2xl transition group-hover:opacity-30`} aria-hidden="true" />

                  <div className="relative flex items-start justify-between gap-4">
                    <div className="flex items-center gap-4">
                      <span className={`grid h-16 w-16 place-items-center rounded-2xl bg-gradient-to-br ${accent.gradient} text-3xl text-white shadow-lg ${accent.glow}`}>
                        {accent.icon}
                      </span>
                      <div>
                        <h3 className="text-2xl font-black text-slate-900">{grade.name}</h3>
                        <p className="text-xs font-bold text-slate-500">
                          فصلان دراسيان · {grade.semesterCount} بطاقات
                        </p>
                      </div>
                    </div>
                    <span className={`rounded-full ${accent.chip} px-3 py-1 text-xs font-extrabold`}>
                      {grade.lessonCount} درس
                    </span>
                  </div>

                  <p className="relative mt-5 text-sm leading-7 text-slate-700">{grade.description}</p>

                  <div className="relative mt-6 grid grid-cols-2 gap-3 text-center text-xs font-bold">
                    <div className={`rounded-2xl bg-gradient-to-br ${accent.soft} p-3`}>
                      <span className="block text-xl font-black text-slate-900">الفصل الأول</span>
                      <span className={accent.text}>اضغط للدخول</span>
                    </div>
                    <div className={`rounded-2xl bg-gradient-to-br ${accent.soft} p-3`}>
                      <span className="block text-xl font-black text-slate-900">الفصل الثاني</span>
                      <span className={accent.text}>اضغط للدخول</span>
                    </div>
                  </div>

                  <div className="relative mt-6 flex items-center justify-between">
                    <span className="text-sm font-extrabold text-slate-800">دروس · قواعد · إملاء · إعرابات</span>
                    <span className={`inline-flex items-center gap-1 rounded-full bg-gradient-to-l ${accent.gradient} px-4 py-2 text-sm font-extrabold text-white transition group-hover:gap-3`}>
                      ابدأ الآن <span aria-hidden="true">←</span>
                    </span>
                  </div>
                </Link>
              );
            })}
          </div>
        </section>

        {/* أحدث الدروس */}
        {recent.length > 0 && (
          <section className="mx-auto max-w-7xl px-4 pb-4 sm:px-6">
            <h2 className="mb-6 text-2xl font-black text-slate-900">أحدث ما أُضيف</h2>
            <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
              {recent.map((lesson) => (
                <Link
                  key={lesson.slug}
                  href={`/lesson/${lesson.slug}`}
                  className="card-soft group rounded-3xl p-5 transition hover:-translate-y-1"
                >
                  <div className="flex items-center gap-2 text-[11px] font-bold text-slate-500">
                    <span className="rounded-full bg-violet-100 px-2 py-0.5 text-violet-700">{lesson.gradeName}</span>
                    <span className="rounded-full bg-teal-100 px-2 py-0.5 text-teal-700">{lesson.semesterName}</span>
                    {lesson.isPoem && (
                      <span className="rounded-full bg-amber-100 px-2 py-0.5 text-amber-700">قصيدة</span>
                    )}
                  </div>
                  <h3 className="mt-3 text-lg font-extrabold text-slate-900 group-hover:text-violet-700">
                    {lesson.title}
                  </h3>
                  {lesson.subtitle && <p className="mt-1 text-sm text-slate-600">{lesson.subtitle}</p>}
                </Link>
              ))}
            </div>
          </section>
        )}

        {/* الميزات */}
        <section className="mx-auto max-w-7xl px-4 py-14 sm:px-6">
          <div className="mb-8 text-center">
            <h2 className="text-3xl font-black text-slate-900">ماذا تجد داخل كل درس؟</h2>
            <p className="mt-2 text-slate-600">مبنى واحد واضح، ومحتوى غنيّ يُشرح لا يُنقل.</p>
          </div>
          <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {FEATURES.map((feature) => (
              <div key={feature.title} className="card-soft rounded-3xl p-6 transition hover:-translate-y-1">
                <span className={`grid h-12 w-12 place-items-center rounded-2xl bg-gradient-to-br ${feature.color} text-2xl text-white shadow-lg`}>
                  {feature.icon}
                </span>
                <h3 className="mt-4 text-lg font-extrabold text-slate-900">{feature.title}</h3>
                <p className="mt-2 text-sm leading-7 text-slate-600">{feature.text}</p>
              </div>
            ))}
          </div>
        </section>

        {/* دعوة الواتساب */}
        <section className="mx-auto max-w-5xl px-4 pb-16 sm:px-6">
          <div className="relative overflow-hidden rounded-[2rem] bg-gradient-to-l from-[#128C7E] via-[#25D366] to-emerald-400 p-8 text-white shadow-2xl shadow-emerald-600/30">
            <div className="pattern-arabic absolute inset-0 opacity-30" aria-hidden="true" />
            <div className="relative flex flex-col items-center gap-6 text-center md:flex-row md:text-right">
              <span className="grid h-20 w-20 shrink-0 place-items-center rounded-full bg-white/20 ring-4 ring-white/30">
                <span className="text-4xl font-black">💬</span>
              </span>
              <div className="flex-1">
                <h2 className="text-2xl font-black">سؤال؟ ملاحظة؟ درس تريد إضافته؟</h2>
                <p className="mt-2 text-sm leading-7 text-emerald-50">
                  تواصل مباشرةً مع {`المهندس سومر شاهين`} على واتساب، وسيتم إضافة الدروس الجديدة وشرحها
                  بالتفصيل.
                </p>
              </div>
              <WhatsAppContactCard variant="footer" note="تواصل مباشر" />
            </div>
          </div>
        </section>
      </main>

      <FloatingWhatsApp />
      <SiteFooter />
    </div>
  );
}
