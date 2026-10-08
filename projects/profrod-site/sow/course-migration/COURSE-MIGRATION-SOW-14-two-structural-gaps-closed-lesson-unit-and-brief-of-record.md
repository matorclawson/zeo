---
sow: course-migration
project: profrod-site
rev: a
n: 14
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 13
lifecycle: CLOSEOUT-RECORD
requested_by: "spawn message, course-migration seat, this session, citing RULING-053"
incarnation: 4053094f
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: fcd5dad0eb82148a263722c8808d7892656bec5f
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-053"
done_when: "All 9 why-agents-fail lessons carry an explicit capability objective and prerequisite pointer, _course.md names the capstone and what it proves, and each lesson's completed brief is carried forward as an auditable frontmatter block — all additive, zero prose rewrite. node scripts/lint-content.mjs on all 9 lessons shows zero regressions against the SOW-13 baseline (90 90 91 93 90 92 92 91 91). make verify ends 'verify complete — safe to deploy'. Work committed by explicit pathspec, not pushed. Met in full this rev."
restaufwand: 0
ledger:
  - claim: tool-location-verified-fresh-not-trusted-from-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate course-migration /Users/rodbot/code/profrodai/org -> chain dir projects/profrod-site/sow/course-migration, latest file SOW-13 (n:13 rev:a status:SHIPPED), YOUR NEXT n: 14, supersedes: 13 — matching the spawn message's own suggestion, verified rather than assumed. zeo --inbox course-migration -> 0 truly open, 1 answered-by-ruling (SOW-1 <- RULING-047, unrelated), nothing blocking. incarnation 4053094f recorded via zeo --incarnation."
    gate: "zeo --locate / zeo --inbox, this session, against the real org corpus"
  - claim: charter-sow-13-and-ruling-053-read-in-full-before-touching-any-file
    state: FINDING
    commit: "n/a — read-only"
    check: "Read MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md (s2/s3/s4/s6, Amendment A1), COURSE-MIGRATION-SOW-13 in full, RULING-053 in full. Confirmed RULING-053's two named findings: (a) no lesson states a capability objective or prerequisite pointer, and _course.md never names the capstone; (b) the SOW-12 brief fields exist in full at git commit 9852345 under content/courses/_staging/why-agents-fail/lessons/, but were dropped from the live lesson files when 44b4761 moved content out of _staging/. Read all 9 live lesson files plus _course.md in full before writing anything, to ground every addition in that lesson's own content rather than a template."
    gate: "direct read of the charter, SOW-13, RULING-053, and all 9 live lesson files + _course.md, this session"
  - claim: capstone-identified-by-reading-lesson-08-not-by-trusting-rulings-suggestion-uncritically
    state: FINDING
    commit: "n/a — read-only"
    check: "RULING-053 s3(1) suggested lesson 08's Monday-morning exercise as the capstone candidate but explicitly asked this stream to verify against lesson 08's actual content rather than take the suggestion uncritically. Read lesson 08 in full: it is the course's cross-archetype synthesis lesson, closing with a five-step, five-hour 'Monday-morning' exercise gated on producing a working harness skeleton (manifest schema, verifier, one HITL gate, one defended failure mode) — a concrete, checkable deliverable, not a passive read. Lesson 09 (Archetype D) is explicitly framed in its own text as 'A bonus archetype' that comes after lesson 08's own closing CTA ('That's all nine lessons... Revisit any lesson, or take the Monday-morning plan from lesson 08 back to your own desk'), confirming lesson 08, not 09, is the structural capstone. Verdict: RULING-053's suggestion holds, confirmed by lesson 08's own text, not accepted on authority alone."
    gate: "direct read of lesson 08's and lesson 09's full bodies, this session"
  - claim: schema-and-zod-key-stripping-checked-directly-not-guessed-before-choosing-fix-b
    state: FINDING
    commit: "n/a — read-only"
    check: "RULING-053 named two acceptable fixes for finding (b) — (i) carry brief fields forward as non-rendering frontmatter, or (ii) file a pointer record to _staging/'s git history — and told this stream to check the schema and make verify before deciding, not guess. Read src/content.config.ts's courseLessons collection schema directly: a plain z.object({...}) with no .strict()/.passthrough() call anywhere in the file (grep confirmed). Zod's default behavior on a bare z.object() is to silently strip unknown keys from the parsed/typed object rather than fail validation — meaning an extra frontmatter key is safe for both the Astro build (stripped, no runtime effect) and content-lint (which parses frontmatter via gray-matter directly, tolerant of any keys, and scoreLesson()/scoreFrontmatter() in scripts/content-lint/score.mjs read only title/type/tableCount-shaped fields, never an unknown key). Verified empirically on lesson 01 alone before applying to all 9: added a full brief: block, ran node scripts/lint-content.mjs (score unchanged, 90/100) and npx astro check --minimumSeverity error (0 errors) — confirming the mechanism before committing to the pattern across the other 8 files. Chose option (i), carrying the COMPLETE brief (not a subset) forward per-lesson, plus an inline pointer comment naming the exact `git show 9852345:...` recovery command as a belt-and-suspenders record — a small superset of RULING-053's two named options rather than a silent third option, filed here as that choice."
    gate: "grep for .strict()/.passthrough() across src/content.config.ts and scripts/content-lint/; direct read of scripts/content-lint/parse.mjs (gray-matter) and score.mjs (scoreLesson, scoreFrontmatter); node scripts/lint-content.mjs and npx astro check on lesson 01 alone, before-and-after, this session"
  - claim: all-9-lessons-plus-course-md-additions-grounded-in-each-files-own-content-and-own-completed-brief
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "Per lesson, the prerequisite pointer names the SPECIFIC prior-lesson capability the lesson's own text assumes (charter s3's progressive-layering law made concrete), not a generic 'read the previous lesson': lesson 01 (course opener, prerequisite: none, stated explicitly); lesson 02 (lesson 01's harness-vs-model distinction and compounding-error math — the exact math warning-sign-02 applies); lesson 03 (lessons 01-02, the negative checklist this lesson's positive checklist complements); lesson 04 (lessons 01-03, the executive's diagnostic — this lesson's own opening line asks the reader to already accept the harness/model split); lesson 05 (lesson 04's manifest contract and cost-of-wrong matrix, both filled in concretely here — lesson 04's own closing line names lesson 05 as where the vocabulary gets applied first); lesson 06 (lesson 05's manifest/verifier discipline plus lesson 04's trajectory-poisoning/bullied-agent vocabulary, now at higher stakes — lesson 06's own text states the human-approval gate is new here); lesson 07 (lesson 04's cost-of-wrong matrix and the two loop failures, explicitly NOT re-explained per this lesson's own framing, only referenced and sharpened); lesson 08 (lessons 04-07, the capstone synthesis — lesson 08's own opening section states readers have 'walked through three shapes'); lesson 09 (lesson 06's structured-half need for a policy-bound dialogue engine, which lesson 06's own text names as 'a distinct engineering need... several purpose-built dialogue engines exist' and points forward to lesson 09 by name). Every capability-objective line states an ACTION the reader can do ('ask five specific questions', 'design the five-component architecture', 'run a monthly calibration check'), never a topic label, per charter s2's own distinction. _course.md's longDescription addition names lesson 8 by number as the capstone and states what completing its five-hour exercise proves (a working harness skeleton: manifest, verifier, one HITL gate, one defended failure mode) — grounded directly in lesson 08's own content, confirmed above, not invented."
    gate: "direct read of each lesson's own body (this session, prior to any edit) cross-checked against the prerequisite/objective line written for it; direct read of lesson 08's Monday-morning steps block for the _course.md capstone claim"
  - claim: brief-of-record-carried-forward-in-full-per-lesson-not-a-subset
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "For each of the 9 lessons, ran git show 9852345:content/courses/_staging/why-agents-fail/lessons/<file>.md directly this session and copied the COMPLETE brief block (source, target/door, thesis, misconception, receipts[], keyword, lineage, blocks[], not-this, and rework_flag where present — lessons 06/08/09 carry rework_flag, all three preserved verbatim) into the live file's frontmatter under a new brief: key, plus a leading comment naming the exact git show recovery command and explaining why the block is safe (unknown-key stripping, confirmed above) rather than asserting it without evidence. No brief field dropped, none summarized down — the point of fix (b) was to stop future audits from needing a second git show, so a lossy carry-forward would have half-solved it."
    gate: "git show 9852345:content/courses/_staging/why-agents-fail/lessons/<file>.md for each of the 9 files, this session, diffed by eye against what was written into each live file's brief: block"
  - claim: richness-dilution-caught-and-fixed-not-waved-through
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "First pass (plain bold prose for the prerequisite/objective lines, no block) regressed lesson 02 90->89 and lesson 08 91->90 on node scripts/lint-content.mjs --json. Diagnosed by hand: scoreLesson()'s richness term (scripts/content-lint/score.mjs, weight 0.25, the highest-weighted dimension) is perThousand = (visual/words)*1000, where 'visual' only counts directives+tables+codeFences+images (parse.mjs's countVisualUnits) — added prose words with no accompanying visual unit mechanically dilute richness even though nothing about the addition was wrong. First fix attempt (trimming word count in the same plain-prose form) was insufficient — re-ran the lint and both files still regressed by 1 point. Root-caused precisely rather than guessing again: moved the SAME content into a ':::callout{type=\"info\" title=\"Before you start\"}' block on all 9 lessons, which both (a) increments types.size, helping richness's diversity term and engagement's block-type-count term, and (b) is independently correct per content-kit's own rule ('a reader must not miss it while skimming' — exactly what a binding capability-objective/prerequisite line is, per charter s2, not decorative emphasis a plain bold line would have been). Re-ran the full 9-file lint after the callout conversion: zero regressions, avg improved 91->92, min held 90, max held 93. This was diagnosed and fixed as a real defect per the task's explicit instruction, not waved through with a lower bar."
    gate: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md --json, run three times this session (baseline, after first plain-prose pass showing 2 regressions, after the callout-block fix showing zero) — diffed dimension-by-dimension by hand to find the exact cause before choosing the fix"
  - claim: all-9-lessons-zero-regression-course-md-unchanged-schema-and-astro-check-clean
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md (human-readable form, post-commit): 01=90 02=91 03=91 04=93 05=91 06=92 07=92 08=91 09=93, avg 92, min 90, max 93 — every file at or above its SOW-13 baseline (90 90 91 93 90 92 92 91 91), zero findings on any file. _course.md (frontmatter pack): 69/100 before and after the longDescription edit, byte-identical dimensions (seo 100, structure 80, richness 50, media 70, engagement 50, craft 60) — confirmed by linting a git-show'd pre-edit copy against the live post-edit file side by side. npx astro check --minimumSeverity error: 0 errors, both before the first brief: block was added (baseline) and after all 9 files + _course.md were edited (post-commit) — confirms the extra brief: frontmatter key never breaks the Zod schema or the content-collection typecheck."
    gate: "node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md and --json form, this session, pre-edit and post-commit; node scripts/lint-content.mjs content/courses/why-agents-fail/_course.md --json against a git-show'd HEAD copy and the live post-edit file; npx astro check --minimumSeverity error, this session, pre-edit and post-commit"
  - claim: make-verify-clean-post-commit-all-9-steps
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "make verify, full run, post-commit: [1/9] static gates pass, [2/9] lint pass (all content files including the 10 touched here, plus the corpus's other courses, articles — no cross-file regression), [3/9] typecheck passes (one pre-existing, unrelated astro(4000) warning in src/layouts/BaseLayout.astro, not touched by this rev, not an error), [4/9] test: 98/98 tests pass across 14 suites, [5/9] build (Astro SSG) completes, 98 pages built, [6/9] discovery OK, [7/9] client-deps OK (122 island chunks, no Node APIs), [8/9] js-budget OK (chrome capped on all 97 pages), [9/9] content-ready OK (no Placeholder in published collections). Full run ends 'verify complete — safe to deploy', exit code 0."
    gate: "make verify, full run, this session, post-commit, output read step-by-step not just the tail line"
  - claim: committed-by-explicit-pathspec-not-pushed-per-scope
    state: SHIPPED
    commit: "profrod-site@fcd5dad"
    check: "git add content/courses/why-agents-fail/_course.md content/courses/why-agents-fail/lessons/01-....md [... all 9 named individually, not -A or .]; git status --short pre-commit showed exactly these 10 files as the working tree's only changes, nothing else touched (no site nav, no enrollment surface, per charter s6). git commit landed as fcd5dad, directly on top of e71104e (a Master-authored trunk-merge-guard commit that landed on origin/main between SOW-13 and this rev — unrelated to this stream's own work, confirmed by git log --oneline showing 1501dd0/e71104e as Master's own commits, not touched or re-authored here). git status post-commit: 'ahead of origin/main by 2 commits' (fcd5dad plus the pre-existing e71104e that was already on origin before this session started), working tree clean. No push, merge, or rebase attempted."
    gate: "git status --short pre-commit and post-commit; git add with explicit filenames (verified in the transcript, no -A/. used); git log --oneline -3, this session, post-commit"
---

# COURSE-MIGRATION SOW-14 — RULING-053's two structural gaps closed: lesson-unit elements + brief-of-record

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** `SOW-13` (continuation of
the chain, not a correction of it).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 — the lesson-unit checklist this rev
closes: capability objective, prerequisite pointer, `_course.md`'s capstone; s3 — progressive
layering, the pedagogy law grounding every prerequisite pointer written here; s6 — no site-nav
or enrollment-surface change, untouched), `COURSE-MIGRATION-SOW-13-lessons-04-07-lifted-to-
publish-bar.md` (the prior rev, whose `RULING-REQUESTED` on commit `44b4761`'s authorship
`RULING-053` answers), `RULING-053-operator-confirmed-authorship-and-force-pass-findings.md`
(the ruling that spawned this rev — its s2 findings (a) and (b), its s4 next-act, both closed
here in full).

## WHAT THIS REV DOES

RULING-053's s5 FORCE pass (run by the `content-editor` role) found the prose across all 9
`why-agents-fail` lessons and `_course.md` strong — not touched here — but two structural gaps
against charter s2, both additive:

**(a)** No lesson stated an explicit capability objective or a prerequisite pointer; `_course.md`
never named the capstone or what it proves.

**(b)** The completed briefs `SOW-12` produced (source/thesis/misconception/receipts/keyword/
lineage/blocks/not-this) existed only in `_staging/`'s git history at commit `9852345`, severed
from the live lesson files when `44b4761` moved content out of `_staging/` and rewrote each
file's frontmatter down to the site's minimal publish schema.

Both closed this rev, additively, with zero change to any lesson's prose substance.

## FIX (a) — CAPABILITY OBJECTIVE + PREREQUISITE POINTER, PER LESSON

Each of the 9 lesson files now opens with a `:::callout{type="info" title="Before you start"}`
block naming:

- **Prerequisite** — the SPECIFIC prior-lesson capability the lesson assumes, per charter s3's
  progressive-layering law ("each lesson assumes exactly the prior lessons' capabilities and
  says so"), not a generic "read the previous lesson." Traced to each lesson's own text: lesson
  02's prerequisite names lesson 01's compounding-error math because lesson 02's own warning
  sign 02 applies that exact math; lesson 05's prerequisite names lesson 04's manifest contract
  because lesson 04's own closing line points to lesson 05 as where it gets filled in; lesson
  07's prerequisite explicitly says the trajectory-poisoning/bullied-agent mechanics are NOT
  re-explained here, matching lesson 07's own text ("were introduced in the harness-engineering
  lesson... Here they're not just present").
- **After this lesson, you can** — a CAPABILITY, never a topic label, per charter s2's own
  distinction ("ask five specific questions," "design the five-component architecture," "run a
  monthly calibration check" — not "learn about warning signs" or "understand Archetype C").

`_course.md`'s `longDescription` now names lesson 8 by number as the course's capstone and
states what its five-hour Monday-morning exercise proves: a working harness skeleton (manifest
schema, deterministic verifier, one placed human-in-the-loop gate, one named defense against a
catalogued failure mode) produced within the session, not just read about. This traces directly
to lesson 08's own closing content — its `:::steps` block and the checkpoint that follows it —
read in full before writing the claim, not assumed from `RULING-053`'s suggestion alone (see the
`capstone-identified-by-reading-lesson-08` ledger claim: lesson 08's own closing CTA frames
lesson 09 as a bonus that comes *after* "the Monday-morning plan," confirming 08 is the
structural capstone, not 09).

## FIX (b) — BRIEF-OF-RECORD CARRIED FORWARD, OPTION (i), CHECKED AGAINST THE SCHEMA FIRST

Read `src/content.config.ts`'s `courseLessons` schema directly before choosing between
`RULING-053`'s two named options. It is a bare `z.object({...})` — no `.strict()`, no
`.passthrough()` anywhere in the file or in `scripts/content-lint/`. Zod's default behavior on a
plain object schema is to silently strip unknown keys from the typed/parsed result rather than
fail validation, and `content-lint`'s own scorer (`scripts/content-lint/score.mjs`) parses
frontmatter via `gray-matter` directly and only reads `title`/`type`/`tableCount`-shaped fields —
never an unknown key. Verified this empirically on lesson 01 alone before touching the other 8:
added a full `brief:` block, ran `node scripts/lint-content.mjs` (score held at 90/100,
unchanged) and `npx astro check --minimumSeverity error` (0 errors) — the mechanism confirmed
before committing to the pattern.

Chose **option (i)**: each of the 9 lessons now carries its `_staging/` brief's COMPLETE field
set — `source`, `door`, `thesis`, `misconception`, `receipts[]`, `keyword`, `lineage`, `blocks[]`,
`not-this`, and `rework_flag` where the original brief had one (lessons 06, 08, 09) — under a
non-rendering `brief:` frontmatter key, recovered directly via `git show 9852345:content/courses/
_staging/why-agents-fail/lessons/<file>.md` for each file individually and copied in full, not
summarized. A small superset of `RULING-053`'s two named options: alongside the carried-forward
brief itself, each file also carries an inline comment naming the exact `git show` recovery
command as a belt-and-suspenders pointer, so a future audit has both the field values inline
*and* an unambiguous path back to the git-history record if the inline copy is ever questioned.
Filed here as that choice, not silently substituted for what `RULING-053` named.

## A REAL REGRESSION, CAUGHT AND FIXED, NOT WAVED THROUGH

The task's own instructions required zero lint regression. The first pass — plain bold-text
`**Prerequisite:**`/`**After this lesson, you can:**` lines, no block — regressed lesson 02
(90→89) and lesson 08 (91→90). Diagnosed by hand rather than re-guessing: `scoreLesson()`'s
`richness` term (`scripts/content-lint/score.mjs`, weight `0.25`, the single highest-weighted
dimension) is driven by `visual units per 1000 body words`, where a "visual unit" only counts
directives, tables, code fences, and images (`parse.mjs`'s `countVisualUnits`) — plain prose
never counts. Adding prose words with no accompanying visual unit mechanically dilutes richness
even when the addition is substantively correct. A first fix attempt (trimming the same
plain-prose wording) was insufficient — the lint still showed both files regressed by 1 point
after trimming. Root-caused precisely instead of guessing a third time: moved the identical
content into a `:::callout` block on all 9 lessons. This fixes the mechanical dilution (a
callout increments `types.size`, which both `richness`'s diversity term and `engagement`'s
block-type-count term reward) as a side effect of what was already the pedagogically correct
choice — `content-kit`'s own rule for when a callout earns its place is "a reader must not miss
it while skimming," which is exactly what a charter-s2-binding capability objective and
prerequisite pointer is, not decorative emphasis. Re-ran the full 9-file lint after the
conversion: **zero regressions**, average improved.

## SCORES, BEFORE AND AFTER

`node scripts/lint-content.mjs content/courses/why-agents-fail/lessons/*.md`:

| Lesson | SOW-13 baseline | This rev | Delta |
|---|---|---|---|
| 01 — The Demo Worked | 90 | 90 | 0 |
| 02 — Five Warning Signs | 90 | 91 | +1 |
| 03 — What Good Looks Like | 91 | 91 | 0 |
| 04 — Why Harness Engineering Exists | 93 | 93 | 0 |
| 05 — Archetype A | 90 | 91 | +1 |
| 06 — Archetype B | 92 | 92 | 0 |
| 07 — Archetype C | 92 | 92 | 0 |
| 08 — Synthesis / Capstone | 91 | 91 | 0 |
| 09 — Archetype D | 91 | 93 | +2 |

`avg 92 (up from 91), min 90 (unchanged), max 93 (unchanged)` — **zero regressions**, three
lessons improved as a side effect of the callout-diversity fix, none regressed.

`content/courses/why-agents-fail/_course.md` (frontmatter pack): `69/100` before and after,
byte-identical per-dimension scores — the `longDescription` capstone addition did not move any
scored dimension.

`npx astro check --minimumSeverity error`: `0 errors`, both before the first `brief:` block was
added and after all 10 files were edited.

`make verify`: all 9 steps pass — gates, lint, typecheck (one pre-existing unrelated warning in
`BaseLayout.astro`, untouched by this rev), 98/98 tests, build (98 pages), discovery,
client-deps, js-budget, content-ready — ending `✓ verify complete — safe to deploy`.

## WHAT THIS REV DOES NOT DO

No lesson's prose substance rewritten — every addition is either a new opening `:::callout`
block or a non-rendering `brief:` frontmatter key. No re-litigation of `44b4761`'s authorship —
`RULING-053` closed that by direct operator confirmation, cited here, not re-derived. No site-nav
or enrollment-surface change (charter s6, untouched). No push, merge, or rebase — `git status`
post-commit: `ahead of origin/main by 2 commits` (`e71104e`, a pre-existing Master commit that
landed on `origin/main` between SOW-13 and this rev, and `fcd5dad`, this rev's own), working tree
clean. Operator eyes not attempted — per the spawn message's own instruction, that is a separate,
later checkpoint this stream does not perform.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The one live choice this rev made beyond
what `RULING-053` named verbatim — carrying the COMPLETE brief forward (not a subset) plus an
inline recovery-command pointer as a superset of option (i) — is stated in the "FIX (b)" section
above, not left for a later distiller pass to reconstruct from the diff alone. The richness
regression, its cause, and its fix are filed in full above, including the failed first attempt,
so a future audit does not need to rediscover the same dilution mechanism from scratch.

## RESUME POINTER

Next act, per `RULING-053` s4: operator eyes on all 9 lessons + `_course.md`, now that both
structural gaps are closed and `make verify` is green. That checkpoint is explicitly out of
scope for this stream (spawn message s7) — Master's or the operator's own act next.

— `course-migration` stream, 2026-08-16.
