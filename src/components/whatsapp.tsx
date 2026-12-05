import { CONTACT, whatsappLink } from "@/lib/site";

export function WhatsAppGlyph({ className = "h-5 w-5" }: { className?: string }) {
  return (
    <svg viewBox="0 0 32 32" className={className} fill="currentColor" aria-hidden="true">
      <path d="M16.004 2.667C8.64 2.667 2.672 8.635 2.672 16c0 2.353.615 4.566 1.69 6.487L2.667 29.333l7.017-1.677a13.25 13.25 0 0 0 6.32 1.577c7.365 0 13.33-5.968 13.33-13.233 0-7.365-5.965-13.333-13.33-13.333zm0 24.266c-2.03 0-3.936-.57-5.55-1.56l-.398-.236-4.13.987.99-4.03-.257-.41a10.99 10.99 0 0 1-1.683-5.684c0-6.098 4.96-11.056 11.078-11.056 6.098 0 11.057 4.958 11.057 11.056 0 6.118-4.96 11.076-11.057 11.076z" />
      <path d="M12.11 9.6c-.278-.63-.5-.645-.9-.66a12 12 0 0 0-.736-.02c-.48 0-1.24.18-1.89.87-.65.69-2.07 2.02-2.07 4.62s2.07 5.36 2.36 5.72c.28.37 3.9 6.05 9.55 8.24 1.31.51 2.33.81 3.13 1.03 1.31.42 2.51.36 3.45.22 1.05-.16 3.11-1.27 3.56-2.5.44-1.23.44-2.28.31-2.5-.13-.22-.48-.35-1-.61-.52-.26-3.11-1.53-3.59-1.71-.48-.17-.83-.26-1.18.26-.35.52-1.35 1.7-1.66 2.05-.3.35-.61.39-1.13.13-.52-.26-2.19-.8-4.17-2.57-1.54-1.37-2.58-3.07-2.88-3.59-.3-.52-.03-.8.22-1.05.24-.25.52-.61.78-.92.26-.3.35-.52.52-.87.17-.35.09-.65-.04-.91-.13-.26-1.16-2.85-1.61-3.9z" />
    </svg>
  );
}

/** شعار الواتساب الرسمي داخل دائرة متوهجة */
export function WhatsAppBadge({ size = 56 }: { size?: number }) {
  return (
    <span
      className="relative inline-grid place-items-center rounded-full bg-gradient-to-br from-[#25D366] to-[#128C7E] shadow-lg shadow-emerald-500/40"
      style={{ width: size, height: size }}
    >
      <span className="absolute inset-0 rounded-full bg-emerald-400/40 blur-md" aria-hidden="true" />
      <WhatsAppGlyph className={size >= 56 ? "relative h-7 w-7 text-white" : "relative h-6 w-6 text-white"} />
    </span>
  );
}

export function WhatsAppContactCard({
  variant = "hero",
  note,
}: {
  variant?: "hero" | "compact" | "footer";
  note?: string;
}) {
  const href = whatsappLink();
  const label = `${CONTACT.name} — ${CONTACT.phone}`;

  if (variant === "compact") {
    return (
      <a
        href={href}
        target="_blank"
        rel="noopener noreferrer"
        className="group inline-flex items-center gap-2 rounded-full bg-white/10 px-3 py-1.5 text-xs font-semibold text-white ring-1 ring-white/30 transition hover:bg-[#25D366] hover:ring-[#25D366]"
      >
        <span className="grid h-6 w-6 place-items-center rounded-full bg-[#25D366] text-white transition group-hover:scale-110">
          <WhatsAppGlyph className="h-3.5 w-3.5" />
        </span>
        <span className="hidden sm:inline">{CONTACT.phone}</span>
        <span className="sm:hidden">واتساب</span>
      </a>
    );
  }

  const isFooter = variant === "footer";

  return (
    <a
      href={href}
      target="_blank"
      rel="noopener noreferrer"
      className={`group relative flex items-center gap-4 overflow-hidden rounded-3xl p-4 transition-all hover:-translate-y-1 ${
        isFooter
          ? "bg-gradient-to-l from-[#128C7E] via-[#25D366] to-emerald-400 text-white shadow-xl shadow-emerald-600/30"
          : "card-soft text-slate-900 hover:shadow-2xl"
      }`}
    >
      <span
        className="absolute -left-10 -top-10 h-32 w-32 rounded-full bg-emerald-300/30 blur-2xl transition group-hover:bg-emerald-300/50"
        aria-hidden="true"
      />
      <WhatsAppBadge size={isFooter ? 60 : 52} />
      <span className="relative flex flex-col">
        <span className={`text-xs ${isFooter ? "text-emerald-50" : "text-emerald-700"}`}>
          {note ?? "للتواصل والاستفسار"}
        </span>
        <span className="text-lg font-extrabold tracking-wide">{CONTACT.name}</span>
        <span
          className={`font-mono text-base font-bold ${
            isFooter ? "text-white" : "text-emerald-700"
          }`}
          dir="ltr"
        >
          {CONTACT.phone}
        </span>
        <span className="mt-1 inline-flex w-fit items-center gap-1 rounded-full bg-black/15 px-3 py-1 text-[11px] font-bold">
          <WhatsAppGlyph className="h-3 w-3" />
          اضغط للمراسلة على واتساب
        </span>
      </span>
    </a>
  );
}

export function FloatingWhatsApp() {
  return (
    <a
      href={whatsappLink()}
      target="_blank"
      rel="noopener noreferrer"
      className="no-print group fixed bottom-5 left-5 z-50 flex items-center gap-2 rounded-full bg-gradient-to-l from-[#128C7E] to-[#25D366] p-1.5 pe-4 text-white shadow-2xl shadow-emerald-600/40 transition hover:scale-105"
      aria-label={`مراسلة ${CONTACT.name} على واتساب`}
    >
      <span className="relative grid h-11 w-11 place-items-center rounded-full bg-white/20">
        <span className="absolute inset-0 animate-ping rounded-full bg-emerald-300/50" aria-hidden="true" />
        <WhatsAppGlyph className="relative h-6 w-6" />
      </span>
      <span className="flex flex-col leading-tight">
        <span className="text-[10px] font-semibold text-emerald-50">استفسار مباشر</span>
        <span className="font-mono text-sm font-extrabold" dir="ltr">
          {CONTACT.phone}
        </span>
      </span>
    </a>
  );
}
