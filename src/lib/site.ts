export const CONTACT = {
  name: "المهندس سومر شاهين",
  phone: "0930215022",
  whatsapp: "963930215022",
  message:
    "مرحباً أستاذ سومر، أتصل بك من منصة منهاج اللغة العربية للصفين الخامس والسادس، ولدي سؤال:",
};

export function whatsappLink(message?: string) {
  const text = encodeURIComponent(message ?? CONTACT.message);
  return `https://wa.me/${CONTACT.whatsapp}?text=${text}`;
}

export type Accent = "violet" | "teal" | "amber" | "rose" | "sky";

type AccentTheme = {
  label: string;
  gradient: string;
  soft: string;
  ring: string;
  text: string;
  chip: string;
  glow: string;
  icon: string;
};

export const ACCENTS: Record<Accent, AccentTheme> = {
  violet: {
    label: "بنفسجي",
    gradient: "from-violet-600 via-purple-600 to-fuchsia-600",
    soft: "from-violet-50 to-purple-50",
    ring: "ring-violet-200",
    text: "text-violet-700",
    chip: "bg-violet-100 text-violet-800",
    glow: "shadow-violet-500/25",
    icon: "📘",
  },
  teal: {
    label: "أخضر مائي",
    gradient: "from-teal-500 via-emerald-500 to-cyan-500",
    soft: "from-teal-50 to-emerald-50",
    ring: "ring-teal-200",
    text: "text-teal-700",
    chip: "bg-teal-100 text-teal-800",
    glow: "shadow-emerald-500/25",
    icon: "📗",
  },
  amber: {
    label: "ذهبي",
    gradient: "from-amber-500 via-orange-500 to-rose-500",
    soft: "from-amber-50 to-orange-50",
    ring: "ring-amber-200",
    text: "text-amber-700",
    chip: "bg-amber-100 text-amber-900",
    glow: "shadow-amber-500/25",
    icon: "📙",
  },
  rose: {
    label: "وردي",
    gradient: "from-rose-500 via-pink-500 to-fuchsia-500",
    soft: "from-rose-50 to-pink-50",
    ring: "ring-rose-200",
    text: "text-rose-700",
    chip: "bg-rose-100 text-rose-800",
    glow: "shadow-rose-500/25",
    icon: "📕",
  },
  sky: {
    label: "سماوي",
    gradient: "from-sky-500 via-blue-500 to-indigo-500",
    soft: "from-sky-50 to-blue-50",
    ring: "ring-sky-200",
    text: "text-sky-700",
    chip: "bg-sky-100 text-sky-800",
    glow: "shadow-sky-500/25",
    icon: "🔵",
  },
};

/** المسار الأساسي للموقع (اسم المستودع على GitHub Pages) — يُضاف إلى كل ملف في public */
export function assetPath(path: string): string {
  if (!path) return path;
  if (/^(https?:)?\/\//i.test(path) || path.startsWith("data:")) return path;
  const base = process.env.GITHUB_ACTIONS === "true"
    ? `/${process.env.GITHUB_REPOSITORY?.split("/")[1] ?? ""}`
    : "";
  return `${base}${path.startsWith("/") ? path : `/${path}`}`;
}

export function accentOf(value: string | null | undefined): AccentTheme {
  const key = (value ?? "violet") as Accent;
  return ACCENTS[key] ?? ACCENTS.violet;
}

/** فكّ ترميز معاملات المسار (المسارات العربية تصل مُشفّرة في صفحات App Router) */
export function decodeParam(value: string): string {
  try {
    const decoded = decodeURIComponent(value);
    return decoded.includes("%") ? value : decoded;
  } catch {
    return value;
  }
}

/** تحويل نص متعدد الأسطر إلى فقرات/عناصر */
export function linesOf(value: string | null | undefined): string[] {
  if (!value) return [];
  return value
    .split(/\r?\n|؛\s*/u)
    .map((line) => line.trim())
    .filter(Boolean);
}
