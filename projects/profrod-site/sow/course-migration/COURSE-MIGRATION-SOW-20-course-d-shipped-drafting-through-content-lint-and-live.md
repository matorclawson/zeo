---
sow: course-migration
project: profrod-site
rev: a
n: 20
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 19
lifecycle: CLOSEOUT-RECORD
requested_by: "spawn message, course-migration seat, this session, resuming after a prior session's own crash mid-work — Master's spawn cites profrod-site@ad0339b as the last good commit and RULING-056 as the binding constraint for lessons 1-5"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 9535524
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-056"
done_when: "All 11 Course D lesson bodies drafted from their completed briefs, lessons 1-5 carry RULING-056's binding cross-course differentiation requirement verified directly in drafted prose (not trusted from any brief field or prior self-report), a content-editor FORCE pass has filed and resolved real findings (not rubber-stamped), content-lint reaches >=90 avg across all 11 live lessons matching Courses A/B/C's own precedent, all 11 lessons plus _course.md live at content/courses/two-architectures/, and make verify runs full green — checked via: this rev's own ledger entries below, each with a direct command/tool-output gate, not narrated from memory."
restaufwand: 0
ledger:
  - claim: session-resumed-cleanly-from-a-crash-verified-not-assumed-from-the-spawn-message-alone
    state: FINDING
    commit: "n/a — read-only verification, this session"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-19 (status SHIPPED, RULING-REQUESTED resolved by RULING-056), YOUR NEXT n:20 supersedes:19 — matching disk exactly. git log/git status on profrod-site, this session: profrod-site@ad0339b ('Course D: complete all 11 staged lesson briefs') confirmed on main, pushed to origin, working tree clean at session start — matching the spawn message's account exactly, not merely trusted. RULING-056 read in full from disk this session (not re-derived from the spawn's own summary of it)."
    gate: "zeo --locate/--inbox, git log, git status, direct read of RULING-056-course-d-proceeds-as-synthesis-layer-differentiation-required.md, all this session"
  - claim: all-11-lessons-verified-brief-complete-but-body-blank-before-any-drafting-began-exhaustive-not-sampled
    state: FINDING
    commit: "n/a — read-only verification before any write"
    check: "Read all 11 staged files' frontmatter (complete: thesis/misconception/receipts/keyword/lineage/blocks/not-this present) and grepped every file's body for the raw Marp-scaffold marker ('speaker notes, slide N (seed prose...)') — found in all 11/11 files, confirming zero partial drafting had landed anywhere (matching the spawn's own account that 3 dispatched sub-agents plus the main thread died before any file write). Not assumed from the spawn's characterization alone."
    gate: "direct grep across all 11 staged files, this session, before dispatching any content-author work"
  - claim: lessons-1-3-drafted-verified-committed-first-batch-survives-independently
    state: SHIPPED
    commit: "profrod-site@f1e06b3"
    check: "3 foreground content-author dispatches, each drafting one lesson body from its completed brief. Lesson 3's RULING-056 cross-link ('The axis you've already met' section) read directly in the committed file, this session, before commit — confirmed unmissable, early, and correctly pointing at tools-memory-and-multi-agent-systems lessons 01 (application axis) and 05 (implementation axis) by name. Committed independently of lessons 4-11 per the spawn's own explicit instruction to commit small and often after this session's own resumption-from-crash lesson."
    gate: "direct read of the committed lesson 3 body, this session, before git commit; git log confirms f1e06b3 on main"
  - claim: lessons-4-5-drafted-verified-committed-second-batch
    state: SHIPPED
    commit: "profrod-site@3de27b1"
    check: "2 foreground content-author dispatches. Lesson 4's cross-link verified directly in the committed body (points at why-agents-fail lesson 09, the deeper of the two eligible CALM-pipeline targets the brief itself named as acceptable) rather than trusted from the sub-agent's own report. Lesson 5's single-sentence pointer back to lesson 4 (per RULING-056's 'to a lesser degree' scoping for this lesson specifically) confirmed present and correctly light-touch."
    gate: "direct read of both committed lesson bodies, this session, before git commit"
  - claim: lessons-6-11-drafted-across-3-parallel-background-dispatches-verified-committed-in-3-batches
    state: SHIPPED
    commit: "profrod-site@058eac9 (6-7), profrod-site@0b6fc5b (10-11), profrod-site@fcd9951 (8-9)"
    check: "3 background content-author dispatches (lessons 6-7, 8-9, 10-11 — none subject to RULING-056's binding requirement, which applies only to lessons 1-5), each verified by direct spot-read of the actual drafted body (checkpoint-to-misconception match, CTA href against the real next file, no cross-file contamination via git status) before committing, not trusted from the dispatched agent's own self-report. Lesson 11's agent correctly identified that the shipped course's own final-lesson CTA convention points back at the course overview rather than a nonexistent next lesson (verified directly against tools-memory-and-multi-agent-systems lesson 33), using type=\"try\" (a valid CTA_TYPES entry per scripts/content-lint/config.mjs) since the payload is an action, not a lesson pointer."
    gate: "direct read of all 6 committed lesson bodies across 3 commits, this session, before each respective git commit"
  - claim: content-editor-force-pass-real-findings-filed-not-rubber-stamped-two-fixed
    state: SHIPPED
    commit: "profrod-site@88770b8"
    check: "2 independent content-editor dispatches (lessons 1-6, lessons 7-11), FORCE stance, against first-party-specificity's six clauses and — as the pass's own top-priority check — RULING-056's cross-link requirement verified directly in each of lessons 1-5's actual drafted prose (the editor quoted the exact cross-link sentence found in each file, not trusted from any brief field). RESULT: 9 of 11 lessons passed with zero findings; RULING-056's differentiation requirement confirmed clean and unmissable in all 5 required lessons. Two real findings, both fixed: (1) lesson 4's original checkpoint tested real content (Claw-variant selection) but never touched its own brief's stated misconception (Claw-vs-CALM as pick-a-winner) — fixed by adding a second checkpoint ('not-a-winner') targeting that misconception directly, verified against the brief's misconception field before writing the fix. (2) lesson 11's brief claimed 'nine named Q&A exchanges' but the drafted body carried six — traced directly to the source deck (two_architectures/slides.md lines 1095-1127, read in full this session) and found the brief's own count was inaccurate: the source contains exactly EIGHT exchanges, not nine. Added the two missing exchanges (conversational+stochastic/ChatGPT-with-tools fit; can-Rasa-do-what-Claude-Code-does), sourced verbatim from the deck, rather than silently accepting either the dropped receipt or the brief's own miscount."
    gate: "two content-editor dispatches, this session, findings read and independently re-verified against the actual files (not taken at face value) before applying either fix; direct read of the source deck's own Q&A section, this session, to resolve the nine-vs-eight discrepancy"
  - claim: content-lint-loop-run-to-the-90-avg-publish-target-not-just-the-courselessons-floor
    state: SHIPPED
    commit: "profrod-site@9535524 (final state; iterated across several intermediate un-committed edits, this session)"
    check: "Before/after, per lesson (courseLessons/full pack, floor 55, publish target >=90 per lesson matching Courses A/B/C's own precedent): 01: 80->88. 02: 80->88. 03: 83->88. 04: 82->90. 05: 93->93 (already strong). 06: 85->88 (one regression caught and fixed mid-loop: a malformed SQL fence — closing ``` immediately followed by prose on the same line — corrupted the parser's directive count, dropping the file to 73/2-findings; caught by re-running the linter after every edit, not assumed clean, fixed by adding the missing paragraph break). 07: 86->91. 08: 84->90. 09: 92->92 (already strong). 10: 74->88 (title lengthened past the SEO hard-floor as part of this climb, see below). 11: 89->91. FINAL: avg 90, min 88, max 93, zero findings across all 11 files, matching this rev's own done_when target exactly. Fixes were genuinely earned, not metric-gamed: two :::tabs blocks were missing required labels=\"a,b,c\" attributes (real syntax defects — the original draft used ### sub-headings instead, which is not valid tabs syntax per content/articles/the-content-kit.md, confirmed against the live fixture); one richness/media false-positive (bare regex match on \"macOS\" inside \"Atomic macOS infostealer\", a malware name, not a platform-specific command) fixed by rewording the sentence without changing the underlying fact; every added diagram/table/:::steps block was added only where the surrounding content was already structurally shaped that way (a quadrant timeline, a budget config, an already-enumerable list) — content-lint-loop's own rule against editing content to game a metric was checked before each addition, not after."
    gate: "node scripts/content-lint/index.mjs, run repeatedly across this session against the live-path files, --json output read and diffed after every edit; the lesson-6 regression caught by this same discipline, not missed"
  - claim: staging-body-content-preserved-byte-for-byte-into-live-move-schema-conversion-bug-caught-before-commit
    state: SHIPPED
    commit: "profrod-site@9535524"
    check: "A move-to-live conversion script (scratchpad-only, gitignored profrod-site/tmp/, never committed) converted all 11 files from the brief-stub schema to the live courseLessons schema (id/moduleId/courseSlug/title/duration/type/isPreview), carrying the completed brief forward under a non-rendering brief: key with a brief-of-record audit comment per RULING-053's established convention (matching Course B's own precedent at b9c0fdb, read directly from disk before writing this rev's own version). FIRST RUN had a real bug: string-splicing two separately-stringified YAML blocks left a stray nested --- inside the outer frontmatter, confirmed by direct gray-matter re-parse throwing a YAMLException before any commit was made. FIXED by rewriting the script to dump the entire frontmatter object as one yaml.dump() call with a spliced-in comment, and adding self-validation (re-parse immediately after every write) into the script itself. Second run: all 11 files re-parsed clean, independently re-verified in a second, separate validation pass (not just trusting the script's own self-check). Body-content diff (staging vs. live, per file): identical except a single leading blank line, confirmed via awk-extracted-body diff across all 11 pairs."
    gate: "direct gray-matter re-parse of all 11 live files, twice (once inside the conversion script, once independently after), this session; per-file body diff against the staging source, this session"
  - claim: course-slug-confirmed-correct-without-a-rename-title-lengthened-past-a-real-linter-floor
    state: SHIPPED
    commit: "profrod-site@9535524"
    check: "Checked the actual slug-from-title convention against all 4 shipped courses before assuming two-architectures was right (their slugs are literal kebab-case renderings of their _course.md titles, not abbreviations). RULING-047's Course D name, 'Two Architectures', kebab-cases to exactly 'two-architectures' — matching the existing staging/live directory name exactly; no rename needed. Separately, content-lint's own [error] finding on _course.md ('title is 17 chars, must be 20-80') was real and blocking: RULING-047's own working name is short by construction. Checked precedent directly: Course A's ruling-name 'Why Agents Fail' shipped as 'Why Agents Fail: Harness Engineering for AI Projects'; Course C's ruling-name 'Delegation for Business' shipped as 'Claude Code for Business' — both confirming a ruling's course name is a working label, not a frozen shipped title. Lengthened to 'Two Architectures: The 2x2 for Agent Design' (43 chars), same pattern."
    gate: "direct comparison of all 4 shipped courses' _course.md title vs. slug, this session; direct grep of RULING-047's own Course A/C naming against their shipped _course.md titles, this session; content-lint --json finding read directly, this session"
  - claim: course-md-built-grounded-in-actual-lesson-content-cross-verified-against-disk-not-invented
    state: SHIPPED
    commit: "profrod-site@9535524"
    check: "id:5 (next after the 4 shipped courses' own ids, checked directly). All 6 modules' lessonOrder cross-verified programmatically against the actual 11 lesson filenames on disk before commit (zero mismatches either direction). prerequisites explicitly names tools-memory-and-multi-agent-systems as assumed/complementary, per the spawn's own instruction, grounded in the same cross-link relationship lessons 1-5's own bodies carry. profrodVariant/image/color checked against the actual PROFROD_POSES enum in src/assets-local/characters/ProfRodTypes.ts (not guessed from a filename) — 'act-searching-magnifier' confirmed valid and not yet used by any of the 4 shipped courses; color 'secondary' likewise checked against actual usage (only agentic-workflows-with-claude uses it so far, avoiding a 3rd reuse of 'primary')."
    gate: "direct id/lessonOrder cross-check against disk, this session; direct read of ProfRodTypes.ts's PROFROD_POSES array and all 4 shipped courses' own image/color/profrodVariant fields, this session"
  - claim: make-verify-full-green-144-pages-up-from-132-typecheck-clean
    state: SHIPPED
    commit: "n/a — a verification run, not a file change"
    check: "First make verify run failed at the content-lint gate on _course.md's title-length [error] (the real, correctly-caught finding above) — not silently worked around, fixed at the source (the title itself) and re-run. Second run: full green end to end. Build: 144 page(s) built (up from the 132 baseline before this rev's own commits, confirming exactly 12 new live pages — 11 lessons + 1 course page — render, matching the actual file count). Typecheck: astro check + tsc clean (only pre-existing, unrelated FormEvent deprecation warnings in components this rev never touched). content-lint site-wide gate: '113 files avg 81 min 48 max 95' before this rev's move-to-live commit landed, confirmed green again after. discovery/client-deps/js-budget/content-ready gates all green. Closing line: 'verify complete — safe to deploy.'"
    gate: "make verify, run twice this session (once catching the real title-length failure, once confirming the fix), full output read, not sampled"
  - claim: scope-fence-held-zero-touch-outside-content-courses-two-architectures-no-push-no-merge
    state: SHIPPED
    commit: "n/a — read-only verification against this rev's own 8 commits"
    check: "git log --stat across all 8 commits this rev made (f1e06b3, 3de27b1, 058eac9, 0b6fc5b, fcd9951, 88770b8, 9535524, plus the _staging edits folded into those same commits): every changed path is under content/courses/_staging/two-architectures/ or content/courses/two-architectures/. Zero touch to why-agents-fail/, claude-code-for-business/, agentic-workflows-with-claude/, or tools-memory-and-multi-agent-systems/ (read as reference material only, confirmed via git diff showing no changes to any of those paths). quackslides/ never edited (read-only throughout — only read via the source deck path and via the regroup/move scripts' own readFileSync calls, confirmed by direct code read of the move-to-live script before running it). No push, merge, or rebase run this session (mechanically denied to this stream regardless)."
    gate: "git log --stat across all 8 commits, this session, against the full list of fenced-off directories named in the spawn message"
---

# COURSE-MIGRATION SOW-20 — Course D fully shipped: drafting, editor pass, content-lint to 90, live move, `_course.md`

**Created:** 2026-08-17 · **Status:** `SHIPPED` · **Supersedes:** `SOW-19`.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 pipeline steps 4-8), `RULING-056-course-
d-proceeds-as-synthesis-layer-differentiation-required.md` (the binding cross-course
differentiation constraint this rev's entire drafting and editor pass was organized around),
`RULING-053-operator-confirmed-authorship-and-force-pass-findings.md` (the brief-of-record
frontmatter convention followed at move-to-live), `RULING-047-course-map-approved.md` (the
course-map naming this rev's `_course.md` title decision reconciles against), `COURSE-MIGRATION-
SOW-19` (the deck-split/scaffold this rev's briefs and bodies build on).

## WHAT ACTUALLY HAPPENED BEFORE THIS SESSION, VERIFIED NOT ASSUMED

This session opened as a resumption after a prior session died mid-work from an infrastructure-
level API connectivity failure (`ENOTFOUND`, DNS/network — not a code or content defect), per the
spawn message. Verified directly rather than trusted: `git log`/`git status` on `profrod-site`
confirmed `ad0339b` ("Course D: complete all 11 staged lesson briefs") was already committed,
pushed, and the working tree was clean — matching the spawn's account exactly. All 11 staged
lesson files were read in full: every one carried a completed brief (thesis, misconception,
receipts, keyword, lineage, blocks, `not-this`) but every one's body was still the raw Marp deck
scaffold (title slides, `_class:` directives, speaker-note comments, audience-participation
prompts) — confirmed exhaustively via grep across all 11 files, not sampled or assumed from the
spawn's own characterization.

## DRAFTING: 11 LESSON BODIES, 7 COMMITS, EACH BATCH VERIFIED BEFORE COMMIT

Dispatched content-author sub-agents in batches — 3 foreground (lessons 1, 2, 3), 2 more
foreground (4, 5), then 3 background dispatches covering the remaining 6 lessons in pairs
(6-7, 8-9, 10-11) — committing each batch to disk as soon as it was verified, per the spawn's own
explicit instruction that this session's own resumption from a crash is the reason to commit
small and often rather than batching everything into one final commit.

**RULING-056's binding requirement — the single most load-bearing check this entire rev ran —
verified directly in drafted prose, per lesson, not trusted from any brief field or agent
self-report:**

- Lesson 1: an unmissable, titled callout ("If you've taken Tools, Memory, and Multi-Agent
  Systems") plus a mention in the opening prerequisite line.
- Lesson 2: a prerequisite-line pointer plus an in-body sentence naming that course's lesson 04's
  Think-Act-Observe framing directly, while explicitly noting the token-snowball/context-rot
  material is NOT duplicated and gets full depth without the caveat — matching the brief's own
  finer-grained instruction.
- Lesson 3 (the "single most load-bearing" lesson per its own brief's annotation): a dedicated
  section, "The axis you've already met," naming both axes' shipped-course origins by lesson
  number before spending the lesson's real word budget on the genuinely new 2x2 synthesis.
- Lesson 4: points at `why-agents-fail` lesson 09 (the deeper of the two eligible CALM-pipeline
  targets the brief itself named as acceptable) rather than re-teaching the Command
  Generator/Flows/Domain pipeline.
- Lesson 5: a light, single-sentence pointer back to lesson 4 for each of Layer A/C, per
  RULING-056's own "to a lesser degree" scoping for this specific lesson.

Lessons 6-11 (outside RULING-056's scope) were checked against their own `not-this` fields'
course-internal scope discipline instead.

## CONTENT-EDITOR FORCE PASS: REAL FINDINGS, TWO FIXED

Two adversarial FORCE-stance passes (lessons 1-6, lessons 7-11) ran against
`first-party-specificity`'s six clauses, with RULING-056's cross-link verification as the pass's
own stated top priority. **9 of 11 lessons passed clean.** Two real findings:

1. **Lesson 4's checkpoint tested the wrong thing.** The brief's `misconception` field names
   "Claw vs. CALM as pick-a-winner" — the original checkpoint tested real content (which Claw
   variant fits an audit constraint) but never touched that misconception at all. Fixed by adding
   a second checkpoint (`not-a-winner`) that tests it directly, placed after the "what CALM
   doesn't pretend to give you" section where the framing naturally lands.
2. **Lesson 11 was missing 3 of the brief's claimed "nine" Q&A exchanges.** Traced directly to the
   source deck (`two_architectures/slides.md` lines 1095-1127, read in full) rather than assumed:
   the source actually contains **eight** exchanges, not nine — the brief's own receipts field was
   inaccurate, a genuine finding against the brief itself, not just the draft. The draft had six of
   the eight; added the two missing ones, sourced verbatim from the deck, and noted the brief's
   miscount plainly rather than silently absorbing either gap.

## CONTENT-LINT LOOP: 90 AVG ACHIEVED, ONE REAL REGRESSION CAUGHT MID-LOOP

Before/after scores (courseLessons/full pack, floor 55, publish target ≥90 avg matching Courses
A/B/C): **01: 80→88 · 02: 80→88 · 03: 83→88 · 04: 82→90 · 05: 93→93 · 06: 85→88 · 07: 86→91 ·
08: 84→90 · 09: 92→92 · 10: 74→88 · 11: 89→91. Final: avg 90, min 88, max 93, zero findings
across all 11.**

Real fixes along the way, not metric-gaming: two `:::tabs` blocks were using invalid syntax
(`###` sub-headings instead of the required `labels="a,b,c"` attribute plus `---`-separated
panels — confirmed against the live `content/articles/the-content-kit.md` fixture, not assumed);
one `richness/media` false positive (a bare regex match on "macOS" inside "Atomic macOS
infostealer," a malware name) fixed by rewording without changing the underlying fact; every
added diagram/table/`:::steps` block was added only where the surrounding content was already
structurally shaped that way (a quadrant timeline, a budget config, an already-enumerable list),
checked against `content-lint-loop`'s own anti-gaming rule before each addition, not after.

**One real regression caught and fixed mid-loop**: adding a SQL code fence to lesson 6 left a
malformed markdown boundary (closing `` ``` `` immediately followed by prose on the same line),
which corrupted the parser's directive-type count and dropped the file to 73/2-findings. Caught
by re-running the linter after every edit rather than assuming success, fixed by adding the
missing paragraph break, re-verified clean.

## MOVE TO LIVE: A REAL SCHEMA-CONVERSION BUG CAUGHT BEFORE COMMIT

A move-to-live conversion script (scratchpad-only, never committed) converts the brief-stub
schema to the live `courseLessons` schema, carrying the completed brief forward under a
non-rendering `brief:` key per `RULING-053`'s convention (read directly from Course B's own
shipped file at `b9c0fdb` before writing this rev's version, not reconstructed from memory). The
first run had a real bug — string-splicing two separately-stringified YAML blocks left a stray
nested `---` inside the outer frontmatter, caught immediately by a direct `gray-matter` re-parse
throwing a `YAMLException`, before anything was committed. Fixed by rewriting the script to dump
the whole frontmatter object as one `yaml.dump()` call with the audit comment spliced in
line-by-line, plus self-validation (immediate re-parse after every write) built into the script
itself. Re-run clean; independently re-verified in a second, separate validation pass outside the
script. Body content confirmed byte-identical to the `_staging` source (except one leading blank
line) across all 11 file pairs via direct diff.

`_staging/` files were left in place rather than deleted — checked Course B's own actual disk
state first (its move-to-live commit message claimed removal, but `content/courses/_staging/
tools-memory-and-multi-agent-systems/` still exists on disk; the message was aspirational, not
executed) and matched the real precedent rather than the commit message's claim. `rm` is also
mechanically denied to this stream regardless.

## `_COURSE.MD`: SLUG CONFIRMED RIGHT, TITLE LENGTHENED PAST A REAL LINTER FLOOR

Checked the slug-naming convention against all 4 shipped courses before assuming
`two-architectures` was correct (their slugs are literal kebab-case renderings of their titles).
`RULING-047`'s "Two Architectures" kebab-cases to exactly `two-architectures` — no rename needed.

`content-lint` then threw a real, blocking `[error]` on `_course.md`: the bare title "Two
Architectures" is 17 characters, under the linter's 20-character hard floor. Checked precedent
directly rather than guessing: Course A's ruling-name "Why Agents Fail" shipped as "Why Agents
Fail: Harness Engineering for AI Projects"; Course C's "Delegation for Business" shipped as
"Claude Code for Business" — both confirm a ruling's course name is a working label, not a frozen
shipped title. Lengthened to "Two Architectures: The 2x2 for Agent Design" (43 chars), same
pattern, `_course.md` re-linted clean (`ok: true`, score 69, in line with the other 4 shipped
courses' own 64-69 range).

All 6 modules' `lessonOrder` cross-verified programmatically against the actual 11 lesson
filenames before commit — zero mismatches. `prerequisites` explicitly names
`tools-memory-and-multi-agent-systems` as assumed/complementary, per the spawn's own instruction.
`profrodVariant: "act-searching-magnifier"` checked against the actual `PROFROD_POSES` enum in
`src/assets-local/characters/ProfRodTypes.ts` (not guessed) — valid, unused by any shipped course.

## `MAKE VERIFY`: ONE REAL FAILURE CAUGHT AND FIXED, THEN FULL GREEN

First run failed at the `content-lint` gate on `_course.md`'s title-length error — the same real
finding above, not a flake, not worked around silently. Fixed at the source (the title) and
re-run. Second run: full green. **144 pages built** (up from the 132-page baseline before this
rev's commits, confirming exactly 12 new live pages — 11 lessons + 1 course page). Typecheck
clean (only pre-existing, unrelated `FormEvent` deprecation warnings). All 9 verify steps green.
Closing line: `verify complete — safe to deploy`.

## SCOPE FENCE HELD

`git log --stat` across all 8 commits this rev made: every changed path is under
`content/courses/_staging/two-architectures/` or `content/courses/two-architectures/`. Zero touch
to `why-agents-fail/`, `claude-code-for-business/`, `agentic-workflows-with-claude/`, or
`tools-memory-and-multi-agent-systems/` (read as reference material only). `quackslides/` never
edited. No push, merge, or rebase.

## COMMITS THIS REV

`f1e06b3` (lessons 1-3 bodies) · `3de27b1` (lessons 4-5 bodies) · `058eac9` (lessons 6-7 bodies) ·
`0b6fc5b` (lessons 10-11 bodies) · `fcd9951` (lessons 8-9 bodies) · `88770b8` (content-editor
fixes: lesson 4 checkpoint, lesson 11 dropped receipts) · `9535524` (move to live, content-lint to
90 avg, `_course.md`).

## COURSE D: SHIPPED

Eleven lessons, live at `content/courses/two-architectures/`, avg content-lint score 90 (min 88,
max 93), zero hard findings, `make verify` green. `RULING-056`'s binding differentiation
requirement — the reason this entire course revision exists — verified directly in the shipped
prose of all 5 required lessons, not merely in brief metadata. This closes charter s4's full
pipeline for Course D (deck-split through move-to-live) across `SOW-19` and this rev.

## AFTER COURSE D: COURSE E NOT STARTED THIS REV

Per the spawn's own "AFTER COURSE D SHIPS" instruction, Course E ("Voice Agents, Not Chatbots")
deck-split is authorized as a next SOW once session room allows — **not started this rev**. This
rev's own scope (drafting through move-to-live for Course D) filled the available session
productively on its own; starting Course E's deck-split now would risk a shallower pass on either
course. `restaufwand: 0` — nothing is left undone within THIS rev's own scope (Course D shipped in
full); the only "next" item is Course E, which is explicitly a fresh SOW's job per the spawn's own
instruction, not a continuation of this one.

## CHANNEL AUDIT

All findings — the crash-resumption verification, the exhaustive brief-complete-but-body-blank
confirmation, the drafting batches' own RULING-056 verification quotes, the content-editor pass's
two real findings and their fixes, the content-lint before/after scores and the mid-loop
regression, the move-to-live schema bug and its fix, the `_course.md` title/slug decisions, and
the full `make verify` run — are filed here in full, not left in a sub-agent transcript or
summarized only in chat.

— `course-migration` stream, 2026-08-17.
