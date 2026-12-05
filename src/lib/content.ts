import raw from "@/content/curriculum.json";

/* =====================================================================
   طبقة المحتوى الثابتة — لا قاعدة بيانات ولا خادم ولا تسجيل دخول.
   كل محتوى المنصة (الصفوف، الفصول، الوحدات، الدروس، القواعد، الإملاء،
   الإعرابات، الأبيات، التمارين) محفوظ في src/content/curriculum.json
   ويُبنى موقعاً ثابتاً بالكامل على GitHub Pages.
   ===================================================================== */

export type GradeRow = {
  slug: string;
  name: string;
  shortName: string;
  orderIndex: number;
  accent: string;
  description: string;
};

export type SemesterRow = {
  gradeSlug: string;
  slug: string;
  name: string;
  orderIndex: number;
  description: string;
};

export type UnitRow = {
  gradeSlug: string;
  semesterSlug: string;
  title: string;
  orderIndex: number;
  description: string;
};

export type LessonRow = {
  gradeSlug: string;
  semesterSlug: string;
  unitTitle: string | null;
  slug: string;
  title: string;
  subtitle: string;
  orderIndex: number;
  isPoem: boolean;
  lessonType: string;
  intro: string;
  objectives: string;
  focusGrammar: string;
  focusDictation: string;
  coverUrl: string | null;
  images: { url: string; caption: string }[];
  blocks: { kind: string; title: string; body: string }[];
  vocab: { word: string; meaning: string; example: string }[];
  grammar: {
    title: string;
    category: string;
    ruleText: string;
    steps: string;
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
  verses: {
    order: number;
    verseText: string;
    explanation: string;
    glossary: string;
    imagery: string;
  }[];
  irab: {
    verseId: number | null;
    sentence: string;
    source: string;
    note: string;
    order: number;
    words: { word: string; irab: string }[];
  }[];
  exercises: {
    title: string;
    section: string;
    prompt: string;
    items: { question: string; answer: string }[];
  }[];
};

type Curriculum = {
  grades: GradeRow[];
  semesters: SemesterRow[];
  units: UnitRow[];
  lessons: LessonRow[];
};

export const curriculum = raw as unknown as Curriculum;

export type GradeCard = GradeRow & {
  lessonCount: number;
  semesterCount: number;
};

export function getGradeCards(): GradeCard[] {
  return curriculum.grades.map((grade) => ({
    ...grade,
    lessonCount: curriculum.lessons.filter((lesson) => lesson.gradeSlug === grade.slug).length,
    semesterCount: curriculum.semesters.filter((semester) => semester.gradeSlug === grade.slug).length,
  }));
}

export function getGradeBySlug(slug: string): GradeRow | null {
  return curriculum.grades.find((grade) => grade.slug === slug) ?? null;
}

export type SemesterCard = SemesterRow & {
  lessonCount: number;
  unitCount: number;
  poemCount: number;
};

export function getSemestersForGrade(gradeSlug: string): SemesterCard[] {
  return curriculum.semesters
    .filter((semester) => semester.gradeSlug === gradeSlug)
    .sort((a, b) => a.orderIndex - b.orderIndex)
    .map((semester) => {
      const lessons = curriculum.lessons.filter(
        (lesson) => lesson.gradeSlug === gradeSlug && lesson.semesterSlug === semester.slug,
      );
      return {
        ...semester,
        lessonCount: lessons.length,
        poemCount: lessons.filter((lesson) => lesson.isPoem).length,
        unitCount: curriculum.units.filter(
          (unit) => unit.gradeSlug === gradeSlug && unit.semesterSlug === semester.slug,
        ).length,
      };
    });
}

export function getSemesterBySlugs(gradeSlug: string, semesterSlug: string) {
  const grade = getGradeBySlug(gradeSlug);
  const semester = curriculum.semesters.find(
    (row) => row.gradeSlug === gradeSlug && row.slug === semesterSlug,
  );
  if (!grade || !semester) return null;
  return { grade, semester };
}

export type LessonCardRow = {
  slug: string;
  title: string;
  subtitle: string;
  isPoem: boolean;
  lessonType: string;
  orderIndex: number;
  unitTitle: string | null;
  hasGrammar: boolean;
  hasDictation: boolean;
  hasIrab: boolean;
  exerciseCount: number;
  imageCount: number;
};

export function getLessonCards(gradeSlug: string, semesterSlug: string): LessonCardRow[] {
  return getSortedLessons(gradeSlug, semesterSlug).map((lesson) => ({
    slug: lesson.slug,
    title: lesson.title,
    subtitle: lesson.subtitle,
    isPoem: lesson.isPoem,
    lessonType: lesson.lessonType,
    orderIndex: lesson.orderIndex,
    unitTitle: lesson.unitTitle,
    hasGrammar: lesson.grammar.length > 0,
    hasDictation: lesson.dictation.length > 0,
    hasIrab: lesson.irab.length > 0,
    exerciseCount: lesson.exercises.length,
    imageCount: lesson.images.length,
  }));
}

/** دروس الفصل مرتبة حسب ترتيب الوحدة ثم ترتيب الدرس */
export function getSortedLessons(gradeSlug: string, semesterSlug: string): LessonRow[] {
  const unitOrder = (title: string | null) => {
    const index = curriculum.units.findIndex(
      (unit) =>
        unit.gradeSlug === gradeSlug && unit.semesterSlug === semesterSlug && unit.title === title,
    );
    return index === -1 ? 99 : index;
  };

  return curriculum.lessons
    .filter((lesson) => lesson.gradeSlug === gradeSlug && lesson.semesterSlug === semesterSlug)
    .slice()
    .sort(
      (a, b) =>
        unitOrder(a.unitTitle) - unitOrder(b.unitTitle) || a.orderIndex - b.orderIndex,
    );
}

export function getLessonBySlug(slug: string) {
  const core = curriculum.lessons.find((lesson) => lesson.slug === slug);
  if (!core) return null;

  const siblings = getSortedLessons(core.gradeSlug, core.semesterSlug);
  const currentIndex = siblings.findIndex((lesson) => lesson.slug === slug);
  const prev = currentIndex > 0 ? siblings[currentIndex - 1] : null;
  const next = currentIndex >= 0 && currentIndex < siblings.length - 1 ? siblings[currentIndex + 1] : null;

  return {
    core,
    navigation: {
      prev: prev ? { slug: prev.slug, title: prev.title } : null,
      next: next ? { slug: next.slug, title: next.title } : null,
      position: currentIndex + 1,
      total: siblings.length,
    },
  };
}

export function getPlatformStats() {
  const lessons = curriculum.lessons;
  return {
    lessonCount: lessons.length,
    poemCount: lessons.filter((lesson) => lesson.isPoem).length,
    grammarCount: lessons.reduce((sum, lesson) => sum + lesson.grammar.length, 0),
    dictationCount: lessons.reduce((sum, lesson) => sum + lesson.dictation.length, 0),
    irabCount: lessons.reduce((sum, lesson) => sum + lesson.irab.length, 0),
    exerciseCount: lessons.reduce((sum, lesson) => sum + lesson.exercises.length, 0),
    gradeCount: curriculum.grades.length,
    verseCount: lessons.reduce((sum, lesson) => sum + lesson.verses.length, 0),
    vocabCount: lessons.reduce((sum, lesson) => sum + lesson.vocab.length, 0),
  };
}

/** أحدث الدروس — الأحدث هو آخر درس أُضيف إلى المنهاج */
export function getRecentLessons(limit = 6) {
  return curriculum.lessons.slice(-limit).reverse().map((lesson) => ({
    slug: lesson.slug,
    title: lesson.title,
    subtitle: lesson.subtitle,
    isPoem: lesson.isPoem,
    gradeName:
      curriculum.grades.find((grade) => grade.slug === lesson.gradeSlug)?.name ?? "",
    gradeSlug: lesson.gradeSlug,
    semesterName:
      curriculum.semesters.find(
        (semester) =>
          semester.gradeSlug === lesson.gradeSlug && semester.slug === lesson.semesterSlug,
      )?.name ?? "",
  }));
}

export function getUnitsForSemester(gradeSlug: string, semesterSlug: string): UnitRow[] {
  return curriculum.units
    .filter((unit) => unit.gradeSlug === gradeSlug && unit.semesterSlug === semesterSlug)
    .sort((a, b) => a.orderIndex - b.orderIndex);
}

/* =====================================================================
   مطابقة أسماء الدروس المخطّطة في المنهاج بأسماء الدروس المضافة
   ---------------------------------------------------------------------
   كتاب المنهاج يسمّي بعض الدروس بصيغة مختلفة عن العنوان المعتمد داخل
   المنصة (مثل: «برأيي والآخر» في المنهاج و«بالرأي والرأي الآخر» في
   المنصة). لذلك نقارن الكلمات بعد تجريد التشكيل والعلامات وأدوات التعريف
   حتى تظهر علامة ✅ أمام الدرس المضاف فعلاً دون تكرار.
   ===================================================================== */
function normalizeTitle(value: string): string[] {
  const cleaned = value
    .replace(/[\u064B-\u065F\u0670\u0640]/g, "") // تشكيل وتطويل
    .replace(/[أإآٱ]/g, "ا")
    .replace(/ى/g, "ي")
    .replace(/ة/g, "ه")
    .replace(/ؤ/g, "و")
    .replace(/ئ/g, "ي")
    .replace(/[^\p{L}\p{N}\s]/gu, " ")
    .replace(/\s+/g, " ")
    .trim();

  return cleaned
    .split(" ")
    .map((word) => word.replace(/^(وال|بال|كال|فال|لل|ال|و|ب|ك|ف)/, ""))
    .filter((word) => word.length > 1);
}

/** هل عنوان درس مضاف يطابق أحد عناوين الدروس المخطّطة في الوحدة؟ */
export function titleMatchesPlanned(lessonTitle: string, plannedItem: string): boolean {
  const lessonWords = new Set(normalizeTitle(lessonTitle));
  const plannedWords = normalizeTitle(plannedItem);
  if (plannedWords.length === 0) return false;

  const shared = plannedWords.filter(
    (word) => lessonWords.has(word) && (word.length >= 3 || plannedWords.length === 1),
  );

  if (shared.length === 0) return false;
  return shared.length / plannedWords.length >= 0.5;
}
