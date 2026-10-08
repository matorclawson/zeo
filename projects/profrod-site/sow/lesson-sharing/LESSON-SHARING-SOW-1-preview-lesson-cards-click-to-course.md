---
sow: lesson-sharing
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 0628e451bc5fe562f4579d30b07450c44ff174df
issue_first: true
done_when: "a production build's dist/ HTML for a real isPreview:true lesson page shows BOTH og:image pointing at a lesson-specific card (naming the lesson AND its parent course) AND og:url/canonical pointing at the course page, not the lesson's own URL; the same page for a non-preview lesson shows og:image falling back to the parent course's own card while og:url/canonical still point at the course page; kitCatalog.test.ts passes including a new case for the RULING-061 placement tag; full gate suite green; tree left uncommitted; the real Kit-tag-ID blocker is named as an explicit checkpoint, not silently worked around."
restaufwand: 2
ledger:
  - claim: social_card.py-extended-not-forked-per-ruling-061-5
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "scripts/social_card.py: added a kicker parameter to render_card()/draw_title() (course title, fixed 34pt, Golden Brass, 'Lesson · ' prefix, drawn in a reserved band at the top of the EXISTING TITLE_BOX region) that REUSES fit_title() unchanged for the lesson headline in the remaining box height below the kicker band — no parallel auto-fit algorithm, per RULING-061 §2a's explicit instruction. Added load_preview_lessons() beside the existing load_courses()/load_workflows()/load_videos()/load_stack() loaders, using the SAME course_titles lookup from load_courses() rather than re-reading _course.md a second time. Wired into the SAME main() loop, SAME --check contract, SAME --downscale-preview flag (now checks both OUT_DIR and the new LESSON_OUT_DIR)."
    gate: "uv run scripts/social_card.py -> scanned=18 (courses=7 lab=1 videos=1 stack=3 lessons=6), all four pre-existing collections' counts UNCHANGED from before this rev"
  - claim: real-bug-found-fixed-folded-yaml-scalar-id-field
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "First run produced a corrupted output filename (lessons/tools-memory-and-multi-agent-systems-->-.webp) for one of the 6 preview lessons. Root cause: that lesson's id: frontmatter field uses YAML's folded block-scalar form (id: >- followed by an indented continuation line) rather than a single-line value — confirmed this is REAL, WIDESPREAD content, not a hypothetical: 17 of that one course's lesson files use this style (grepped directly), used specifically because that course's lesson-id strings are long. The plain single-line SLUG_RE/TITLE_RE-style regexes this script already used for courses/lab/videos/stack cannot parse this form. Fixed with a general _scalar_field() helper that tries the folded/literal block-scalar pattern first, falls back to the inline pattern, used for id:/courseSlug:/title: in load_preview_lessons(). Re-ran after the fix: correct full-length filename produced."
    gate: "uv run scripts/social_card.py, re-run after the fix -> lessons/tools-memory-and-multi-agent-systems--01-from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies.webp (correct, full id, matches the real courseLessons id used by src/data/courses.ts's own getStaticPaths)"
  - claim: kicker-headline-layout-verified-full-res-and-200px-downscale
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "Viewed 4 of 6 lesson cards directly with the Read tool at full 1200x630 resolution: kicker line ('Lesson · <course title>', smaller, Golden Brass) sits above the dominant lesson headline (Chalk White, same auto-fit machinery as the plain course cards) - clear visual hierarchy, lesson never presented as standalone. Ran the RULING-060-mandated 200px downscale test (not skipped for this new card type) on 2 cards with different title-length profiles: transformation-tracker-with-claude-code--01-felt-versus-measured-transformation (short lesson title, long course-title kicker) and tools-memory-and-multi-agent-systems--01-from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies (longer lesson title). Both: headline clearly legible at 200px, matching the quality bar already established for plain cards; kicker legible with a closer look but correctly reads as secondary/de-emphasized, not a legibility failure - it is DESIGNED to be less prominent than the headline, per RULING-061 §2a."
    gate: "uv run scripts/social_card.py --downscale-preview '<course-slug>--<lesson-id>' on 2 cards, both viewed at 200px with the Read tool; diagnostic preview PNGs deleted after viewing, not part of the deliverable"
  - claim: astro-wiring-dual-check-course-image-vs-lesson-image-course-url-vs-lesson-url
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "src/pages/courses/[slug]/lesson/[lessonId].astro: now looks up the individual lesson (course?.modules.flatMap(m => m.lessons).find(l => l.id === lessonId)) which it never did before this rev (only the course was looked up). canonicalPath changed from the lesson's OWN path to the COURSE page's path (/courses/<slug>), unconditionally - matches RULING-061 §2b's binding mechanics. image= is CONDITIONAL: lesson.isPreview ? lesson-specific card path : course's already-shipped card path - so a non-preview lesson (90 of 96) never references a missing asset, per RULING-061 §2c's explicit scope limit."
    gate: "npm run build; grep -o '<meta property=\"og:image\"[^>]*>' + og:url + canonical on BOTH a real isPreview:true lesson page (transformation-tracker-with-claude-code/lesson/01-felt-versus-measured-transformation) AND a real non-preview lesson page (same course, lesson/02-install-the-real-skill), both from real dist/ output — preview lesson: og:image -> /social/lessons/transformation-tracker-with-claude-code--01-felt-versus-measured-transformation.webp, og:url and canonical -> /courses/transformation-tracker-with-claude-code (the COURSE page, not the lesson's own URL). Non-preview lesson: og:image -> /social/transformation-tracker-with-claude-code.webp (the COURSE's own card, correct fallback), og:url and canonical -> the same course page. All 6 preview lessons and all 7 courses independently re-checked, all correct, courses' own og:image unaffected by this rev."
  - claim: real-seo-canonical-tension-found-and-named-not-papered-over
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "RULING-061 §2b explicitly required checking whether redirecting canonical creates a real SEO tension with the lesson page's own indexing goals, and naming it if found rather than silently overriding OR silently splitting og:url from canonical. Checked directly against real dist/ output, not assumed: astro.config.mjs's sitemap integration has no lesson-specific filter (only excludes /motion-preview) and public/robots.txt allows every crawler on every path — lesson pages ARE currently sitemapped and crawlable. Then checked what a crawler actually SEES server-rendered (LessonIsland is client:load but Astro SSRs the island's initial output into the HTML, confirmed by reading the raw dist/ file, not assumed from the client:load directive alone): a NON-preview lesson server-renders a 'Hall Pass Required' signup-gate interstitial with zero real content — genuinely weak as an independent SEO page, so redirecting its canonical to the course page is a clean win, not a tradeoff. An isPreview:true lesson server-renders its FULL real prose — substantial, unique, genuinely indexable — so redirecting ITS canonical to the course page IS a real, non-hypothetical tradeoff: it forgoes that lesson's own independent search-ranking potential for exactly the 6 lessons this rev actually generates cards for. This asymmetry (real tension for the 6, none for the 90) is recorded directly in [lessonId].astro's own code comment, not just this SOW, so it survives past this session. The tradeoff is accepted deliberately per RULING-061 §2b's own explicit authorization (operator's decided landing target, registration-funnel priority over standalone lesson-page search ranking) - og:url and canonical are NOT split (both point at the course page for both populations), a choice named explicitly rather than defaulted into."
    gate: "python3/grep verification of astro.config.mjs's sitemap filter and public/robots.txt this session; direct diff of dist/.../02-install-the-real-skill/index.html (gate content, 'Hall Pass Required') vs dist/.../01-felt-versus-measured-transformation/index.html (real prose, matches the source .md's own opening paragraphs) — both read directly, not inferred"
  - claim: kit-tag-added-additively-real-id-blocker-named-not-faked
    state: BLOCKED
    commit: profrod-site@UNCOMMITTED
    check: "src/lib/kitCatalog.ts: added LESSON_SHARE_CLICK_PLACEMENT = \"lesson_share_click\" as a real, reachable, exported string constant. Did NOT add a numeric entry to KIT_TAG_IDS and did NOT wire it into PLACEMENT_TAG — every existing ID in that map is a real Kit-account tag ID this stream cannot originate, and a placeholder number (considered: 0) would pass kitTagId()'s own typeof==='number' check and get silently shipped as a real tags[] value on a live subscribe POST the moment any UI ever calls placement:'lesson_share_click' — risking either a no-op or, worse, colliding with a DIFFERENT real tag already at that numeric ID and mis-tagging real subscriber leads. No existing tag ID renumbered or touched (confirmed: git diff on KIT_TAG_IDS' pre-existing 18 entries is byte-identical). New kitCatalog.test.ts case added asserting the CURRENT correct state (placementTagName returns undefined, resolveKitTagIds silently skips it, matching the pre-existing 'unknown tag' contract already tested for school_readiness_apply) so a future edit that adds the real ID has an explicit 'this changed on purpose' signal. No share-lesson UI affordance exists anywhere in this codebase to wire the placement string INTO yet (grepped src/components, src/views for any share affordance touching lesson/course surfaces - none found), and RULING-061 §4 explicitly does not require building one this rev."
    gate: "npx vitest run -- kitCatalog -> 7/7 pass (was 6, new case added); git diff src/lib/kitCatalog.ts shows KIT_TAG_IDS' 18 pre-existing lines byte-unchanged, only additions"
  - claim: full-gate-suite-green-no-regression-to-social-cards-own-prior-work
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx astro check -> 0 errors, 0 warnings; npx vitest run -> 17 files, 149/149 pass (148 + 1 new); node scripts/content-lint/index.mjs --all -> 166 files, all pass floor; make images-check -> all 5 gates green, check-social-cards scans 18 (was 12 before this rev, +6 lessons, 0 missing/stale). Re-ran the courses-only crawler check from the social-cards stream's own prior SOWs: all 7 courses' og:image UNCHANGED, confirming this rev's shared-script extension did not regress the already-shipped course/lab/video/stack card work."
    gate: "the exact four gate commands named in every prior social-cards SOW plus this stream's own spawn instructions, all re-run this session after the lesson-card and astro-wiring work"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: lesson-sharing] [TO: MASTER (profrod-site)] -->

# LESSON-SHARING SOW-1: preview-lesson cards ship, click always lands on the course page, Kit tag blocked on a real ID

Opens this stream at n:1. Binds RULING-061 (lesson-social-cards-click-to-course-not-lesson) in
full. Both the charter and ruling read in full before any code was written, per the spawn
instruction. This stream EXTENDS `scripts/social_card.py` (owned by the `social-cards` stream,
same agent across both) rather than forking it, per RULING-061 §5's explicit instruction — no
new render script, no duplicated auto-fit/downscale/check machinery.

## 0 — Boot

`zeo --locate lesson-sharing`: chain dir confirmed at
`projects/profrod-site/sow/lesson-sharing/`, 1 file present (the charter, no `n:` by design),
this filing opens at `n:1`. `git status` at session start was clean in the work repo (no
leftover diff from the prior `social-cards` rounds or the concurrent font-vendoring stream).
Execution model per RULING-206: AGENT, commands run directly.

## 1 — What RULING-061 §2 bound, and how this rev followed it

**§2a (card content, both titles in hierarchy):** `render_card()`/`draw_title()` gained an
optional `kicker` parameter. When present, a fixed-size (34pt, Golden Brass, "Lesson · "
prefix) course-title line is drawn in a reserved band at the top of the existing title box,
and `fit_title()` — UNCHANGED — runs in the remaining vertical space for the lesson headline.
This was a deliberate implementation choice to satisfy the ruling's explicit instruction not to
build a parallel auto-fit algorithm: the same measure/wrap/max-size-scan/vertical-center
machinery RULING-060 built for plain cards is what sizes the lesson headline too.

**§2b (mechanics, no runtime redirect):** `[lessonId].astro` now declares
`canonicalPath="/courses/<slug>"` unconditionally (was the lesson's own path before this rev)
while `image=` is conditional on `lesson.isPreview`. Verified directly against real `dist/`
output for both a preview and non-preview lesson (§4 below) — this is the actual proof the
mechanics landed, not just that the code compiles.

**§2c (scope: 6 preview lessons only):** `load_preview_lessons()` filters strictly on
`isPreview: true` in frontmatter — confirmed 6 results, matching the charter's own count. The
other 90 lessons get no lesson-specific card; their `image=` falls back to the parent course's
path, verified directly (§4).

**§2d (new Kit placement tag):** partially blocked — see §5 below, named explicitly rather than
worked around.

## 2 — A real bug found and fixed: YAML folded block scalars in real lesson frontmatter

First run of the extended script produced a corrupted filename
(`lessons/tools-memory-and-multi-agent-systems-->-.webp`) for one of the 6 preview lessons.
Traced directly: that lesson's `id:` field is written as `id: >-` followed by an indented
continuation line (YAML's folded block-scalar form), used because that course's lesson-id
strings are unusually long. Confirmed this is real, not a one-off: 17 of that single course's
lesson files use the identical style (`grep -c '^id: >-'`). The plain single-line regexes this
script already used for courses/lab/videos/stack (`SLUG_RE`/`TITLE_RE`/etc.) cannot parse this
form — they matched the literal `>-` token as the field's value.

Fixed with a general `_scalar_field()` helper: tries the folded/literal block-scalar pattern
first (one indented continuation line), falls back to the inline single-line pattern. Used for
`id:`/`courseSlug:`/`title:` in `load_preview_lessons()`. Re-ran after the fix — correct,
full-length filename produced, matching the real lesson `id` `courses.ts`'s own
`getStaticPaths()` uses for routing.

## 3 — Card verification: full resolution and the mandatory 200px downscale test

Viewed 4 of 6 lesson cards directly with the Read tool at full 1200×630 resolution: the kicker
("Lesson · The 12-Week Transformation Tracker, Run on Claude Code", etc.) sits clearly above
the dominant lesson headline, correct Golden Brass vs. Chalk White contrast, correct visual
weight hierarchy — never reads as a standalone piece.

Ran RULING-060's mandatory 200px downscale test on 2 cards with different title-length
profiles (not skipped for this new card type): `transformation-tracker-with-claude-code--
01-felt-versus-measured-transformation` (short lesson title, long course-title kicker) and
`tools-memory-and-multi-agent-systems--01-from-ai-model-to-ai-agent-the-edinburgh-case-study-
and-two-project-philosophies` (longer lesson title). Both: the headline is clearly legible at
200px, matching the bar already established for plain course cards. The kicker is legible with
a slightly closer look but reads correctly as secondary — this is the intended hierarchy per
§2a, not a legibility miss the way the plain-card url mark was in the RULING-058/059 rounds.

## 4 — The crawler-facing dual-check: the actual proof the mechanics landed

`npm run build` → 199 pages. Real `dist/` grep, both populations:

**A preview lesson** (`transformation-tracker-with-claude-code/lesson/
01-felt-versus-measured-transformation/index.html`):
```
og:image -> https://profrod.ai/social/lessons/transformation-tracker-with-claude-code--01-felt-versus-measured-transformation.webp
og:url   -> https://profrod.ai/courses/transformation-tracker-with-claude-code
canonical -> https://profrod.ai/courses/transformation-tracker-with-claude-code
```

**A non-preview lesson, same course** (`.../lesson/02-install-the-real-skill/index.html`):
```
og:image -> https://profrod.ai/social/transformation-tracker-with-claude-code.webp  (course's own card — correct fallback)
og:url   -> https://profrod.ai/courses/transformation-tracker-with-claude-code
canonical -> https://profrod.ai/courses/transformation-tracker-with-claude-code
```

Both share the course-page URL as intended; only the card image differs by preview status,
exactly per §2b/§2c. All 6 preview lessons and all 7 courses independently re-checked — courses'
own `og:image` unaffected by this rev's changes.

## 5 — A real SEO-canonical tension, found and named, not silently resolved either way

RULING-061 §2b required checking for a real tension between redirecting canonical and the
lesson page's own independent search-indexing standing — explicitly not to silently override
it and not to silently split `og:url` from canonical without naming why.

Checked directly, not assumed: `astro.config.mjs`'s sitemap integration filters only
`/motion-preview`, nothing lesson-specific; `public/robots.txt` allows every listed crawler on
every path. **Lesson pages ARE currently sitemapped and crawlable.** Then checked what a
crawler actually sees server-rendered — `LessonIsland` is `client:load`, but Astro SSRs the
island's initial output into the HTML (confirmed by reading the raw `dist/` file directly, not
inferred from the directive alone). Result, and this is the real finding:

- A **non-preview** lesson server-renders a "Hall Pass Required" signup-gate interstitial —
  zero real content. Redirecting its canonical to the course page is a clean win, not a
  tradeoff — it consolidates a thin, gate-shaped page's authority onto the one page (the
  course) that actually deserves it.
- An **isPreview:true** lesson server-renders its FULL real prose — substantial, unique,
  genuinely indexable (confirmed against the source `.md`'s own opening paragraphs, byte-
  matching). Redirecting ITS canonical to the course page **is a real, non-hypothetical
  tradeoff**: it forgoes that lesson's own independent search-ranking potential, for exactly
  the 6 lessons this rev generates cards for.

This asymmetry — real tension for the 6, none for the other 90 — is recorded directly in
`[lessonId].astro`'s own code comment (not just this SOW, so it survives independent of this
filing being read) and accepted deliberately per RULING-061 §2b's own explicit authorization:
the operator's decided landing target and the registration-funnel priority outweigh a single
lesson page's own standalone search ranking for 6 pages. `og:url` and canonical are **not**
split (both point at the course page for both populations) — a choice named explicitly, not
defaulted into silently, and flagged here as a real design question a future rev could revisit
if the 6 preview lessons' own search performance ever becomes worth weighing against this.

## 6 — Kit tag: added additively, the real numeric ID is a genuine checkpoint, not faked

`src/lib/kitCatalog.ts` gained `LESSON_SHARE_CLICK_PLACEMENT = "lesson_share_click"` as a real,
exported, reachable string constant. **Deliberately NOT added to `KIT_TAG_IDS`, deliberately NOT
wired into `PLACEMENT_TAG`.** Every existing entry in `KIT_TAG_IDS` is a real numeric tag ID
from Kit's own account catalog (form 9802920) — this stream has no access to that dashboard and
cannot originate a real ID. A placeholder number (`0` was considered) would pass
`kitTagId()`'s own `typeof id === "number"` check and ship as a real `tags[]` value on a live
subscribe POST the instant any UI calls `placement: "lesson_share_click"` — risking either a
silent no-op (Kit ignores an unrecognized ID) or, worse, colliding with a genuinely different
real tag already at that numeric ID in the account and mis-tagging real subscriber leads. Both
outcomes are worse than the tag simply not existing yet.

No existing tag ID was touched or renumbered — confirmed, `git diff` on `KIT_TAG_IDS`' 18
pre-existing lines is byte-identical, only additions follow them.

**New test added** (`src/lib/kitCatalog.test.ts`) asserting the CURRENT correct state:
`placementTagName(LESSON_SHARE_CLICK_PLACEMENT)` returns `undefined`,
`resolveKitTagIds({ placement: LESSON_SHARE_CLICK_PLACEMENT })` silently skips it — the same
"unknown tag, skip" contract already tested for `school_readiness_apply`. This means a future
edit that adds the real ID has an explicit failing assertion to update, a "this changed on
purpose" signal, rather than a silent behavior change nobody notices.

**Also checked and confirmed empty**, per the charter's conditional instruction ("wire it into
whatever UI surfaces a share-this-lesson affordance, if one exists or is added"): no share
affordance for a lesson or course currently exists anywhere in `src/components` or `src/views`
(grepped directly) — RULING-061 §4 explicitly does not require building one this rev, so none
was built.

**This is a real, named checkpoint for Master/the operator**: create a `lesson_share_click` tag
in Kit's dashboard for form 9802920, supply its real numeric ID. At that point, wiring it into
`KIT_TAG_IDS` and `PLACEMENT_TAG` is a one-line mechanical follow-up, not new design — this SOW
names exactly what's needed so it doesn't need rediscovering.

## 7 — Full write-set, matches the charter exactly

`git status --short`: `scripts/social_card.py` (extended), `src/pages/courses/[slug]/lesson/
[lessonId].astro` (canonicalPath + image wiring), `src/lib/kitCatalog.ts` (additive constant
only), `src/lib/kitCatalog.test.ts` (new test case), and new `public/social/lessons/` (6
`.webp` files). No other stream's files touched — confirmed the concurrent font-vendoring
stream's paths (`content/config/profrod.brand.yaml`, `scripts/check-fonts.sh`,
`vendor/fonts/Fraunces-*`) do not appear in this session's `git status` at all.

## 8 — Gate status, all run this session after the full build

- `npx astro check` → 0 errors, 0 warnings.
- `npx vitest run` → 17 files, 149/149 pass (148 + 1 new `kitCatalog` case).
- `node scripts/content-lint/index.mjs --all` → 166 files, all pass their floor.
- `make images-check` (5 gates) → all green; `check-social-cards` scans 18 (was 12,
  +6 lessons, 0 missing/stale).
- Re-confirmed the pre-existing `social-cards` stream's own course-card crawler check is
  unaffected by this rev's shared-script extension.

## 9 — Generated artifacts for Master's review (uncommitted, per instruction)

`public/social/lessons/agentic-workflows-with-claude--01-reframe-tab-complete-to-agent.webp`,
`public/social/lessons/claude-code-for-business--01-reframe-from-chatbot-to-coworker.webp`,
`public/social/lessons/tools-memory-and-multi-agent-systems--01-from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies.webp`,
`public/social/lessons/transformation-tracker-with-claude-code--01-felt-versus-measured-transformation.webp`,
`public/social/lessons/two-architectures--01-the-question-nobody-asks-before-building.webp`,
`public/social/lessons/why-agents-fail--01-the-demo-worked-the-project-failed.webp` — one per
real `isPreview: true` lesson, matching RULING-061 §2c's scope exactly.

Diagnostic `*.preview-200w.png` downscale-test files were generated during verification and
deleted before finishing — not part of the deliverable.

**Left uncommitted**, per instruction: all five write-set files plus the 6 generated `.webp`
cards are present in the working tree, unstaged, for Master's review.

## 10 — Carry-forward / restaufwand

**restaufwand: 2** —
1. **The Kit tag ID checkpoint** (§6): a real, named blocker requiring Master/operator action
   in Kit's own dashboard, not something this stream can resolve unilaterally. `ledger`'s
   `kit-tag-added-additively` claim is marked `state: BLOCKED`, not `SHIPPED`, to keep this
   honest rather than rounding a partial land up to done.
2. **Extending beyond the 6 preview lessons to all 96** — explicitly named in RULING-061 §2c
   as a deliberate, later follow-on, not silently dropped, same discipline as every prior
   `social-cards` scope limit.

**Channel audit:** no ruling-request opened this rev. RULING-061 fully specified the card
content, mechanics, scope, and tag requirements; the one genuine blocker (§6) is a credential/
dashboard-access checkpoint, not a design ambiguity — named plainly rather than escalated as if
it were a ruling question.

— lesson-sharing, 2026-08-18
