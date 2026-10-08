# CHARTER - lesson-sharing (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED · Authority when cut: the profrodai Master
> Requested by: the operator, 2026-08-18, directly: "we have to consider how to handle the
> sharing of individual lessons of a course, what we render in the social image and also
> where do we send the person to once they click, as we want to maximize the number of
> registrations that we are getting for our courses, but we don't have a hard gate behind a
> backend."

## THE MEASUREMENT, RUN BEFORE THIS CHARTER (2026-08-18)

Verified directly against the live source:

- **Lesson pages already have real, individually shareable routes**:
  `src/pages/courses/[slug]/lesson/[lessonId].astro`, statically generated for every real
  lesson (`getStaticPaths` walks every course's every module's every lesson). 96 real lessons
  exist across all courses (`grep -c '^id:' content/courses/*/lessons/*.md`).
- **Lesson pages pass ZERO `image=` prop to `BaseLayout`** — same bug class the `social-cards`
  stream already fixed for courses/lab/videos/stack. Every one of the 96 lessons currently
  shares with the generic site-wide default, confirmed by reading the file directly.
- **Registration has no backend gate — it is Kit (ConvertKit) email capture**, confirmed via
  `src/lib/stores/leadCapture.ts`: a client-side `fetch(KIT_FORM_URL, {mode: "no-cors"})` POST
  with tag IDs resolved from a `placement` string (`src/lib/kitCatalog.ts`'s
  `KIT_TAG_IDS`/`PLACEMENT_TAG` maps — a real, already-structured taxonomy: e.g.
  `place_home_hero_tray`, `place_article_island`; **no `place_*` tag exists yet for a
  lesson-share landing** — this charter's work needs one).
- **Lesson access is a CLIENT-SIDE soft gate, not a real content lock**: `src/views/course/
  index.tsx:51` — `lesson.isPreview || isAuthenticated` decides whether a lesson's real
  content renders or the unlock/signup prompt shows instead. `isAuthenticated` comes from
  `useAuth()` (client-side, no server session — matches the operator's "no hard gate behind a
  backend" framing exactly).
- **Only 6 of 96 real lessons are marked `isPreview: true`** — the other 90, landed on
  directly via their own URL, show the gate/signup prompt, not the lesson's real content.
- **`canonicalPath`/`og:url` is a single string `BaseLayout.astro` accepts per-page directly**
  (`src/layouts/BaseLayout.astro:10-11,39,67`) — a lesson page can legitimately declare an
  `og:url` different from its own route without any redirect trickery, since the share
  surface (the meta tag a crawler reads) is fully under this repo's control.
- **Lesson title lengths run up to 63 characters** (`grep -h '^title:'
  content/courses/*/lessons/*.md`), consistent with the ~60-char SEO design target
  RULING-060 already established for course/lab/video/stack titles — no new title-length
  ruling needed, RULING-060's target applies here too.

## OPERATOR DECISION ALREADY MADE (AskUserQuestion, 2026-08-18, this session)

**A shared lesson link always routes the click to the course's own landing page
(`/courses/<slug>`), never straight to the raw gated lesson URL.** Rationale the operator
selected: maximizes registration intent — the course page is built to convert (hero, CTA,
enrollment sidebar), a cold visitor landing directly on a gate/signup prompt with zero context
converts worse. This is BINDING for the ruling that follows; not re-litigated by any stream.

## THE JOB

**PHASE 1 - RULING.** Master files a project-scope ruling binding: (a) what the per-lesson
social card actually renders (lesson title? course title? both, and in what hierarchy — the
card needs to make clear this is ONE LESSON of a COURSE, not stand alone, since the click
target is the course, not the lesson), (b) the exact URL/meta mechanics that make "card shows
lesson X, click lands on course page" work cleanly without being deceptive or breaking
canonical-URL semantics, (c) a new Kit placement tag for this funnel entry point so it's
measurable apart from every other capture surface, (d) whether ALL 96 lessons get a card or
only a subset (e.g. first-lesson-per-module, or `isPreview` lessons specifically, given those
are the only ones a visitor could actually read something real behind before hitting a signup
ask if they somehow did land on the lesson route directly).

**PHASE 2 - BUILD.** Extend `scripts/social_card.py` (or a sibling) to render per-lesson
cards; wire lesson pages' `BaseLayout` call with the course-page URL as `canonicalPath`/`og:url`
while the visible card still names the specific lesson; add the new Kit placement tag to
`kitCatalog.ts`; wire it into whatever UI surfaces a "share this lesson" affordance (if one
exists or is added).

**PHASE 3 - VERIFY.** Real screenshots (both full-res and the 200px thumbnail-legibility test
per RULING-060), a crawler-facing check that a lesson page's built HTML really carries the
course-page URL in `og:url`/canonical while its `og:image` names the specific lesson, and
confirmation the existing course/lab/video/stack cards and gates are unaffected.

## WRITE-SET (declared)

`scripts/social_card.py` (or a new sibling script), `src/pages/courses/[slug]/lesson/
[lessonId].astro`, `src/lib/kitCatalog.ts` (new placement tag only — do not touch existing
tag IDs), `public/social/` (new per-lesson outputs), this stream's own SOW chain, and the
binding ruling. **No other stream's filings** — this shares `scripts/social_card.py` with the
`social-cards` stream; coordinate rather than fork the file, and if `social-cards` is still
active when this starts, read its latest SOW state first.

## DoD

A real crawler-facing check shows a lesson page's server-rendered HTML with `og:image` pointing
at a lesson-specific card (naming the lesson AND its parent course) while `og:url`/canonical
point at the course page — the operator's ruled click-target decision, actually landed in
markup, not just designed. A new, distinct Kit placement tag exists for this entry point.

## NOT THIS

Not re-opening the "where does the click land" decision — that's operator-decided and binding
(see above). Not building a real backend enrollment gate — out of scope, the operator named the
absence of one as a constraint to design around, not a problem to solve here. Not touching the
6 `isPreview` lessons' actual unlock behavior. Not generating cards for `content/courses/`
`_course.md` files again — that's `social-cards`' already-shipped scope.
