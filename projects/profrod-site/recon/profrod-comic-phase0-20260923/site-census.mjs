#!/usr/bin/env node
// site-census — Phase 0 recon for org#730 (read-only). One batched script, numbered
// sections. Writes census.json and recon.json next to itself; never writes into the site.
//
//   node site-census.mjs <profrod-site root> <ducktyper worktree (for playwright)>
import { createHash } from "node:crypto";
import { createRequire } from "node:module";
import { existsSync, readFileSync, readdirSync, statSync, writeFileSync } from "node:fs";
import path from "node:path";

const SITE = path.resolve(process.argv[2]);
const DT = path.resolve(process.argv[3]);
const OUT = path.dirname(new URL(import.meta.url).pathname);
const siteRequire = createRequire(path.join(SITE, "package.json"));
const dtRequire = createRequire(path.join(DT, "package.json"));
const matter = siteRequire("gray-matter");
const rel = (p) => path.relative(SITE, p);
const sha = (b) => "sha256:" + createHash("sha256").update(b).digest("hex");
const walk = (dir, pred) =>
  !existsSync(dir)
    ? []
    : readdirSync(dir).flatMap((n) => {
        const p = path.join(dir, n);
        return statSync(p).isDirectory() ? walk(p, pred) : pred(p) ? [p] : [];
      });
const lineOf = (file, re) => {
  const lines = readFileSync(file, "utf8").split("\n");
  const i = lines.findIndex((l) => re.test(l));
  return i < 0 ? null : `${rel(file)}:${i + 1}`;
};
const recon = {};

// §1 Collections (src/content.config.ts)
const cfg = path.join(SITE, "src/content.config.ts");
const cfgText = readFileSync(cfg, "utf8");
recon["1-collections"] = [...cfgText.matchAll(/const (\w+) = defineCollection\(\{\s*(?:\/\/[^\n]*\n\s*)*loader: glob\(\{\s*pattern:\s*([^\n]+?),\s*\n?\s*base:\s*"([^"]+)"/g)].map(
  (m) => ({ name: m[1], pattern: m[2].trim(), base: m[3], evidence: lineOf(cfg, new RegExp(`const ${m[1]} = defineCollection`)) }),
);

// §3 Markdown pipeline
const astroCfg = path.join(SITE, "astro.config.mjs");
recon["3-markdown"] = {
  mdxFiles: walk(path.join(SITE, "content"), (p) => p.endsWith(".mdx")).length,
  remarkPlugins: /remarkPlugins:\s*(\[[^\]]*\])/.exec(readFileSync(astroCfg, "utf8"))?.[1] ?? null,
  evidence: lineOf(astroCfg, /remarkPlugins/),
};

// Page parsing shared by §2, §4 and the census
function parsePage(file) {
  const raw = readFileSync(file, "utf8");
  const { data, content } = matter(raw);
  const lines = content.split("\n");
  const headings = [];
  let fence = null, code = 0, words = 0, directiveDepth = 0;
  const directives = {};
  const images = [];
  for (const line of lines) {
    const f = /^(\s*)(`{3,}|~{3,})/.exec(line);
    if (f) {
      if (!fence) { fence = f[2]; code++; } else if (line.trim().startsWith(fence)) fence = null;
      continue;
    }
    if (fence) continue;
    const d = /^(:{3,})([a-zA-Z][\w-]*)/.exec(line);
    if (d) { directives[d[2]] = (directives[d[2]] ?? 0) + 1; directiveDepth++; }
    else if (/^:{3,}\s*$/.test(line)) directiveDepth = Math.max(0, directiveDepth - 1);
    const h = /^(#{1,6})\s+(.*)$/.exec(line);
    if (h) headings.push({ level: h[1].length, text: h[2].trim() });
    for (const m of line.matchAll(/!\[([^\]]*)\]\(([^)\s]+)/g)) images.push({ alt: m[1], src: m[2] });
    words += (line.replace(/[#>*_`|:\-[\]()!]/g, " ").match(/[A-Za-z0-9][\w'’.-]*/g) ?? []).length;
  }
  return { data, raw, headings, codeBlocks: code, words, directives, images };
}

// §2 Course model
const courseDir = path.join(SITE, "content/courses");
const courses = readdirSync(courseDir)
  .filter((d) => !d.startsWith("_") && existsSync(path.join(courseDir, d, "_course.md")))
  .map((d) => {
    const landing = path.join(courseDir, d, "_course.md");
    const { data } = matter(readFileSync(landing, "utf8"));
    const lessonFiles = walk(path.join(courseDir, d, "lessons"), (p) => p.endsWith(".md"));
    const lessons = lessonFiles.map((p) => ({ file: rel(p), ...(({ id, moduleId, type, title }) => ({ id, moduleId, type, title }))(matter(readFileSync(p, "utf8")).data) }));
    const order = (data.modules ?? []).flatMap((m) => (m.lessonOrder ?? []).map((id) => ({ moduleId: m.id, id })));
    const ids = new Set(lessons.map((l) => l.id));
    const other = walk(path.join(courseDir, d), (p) => p.endsWith(".md") && p !== landing && !lessonFiles.includes(p)).map(rel);
    return {
      slug: data.slug, dir: rel(path.join(courseDir, d)), genre: data.genre, status: data.status ?? null,
      modules: (data.modules ?? []).length, lessons: lessons.length, orderedLessons: order.length,
      orderMissingFiles: order.filter((o) => !ids.has(o.id)).map((o) => o.id),
      lessonsNotInOrder: lessons.filter((l) => !order.some((o) => o.id === l.id)).map((l) => l.id),
      lessonTypes: lessons.reduce((a, l) => ((a[l.type] = (a[l.type] ?? 0) + 1), a), {}),
      prerequisites: data.prerequisites ?? [], otherMarkdown: other,
      order, lessonsById: Object.fromEntries(lessons.map((l) => [l.id, l])),
    };
  });
recon["2-courses"] = {
  evidence: [lineOf(cfg, /lessonOrder/), lineOf(cfg, /moduleId: NonEmptyString/)],
  model: "_course.md frontmatter modules[].lessonOrder[] orders lessons; lessons/*.md carry id/moduleId/courseSlug",
  courses: courses.map(({ order, lessonsById, ...c }) => c),
};

// §4 Images: conventions in content, and the article-media route
const allMd = walk(path.join(SITE, "content"), (p) => p.endsWith(".md") && !p.includes("/_staging/"));
const srcPrefix = {};
let altEmpty = 0, total = 0;
for (const f of allMd) for (const im of parsePage(f).images) {
  total++; if (!im.alt.trim()) altEmpty++;
  const k = im.src.startsWith("http") ? "external" : im.src.split("/").slice(0, 2).join("/");
  srcPrefix[k] = (srcPrefix[k] ?? 0) + 1;
}
recon["4-images"] = {
  markdownImages: total, emptyAlt: altEmpty, bySrcPrefix: srcPrefix,
  articleMediaRoute: lineOf(path.join(SITE, "src/lib/articleMedia.mjs"), /article-media\\\/\(/),
  articleMediaRule: "/article-media/<slug>[--figure-N].webp only; served only if the published article references it; bytes in content/article-media/",
  imgTagsInContent: allMd.filter((f) => /<img\s/.test(readFileSync(f, "utf8"))).length,
};

// §5 webp scripts, §6 build/validation, §7 deploy
const pkg = JSON.parse(readFileSync(path.join(SITE, "package.json"), "utf8"));
const mk = path.join(SITE, "Makefile");
recon["5-webp"] = {
  converter: "scripts/svg_to_webp.py (uv run), swept by `make images`; `make check-webp` gates staleness",
  evidence: [lineOf(mk, /^images: /), lineOf(mk, /^WEBP_QUALITY/), lineOf(mk, /^check-webp: /)],
  quality: { webp: /WEBP_QUALITY\s*\?=\s*(\d+)/.exec(readFileSync(mk, "utf8"))?.[1], raster: /RASTER_QUALITY\s*\?=\s*(\d+)/.exec(readFileSync(mk, "utf8"))?.[1] },
};
recon["6-build"] = Object.fromEntries(["prebuild", "build", "typecheck", "lint:ci", "test", "content:market"].map((k) => [k, pkg.scripts[k] ?? null]));
const vercel = JSON.parse(readFileSync(path.join(SITE, "vercel.json"), "utf8"));
recon["7-deploy"] = { vercelMainAutoDeploy: vercel.git?.deploymentEnabled?.main ?? "unset", buildCommand: vercel.buildCommand, publicationWindowScript: pkg.scripts["publication-window"] ?? null };

// §9 Analytics
recon["9-analytics"] = { provider: "GA4 (consent-gated)", evidence: lineOf(path.join(SITE, "ANALYTICS.md"), /Measurement ID/), readableBySeat: false, reason: "no local traffic export; GA4 needs credentials (§14 checkpoint 3)" };

// Census
const pages = [];
const push = (collection, file, type, extra = {}) => {
  const p = parsePage(file);
  const excluded = type === "excluded";
  pages.push({
    collection, file: rel(file), slug: p.data.slug ?? p.data.id ?? path.basename(path.dirname(file)), type,
    excludedReason: extra.reason ?? null, eligible: !excluded && !p.data.draft,
    draft: Boolean(p.data.draft), words: p.words, codeBlocks: p.codeBlocks,
    headings: p.headings, directives: p.directives, existingImages: p.images.length,
    persona: p.data.icp ? { source: "frontmatter:icp", value: p.data.icp } : p.data.tags?.length ? { source: "tags", value: p.data.tags } : { source: "inferred", value: null },
    course: extra.course ?? null, sourceDigest: sha(p.raw),
  });
};
for (const f of walk(path.join(SITE, "content/articles"), (p) => p.endsWith(".md"))) push("articles", f, "article");
for (const f of walk(path.join(SITE, "content/notes"), (p) => p.endsWith(".md"))) push("notes", f, "thought");
for (const c of courses) {
  push("courses", path.join(SITE, c.dir, "_course.md"), "course-landing", { course: { id: c.slug, position: 0 } });
  c.order.forEach((o, i) => {
    const l = c.lessonsById[o.id];
    if (l) push("courseLessons", path.join(SITE, l.file), l.type === "quiz" ? "excluded" : "course-unit", { course: { id: c.slug, position: i + 1, of: c.order.length, moduleId: o.moduleId }, reason: l.type === "quiz" ? "quiz lesson" : undefined });
  });
}
const excludedDirs = { book: "derived from a pinned source sha; editing breaks lineage", "book-legacy": "legacy book", videos: "listing/video metadata", stack: "tool cards", workflows: "workflow cards", study: "study-path listings", opensource: "listing", config: "config" };
for (const [d, reason] of Object.entries(excludedDirs))
  for (const f of walk(path.join(SITE, "content", d), (p) => p.endsWith(".md"))) push(d, f, "excluded", { reason });

// §4 allocation projection (defaults from #730 §4)
const alloc = (p) =>
  !p.eligible ? 0
  : p.type === "thought" ? 1
  : p.type === "article" ? (p.words < 800 ? 5 : Math.min(8, Math.max(6, 1 + p.headings.filter((h) => h.level === 2).length)))
  : p.type === "course-landing" ? 5
  : p.type === "course-unit" ? (p.words < 400 ? 2 : Math.min(5, Math.max(3, 1 + p.headings.filter((h) => h.level === 2).length)))
  : 0;
for (const p of pages) p.projectedSlides = alloc(p);
const totals = {};
for (const p of pages) {
  const t = (totals[p.type] ??= { pages: 0, eligible: 0, slides: 0, words: 0 });
  t.pages++; if (p.eligible) t.eligible++; t.slides += p.projectedSlides; t.words += p.words;
}

// §8 Content column width, measured on the built site (dist/client) at 390 and 1280
async function measure() {
  const dist = path.join(SITE, "dist/client");
  if (!existsSync(dist)) return { error: "no dist/client build" };
  const { chromium } = dtRequire("playwright");
  const browser = await chromium.launch();
  const out = { distBuiltAt: statSync(path.join(dist, "index.html")).mtime.toISOString(), samples: [] };
  const sample = (kind) => {
    const dir = path.join(dist, kind);
    return existsSync(dir) ? readdirSync(dir).filter((n) => existsSync(path.join(dir, n, "index.html"))).slice(0, 3).map((n) => `/${kind}/${n}/`) : [];
  };
  const lessonPages = walk(path.join(dist, "courses"), (p) => p.endsWith("index.html") && p.includes("/lesson/")).slice(0, 3).map((p) => "/" + path.relative(dist, path.dirname(p)) + "/");
  const urls = [...sample("articles"), ...sample("notes"), ...lessonPages];
  for (const width of [360, 390, 1280]) {
    const ctx = await browser.newContext({ viewport: { width, height: 900 } });
    const page = await ctx.newPage();
    await page.route("http://site.invalid/**", async (route) => {
      const u = new URL(route.request().url());
      let f = path.join(dist, decodeURIComponent(u.pathname));
      if (existsSync(f) && statSync(f).isDirectory()) f = path.join(f, "index.html");
      if (!existsSync(f)) return route.fulfill({ status: 404, body: "" });
      const ext = path.extname(f);
      const type = { ".html": "text/html", ".css": "text/css", ".js": "text/javascript", ".webp": "image/webp", ".svg": "image/svg+xml", ".png": "image/png", ".woff2": "font/woff2" }[ext] ?? "application/octet-stream";
      return route.fulfill({ status: 200, body: readFileSync(f), contentType: type });
    });
    await page.route(/^(?!http:\/\/site\.invalid\/).*/, (r) => r.abort());
    for (const u of urls) {
      await page.goto("http://site.invalid" + u, { waitUntil: "load" }).catch(() => {});
      const m = await page.evaluate(() => {
        const ps = [...document.querySelectorAll("main p, article p")].filter((p) => (p.textContent ?? "").trim().split(/\s+/).length > 12);
        const p = ps[0];
        const img = document.querySelector("main article img[src*='--figure-'], main img[src*='--figure-']");
        const box = (el) => (el ? Math.round(el.getBoundingClientRect().width) : null);
        return { paragraphWidth: box(p), paragraphParent: p ? p.parentElement.className.slice(0, 80) : null, figureWidth: box(img) };
      });
      out.samples.push({ url: u, viewport: width, ...m });
    }
    await ctx.close();
  }
  await browser.close();
  const byVp = {};
  for (const s of out.samples) if (s.paragraphWidth) (byVp[s.viewport] ??= []).push(s.paragraphWidth);
  out.contentWidthByViewport = Object.fromEntries(Object.entries(byVp).map(([k, v]) => [k, { min: Math.min(...v), max: Math.max(...v), n: v.length }]));
  const w390 = out.contentWidthByViewport["390"]?.min;
  if (w390) out.scaleAt390From1080 = +(w390 / 1080).toFixed(3);
  return out;
}
recon["8-content-width"] = await measure();

writeFileSync(path.join(OUT, "census.json"), JSON.stringify({ schema: "profrod-site-census/0", site: SITE, generatedAt: new Date().toISOString(), totals, pages }, null, 1) + "\n");
writeFileSync(path.join(OUT, "recon.json"), JSON.stringify(recon, null, 1) + "\n");
console.log(JSON.stringify({ totals, width: recon["8-content-width"].contentWidthByViewport, scale390: recon["8-content-width"].scaleAt390From1080 }, null, 1));
