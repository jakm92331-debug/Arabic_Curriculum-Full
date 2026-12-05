import type { NextConfig } from "next";

/* =====================================================================
   إعداد النشر على GitHub Pages
   ---------------------------------------------------------------------
   • output: "export"        → بناء موقع ثابت بالكامل (بدون خادم/قاعدة بيانات)
   • basePath "/<repo>"      → روابط المستودع على GitHub Pages
   • trailingSlash: true     → كل صفحة تُصدَّر كمجلد/‏index.html
   المشروع يُبنى على المسار:
   https://<user>.github.io/Arabic_Curriculum-Full
   ===================================================================== */

const repositoryName = process.env.GITHUB_REPOSITORY?.split("/")[1];
const isGithubActions = process.env.GITHUB_ACTIONS === "true";

/** على GitHub Pages يُضاف اسم المستودع إلى المسار، وفي التطوير المحلي يبقى الجذر */
export const basePath =
  isGithubActions && repositoryName ? `/${repositoryName}` : "";

const nextConfig: NextConfig = {
  output: "export",
  trailingSlash: true,
  basePath,
  assetPrefix: basePath || undefined,
  images: { unoptimized: true },
};

export default nextConfig;
