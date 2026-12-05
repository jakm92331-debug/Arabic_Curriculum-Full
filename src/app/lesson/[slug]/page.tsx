import Link from "next/link";
import { notFound } from "next/navigation";
import type { Metadata } from "next";
import LessonView, { type LessonViewData } from "@/components/lesson-view";
import { SiteFooter, SiteHeader } from "@/components/site-chrome";
import { FloatingWhatsApp, WhatsAppContactCard } from "@/components/whatsapp";
import { curriculum, getLessonBySlug } from "@/lib/content";
import { assetPath, decodeParam, linesOf } from "@/lib/site";

export function generateStaticParams() {
  return curriculum.lessons.map((lesson) => ({ slug: lesson.slug }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const lesson = getLessonBySlug(decodeParam(slug));
  if (!lesson) return { title: "درس غير موجود" };
  return {
    title: `${lesson.core.title} — ${lesson.core.gradeSlug === "grade-6" ? "الصف السادس" : "الصف الخامس"}`,
    description:
      lesson.core.subtitle ||
      `شرح مفصّل لدرس ${lesson.core.title} مع القواعد والإملاء والإعرابات والتمارين.`,
  };
}

export default async function LessonPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const lesson = getLessonBySlug(decodeParam(slug));
  if (!lesson) notFound();

  const { core } = lesson;
  const gradeName = curriculum.grades.find((grade) => grade.slug === core.gradeSlug)?.name ?? "";
  const gradeAccent = curriculum.grades.find((grade) => grade.slug === core.gradeSlug)?.accent ?? "violet";
  const semesterName =
    curriculum.semesters.find(
      (semester) => semester.gradeSlug === core.gradeSlug && semester.slug === core.semesterSlug,
    )?.name ?? "";

  const view: LessonViewData = {
    slug: core.slug,
    title: core.title,
    subtitle: core.subtitle,
    intro: core.intro,
    objectives: linesOf(core.objectives),
    isPoem: core.isPoem,
    lessonType: core.lessonType,
    unitTitle: core.unitTitle,
    gradeName,
    gradeSlug: core.gradeSlug,
    semesterName,
    semesterSlug: core.semesterSlug,
    focusGrammar: core.focusGrammar,
    focusDictation: core.focusDictation,
    accent: gradeAccent,
    images: core.images
      .map((image) => ({ src: assetPath(image.url), caption: image.caption }))
      .filter((image) => image.src.length > 0),
    blocks: core.blocks.map((block) => ({
      kind: block.kind,
      title: block.title,
      body: block.body,
      lines: linesOf(block.body),
    })),
    vocab: core.vocab.map((item) => ({
      word: item.word,
      meaning: item.meaning,
      example: item.example,
    })),
    grammar: core.grammar.map((section) => ({
      title: section.title,
      category: section.category,
      ruleText: section.ruleText,
      steps: linesOf(section.steps),
      notes: section.notes,
      examples: section.examples.map((example) => ({
        sentence: example.sentence,
        analysis: example.analysis,
      })),
    })),
    dictation: core.dictation.map((section) => ({
      title: section.title,
      category: section.category,
      ruleText: section.ruleText,
      notes: section.notes,
      examples: section.examples.map((example) => ({
        label: example.label,
        sentence: example.sentence,
        explanation: example.explanation,
      })),
    })),
    verses: core.verses.map((verse) => ({
      order: verse.order,
      verseText: verse.verseText,
      explanation: verse.explanation,
      glossary: verse.glossary,
      imagery: verse.imagery,
    })),
    irab: core.irab.map((sentence) => ({
      sentence: sentence.sentence,
      source: sentence.source,
      note: sentence.note,
      verseId: sentence.verseId,
      words: sentence.words.map((word) => ({ word: word.word, irab: word.irab })),
    })),
    versesRaw: core.verses.map((verse, index) => ({
      id: index + 1,
      order: verse.order,
      verseText: verse.verseText,
    })),
    exercises: core.exercises.map((exercise) => ({
      title: exercise.title,
      section: exercise.section,
      prompt: exercise.prompt,
      items: exercise.items.map((item) => ({ question: item.question, answer: item.answer })),
    })),
    navigation: lesson.navigation,
  };

  const stats = [
    { label: "كتل شرح", value: core.blocks.length, icon: "📖" },
    { label: "مفردات", value: core.vocab.length, icon: "🔤" },
    { label: "قواعد", value: core.grammar.length, icon: "🧩" },
    { label: "إملاء", value: core.dictation.length, icon: "✍️" },
    { label: "إعرابات", value: core.irab.length, icon: "🔍" },
    { label: "تمارين", value: core.exercises.length, icon: "🎯" },
  ].filter((stat) => stat.value > 0);

  return (
    <div className="flex min-h-screen flex-col">
      <SiteHeader />

      <main className="flex-1">
        {/* رأس الدرس */}
        <section className="relative overflow-hidden">
          <div className="absolute inset-0 bg-gradient-to-l from-violet-700 via-indigo-700 to-teal-600" />
          <div className="pattern-arabic absolute inset-0 opacity-40" aria-hidden="true" />
          <div className="relative mx-auto max-w-5xl px-4 py-10 text-white sm:px-6">
            <nav className="mb-4 flex flex-wrap items-center gap-2 text-xs font-bold text-white/80">
              <Link href="/" className="hover:text-white">الرئيسية</Link>
              <span>/</span>
              <Link href={`/grade/${core.gradeSlug}`} className="hover:text-white">{gradeName}</Link>
              <span>/</span>
              <Link href={`/grade/${core.gradeSlug}/${core.semesterSlug}`} className="hover:text-white">
                {semesterName}
              </Link>
              <span>/</span>
              <span className="text-white">{core.title}</span>
            </nav>

            <div className="flex flex-wrap items-center gap-2 text-[11px] font-bold">
              {core.unitTitle && (
                <span className="rounded-full bg-white/20 px-3 py-1">🗂️ {core.unitTitle}</span>
              )}
              <span className="rounded-full bg-white/20 px-3 py-1">{core.lessonType}</span>
              {core.isPoem && (
                <span className="rounded-full bg-amber-300 px-3 py-1 text-amber-900">🎼 قصيدة — إعراب كامل</span>
              )}
              <span className="rounded-full bg-white/20 px-3 py-1">
                الدرس {lesson.navigation.position} من {lesson.navigation.total}
              </span>
            </div>

            <h1 className="mt-4 text-3xl font-black leading-[1.6] sm:text-4xl">{core.title}</h1>
            {core.subtitle && <p className="mt-2 max-w-3xl text-sm leading-8 text-white/85">{core.subtitle}</p>}

            {stats.length > 0 && (
              <div className="mt-5 flex flex-wrap gap-2">
                {stats.map((stat) => (
                  <span key={stat.label} className="flex items-center gap-1.5 rounded-xl bg-white/15 px-3 py-2 text-xs font-bold ring-1 ring-white/20">
                    <span aria-hidden="true">{stat.icon}</span>
                    {stat.value} {stat.label}
                  </span>
                ))}
              </div>
            )}

            <p className="mt-5 text-xs font-semibold text-white/80">
              💡 تبويبات هذا الدرس: شرح مفصّل، مفردات، قواعد، إملاء
              {core.isPoem ? "، شرح الأبيات، إعراب القصيدة كاملة" : "، إعرابات مختارة"}، وتمارين بحلول مخفية.
            </p>
          </div>
          <div className="ornament-divider mx-auto max-w-5xl" />
        </section>

        <div className="mx-auto max-w-5xl px-4 py-8 sm:px-6">
          <LessonView lesson={view} />

          {/* بطاقة التواصل داخل الدرس */}
          <div className="mt-12">
            <WhatsAppContactCard note="مشكلة في فهم نقطة؟ اسأل مباشرة" />
          </div>
        </div>
      </main>

      <FloatingWhatsApp />
      <SiteFooter />
    </div>
  );
}
