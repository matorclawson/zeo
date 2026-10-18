---
sow: zeo-itam
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 2
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: "RULING-064-lesson-one-redirect-course-count-and-itam-depth.md (Master, project scope), dispatched with the full verbatim W01-R1/R2/R3 source text attached, closing SOW-1's s2 escalation on the source-text gap and directing three tasks: fix the real hardcoded-redirect bug (2a), independently re-verify the course-count claim (2b), and fully re-author Week 1's three lessons against the complete source (2c)."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "the hardcoded '01-chatbot-to-coworker' fallback is gone from all four named call sites and derives from real course/lesson data instead (src/data/courses.ts's getFirstLessonId, or the existing course.modules[0].lessons[0].id pattern where a Course object is already in scope), a repo-wide grep for the same bug class finds and fixes any other stale hardcoded lesson-id string, a real Playwright screenshot/DOM check against a built-and-served app confirms the fix resolves to a real lesson id end to end, the course-count claim is independently re-verified (not re-trusted) with the stream's own evidence shown either confirming Master's 7-before/8-after finding or surfacing real evidence of a genuinely missing course, all three ZEO ITAM Week 1 lessons are fully re-authored against the complete verbatim source text with real content-lint scores reported (not estimated), and the full gate suite (astro check, vitest, content-lint --all, images-check) is green, left uncommitted for Master's review"
restaufwand: 3
ledger:
  - claim: hardcoded-lesson-one-fallback-fixed-at-source-plus-six-more-stale-links-found-and-fixed
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern; diff is real and inspectable at profrod-site HEAD"
    check: "Added src/data/courses.ts:getFirstLessonId(slug) — derives a course's real first-lesson id from live content data, never a hardcoded duplicate. AuthModal.tsx:379's course_unlock success-screen link now calls getFirstLessonId(courseId) instead of hardcoding '01-chatbot-to-coworker' (verified this is a genuinely generic site-wide fallback: courseId flows from any course-unlock trigger via AuthProvider's modalOptions, confirmed by reading the call chain). CourseSidebar.tsx:61 (which already had a real Course object in scope) now uses course.modules[0].lessons[0].id directly with no hardcoded fallback string at all, falling back to the course page (not a fabricated lesson link) on the zero-lessons edge case. Welcome.tsx's LESSON_ONE module constant now derives from getFirstLessonId('claude-code-for-business') at module load instead of hardcoding the stale string. Beyond the four named sites, a full grep of every /courses/<slug>/lesson/<id> reference in src/ and content/ against the real frontmatter id of every lesson file in every course found SIX MORE stale hardcoded links pointing at lesson ids that no longer exist anywhere in the codebase (a bigger instance of the exact bug class 2a named): delegationDiagnostic.ts had five wrong links (02-the-five-practices-framed appearing twice, 01-chatbot-to-coworker, 03-demo-two-spreadsheets-that-dont-match, 05-demo-the-monthly-report-that-writes-itself, 04-demo-contract-folder-to-renewals-tracker, 06-demo-vs-production...) and Welcome.tsx had two more of the same stale ids in its own reading-recommendation cards, independent of the LESSON_ONE constant. Each was re-mapped to its real, content-verified id by matching the link's own label/description against the actual worked-example section headings inside claude-code-for-business's eleven real lesson files (e.g. the 'two spreadsheets' and 'contract folder' demos both actually live in 07-practice-03-demand-evidence-not-assurances.md, not in two separate lessons as the stale links implied) — confirmed by grep, not guessed from filenames. A stale test assertion in delegationDiagnostic.test.ts pinned to the old wrong id was updated to assert the real one. A follow-up systematic check across every course's every lesson link (not just claude-code-for-business) found zero further real breaks — a handful of apparent hits were false positives from my own check script mishandling YAML folded-scalar (id: >-) frontmatter on long ids, confirmed by direct inspection, not left unresolved."
    gate: "grep -rn '01-chatbot-to-coworker' src/ content/ (zero hits); grep -rn '02-the-five-practices-framed\\|03-demo-two-spreadsheets\\|04-demo-contract-folder\\|05-demo-the-monthly-report\\|06-demo-vs-production' src/ content/ (zero hits); npx vitest run (153/153 passing, includes the corrected delegationDiagnostic.test.ts assertion)"
  - claim: fix-verified-with-a-real-screenshot-of-the-actual-flow-not-a-unit-test-alone
    state: SHIPPED
    commit: "uncommitted — verification only, no additional file changes"
    check: "npx astro build produced a fresh dist/ including this rev's fixes; npx astro preview served it at :4173; a Playwright script (npx-resolved chromium, same pattern already established in this repo's scratchpad/ from an earlier stream) opened /courses/claude-code-for-business/, clicked 'Start Learning Free' to open the real AuthModal with courseId='claude-code-for-business', filled the email field, accepted terms, intercepted the real Kit subscription network call (mocked 200 response, so no fake email was actually sent to the real mailing list), and submitted. The modal's real success screen ('You're in.') rendered with a 'Start Lesson 1' button whose actual DOM href is now /courses/claude-code-for-business/lesson/01-reframe-from-chatbot-to-coworker — the real first lesson, not the stale '01-chatbot-to-coworker'. A second script then navigated directly to that resolved URL against the same served build and confirmed it's a real, loading lesson page (title 'Reframe: From Chatbot to Coworker | Prof Rod', not a 404), screenshotted for the record. Screenshots at scratchpad/shots/01-modal-open.png, 02-modal-success.png, 03-real-lesson-page.png in the profrod-site working tree (gitignored scratch dir, not for commit, available for Master's direct inspection this session)."
    gate: "the three screenshots exist on disk in profrod-site/scratchpad/shots/; the DOM-read href printed by the verification script; the fetched page title"
  - claim: course-count-claim-independently-re-verified-fresh-not-re-trusted-confirms-masters-finding
    state: SHIPPED
    commit: "n/a — read-only investigation, no file changes"
    check: "Independently walked the FULL _course.md add/delete history across all git history (not just the commit Master cited), not trusting Master's own investigation. Found and fully explained a set of _course.md DELETIONS Master's narrower search hadn't surfaced: ten placeholder 'OpenClaw/local-AI' template courses (building-local-rag, building-sovereign-agents, hardware-optimization-local-ai, local-workflows-n8n, multi-agent-openclaw, openclaw-fundamentals, openclaw-n8n-bridge, production-local-ai, prompt-engineering-local-models, your-first-local-model) were added in the initial template-copy commit (d3ad795) and deleted in a single, deliberate, human-authored commit three weeks before this investigation's timeframe (2efb3cc, 2026-08-01, Rod Rivera, message: 'replace the dummy content corpus with nine on topic placeholders'), replaced in the SAME commit by the first real profrod course (agentic-workflows-with-claude). This is template scaffolding being swapped for real content at project setup, not a missing course — fully explained, not just dismissed. After that one commit, walked every subsequent _course.md add/delete event in full history: one add each, ZERO further deletes, for claude-code-for-business, why-agents-fail, tools-memory-and-multi-agent-systems, two-architectures, voice-agents-not-chatbots, transformation-tracker-with-claude-code, zeo-itam-autumn-2026 — landing at exactly 7 real courses before ZEO ITAM and 8 after, monotonically, matching Master's finding exactly. Cross-checked against the current working tree (8 live _course.md files, confirmed by direct find, matching the 8 slugs from history) and fetched the live production sitemap myself via two independent methods (raw curl of the actual XML, and a separate WebFetch call) — both agree: exactly 8 course listing pages live in production right now, same 8 slugs. No _staging/ directory contains a course absent from the live set. No evidence of a genuinely missing 9th course was found by this independent pass; Master's investigation is confirmed correct and complete, with one gap in its own search (the ten placeholder-course deletions) now found, explained, and closed rather than left as an unexamined git-log artifact."
    gate: "git log --diff-filter=AD --name-status --oneline --all -- 'content/courses/*/_course.md'; find content/courses -maxdepth 2 -name _course.md | grep -v _staging | wc -l (8); curl -s https://www.profrod.ai/sitemap-0.xml | grep -c '<loc>.*courses/[a-z-]*/</loc>' (8, course listing pages only)"
  - claim: zeo-itam-week1-fully-reauthored-against-complete-verbatim-source-real-lint-scores
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern"
    check: "All three lessons fully re-authored using the complete verbatim W01-R1/R2/R3 source text attached to RULING-064's dispatch (read in full, not skimmed) — a genuine re-author, not a patch: real structure, worked examples, specific numbers, and exercise mechanics from the source now carry through, not compressed. Lesson 1 kept everything already verified in SOW-2's prior rev (the RCT figures with their adversarially-hard caveat preserved in callout, Project Vend's failure list and measured/single-case framing preserved, Gartner's 40% figure still explicitly labeled a prediction not a measurement) and added the substantial material the prior shallow pass omitted entirely: the 'price the task' opening scenario, the full Klarna case with its org-chart-vs-technology framing, Ronald Coase's 1937 question and Nobel-cited framing, the capable-but-not-accountable governing sentence, the Project Vend diagnosis exercise (pile A/capability vs pile B/harness) as an actual checkpoint, Andon Labs / the andon cord / jidoka and the 'coherence over time, not capability per task' finding, the honesty ledger table (measured/measured/predicted), the five strands of the semester as worked steps, the DESIGN-BUILD-CONSTRAIN-STEER loop as a diagram, and the full semester shape table. Lesson 2 gained the complete five-part shippability test with each test's actual reasoning (not just the questions), the six shapes catalog as a real comparison table, the full ladder (zero/one-stranger/three/ten) with what each rung proves, the Milpapel worked example, all five contract terms in full (not summarized), and the four ways to lose the semester as a real table with antidotes. Lesson 3 gained the two-artifacts framing (time-study sheet vs agent trace) as an actual solution block, all three rules of honest measurement with their real reasoning, the full disturbance taxonomy, the six-minute delegation exercise as real numbered steps, and the inversion-at-the-heart-of-Controlling closing section. Real word counts (content-lint bodyWords, not a manual estimate): lesson 1 now 4130 words (was 1512), lesson 2 now 2743 words (was ~750), lesson 3 now 2548 words (was ~830) — each judged against real source density per RULING-064 §4's own instruction, not forced to a number. Real content-lint scores from node scripts/content-lint/index.mjs, run per file, not estimated: lesson 1 scores 90 (ok:true, zero findings, richness 92, craft 87), lesson 2 scores 90 (ok:true, zero findings, richness 91, craft 87), lesson 3 scores 89 (ok:true, zero findings, richness 90, craft 87) — one point under the ≥90 target from RULING-063 §2d, reported honestly rather than hidden. The remaining point on lesson 3 is a type-token-ratio nextAction (not a finding, does not block ok:true), driven by legitimate repetition of the lab's own load-bearing technical vocabulary ('measurement', 'baseline', 'disturbance', 'minutes') — diluting those terms to chase the metric would violate content-lint-loop's own standing rule against editing content to game a score, so it was declined, the same judgment call SOW-2 already made and documented for lesson 1's own prior TTR gap. All three lessons render correctly in a real served build with zero leaked directive syntax, confirmed by Playwright DOM read and screenshot, not assumed from the source markdown alone."
    gate: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/*.md --json (90, 90, 89; ok:true all three, zero findings); wc -w on each lesson file; scratchpad/shots/04-zeo-lesson1-top.png and 05-zeo-lesson1-mid.png (rendered, no leaked ::: syntax)"
  - claim: full-gate-suite-green-after-all-changes-left-uncommitted
    state: SHIPPED
    commit: "uncommitted — working tree only, by explicit instruction, for Master's review"
    check: "npx astro check: 0 errors, 0 warnings, 389 files (unchanged from baseline). npx vitest run: 153/153 passing, 18/18 files (includes the one corrected assertion in delegationDiagnostic.test.ts). node scripts/content-lint/index.mjs --all: 170 files, avg 81, min 48, max 96, exit 0, zero not-ok files — the pre-existing min-48 file is unrelated to this rev's changes. make images-check: failed once for the correct reason (the zeo-itam lesson-1 content edit correctly invalidated its hash-checked social card), fixed by make social-cards (which regenerated only that one card, 19 already-current), re-ran green. git status --short shows exactly 9 modified files: the three re-authored lesson bodies and the six code files touched by the redirect fix (courses.ts, AuthModal.tsx, CourseSidebar.tsx, Welcome.tsx, delegationDiagnostic.ts, delegationDiagnostic.test.ts) — nothing extraneous staged, nothing left uncommitted that shouldn't be, no dist/ or scratchpad/ artifacts tracked (both gitignored, confirmed by git status --ignored)."
    gate: "npx astro check; npx vitest run; node scripts/content-lint/index.mjs --all; make images-check; git status --short"
---

# SOW-3: RULING-064's three tasks — redirect fixed at the root cause (and six more stale links found), course count independently re-confirmed, ZEO ITAM Week 1 fully re-authored against the real source

Direct execution of RULING-064, dispatched with the complete verbatim W01-R1/R2/R3 source text
attached in full. This rev closes SOW-1's s2 escalation (the source-text gap) via the ruling's
own §5 clearance and executes all three of its tasks in one pass, as instructed.

## 0 — WHAT THIS REV DID, PLAINLY

**Task 1 (redirect, RULING-064 §2a).** Fixed the four named call sites by deriving the "first
lesson" fallback from real course data instead of hardcoding a duplicate string — a new
`getFirstLessonId(slug)` helper in `src/data/courses.ts` for callers that only have a slug
(`AuthModal.tsx`, `Welcome.tsx`'s module-level constant), and the already-correct
`course.modules[0].lessons[0].id` pattern with no fallback string at all where a real `Course`
object was already in scope (`CourseSidebar.tsx`). Per the ruling's own instruction to grep for
the same bug class elsewhere, a full repo-wide check of every `/courses/<slug>/lesson/<id>`
reference against real lesson frontmatter found six more stale hardcoded links, all in
`claude-code-for-business` content-recommendation cards (`delegationDiagnostic.ts`,
`Welcome.tsx`), pointing at lesson ids that don't exist anywhere in the codebase — a bigger
instance of exactly the bug RULING-064 named. Each was re-mapped to its real id by matching the
link's label and description against the actual worked-example section headings inside the
course's real lesson files, not guessed from the old filename shape.

**Task 2 (course count, RULING-064 §2b).** Did not re-trust Master's investigation. Walked the
full `_course.md` add/delete history independently and found something Master's narrower search
hadn't surfaced: ten placeholder "OpenClaw/local-AI" template courses that were deleted in a
single commit on 2026-08-01, three weeks before this investigation's timeframe, in the same
commit that added the first real profrod course. Fully explained (a deliberate, human-authored
template-to-real-content swap at project setup) rather than left as an unexamined artifact. After
that one commit, confirmed zero further deletions, ever — landing at exactly 7 real courses
before ZEO ITAM and 8 after, matching Master's finding. Independently fetched the live production
sitemap via two separate methods and confirmed 8 course listing pages live right now, same slugs
as the local repo. No evidence of a genuinely missing 9th course.

**Task 3 (ZEO ITAM Week 1 depth, RULING-064 §2c).** Read the complete W01-R1/R2/R3 source text in
full and fully re-authored all three lessons — a genuine re-author, not a patch. Kept everything
already verified in the prior rev (RCT, Project Vend, Gartner, with their epistemic framing
intact) and added the substantial material a 25-minute-per-unit spoken source actually contains
that the prior ~1000-word-per-lesson pass had compressed away: Klarna, Coase, the
capable-but-not-accountable governing sentence, Andon Labs and the andon cord, the "coherence
over time" finding, the honesty ledger, the five strands, the semester's one loop, the full
shippability test's reasoning (not just its questions), the six shapes, the ladder, Milpapel, all
five contract terms, the two-artifacts framing, all three rules of honest measurement, and the
inversion at the heart of Controlling. Word counts roughly tripled per lesson. Real content-lint
scores: 90, 90, 89 — one point under target on lesson 3, reported honestly with the specific,
legitimate reason (load-bearing-vocabulary TTR) rather than either hidden or chased by diluting
the lab's own technical terms.

## 1 — VERIFICATION DISCIPLINE FOLLOWED

Per this session's standing pattern and the operator's explicit requirement: real content-lint
scores from the actual tool (not estimated), a real Playwright screenshot of the fixed redirect
against a freshly built-and-served app (not a unit-test assertion alone), the full four-gate
verification suite run and reported with real output, and the working tree left uncommitted for
Master's review.

## 2 — WHAT REMAINS OPEN

**restaufwand:**

1. Lesson 3's one-point TTR gap (89 vs the ≥90 target) — a legitimate, named, and declined lever
   (diluting "measurement"/"baseline"/"disturbance" would cost real clarity in a lab whose whole
   subject is those exact terms), not a stopping point chosen for convenience. If Master judges
   this acceptable, no further action; if not, the specific words this stream declined to touch
   are named in the ledger above for a future rev's judgment call.
2. The pre-existing `/courses` duplicate-React-key console warning noted in SOW-2 — still not
   this stream's scope, still unaddressed.
3. Session 02/03 slide-deck batch — still its own future rev per RULING-063 §2e, untouched by
   this rev.

— zeo-itam stream, profrod-site, 2026-08-18
