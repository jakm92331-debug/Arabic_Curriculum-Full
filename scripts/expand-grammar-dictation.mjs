import fs from "node:fs";
import { part1 } from "./expansions/part1.mjs";
import { part2 } from "./expansions/part2.mjs";
import { part3 } from "./expansions/part3.mjs";

/* =====================================================================
   جولة توسيع قسمي «قواعد اللغة» و«الإملاء» في كافة الدروس
   ---------------------------------------------------------------------
   • لا يُعدَّل شيء خارج هذين القسمين (لا الشرح، ولا المفردات، ولا
     الأبيات، ولا الإعرابات، ولا التمارين، ولا الصور، ولا الترتيب).
   • ترتيب الأقسام وعددها يبقى كما هو، ويُستبدل نصّ القاعدة والخطوات
     والتنبيهات وتُضاف أمثلة إضافية.
   • idempotent: تشغيله مراتٍ لا يكرّر شيئاً.
   ===================================================================== */

const expansions = { ...part1, ...part2, ...part3 };
const path = "src/content/curriculum.json";
const data = JSON.parse(fs.readFileSync(path, "utf8"));

const report = [];
let touched = 0;

const dedupe = (examples) => {
  const seen = new Set();
  return examples.filter((example) => {
    const key = `${example.sentence}||${example.analysis ?? example.explanation ?? ""}`;
    if (seen.has(key)) return false;
    seen.add(key);
    return true;
  });
};

for (const lesson of data.lessons) {
  const expansion = expansions[lesson.slug];
  if (!expansion) {
    report.push({ lesson: lesson.title, slug: lesson.slug, note: "لا توسيع (غير مطلوب)" });
    continue;
  }

  const before = {
    grammar: lesson.grammar.length,
    dictation: lesson.dictation.length,
    grammarExamples: lesson.grammar.reduce((sum, item) => sum + item.examples.length, 0),
    dictationExamples: lesson.dictation.reduce((sum, item) => sum + item.examples.length, 0),
    chars:
      lesson.grammar.reduce((sum, item) => sum + item.ruleText.length + item.notes.length, 0) +
      lesson.dictation.reduce((sum, item) => sum + item.ruleText.length + item.notes.length, 0),
  };

  /* --- قواعد اللغة: استبدال محتوى الأقسام الموجودة بالترتيب نفسه --- */
  if (expansion.grammar) {
    if (lesson.grammar.length === 0) {
      /* درس التقويم كان بلا قسم قواعد؛ يُضاف القسم بدل تركه فارغاً */
      lesson.grammar = expansion.grammar.map((next) => ({
        title: next.title,
        category: next.category,
        ruleText: next.ruleText,
        steps: next.steps,
        notes: next.notes,
        examples: dedupe(next.examples),
      }));
    } else if (expansion.grammar.length !== lesson.grammar.length) {
      throw new Error(
        `عدد أقسام القواعد لا يطابق في ${lesson.slug}: ${expansion.grammar.length} ≠ ${lesson.grammar.length}`,
      );
    }
    lesson.grammar = lesson.grammar.map((section, index) => {
      const next = expansion.grammar[index];
      return {
        title: next.title,
        category: next.category ?? section.category,
        ruleText: next.ruleText,
        steps: next.steps,
        notes: next.notes,
        examples: dedupe(next.examples),
      };
    });
  }

  /* --- الإملاء: استبدال محتوى الأقسام الموجودة بالترتيب نفسه --- */
  if (expansion.dictation) {
    if (lesson.dictation.length === 0) {
      lesson.dictation = expansion.dictation.map((next) => ({
        title: next.title,
        category: next.category,
        ruleText: next.ruleText,
        notes: next.notes,
        examples: dedupe(next.examples),
      }));
    } else if (expansion.dictation.length !== lesson.dictation.length) {
      throw new Error(
        `عدد أقسام الإملاء لا يطابق في ${lesson.slug}: ${expansion.dictation.length} ≠ ${lesson.dictation.length}`,
      );
    }
    lesson.dictation = lesson.dictation.map((section, index) => {
      const next = expansion.dictation[index];
      return {
        title: next.title,
        category: next.category ?? section.category,
        ruleText: next.ruleText,
        notes: next.notes,
        examples: dedupe(next.examples),
      };
    });
  }

  const after = {
    grammar: lesson.grammar.length,
    dictation: lesson.dictation.length,
    grammarExamples: lesson.grammar.reduce((sum, item) => sum + item.examples.length, 0),
    dictationExamples: lesson.dictation.reduce((sum, item) => sum + item.examples.length, 0),
    chars:
      lesson.grammar.reduce((sum, item) => sum + item.ruleText.length + item.notes.length, 0) +
      lesson.dictation.reduce((sum, item) => sum + item.ruleText.length + item.notes.length, 0),
  };

  touched += 1;
  report.push({ lesson: lesson.title, slug: lesson.slug, before, after });
}

fs.writeFileSync(path, JSON.stringify(data, null, 2) + "\n", "utf8");

console.log(`\n=== تم توسيع ${touched} درساً ===\n`);
for (const row of report) {
  if (!row.before) {
    console.log(`- ${row.lesson} (${row.slug}): ${row.note}`);
    continue;
  }
  console.log(
    `- ${row.lesson}: قواعد ${row.before.grammar}→${row.after.grammar} | ` +
      `إملاء ${row.before.dictation}→${row.after.dictation} | ` +
      `أمثلة القواعد ${row.before.grammarExamples}→${row.after.grammarExamples} | ` +
      `أمثلة الإملاء ${row.before.dictationExamples}→${row.after.dictationExamples} | ` +
      `حروف القاعدة+التنبيه ${row.before.chars}→${row.after.chars}`,
  );
}
