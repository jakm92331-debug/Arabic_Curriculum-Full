# منصة منهاج اللغة العربية — الصفان الخامس والسادس

موقع تعليمي **ثابت بالكامل** (بدون خادم، بدون قاعدة بيانات، بدون تسجيل دخول، بدون أي مفتاح API)
يُبنى تلقائياً بـ **GitHub Actions** ويُنشر على **GitHub Pages**.

## الرابط المباشر (Live)

```
https://jakm92331-debug.github.io/Arabic_Curriculum-Full/
```

> ملاحظة: قاعدة GitHub Pages تربط الرابط باسم المستودع، والمستودع الحالي هو
> `Arabic_Curriculum-Full`، لذلك الرابط أعلاه هو الرابط الذي يعمل فعلياً بعد النشر.
> لو أردت لاحقاً الرابط `.../Arabic-Curriculum-SY` فلا بد من إعادة تسمية المستودع إلى
> `Arabic-Curriculum-SY` من إعدادات GitHub (وسيتكيّف الموقع تلقائياً لأن اسم المستودع
> يُقرأ من `GITHUB_REPOSITORY` أثناء البناء — لا حاجة لتعديل أي كود).

## كيف يعمل النشر؟

1. كل دفعة (`push`) على الفرع `main` تُشغّل الملف `.github/workflows/deploy-pages.yml`.
2. الخطوات: `npm ci` ← `npm run build` (Next.js static export إلى `out/`) ← `touch out/.nojekyll`
   ← رفع المخرجات كـ artifact ← نشرها على GitHub Pages.
3. لا يحتاج أي إعداد إضافي غير: **Settings → Pages → Source: GitHub Actions** (مرة واحدة).

## المحتوى

كل المحتوى محفوظ في ملف واحد:

```
src/content/curriculum.json
```

ويشمل: الصفوف، الفصول، الوحدات، الدروس (الشرح، المفردات، القواعد، الإملاء، الأبيات،
الإعرابات، التمارين والحلول). الصور في `public/images/...`.

### إضافة درس جديد

1. ضع صور الدرس في `public/images/grade5/semesterX/unitY/`.
2. أضف كائن الدرس إلى مصفوفة `lessons` في `src/content/curriculum.json` بنفس بنية
   الدروس الموجودة (نفس الحقول: `blocks`, `vocab`, `grammar`, `dictation`, `verses`,
   `irab`, `exercises`, `images`).
3. إن كان الدرس ضمن وحدة مخطّطة، أضف اسمه في `description` الخاص بالوحدة داخل
   مصفوفة `units` (سطر مستقل) ليظهر ضمن «خريطة الدروس داخل الوحدة».
4. اعمل commit وادفعه إلى `main` — سيُبنى الموقع ويُنشر تلقائياً.

## التحقق محلياً

```bash
npm ci
npm run dev        # http://localhost:3000
npm run build      # ينتج مجلد out/ الجاهز للنشر
npx serve out      # معاينة النسخة الثابتة
```

## التقنيات

Next.js 16 (App Router, static export) · React 19 · Tailwind CSS 4 · TypeScript
