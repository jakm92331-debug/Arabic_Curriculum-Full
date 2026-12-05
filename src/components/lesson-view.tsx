"use client";

import Link from "next/link";
import { useMemo, useState } from "react";

export type LessonViewData = {
  slug: string;
  title: string;
  subtitle: string;
  intro: string;
  objectives: string[];
  isPoem: boolean;
  lessonType: string;
  unitTitle: string | null;
  gradeName: string;
  gradeSlug: string;
  semesterName: string;
  semesterSlug: string;
  focusGrammar: string;
  focusDictation: string;
  accent: string;
  images: { src: string; caption: string }[];
  blocks: { kind: string; title: string; body: string; lines: string[] }[];
  vocab: { word: string; meaning: string; example: string }[];
  grammar: {
    title: string;
    category: string;
    ruleText: string;
    steps: string[];
    notes: string;
    examples: { sentence: string; analysis: string }[];
  }[];
  dictation: {
    title: string;
    category: string;
    ruleText: string;
    notes: string;
    examples: { label: string; sentence: string; explanation: string }[];
  }[];
  verses: { order: number; verseText: string; explanation: string; glossary: string; imagery: string }[];
  irab: {
    sentence: string;
    source: string;
    note: string;
    verseId: number | null;
    words: { word: string; irab: string }[];
  }[];
  versesRaw: { id: number; order: number; verseText: string }[];
  exercises: {
    title: string;
    section: string;
    prompt: string;
    items: { question: string; answer: string }[];
  }[];
  navigation: {
    prev: { slug: string; title: string } | null;
    next: { slug: string; title: string } | null;
    position: number;
    total: number;
  };
};

function RevealAnswer({ answer, label = "إظهار الجواب" }: { answer: string; label?: string }) {
  const [open, setOpen] = useState(false);
  return (
    <div className="mt-3">
      {!open ? (
        <button
          type="button"
          onClick={() => setOpen(true)}
          className="inline-flex items-center gap-2 rounded-xl bg-gradient-to-l from-emerald-500 to-teal-500 px-4 py-2 text-sm font-extrabold text-white shadow-md shadow-emerald-500/30 transition hover:-translate-y-0.5 active:translate-y-0"
        >
          <span aria-hidden="true">👁️</span> {label}
        </button>
      ) : (
        <div className="animate-pop rounded-2xl border-2 border-dashed border-emerald-300 bg-emerald-50/80 p-4">
          <p className="mb-1 flex items-center gap-2 text-[11px] font-black text-emerald-700">
            <span aria-hidden="true">✅</span> الجواب النموذجي
          </p>
          <p className="whitespace-pre-line text-sm leading-8 text-slate-800">{answer}</p>
          <button
            type="button"
            onClick={() => setOpen(false)}
            className="mt-3 text-[11px] font-bold text-emerald-700 underline"
          >
            إخفاء الجواب
          </button>
        </div>
      )}
    </div>
  );
}

function SectionTitle({ icon, title, hint }: { icon: string; title: string; hint?: string }) {
  return (
    <div className="mb-5 flex items-start gap-3">
      <span className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-gradient-to-br from-violet-600 to-fuchsia-600 text-xl text-white shadow-lg shadow-violet-500/30">
        {icon}
      </span>
      <div>
        <h3 className="text-xl font-black text-slate-900">{title}</h3>
        {hint && <p className="mt-0.5 text-xs font-semibold text-slate-500">{hint}</p>}
      </div>
    </div>
  );
}

function Card({ children, tone = "violet" }: { children: React.ReactNode; tone?: string }) {
  const tones: Record<string, string> = {
    violet: "border-violet-100 bg-gradient-to-br from-violet-50 to-white",
    teal: "border-teal-100 bg-gradient-to-br from-teal-50 to-white",
    amber: "border-amber-100 bg-gradient-to-br from-amber-50 to-white",
    rose: "border-rose-100 bg-gradient-to-br from-rose-50 to-white",
    sky: "border-sky-100 bg-gradient-to-br from-sky-50 to-white",
  };
  return (
    <div className={`rounded-2xl border p-5 shadow-sm ${tones[tone] ?? tones.violet}`}>{children}</div>
  );
}

function VerseLine({ children }: { children: React.ReactNode }) {
  return (
    <p className="font-poem text-center text-xl leading-[2.6] text-slate-900 sm:text-2xl">{children}</p>
  );
}

export default function LessonView({ lesson }: { lesson: LessonViewData }) {
  const tabs = useMemo(() => {
    const list: { key: string; label: string; icon: string; enabled: boolean }[] = [
      { key: "text", label: "الدرس في الكتاب", icon: "📷", enabled: lesson.images.length > 0 },
      {
        key: "explain",
        label: "الشرح المفصّل",
        icon: "📖",
        enabled: lesson.blocks.length > 0 || Boolean(lesson.intro) || lesson.objectives.length > 0,
      },
      { key: "vocab", label: "المفردات", icon: "🔤", enabled: lesson.vocab.length > 0 },
      { key: "grammar", label: "قواعد اللغة", icon: "🧩", enabled: lesson.grammar.length > 0 },
      { key: "dictation", label: "الإملاء", icon: "✍️", enabled: lesson.dictation.length > 0 },
      {
        key: "verses",
        label: "شرح الأبيات",
        icon: "🎼",
        enabled: lesson.isPoem && lesson.verses.length > 0,
      },
      { key: "irab", label: "الإعرابات", icon: "🔍", enabled: lesson.irab.length > 0 },
      { key: "exercises", label: "التمارين", icon: "🎯", enabled: lesson.exercises.length > 0 },
    ];
    return list.filter((tab) => tab.enabled);
  }, [lesson]);

  const [active, setActive] = useState(tabs[0]?.key ?? "explain");

  const irabByVerse = useMemo(() => {
    const map = new Map<number | null, typeof lesson.irab>();
    for (const item of lesson.irab) {
      const key = item.verseId ?? null;
      const current = map.get(key) ?? [];
      current.push(item);
      map.set(key, current);
    }
    return map;
  }, [lesson.irab]);

  return (
    <div className="space-y-8">
      {/* شريط التبويبات */}
      <div className="no-print sticky top-[68px] z-30 -mx-2 px-2 py-2">
        <div className="glass scrollbar-slim flex gap-2 overflow-x-auto rounded-2xl border border-white/60 p-2 shadow-lg shadow-violet-900/10">
          {tabs.map((tab) => {
            const isActive = tab.key === active;
            return (
              <button
                key={tab.key}
                type="button"
                onClick={() => setActive(tab.key)}
                className={`flex shrink-0 items-center gap-2 rounded-xl px-4 py-2.5 text-sm font-extrabold transition ${
                  isActive
                    ? "bg-gradient-to-l from-violet-600 to-fuchsia-600 text-white shadow-md shadow-violet-500/30"
                    : "bg-white/70 text-slate-600 hover:bg-violet-50 hover:text-violet-700"
                }`}
              >
                <span aria-hidden="true">{tab.icon}</span>
                {tab.label}
              </button>
            );
          })}
          <button
            type="button"
            onClick={() => window.print()}
            className="flex shrink-0 items-center gap-2 rounded-xl bg-white/70 px-4 py-2.5 text-sm font-extrabold text-slate-600 transition hover:bg-slate-100"
          >
            <span aria-hidden="true">🖨️</span> طباعة
          </button>
        </div>
      </div>

      <div className="animate-pop">
        {/* ===== الدرس في الكتاب ===== */}
        {active === "text" && (
          <section className="space-y-6">
            <SectionTitle icon="📷" title="نص الدرس كما ورد في الكتاب" hint="اضغط أي صفحة لعرضها بحجم كامل" />
            <div className="columns-1 gap-6 sm:columns-2">
              {lesson.images.map((image, index) => (
                <figure key={`${image.src}-${index}`} className="card-soft mb-6 break-inside-avoid rounded-3xl p-3">
                  <a href={image.src} target="_blank" rel="noopener noreferrer" className="block overflow-hidden rounded-2xl bg-slate-100">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img
                      src={image.src}
                      alt={image.caption || `صفحة ${index + 1} من درس ${lesson.title}`}
                      className="w-full transition duration-500 hover:scale-[1.02]"
                      loading="lazy"
                    />
                  </a>
                  {image.caption && (
                    <figcaption className="mt-2 text-center text-xs font-bold text-slate-600">
                      {image.caption}
                    </figcaption>
                  )}
                </figure>
              ))}
            </div>
          </section>
        )}

        {/* ===== الشرح المفصّل ===== */}
        {active === "explain" && (
          <section className="space-y-6">
            {lesson.objectives.length > 0 && (
              <Card tone="teal">
                <SectionTitle icon="🎯" title="أهداف الدرس" hint="ما ينبغي أن يتقنه الطالب بعد الدرس" />
                <ul className="grid gap-2 sm:grid-cols-2">
                  {lesson.objectives.map((objective, index) => (
                    <li key={index} className="flex items-start gap-2 rounded-xl bg-white/80 p-3 text-sm leading-7 text-slate-700">
                      <span className="mt-1 grid h-5 w-5 shrink-0 place-items-center rounded-full bg-teal-600 text-[10px] font-black text-white">
                        {index + 1}
                      </span>
                      {objective}
                    </li>
                  ))}
                </ul>
              </Card>
            )}

            {lesson.intro && (
              <Card tone="amber">
                <SectionTitle icon="💡" title="تمهيد" />
                <p className="text-sm leading-9 text-slate-800">{lesson.intro}</p>
              </Card>
            )}

            {lesson.blocks.map((block, index) => {
              if (block.kind === "heading") {
                return (
                  <div key={index} className="flex items-center gap-3 pt-2">
                    <span className="grid h-9 w-9 place-items-center rounded-xl bg-violet-600 text-sm font-black text-white">
                      {index + 1}
                    </span>
                    <h4 className="text-lg font-black text-violet-800">{block.title || block.body}</h4>
                    <span className="ornament-divider hidden flex-1 sm:block" />
                  </div>
                );
              }
              if (block.kind === "note") {
                return (
                  <div key={index} className="rounded-2xl border-2 border-dashed border-amber-300 bg-amber-50/70 p-5">
                    <p className="mb-1 flex items-center gap-2 text-xs font-black text-amber-700">
                      <span aria-hidden="true">⚠️</span> {block.title || "تنبيه مهم"}
                    </p>
                    <p className="text-sm leading-8 text-slate-800">{block.body}</p>
                  </div>
                );
              }
              if (block.kind === "quote") {
                return (
                  <blockquote key={index} className="verse-frame rounded-2xl p-5">
                    <p className="font-poem text-center text-lg leading-[2.4] text-slate-900 sm:text-xl">{block.body}</p>
                    {block.title && <p className="mt-2 text-center text-xs font-bold text-amber-700">{block.title}</p>}
                  </blockquote>
                );
              }
              if (block.kind === "list") {
                return (
                  <Card key={index} tone="sky">
                    {block.title && <p className="mb-3 text-base font-black text-sky-800">{block.title}</p>}
                    <ul className="space-y-2">
                      {block.lines.map((line, lineIndex) => (
                        <li key={lineIndex} className="flex items-start gap-2 text-sm leading-8 text-slate-800">
                          <span className="mt-2.5 h-2 w-2 shrink-0 rounded-full bg-sky-500" aria-hidden="true" />
                          {line}
                        </li>
                      ))}
                    </ul>
                  </Card>
                );
              }
              return (
                <Card key={index} tone="violet">
                  {block.title && <p className="mb-2 text-base font-black text-violet-800">{block.title}</p>}
                  <p className="whitespace-pre-line text-sm leading-9 text-slate-800">{block.body}</p>
                </Card>
              );
            })}

            {lesson.verses.length > 0 && !lesson.isPoem && (
              <Card tone="rose">
                <SectionTitle icon="📜" title="نص الدرس" />
                <div className="space-y-4">
                  {lesson.verses.map((verse) => (
                    <VerseLine key={verse.order}>{verse.verseText}</VerseLine>
                  ))}
                </div>
              </Card>
            )}
          </section>
        )}

        {/* ===== المفردات ===== */}
        {active === "vocab" && (
          <section className="space-y-5">
            <SectionTitle icon="🔤" title="معاني المفردات" hint="كلمة → معناها → استخدامها في جملة" />
            <div className="grid gap-4 sm:grid-cols-2">
              {lesson.vocab.map((item, index) => (
                <div key={index} className="card-soft rounded-2xl p-4">
                  <div className="flex items-center justify-between gap-3">
                    <span className="font-poem text-xl font-bold text-violet-800">{item.word}</span>
                    <span className="rounded-full bg-violet-100 px-2 py-0.5 text-[10px] font-bold text-violet-700">معنى</span>
                  </div>
                  <p className="mt-2 rounded-xl bg-gradient-to-l from-violet-50 to-white p-3 text-sm leading-8 text-slate-800">
                    {item.meaning}
                  </p>
                  {item.example && (
                    <p className="mt-2 border-r-4 border-teal-300 bg-teal-50/60 p-3 text-xs leading-7 text-teal-900">
                      <span className="font-black">في جملة: </span>
                      {item.example}
                    </p>
                  )}
                </div>
              ))}
            </div>
          </section>
        )}

        {/* ===== قواعد اللغة ===== */}
        {active === "grammar" && (
          <section className="space-y-6">
            <SectionTitle
              icon="🧩"
              title="قواعد اللغة"
              hint={lesson.focusGrammar || "القاعدة + خطوات التطبيق + شواهد محلّلة"}
            />
            {lesson.grammar.map((section, index) => (
              <div key={index} className="card-soft rounded-[1.75rem] p-6">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h4 className="text-lg font-black text-teal-800">
                    {index + 1}. {section.title}
                  </h4>
                  <span className="rounded-full bg-teal-100 px-3 py-1 text-[11px] font-extrabold text-teal-800">
                    {section.category}
                  </span>
                </div>

                {section.ruleText && (
                  <div className="mt-4 rounded-2xl border-r-4 border-teal-500 bg-teal-50/70 p-4">
                    <p className="mb-1 text-[11px] font-black text-teal-700">📌 القاعدة</p>
                    <p className="text-sm leading-9 text-slate-800">{section.ruleText}</p>
                  </div>
                )}

                {section.steps.length > 0 && (
                  <div className="mt-4 grid gap-2 sm:grid-cols-2">
                    {section.steps.map((step, stepIndex) => (
                      <div key={stepIndex} className="flex items-start gap-2 rounded-xl bg-slate-50 p-3 text-sm leading-7 text-slate-700">
                        <span className="grid h-6 w-6 shrink-0 place-items-center rounded-full bg-teal-600 text-[11px] font-black text-white">
                          {stepIndex + 1}
                        </span>
                        {step}
                      </div>
                    ))}
                  </div>
                )}

                {section.examples.length > 0 && (
                  <div className="mt-5">
                    <p className="mb-2 text-xs font-black text-slate-500">🔍 شواهد محلّلة</p>
                    <div className="space-y-3">
                      {section.examples.map((example, exampleIndex) => (
                        <div key={exampleIndex} className="rounded-2xl border border-slate-100 bg-white p-4">
                          <p className="font-poem text-lg leading-9 text-slate-900">{example.sentence}</p>
                          {example.analysis && (
                            <p className="mt-2 rounded-xl bg-violet-50 p-3 text-xs leading-7 text-violet-900">
                              {example.analysis}
                            </p>
                          )}
                        </div>
                      ))}
                    </div>
                  </div>
                )}

                {section.notes && (
                  <div className="mt-4 rounded-2xl border-2 border-dashed border-rose-300 bg-rose-50/60 p-4">
                    <p className="mb-1 flex items-center gap-2 text-[11px] font-black text-rose-700">
                      <span aria-hidden="true">⚠️</span> انتبه
                    </p>
                    <p className="text-sm leading-8 text-slate-800">{section.notes}</p>
                  </div>
                )}
              </div>
            ))}
          </section>
        )}

        {/* ===== الإملاء ===== */}
        {active === "dictation" && (
          <section className="space-y-6">
            <SectionTitle
              icon="✍️"
              title="الإملاء"
              hint={lesson.focusDictation || "القاعدة الإملائية مع أمثلة كثيرة وتوضيح سبب الكتابة"}
            />
            {lesson.dictation.map((section, index) => (
              <div key={index} className="card-soft rounded-[1.75rem] p-6">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h4 className="text-lg font-black text-amber-800">
                    {index + 1}. {section.title}
                  </h4>
                  <span className="rounded-full bg-amber-100 px-3 py-1 text-[11px] font-extrabold text-amber-900">
                    {section.category}
                  </span>
                </div>

                {section.ruleText && (
                  <div className="mt-4 rounded-2xl border-r-4 border-amber-500 bg-amber-50/70 p-4">
                    <p className="mb-1 text-[11px] font-black text-amber-700">📌 القاعدة الإملائية</p>
                    <p className="text-sm leading-9 text-slate-800">{section.ruleText}</p>
                  </div>
                )}

                {section.examples.length > 0 && (
                  <div className="mt-4 grid gap-3 sm:grid-cols-2">
                    {section.examples.map((example, exampleIndex) => (
                      <div key={exampleIndex} className="rounded-2xl border border-amber-200/70 bg-white p-4">
                        {example.label && (
                          <span className="mb-2 inline-block rounded-full bg-amber-100 px-2 py-0.5 text-[10px] font-black text-amber-800">
                            {example.label}
                          </span>
                        )}
                        <p className="font-poem text-lg leading-9 text-slate-900">{example.sentence}</p>
                        {example.explanation && (
                          <p className="mt-2 rounded-xl bg-amber-50 p-3 text-xs leading-7 text-amber-900">
                            {example.explanation}
                          </p>
                        )}
                      </div>
                    ))}
                  </div>
                )}

                {section.notes && (
                  <div className="mt-4 rounded-2xl border-2 border-dashed border-teal-300 bg-teal-50/60 p-4">
                    <p className="mb-1 flex items-center gap-2 text-[11px] font-black text-teal-700">
                      <span aria-hidden="true">💡</span> تذكّر
                    </p>
                    <p className="text-sm leading-8 text-slate-800">{section.notes}</p>
                  </div>
                )}
              </div>
            ))}
          </section>
        )}

        {/* ===== شرح الأبيات ===== */}
        {active === "verses" && lesson.isPoem && (
          <section className="space-y-6">
            <SectionTitle icon="🎼" title="شرح الأبيات" hint="كل بيت: النص ثم الشرح الكامل بأسلوب صحيح" />
            {lesson.verses.map((verse) => (
              <article key={verse.order} className="card-soft overflow-hidden rounded-[1.75rem]">
                <div className="verse-frame p-5">
                  <p className="mb-2 text-center text-[11px] font-black text-amber-700">البيت {verse.order}</p>
                  <VerseLine>{verse.verseText}</VerseLine>
                </div>
                <div className="space-y-3 p-5">
                  {verse.explanation && (
                    <div>
                      <p className="mb-1 text-[11px] font-black text-violet-700">📝 الشرح</p>
                      <p className="text-sm leading-9 text-slate-800">{verse.explanation}</p>
                    </div>
                  )}
                  {verse.glossary && (
                    <div className="rounded-2xl bg-violet-50/80 p-4">
                      <p className="mb-1 text-[11px] font-black text-violet-700">🔤 مفردات البيت</p>
                      <p className="text-sm leading-8 text-slate-800">{verse.glossary}</p>
                    </div>
                  )}
                  {verse.imagery && (
                    <div className="rounded-2xl bg-teal-50/80 p-4">
                      <p className="mb-1 text-[11px] font-black text-teal-700">🎨 المعنى الجملي والصورة الفنية</p>
                      <p className="text-sm leading-8 text-slate-800">{verse.imagery}</p>
                    </div>
                  )}
                </div>
              </article>
            ))}
          </section>
        )}

        {/* ===== الإعرابات ===== */}
        {active === "irab" && (
          <section className="space-y-6">
            <SectionTitle
              icon="🔍"
              title={lesson.isPoem ? "إعراب القصيدة كاملة" : "إعرابات مختارة"}
              hint={lesson.isPoem ? "بيتاً بيتاً مع إعراب كل كلمة" : "جمل مختارة من الدرس تُعرب كلمة كلمة"}
            />

            {lesson.isPoem && lesson.versesRaw.length > 0 && (
              <div className="space-y-8">
                {lesson.versesRaw.map((verse) => {
                  const items = irabByVerse.get(verse.id) ?? [];
                  const orphan = irabByVerse.get(null) ?? [];
                  if (items.length === 0) return null;
                  return (
                    <div key={verse.id} className="space-y-4">
                      <div className="verse-frame rounded-2xl p-4">
                        <p className="mb-1 text-center text-[11px] font-black text-amber-700">البيت {verse.order}</p>
                        <VerseLine>{verse.verseText}</VerseLine>
                      </div>
                      {items.map((item, index) => (
                        <IrabBlock key={index} sentence={item.sentence} note={item.note} words={item.words} />
                      ))}
                      {verse.order === lesson.versesRaw[lesson.versesRaw.length - 1].order &&
                        orphan.map((item, index) => (
                          <IrabBlock key={`orphan-${index}`} sentence={item.sentence} note={item.note} words={item.words} />
                        ))}
                    </div>
                  );
                })}
                {(irabByVerse.get(null) ?? []).length > 0 && lesson.versesRaw.length === 0 && (
                  <div className="space-y-4">
                    {(irabByVerse.get(null) ?? []).map((item, index) => (
                      <IrabBlock key={index} sentence={item.sentence} note={item.note} words={item.words} />
                    ))}
                  </div>
                )}
              </div>
            )}

            {!lesson.isPoem && (
              <div className="space-y-5">
                {lesson.irab.map((item, index) => (
                  <IrabBlock key={index} sentence={item.sentence} note={item.note} words={item.words} />
                ))}
              </div>
            )}
          </section>
        )}

        {/* ===== التمارين ===== */}
        {active === "exercises" && (
          <section className="space-y-6">
            <SectionTitle
              icon="🎯"
              title="التمارين"
              hint="جرّب الحل بنفسك أولاً ثم اضغط «إظهار الجواب» — الحلول مخفية حتى تطلبها"
            />
            {lesson.exercises.map((exercise, index) => (
              <div key={index} className="card-soft rounded-[1.75rem] p-6">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h4 className="text-lg font-black text-violet-800">
                    تمرين {index + 1}: {exercise.title}
                  </h4>
                  <span className="rounded-full bg-violet-100 px-3 py-1 text-[11px] font-extrabold text-violet-700">
                    {exercise.section}
                  </span>
                </div>
                {exercise.prompt && (
                  <p className="mt-3 rounded-2xl bg-violet-50/80 p-4 text-sm leading-8 text-slate-800">
                    <span className="font-black text-violet-700">المطلوب: </span>
                    {exercise.prompt}
                  </p>
                )}
                <div className="mt-4 space-y-4">
                  {exercise.items.map((item, itemIndex) => (
                    <div key={itemIndex} className="rounded-2xl border border-slate-200 bg-white p-4">
                      {item.question && (
                        <p className="text-sm font-bold leading-8 text-slate-900">
                          <span className="me-1 inline-grid h-6 w-6 place-items-center rounded-full bg-slate-900 text-[11px] font-black text-white">
                            {itemIndex + 1}
                          </span>
                          {item.question}
                        </p>
                      )}
                      <RevealAnswer answer={item.answer} />
                    </div>
                  ))}
                  {exercise.items.length === 0 && exercise.prompt && (
                    <RevealAnswer answer={exercise.prompt} label="إظهار الجواب" />
                  )}
                </div>
              </div>
            ))}
          </section>
        )}
      </div>

      {/* التنقل بين الدروس */}
      <div className="no-print mt-10 grid gap-4 sm:grid-cols-2">
        {lesson.navigation.prev ? (
          <Link href={`/lesson/${lesson.navigation.prev.slug}`} className="card-soft rounded-2xl p-4 transition hover:-translate-y-1">
            <span className="text-[11px] font-bold text-slate-500">الدرس السابق</span>
            <p className="text-sm font-black text-slate-800">{lesson.navigation.prev.title}</p>
          </Link>
        ) : (
          <div className="hidden sm:block" />
        )}
        {lesson.navigation.next ? (
          <Link href={`/lesson/${lesson.navigation.next.slug}`} className="card-soft rounded-2xl p-4 text-left transition hover:-translate-y-1">
            <span className="text-[11px] font-bold text-slate-500">الدرس التالي</span>
            <p className="text-sm font-black text-slate-800">{lesson.navigation.next.title}</p>
          </Link>
        ) : (
          <div className="hidden sm:block" />
        )}
      </div>
    </div>
  );
}

function IrabBlock({
  sentence,
  note,
  words,
}: {
  sentence: string;
  note: string;
  words: { word: string; irab: string }[];
}) {
  return (
    <div className="rounded-[1.5rem] border border-rose-100 bg-gradient-to-br from-rose-50 to-white p-5 shadow-sm">
      <p className="font-poem text-lg leading-9 text-slate-900">{sentence}</p>
      {note && <p className="mt-1 text-[11px] font-bold text-rose-700">{note}</p>}
      <div className="mt-4 overflow-x-auto">
        <table className="w-full min-w-[520px] border-collapse text-right text-sm">
          <thead>
            <tr className="bg-gradient-to-l from-rose-600 to-fuchsia-600 text-white">
              <th className="rounded-r-xl px-3 py-2 text-xs font-black">الكلمة</th>
              <th className="px-3 py-2 text-xs font-black">إعرابها</th>
            </tr>
          </thead>
          <tbody>
            {words.map((word, index) => (
              <tr key={index} className={index % 2 === 0 ? "bg-white" : "bg-rose-50/60"}>
                <td className="border-e border-rose-100 px-3 py-2 font-poem text-lg font-bold text-violet-800">
                  {word.word}
                </td>
                <td className="px-3 py-2 leading-8 text-slate-800">{word.irab}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
