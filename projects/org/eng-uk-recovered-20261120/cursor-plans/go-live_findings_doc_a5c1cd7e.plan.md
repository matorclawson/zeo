---
name: Go-live findings doc
overview: Produce a root-level GO-LIVE.md that audits readiness for a content/edutainment launch (Kit leads + off-site cohort), scores each capability area, and gives successive sessions concrete implementation briefs for every material gap.
todos:
  - id: write-golive-md
    content: Create GO-LIVE.md at repo root with verdict, matrix, detailed briefs, priorities, non-goals, and success metrics
    status: completed
  - id: crosslink-docs
    content: Cross-link ANALYTICS.md / README from GO-LIVE.md so successive sessions have a single entry point
    status: completed
isProject: false
---

# Go-live readiness findings document

## Assumption (stated in the doc)

Commercial bar = **content + lead generation**. Success means: working edutainment site, measurable performance, readable demand signals, conversion levers into Kit / ZEO Charter applications, and enough authoritative content to become a reference. On-site payments, real accounts, and full community product are **post-go-live**, not blockers.

If that bar is wrong, say so before implementation and the doc’s P0/P1 split will be rewritten.

## Deliverable

Create **[`GO-LIVE.md`](GO-LIVE.md)** at the repo root (next to [`ANALYTICS.md`](ANALYTICS.md) and [`README.md`](README.md)). No code changes in this session—findings + implementable briefs only.

## Document structure

### 1. Executive verdict
- One-paragraph go / conditional go / no-go for the assumed bar
- P0 blockers vs P1 launch-week vs P2 growth
- Pointers to existing runbooks (`ANALYTICS.md`, `make verify`, content checklist in README)

### 2. Capability matrix (exists / partial / missing)
Rows mapped to your goals:

| Goal area | Current state (from audit) |
| --- | --- |
| Functioning educational product | Strong core: articles (10), notes (28), flagship course (7 lessons), quiz, stack builder, school funnel; thin/stub: 2nd course, videos (1), lab (1), hosting empty, placeholder stack/workflow copy |
| Measure performance | GA4 consent-gated + rich events in [`src/lib/analytics.ts`](src/lib/analytics.ts); **missing** Web Vitals RUM, error monitoring, uptime, CI |
| Understand what readers want | Kit tags + GA4 content/engagement events + local bookmarks; **missing** Search Console process, post-read feedback, heatmaps/session replay, content interest dashboards as a living ops habit |
| Conversion levers | Many Kit surfaces + funnels in ANALYTICS.md; **missing** GA4 key-event/exploration setup verification, Kit↔GA reconciliation, A/B framework, placement experiments |
| Go-to reference value | SEO/prerender/JSON-LD/RSS/llms.txt strong; **risk** public placeholder content (hosting, stub course, placeholder video/stack/workflows, Quackster art TODOs) undermines authority |

### 3. Detailed findings + implementation briefs
For **each** gap (and each “ops must configure” item that isn’t code), include:

- **Status:** Ready / Partial / Missing / Hide-or-fix before launch
- **Why it matters** for go-live
- **Evidence:** file paths (e.g. [`src/data/hosting.ts`](src/data/hosting.ts), [`content/videos/cowork-first-session.md`](content/videos/cowork-first-session.md), [`content/courses/agentic-workflows-with-claude/_course.md`](content/courses/agentic-workflows-with-claude/_course.md))
- **Proposal:** concrete work a later session can execute
- **Acceptance criteria**
- **Suggested owner type:** content / product / eng / ops (GA4/Kit/Vercel)
- **Priority:** P0 / P1 / P2

### 4. Prioritized workstreams (what successive sessions implement)

**P0 — Launch integrity (do before public push)**
1. **Remove or hide unfinished surfaces** that look live but are placeholders: hosting directory (empty), stub course, placeholder video/transcript, thin stack/lab copy, or mark routes Coming Soon consistently and drop from primary nav/sitemap emphasis where appropriate.
2. **Content quality gate for authority:** no public “Placeholder” duration/lesson/transcript; replace or unpublish orphans that harm trust.
3. **Ops verification checklist** (not code): GA4 key events, custom dimensions, funnels from ANALYTICS.md; Kit form 9802920 tags live; Search Console property + sitemap submit; privacy/terms still accurate.
4. **Smoke path:** decline/accept consent, newsletter + school application dispatch, course unlock localStorage path, `make verify` / `make deploy-prod` procedure.

**P1 — Measurement & conversion levers (launch week)**
1. **Web Vitals + error monitoring:** add `web-vitals` → GA4 (or Vercel Analytics) + Sentry (or equivalent) with PII scrubbing aligned to ANALYTICS privacy contract.
2. **Reader-intent loop:** lightweight post-article “Was this useful?” → Kit/GA event; optional Clarity/Hotjar only if consent model allows (document decision).
3. **Conversion ops:** saved GA4 explorations live; weekly Kit tag report; placement experiments plan for homepage CTAs (hero / after-lesson / dismissal) using existing `sa_placement` dimension—no full Optimizely unless needed.
4. **CI:** GitHub Action running `make verify` on PR; optional preview deploy.

**P2 — Reference moat & growth**
1. Fill video library, lab workflows, stack entries; finish or hide second course.
2. Internal linking / topic hubs / evergreen update cadence so the site becomes the ZEO reference.
3. Real auth / payments / community-on-domain only if commercial bar rises later.
4. Accessibility audit (skip links, axe CI), performance budgets, richer related-content graph.

### 5. Explicit non-goals for this go-live
Document that the following are **out of scope** under the assumed bar (with evidence from prerender/llms copy): on-site Stripe, verified accounts, cross-device progress sync, i18n, third-party CMP replacement.

### 6. Success metrics (30/90 days)
Define measurable targets successive sessions can wire or report against, e.g.:
- Consent rate, newsletter/course/school conversion rates by `sa_placement`
- Content engagement depth (`article_engagement` milestones)
- Top landing pages / empty-search (`filter_empty`)
- Cohort applications per week
- Core Web Vitals p75 once RUM exists

## Research already completed (will be cited, not re-audited from scratch)

- Stack: Vite SPA + content-collections + Vercel manual deploy
- Conversion: Kit form `9802920`, multi-intent AuthModal, school funnel
- Analytics: Consent Mode v2 GA4 + [`ANALYTICS.md`](ANALYTICS.md)
- SEO: prerender, sitemap, feed, JSON-LD, discovery checks
- Gaps: no CI, no Sentry/Web Vitals, thin/placeholder content, empty hosting, localStorage-only “auth”

## Out of scope for the write session

- Implementing any of the P0–P2 items (unless you ask after approving the doc)
- Changing product scope to full paid product without updating the assumption section first
