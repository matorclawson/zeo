---
name: School funnel rebuild
overview: Restore /courses to the pre-school listing (hero, filters, cards) by removing only the confusing school cutaway; then fix school-card hierarchy, rebuild /enroll, and add the registration journey. Keep `/enroll` canonical, preserve ungated access, and reuse the Supabase/Auth/Kit/checkpoint infrastructure already on main.
todos:
  - id: p1-hierarchy-routes
    content: Restore /courses by removing the school cutaway only; fix school-card hierarchy, /study redirects, and rebuilt /enroll front door.
    status: completed
  - id: p2-registration-model
    content: Build the eight-question accessible registration card and deterministic recommendation engine.
    status: completed
  - id: p2-timetable-join
    content: Render the full timetable, optional capture, attendance choice, and direct first-lesson handoff.
    status: completed
  - id: p3-persistence-auth
    content: Persist registration/timetables server-side and attach them through existing social-only Supabase auth.
    status: completed
  - id: p3-report-privacy
    content: Connect checkpoint-lit report cards and update registration privacy/retention disclosures.
    status: completed
  - id: measurement-verification
    content: Instrument the funnel, add tests, run repository gates, and verify the complete journey in browsers.
    status: completed
isProject: false
---

# School Funnel Rebuild

## Baseline and invariants
- Bring the current school/courses branch up to latest `main` before implementation so the RULING-208 Supabase fail-soft fixes are retained; reuse the existing OAuth callback, middleware, capture seam, progress tables, and report-card aggregation rather than creating a second auth stack.
- Apply one hierarchy rule throughout: exactly one visually primary action per screen/card, all secondary routes as subordinate links, 44px minimum targets, full-width mobile actions, and no content or timetable gating.
- Keep `/enroll` as the canonical spelling. Use the existing poster vocabulary in [src/index.css](src/index.css) and school artwork/components; public copy follows RULING-007 register and the named coercion bans.
- Consolidate the existing page-local poster recipes before multiplying them: promote the hard-coded cream spot colours to shared tokens, extract the SchoolMap/Enroll selection treatment as `PosterTile`, extract the Workshops ledger treatment for timetable rows, and add one dashed `ChalkRouteArrow` primitive. Keep Routed Gothic annotation-only and use existing paper/index-card/ledger utilities rather than generic SaaS cards.

## P1 — hierarchy, routes, front door
- Extend [src/content.config.ts](src/content.config.ts), [src/data/courses.ts](src/data/courses.ts), the content-lint schema, and published `content/courses/**/_course.md` frontmatter with one explicit capability line and structured recommendation keys for role, outcome, break point, task type, and entry rung. Add duration validation so timetable math uses declared course minutes that reconcile with authored lesson times.
- Keep [src/views/Courses.tsx](src/views/Courses.tsx) as the pre-school listing: `ListingPageHero`, existing genre and level filter bars, the current `CourseSyllabusCard` grid, and the diagnostic CTA. Do not compact it into an above-the-fold catalogue, and do not add a room filter bar or a courses-of-study shelf. Delete only the school cutaway (`SchoolCutaway` / “How the school is arranged”) and the hero “Courses of study” link. If `/school` still needs a way into a room’s courses, reuse the existing `?genre=` query (already wired) rather than inventing a new catalogue layout. A single secondary text link to `/school` may sit in the existing filter row, not as a section to scroll past.
- Keep [src/components/courses/CourseSyllabusCard.tsx](src/components/courses/CourseSyllabusCard.tsx) in the current syllabus-card register. Add a capability line and a genre chip if they are missing, and make the one course button unmistakable — do not restyle the card into a new poster system.
- Change [src/data/schoolDirectory.ts](src/data/schoolDirectory.ts) and [src/views/SchoolMap.tsx](src/views/SchoolMap.tsx) so each course room names one editorially recommended course with its capability and primary button; “See all N courses in this room” links to `/courses?genre=…` (the existing filter). Library/Notice Board retain one primary destination each rather than lists of equal links.
- Permanently redirect `/study` and `/study/*` to `/courses` in [vercel.json](vercel.json); remove the route islands/pages while retaining `content/study` as catalogue shelves. Remove `/study` from [src/components/chrome/Footer.astro](src/components/chrome/Footer.astro), sitemap/GEO references, and [src/data/staticRouteMeta.mjs](src/data/staticRouteMeta.mjs).
- Replace [src/views/Enroll.tsx](src/views/Enroll.tsx) with the front-steps value page: capability/property reasons, one “Start registration” action, subordinate catalogue link, and a plain non-interactive “what joining can become” tier summary. Existing Hall Pass/Studio Key/Charter actions move downstream instead of being deleted.

## P2 — registration card, recommendation, timetable
- Add a typed registration model (question IDs, answer codes, labels, optional Q8, progress, version) and an `EnrollmentJourney` island under `src/components/enroll/`. Render one index-card question per screen, persistent “Skip — take me to the catalogue,” browser back/forward support, local draft persistence, accessible radio/textarea controls, and no auth/email before the full result. Use no more than two one-line teaching interstitials.
- Add a pure, deterministic recommender in `src/lib/registration/` over those structured course keys: published courses only; Q6 sets the preferred genre, Q2 the destination, Q4 the entry rung, Q1/Q3/Q5 provide affinity tie-breakers, and Q7 chooses a 3–5-course route and weekly budget. Compute `weeks = ceil(real course minutes / weekly minutes)`. Version the algorithm and cover representative answer fixtures so the operator can judge actual outputs; do not claim adaptive or AI recommendations when the implementation is an editorial rules engine.
- Render the full timetable before capture: Q2-derived capability destination, ordered dotted-arrow route with genre/time, one “Start here” primary button, honest pace, and an unlit starting report card derived from authored checkpoint capabilities. Never blur, truncate, or withhold the route.
- After the timetable, present an optional save step with one dominant method and subordinate alternatives: Google/GitHub are the only account/cross-device save mechanisms; email uses the existing capture endpoint and keeps the anonymous timetable in this browser; “Continue without saving” proceeds with nothing withheld. State that distinction in the UI.
- Move the three attendance choices after the save/decline step. Recommend one from the answers, keep Hall Pass visually equal in dignity, expose the other choices as subordinate alternatives, and route every completion directly to the first real lesson via [src/data/courses.ts](src/data/courses.ts), not to `/welcome`.

## P3 — persistence, social save, report card
- Add an RLS-covered migration under [supabase/migrations](supabase/migrations) for anonymous registration sessions, per-question answers, and saved timetable snapshots (destination, ordered slugs, pace, algorithm version). Use a random first-party registration cookie/session; retain incomplete anonymous cards for 90 days, and use the privacy policy’s existing 24-month account/learning-record period once attached to an account.
- Add Astro server endpoints under `src/pages/api/` for incremental answer/timetable writes and extend [src/pages/api/capture.ts](src/pages/api/capture.ts) to associate an email capture with the registration. Keep service-role writes server-side; mirror only Q1/Q2/Q6-derived door tags to Kit, never Q8 or raw answers.
- Add a service-role cleanup endpoint invoked by a secured Vercel cron to delete incomplete anonymous registration data after 90 days; keep retention behavior in TypeScript rather than database triggers, and test the cutoff explicitly.
- Mount the existing [src/components/auth/AuthModal.tsx](src/components/auth/AuthModal.tsx) from the save step, preserve GitHub/Google-only Supabase auth, return OAuth to the saved timetable, and link the anonymous registration cookie to `auth.uid()` in the callback. Verify provider configuration and a real callback round trip; the current code is plumbing, not proof that production OAuth works.
- Reuse [src/lib/stores/reportCard.ts](src/lib/stores/reportCard.ts), lesson progress, and checkpoint attempts to light capabilities only when checkpoints pass. Remove the pilot-only UI restriction where authored checkpoints and server-backed progress support the recommended course, while retaining fail-open local behavior.
- Update [src/views/Privacy.tsx](src/views/Privacy.tsx) and the first registration card with what is collected, why, Q8’s editorial-research use/no-publication promise, the 90-day anonymous retention period, account retention, and the existing rights/contact route.

## Measurement and verification
- Extend [src/lib/analytics.ts](src/lib/analytics.ts) with consent-gated, allowlisted events for enrol start, each question completion/drop-off step, timetable reach, capture outcome, first-lesson start, and first-checkpoint pass. Send answer codes only where needed for aggregate bands; never send Q8, email, query text, or raw prose.
- Add unit tests for filters/query state, room recommendations, redirect/meta cleanup, registration progression, recommender fixtures, pace math, tier recommendation, API validation, RLS migrations, account linking, and analytics sanitisation.
- Run `make verify`, then `make prod-local` for real Supabase/RLS behavior. Browser-check `/school`, `/courses`, and the complete `/enroll` journey at mobile and desktop widths, including keyboard/focus behavior, 44px targets, skip/decline paths, OAuth return, email capture, first-lesson landing, and the one-primary-action rule on every state.