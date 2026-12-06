---
name: Refresh GO-LIVE.md
overview: "Fully refresh [GO-LIVE.md](GO-LIVE.md) against the current Astro SSG + React islands site: correct stale Vite paths/statuses, re-score the capability matrix, and rewrite each P0–P2 brief so a successive session can implement without re-auditing."
todos:
  - id: rewrite-golive
    content: "Rewrite GO-LIVE.md: verdict, matrix, all §4 briefs with current Astro paths, statuses, proposals, acceptance criteria"
    status: completed
  - id: session-sequence
    content: Reorder §7 session sequence and §8–§10 reference tables for post-cutover reality
    status: completed
  - id: analytics-spa-note
    content: "One-line ANALYTICS.md fix: MPA page_view via pageView.ts (no SPA Enhanced Measurement wording)"
    status: completed
isProject: false
---

# Refresh GO-LIVE.md for Astro go-live

## Verdict from this audit

**Still conditional go** — not unconditional.

| Goal | Score after re-audit |
| --- | --- |
| Functioning educational product | **Mostly ready** — articles (10), notes (28), flagship course (7 lessons), quiz, stack builder, school, workshops, contact |
| Measure performance | **Partial** — GA4 + build budgets exist; no Web Vitals RUM, errors, or uptime |
| Understand readers | **Partial** — engagement/share/bookmark/filter events exist; `ArticleEngagement` feedback UI is built but **unwired**; Search Console / weekly dashboards are ops |
| Conversion levers | **Code ready, ops blind** — Kit + `sa_placement` / `place_*` instrumentation is strong; GA4 explorations, Kit reconciliation, and placement experiments are not |
| Go-to reference | **At risk if empty destinations stay linked** — SEO/GEO stack is strong; footer still links empty Stack/Hosting; placeholder files remain on disk |

**Already done since the 2026-08-15 Vite-era briefs (doc must stop claiming otherwise):**

- Astro SSG + chrome (`src/components/chrome/`), islands map, discovery gates
- Catalog filters + `SITE_SECTIONS` hide Videos/Lab from nav/dock when empty ([`src/lib/siteSections.ts`](src/lib/siteSections.ts), [`scripts/content-presence.mjs`](scripts/content-presence.mjs))
- CI: [`.github/workflows/verify.yml`](.github/workflows/verify.yml) runs on PR/push
- Skip link in [`BaseLayout.astro`](src/layouts/BaseLayout.astro)
- Consent/pageview live in [`consentPanel.ts`](src/lib/chrome/consentPanel.ts) + [`pageView.ts`](src/lib/chrome/pageView.ts) (not deleted Vite files)

## Deliverable

**Primary:** rewrite [GO-LIVE.md](GO-LIVE.md) in place (same audience: successive implementers). Keep the proven structure (§1 assumption → §10 stack snapshot) so prior session sequencing still maps.

**Companion touch (small):** fix one stale SPA sentence in [ANALYTICS.md](ANALYTICS.md) Enhanced Measurement step (“SPA page views” → “one `page_view` per document load via `pageView.ts`”) so ops following GO-LIVE §4.3 are not misled.

No product code changes in this session — documentation only.

## What changes in GO-LIVE.md (section by section)

### Header + §1–§3

- Bump **audit date** to 2026-08-16; keep commercial bar = content + lead gen.
- Refresh executive verdict: Astro cutover is **code-complete**; remaining blockers are **placeholder/footer hygiene**, **ops measurement**, **production smoke**.
- Capability matrix: update “CI missing” → CI present; note footer Stack/Hosting + unwired feedback as current authority/intent gaps.
- Re-tier: **P0** = hide empty footer destinations + content kit embed + ops GA4/Kit/GSC + prod smoke; **P1** = RUM/errors/uptime + wire feedback + conversion ops + branch protection; **P2** = corpus depth, a11y CI, Quackster, auth/payments only if bar rises.

### §4 briefs — rewrite with current paths and concrete work

For every brief: **Status | Priority | Owner | Why | Evidence (current paths) | Proposal (step list) | Acceptance criteria**.

| Brief | New status | Implementable proposal (detail in doc) |
| --- | --- | --- |
| **4.1 Unfinished surfaces** | **Partial** (nav hide done; footer/routes/files remain) | Demote or gate `/stack` + `/hosting` in [`Footer.astro`](src/components/chrome/Footer.astro) the same way Videos/Lab use `SITE_SECTIONS` (extend `SiteSections` or empty-catalog checks); keep routes Coming Soon; optionally archive placeholder MD under `archive/`; fix or unpublish placeholder embed in [`content/articles/the-content-kit.md`](content/articles/the-content-kit.md) |
| **4.2 Content quality gate** | Partial | Add `make check-content-ready` grepping published collections for `Placeholder` / `placeholder.svg` excluding `archive/`; wire into `make verify` or `make new-content`; document in README |
| **4.3 Ops GA4/Kit/GSC/legal** | Partial (code ready) | Same ANALYTICS checklist, but paths: consent = `consentPanel.ts`, page views = `pageView.ts`, legal = `src/views/Privacy.tsx` / `Terms.tsx`; note MPA: Enhanced Measurement browser-history stays off; mark key events; create 5 explorations; verify Kit tags; submit `sitemap-index.xml` (or `/sitemap.xml` redirect) to Search Console |
| **4.4 Launch smoke** | Partial | Astro routes + `make verify` / `deploy-prod`; consent → newsletter → course unlock → school → contact → quiz → 404; record in §8 log |
| **4.5 Web Vitals + errors** | Missing | `web-vitals` → GA4 after consent; Sentry or Vercel equivalent with PII scrub; uptime on `/` + one article; update Privacy if new processor |
| **4.6 Reader-intent** | **Partial** (UI exists, unwired) | Mount [`ArticleEngagement.tsx`](src/components/astro/ArticleEngagement.tsx) on article pages **or** fold Yes/No into existing [`ArticleIsland`](src/components/astro/ArticleIsland.tsx) / article view; events already allowlisted as `content_feedback`; add weekly GSC+GA+Kit template section (can live in ANALYTICS.md); heatmaps remain deferred |
| **4.7 Conversion ops** | Partial | Unchanged intent: explorations, Kit↔GA reconciliation (dispatch ≠ confirmed), first placement/copy experiment, `CONVERSION-LOG.md` or § changelog |
| **4.8 CI** | **Partial** (workflow exists) | Remaining: GitHub branch protection requiring `verify`; optionally add `check-js-budget` / `check-hydration` to CI; document that deploy stays manual (`make deploy-prod`) |
| **4.9 Corpus** | Partial P2 | Unchanged direction; note topic hubs already exist at `/topics/[topic]` |
| **4.10 a11y/perf** | Partial | Drop “no skip link” / `App.tsx` claims; keep axe CI + CWV budgets after §4.5; reference [PERFORMANCE.md](PERFORMANCE.md) JS budgets already enforced |
| **4.11 Auth/payments** | Missing by design | Unchanged |
| **4.12 Quackster** | Partial P2 | Unchanged |
| **NEW 4.13 SEO polish** | Partial P1 | `noindex` on [`404.astro`](src/pages/404.astro) SSG head (client `PageMeta` noindex unused); optional homepage `WebSite`/`Organization` JSON-LD; optional `BreadcrumbList` — small, high leverage for authority crawlers |

### §5–§10

- Keep non-goals table; clarify Videos/Lab hide is done via `SITE_SECTIONS`, Stack/Hosting still need the same treatment.
- Keep 30/90 day metrics; add `content_feedback` useful % once §4.6 ships.
- **Reorder session sequence:** A footer/content hygiene → B ops → C smoke → D wire feedback → E RUM/errors → F conversion → G branch protection / CI extras → H+ corpus/a11y/brand.
- §8 launch log: add 2026-08-16 re-audit row.
- §9 quick reference: replace CookieConsent / Vite paths with chrome modules, `SITE_SECTIONS`, `ArticleEngagement` (unwired), CI workflow.
- §10 stack snapshot: Astro 5 + React 19, Vercel static, Kit `9802920`, GA4 `G-MJW2DZM071`, git Markdown collections.

## Stale references the rewrite must eliminate

Do not leave these as live paths in the doc:

- `Navigation.tsx`, `FloatingDock.tsx`, `CookieConsent.tsx`, `AnalyticsPageView.tsx`, `src/App.tsx`
- `src/pages/Hosting.tsx`, `About.tsx`, `Sitemap.tsx`, `Lesson.tsx`, `src/pages/article/*` (now `src/views/*` + `src/pages/*.astro`)
- Claims: “No `.github/workflows/`”, “no skip links”, “Videos in primary nav” as unconditional, “CI missing” as P1 greenfield

## Out of scope for the doc-update session

Implementing the briefs (filters, wiring `ArticleEngagement`, Web Vitals, ops console work). The refreshed GO-LIVE.md is the handoff artifact for those sessions.
