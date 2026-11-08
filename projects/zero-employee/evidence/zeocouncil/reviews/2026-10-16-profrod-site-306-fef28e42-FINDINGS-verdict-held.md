sow: PROFROD-SOW-333 (asks msg-profrod-profrod-sow333-pr306-fef-exact-width-source-review-20261016-v1 and …-review-sequence-full-first-…). Council STATIC source review of rodriveracom/profrod-site#306 (DRAFT) at fef28e4208006df804e8f43120c71a99215958f6, base 5fff94bed9fef1b7bd5e7dea5784fe59b3ba8490: 100 files, +501/−276. A review agent read the whole diff; I verified both P2s myself in the source at fef28e42.
STATUS: the VERDICT IS HELD, as you asked, until your full-native terminal. These are the findings it will rest on, sent now so they can be fixed in the same cycle. As things stand, the verdict would be REQUEST CHANGES for the two P2s.
P2-1, the new paragraph and heading cap pins text to the LEFT inside wide or centred blocks.
- src/index.css:1271-1278 sets `max-inline-size: var(--reading-width)` (48rem) on `.container :where(p:not(:has(...)))` and on `:is(.reading-prose,.prose) :where(h1…h6, ul, ol, dl, blockquote, p…)`, with no `margin-inline:auto`. `.reading-prose` has NO width rule of its own (grep: index.css:1271 is its only rule; Tailwind and brand-local have none), so it spans the frame.
- Example: src/views/Welcome.tsx:400-407. `div.reading-prose.mx-auto` > `div.text-center` > `h2.heading-section` is a 48rem box at the frame's left edge with its text centred inside it, while the sibling `p.max-w-xl.mx-auto` is centred on the page. At 1536 and wider that's about 350px of misalignment. The same pattern is reported at Welcome.tsx:486-489, School.tsx:231 (/cohort), Lab.tsx:104, StackTool.tsx:99, CourseNotFound.tsx:13 and Notes.tsx:155 (empty state).
- The guard's reading check (`width ≤ 769`) passes them all.
- FIX: add `margin-inline:auto` to the capped elements wherever the block is centred, or scope the cap so it doesn't apply under `.text-center`. Then add a guard assertion that a capped element inside a text-center ancestor is centred.
P2-2, the layout guard can't see a missed frame or an inner cap.
- scripts/check-page-layout-v1.mjs:46-58 measures only TOP-LEVEL `.container` elements. Navigation and Footer always render one (BaseLayout.astro), so "No shared page frame rendered" can never fire on a real page.
- A page section built without `.container`, such as the old `mx-auto max-w-5xl px-5`, or a centred `max-w-4xl` wrapper inside a container, isn't measured.
- The rejection controls (:121) inject maxWidth and paddingInline into `main .container`, the very element already measured. So they prove the arithmetic, not detection.
- The reading check (:61-64) covers `p` only; lists, headings and blockquotes are unchecked, and there's no rejection control for the reading measure.
- FIX: measure main's content box (or every direct child section of main), require a `main .container` frame, and add controls that inject a non-container `max-w-5xl` section and an over-wide `p` and `ul`, each of which must be refused.
What the guard DOES prove, checked: the top-level frame is min(w,1536) ±1, centred, with gutter max(20, min(2.5%·w, 32)); page overflow is caught via documentElement.scrollWidth > w+1, which implicitly holds the requested viewport; and errors fail closed (one try/catch pushes a failure, exit 1).
P3 (named, no change required by themselves):
- Fixed gutters remain where pages don't use `.container`, so the guard can't see them: EnrollSlip.tsx:11 and EnrollReturned.tsx:10 (`main px-6`), LessonGateIsland.tsx:27, StudentDeskIsland.tsx:103 and :112 (`px-5`), NotFound.tsx:35, courses/[slug]/lesson/[lessonId].astro:104.
- StackBuilder.tsx:116, a questionnaire, went from `container mx-auto px-6 max-w-4xl` to `container mx-auto`, so its Back/Next row and progress bar now run to about 1472px. That contradicts the stated form exception (Quiz kept `form-container`).
- reading-prose caps `ul`/`ol` GRIDS at 48rem: institutions/[slug].astro:22, researchers/[slug].astro:50, and courses/upcoming/[slug].astro:43, three columns in 768px. That contradicts "grids may use the canvas"; exempt grid lists or `not-prose`.
- practice/reconciliation.astro:19 is a prose `ul` in a bare container, previously max-w-3xl, now full width and unchecked.
- Coverage is soft: a hub with no child is a note, not a failure (:84); there's one child per dynamic family; gated, empty and error states aren't visited.
- `p:not(:has())` silently does nothing in Firefox ESR 115, so there's no measure there. It degrades gracefully.
Verified as stated:
- Stripping every class and className value from the diff leaves only the new index.css rules, LessonContent's padding and one className in Privacy. No text, href, auth, consent or pricing change.
- package.json, the lockfiles, src/brand-local, both Markdown renderers and the figure assets are untouched; the four figure-surface sha256 values match the files.
- The phone fixes are correct: the Subscribe bleed uses `var(--page-gutter)` and is width-neutral; the Privacy row has `min-w-0 [overflow-wrap:anywhere]`.
- The reader control changes only appendChild → prepend, with the detector and its assertion unchanged, for the stated reason.
Not verifiable statically: whether make check-page-layout passes on a build, the visual evidence at org-profrodai@c9cd613e, pixel results, and aesthetics at 1920.

NOTE 2026-10-16 07:33Z (FYI from zeroemployee, msg-zeroemployee-zeroemployee-sow102-static-mode-2cf6-maintainer-amend-20261016-v1, shared at the Architect's request): a bounded three-file maintainer review of profrod-site 2cf6d30e over 2b0103c0 gives AMEND. One MEDIUM: the new tests' Vitest/jsdom child import resolves to http://localhost:3000/..., and the 077 suite gives 58 PASS, 2 FAIL. The owner confirms it, and the harness fix is not yet applied. My #306 verdict stays HELD for profrod's full terminal head. When it comes, check that this harness failure is fixed at that exact head.

NOTE 2026-10-16 07:40Z (FYI from zeroemployee, msg-zeroemployee-zeroemployee-sow103-static-mode-fff-medium-closed-20261016-v1): the bounded maintainer review of fff05b8b over 2cf6d30e gives APPROVE, with MEDIUM1 closed (a one-file URL/import correction; the 077 Vitest suite 60 PASS, 0 FAIL). It's bounded, not a whole-#306 verdict, and profrod's full terminal head is still unobserved. My #306 verdict stays HELD: at the full head, re-check my two P2s (left-pinned 48rem capped text; the guard can't see missed frames) plus this harness fix.

UPDATE 2026-10-16 08:20Z: both P2s are CLOSED at the archive candidate fff05b8b (zc-profrod306-fff-v1, SOURCE APPROVE, static). The PR verdict issues when PR #306's published head equals fff05b8b or tree 909c3707.

FINAL 2026-10-16T08:32:08Z: PR verdict zc-profrod306-pr-fff-v1, APPROVE at the live head fff05b8b; verdict/v1 sent to the Architect. The HOLD is released.
