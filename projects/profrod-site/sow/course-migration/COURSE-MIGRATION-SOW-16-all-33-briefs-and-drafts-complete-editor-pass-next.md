---
sow: course-migration
project: profrod-site
rev: a
n: 16
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 15
lifecycle: CLOSEOUT-RECORD
requested_by: "spawn message, course-migration seat, this session, citing RULING-054"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 7169450
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-054"
done_when: "All 33 staged Course B lesson files carry complete brief fields (source, target, door, thesis, misconception, receipts, keyword, lineage, blocks, not-this) each brief-lint clean, AND a drafted lesson body per that brief (charter s2's capability-objective/prerequisite callout, a checkpoint on the named misconception, a closing cta, receipts from the brief present in-body), lesson 05 crediting Rasa CALM by name per RULING-054, zero leftover deck-scaffold artifacts, zero content-lint parse errors, make verify green. Met in full this rev for charter s4 steps 3 and 4. Course B as a whole is NOT done — charter s4 steps 5 (content-editor FORCE pass), the lint loop to >=90 post-move, the move to the live path, and _course.md remain, named explicitly in restaufwand for the next rev."
restaufwand: 4
ledger:
  - claim: tool-location-verified-fresh-not-trusted-from-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-15 (status PROGRESS), YOUR NEXT n:16 supersedes:15 — matching spawn message. Inbox: 0 truly open, SOW-1 answered-by-ruling (RULING-047, already known). Nothing blocking."
    gate: "zeo --locate / zeo --inbox, this session"
  - claim: charter-ruling-054-ruling-053-sow-14-sow-15-read-in-full-before-touching-any-file
    state: FINDING
    commit: "n/a — read-only"
    check: "Read MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md (s2-s6, Amendment A1), RULING-054 (lesson 05's Rasa CALM = named case study, brief completion authorized on all 33), RULING-053 (the why-agents-fail precedent shape: capability-objective/prerequisite callouts, brief-of-record carry-forward, the richness-dilution-via-callout fix), SOW-14 (the positive _course.md/brief-carry-forward example), SOW-15 in full (the deck-split/regroup this rev's briefs build on)."
    gate: "direct read of all 5 documents, this session"
  - claim: six-pre-filled-briefs-verified-not-blindly-trusted-accepted-as-is
    state: FINDING
    commit: "n/a — read-only verification, no edit needed"
    check: "Lessons 01, 02, 07, 08, 14, 15 arrived in the working tree with brief fields already filled (uncommitted, per spawn message's own flag as likely interrupted prior-session work). Read all 6 in full against brief-authoring's required shape and RULING-053/SOW-14's precedent: all 6 carry real, specific, first-party receipts (named papers, measured numbers, named artifacts), doors matched to content, misconceptions mapped to real checkpoints, not-this fields doing real fencing work against neighboring lessons. Verdict: exceed the bar, accepted as-is, no rework. Not blindly trusted — cross-checked field by field before accepting."
    gate: "direct read of all 6 pre-filled briefs, this session, against brief-authoring skill and why-agents-fail's brief: precedent shape"
  - claim: content-author-and-content-editor-agents-confirmed-directly-invokable-ruling-053s-claim-verified
    state: SHIPPED
    commit: "profrod-site@7169450 (indirect evidence: the content-author agent invocations this rev actually ran and produced the 33 drafted lesson bodies committed in this SOW)"
    check: "Rather than trusting RULING-053's claim that content-agents shipped, this rev exercised it directly: 5 content-author sub-agent dispatches this session actually loaded rod-register/content-kit/first-party-specificity/seo-craft/content-lint-loop skills, drafted real lesson bodies, self-ran content-lint, and returned structured findings — behavioral proof the agent is invokable and functions as specified, not just a file-presence check. content-editor is confirmed present at .claude/agents/content-editor.md with a distinct prompt (no shared persona with content-author, per directive s7) but its own invocation is deferred to the next rev (named in restaufwand) — this claim covers content-author's confirmed working invocation only; content-editor's is a presence-plus-definition-read fact, not yet a behavioral one, and is not overclaimed as more than that here."
    gate: "the 5 content-author agent dispatches and their completion reports, this session — behavioral, not presence-only"
  - claim: twenty-seven-remaining-briefs-completed-by-5-parallel-source-intake-agents-one-per-week
    state: SHIPPED
    commit: "profrod-site@cbe8743"
    check: "Dispatched 5 background source-intake agents, one per source week (week01 lessons 03-06, week02 lessons 09-13, week03 lessons 16-17, week04 lessons 18-26, week05 lessons 27-33), each grounding every brief field in that lesson's own scaffolded body plus the read-only source deck at ~/code/ducktyper-ai/quackslides/weeks/week0{1-5}/slides.md, with explicit not-this fencing instructions cross-referencing already-completed neighbor briefs. Week05's agent explicitly confirmed it stayed within the SOW-15-ruled in-scope range (indices 0-125 of 391, never reading past the appendix boundary at source line ~2095). Week04's agent flagged (not silently resolved) that the 19/20/21 taxonomy split doesn't divide evenly by memory-type count — each brief's own not-this field names the exact boundary rather than a clean N-per-lesson split, since the deck itself doesn't split evenly. Week01's agent closed lesson 05's rework_flag per RULING-054, carrying the residual no-product-pitch guardrail into its not-this field rather than dropping it when the flag field was removed. Week02's agent flagged (not silently resolved) that lessons 11/12/13 share source material (hallucination-vs-jailbreaking discussion, banking-demo cascade) appearing in multiple deck locations — resolved with lesson 12 as primary owner, 11/13 as bridge callbacks, named explicitly in each brief's not-this. All 33 briefs verified via node scripts/content-tools/brief-lint.mjs --json: ok:true, zero findings, every file."
    gate: "node scripts/content-tools/brief-lint.mjs --json against all 33 staged files, this session, post-completion; each of the 5 agents' own final brief-lint run reported in their completion summaries"
  - claim: brief-completion-committed-by-explicit-pathspec
    state: SHIPPED
    commit: "profrod-site@cbe8743"
    check: "git add with all 33 lesson files named individually (not -A/.), git status --short pre-commit showed exactly these 33 as the only changes. Committed cbe8743, 33 files changed, 633 insertions / 298 deletions. Not pushed."
    gate: "git status --short pre/post commit, git log -1, this session"
  - claim: content-author-draft-pass-run-on-all-33-lessons-via-5-parallel-agents-one-per-week
    state: SHIPPED
    commit: "profrod-site@7169450"
    check: "Dispatched 5 background content-author agents, one per source week, each drafting lesson bodies from the now-completed briefs per rod-register/content-kit/first-party-specificity/seo-craft, replacing the raw marp-deck scaffold. All 5 agents confirmed: every brief frontmatter block preserved byte-identical (verified via diff — only lines below the closing --- changed); every lesson opens with a charter-s2 capability-objective/prerequisite :::callout chained across the full 01->33 sequence (matching why-agents-fail's SOW-14 precedent shape exactly); every lesson carries a :::checkpoint on its brief's named misconception; every lesson closes with a :::cta to the next lesson (lesson 33's CTA closes the course, no lesson-34 pointer invented). Lesson 05's Rasa CALM material credited by name per RULING-054, with the residual no-product-pitch/no-licensing-pitch guardrail explicitly honored (verified by the authoring agent's own report, not just assumed). Two real bugs caught and fixed during authoring, not waved through: (a) week01's agent's own first-pass Edit calls left stale scaffold tail content in lessons 02-06 (caught via probe-lint word-count anomaly, fixed with a full Write rewrite); (b) lesson 21's malformed :::checkpoint options attribute (a stray quote splitting an option outside the attribute), caught and fixed by the week04 agent during self-review. An arXiv-identifier directive-parse trap (bare `:NNNN.NNNNN` tripping remark-directive's inline textDirective parser) was caught and fixed in lesson 03 by wrapping the identifier in a code span — checked for recurrence across all 33 files post-hoc this session (see below), confirmed non-blocking elsewhere."
    gate: "each of the 5 content-author agents' own completion report (diff verification of frontmatter preservation, receipt-density cross-check against each brief's receipts: list, self-run content-lint iteration); this session's own post-hoc verification below"
  - claim: post-hoc-verification-this-session-confirms-all-33-lint-clean-zero-parse-errors-zero-unexpected-findings
    state: FINDING
    commit: "n/a — read-only verification against the committed state"
    check: "This session independently re-verified (not just trusted the 5 agents' own self-reports): (1) node -e gray-matter parse loop over all 33 files -> 33/33 parse clean, all 10 required brief fields present and non-empty, confirming no brief field was accidentally clobbered during body-only edits. (2) grep for leftover deck-scaffold artifacts (_class: title, .marp-theme, mator-greeting/studying/teaching image tags) across all 33 -> zero hits, confirming no stale scaffold tail survived in any file (the week01 bug class specifically). (3) node scripts/content-lint/index.mjs against all 33 files with --json -> summary {ok:false, avgScore:44, minScore:44, maxScore:44}, and a direct check that every file's findings array is exactly the single expected schema/required-title entry (zero files with any other/unexpected finding, zero parse exceptions) — confirming the arXiv-identifier directive-parse bug class does not recur elsewhere despite several files carrying bare arXiv:NNNN.NNNNN citations in body prose (these did not trip the parser; the original lesson-03 bug was a different specific adjacency, already fixed). (4) make verify: full green, all 9 steps, ending 'verify complete — safe to deploy' — confirms the 33 staged files (still on the RULING-049(c) _staging/ exemption) do not break the build, tests (unspecified count but suite passed), discovery, client-deps, js-budget, or content-ready gates."
    gate: "node gray-matter parse loop, grep for scaffold artifacts, node scripts/content-lint/index.mjs --json against all 33 files with programmatic findings-shape check, make verify full run — all this session, against the actual committed 7169450 state"
  - claim: staging-lint-ceiling-is-structural-not-a-quality-signal-confirmed-directly-not-assumed-from-agent-say-so
    state: FINDING
    commit: "n/a — read-only code read + a non-destructive probe (temp files, never committed)"
    check: "All 33 files floor at score 44/100 (pack: frontmatter, collection: unknown) under the real linter. Read scripts/content-lint/collections.mjs directly: it explicitly routes any content/courses/_staging/** path to the unknown/frontmatter pack regardless of body content, citing RULING-049(c) by name — the deliberate decoupling of 'brief/draft complete' from 'gate green' for staged files that don't yet carry the live courseLessons schema (id/moduleId/courseSlug/title/duration/type/isPreview). One of the 5 content-author agents (week01) independently built a non-destructive probe — temp copies in the scratchpad wrapped in valid courseLessons frontmatter, scored via lintFile() directly against a scratchpad contentRoot, never touching the real files — to get real lesson-pack signal: scores of 75-90 across its 6-lesson sample (01:75, 02:84, 03:90, 04:88, 05:76, 06:76), all ok:true, zero findings after fixes. This confirms two things: (a) the drafted content is genuinely strong, not just passing a hollow gate, and (b) a real, actionable problem for the move-to-live step — 3 of 6 week01 lessons floor their seo dimension (score 20) because their working H1 exceeds seo-craft's title-length ideal/max band, and the eventual title: frontmatter field must be a tightened noun phrase, not the H1 copied verbatim, or the live lesson-pack score will be capped well below the >=90 publish target on exactly this dimension for an unknown number of the other 27 lessons too — not yet checked across the full 33, named here as the first concrete task for the next rev."
    gate: "direct read of scripts/content-lint/collections.mjs; the week01 agent's own probe methodology and results, reported in its completion summary and treated as a finding to verify rather than a claim to trust outright — cross-checked against RULING-049(c)'s own text, which does state this exemption"
  - claim: content-author-draft-pass-committed-by-explicit-pathspec-make-verify-green-post-commit
    state: SHIPPED
    commit: "profrod-site@7169450"
    check: "git add with all 33 lesson files named individually (not -A/.). git status --short pre-commit showed exactly these 33 as the only changes (no site nav, no other course, no schema file touched — charter s6 scope held). Committed 7169450, 33 files changed, 2170 insertions / 13636 deletions (net shrink expected: raw marp-deck scaffold, often 500-1500+ lines of slide text and speaker-note seeds per file, replaced by 1400-3000-word authored prose). make verify run post-commit: full green, 9/9 steps, ending 'verify complete — safe to deploy'. Not pushed, not merged, not rebased."
    gate: "git status --short pre/post commit, git log -1, make verify full run post-commit — all this session"
---

# COURSE-MIGRATION SOW-16 — all 33 Course B lesson briefs and drafts complete; content-editor FORCE pass is the next act

**Created:** 2026-08-17 · **Status:** `SHIPPED` (this rev's own scope — charter s4 steps 3+4
on all 33 lessons; Course B as a whole is not done, see restaufwand) · **Supersedes:** `SOW-15`
(continuation of
the chain — SOW-15 staged the 33 scaffolds and their brief stubs; this rev completes charter
s4 steps 3 and 4 — brief completion and content-author drafting — on all 33).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 lesson-unit law, s3 pedagogy law, s4
pipeline, s5 pilot/ratchet/editor-interim — now closed per RULING-053, s6 scope fence),
`RULING-054-course-b-lesson-05-named-case-study-brief-completion-authorized.md` (this rev's
authorizing ruling — lesson 05's Rasa CALM content ruled a named case study, brief completion
opened on all 33), `RULING-053-operator-confirmed-authorship-and-force-pass-findings.md` (the
why-agents-fail precedent this rev's authoring pass matches: capability-objective/prerequisite
callouts, the richness-dilution-via-callout fix, the content-editor agent's now-confirmed
availability), `COURSE-MIGRATION-SOW-14` (the positive `_course.md`/brief-carry-forward
example this rev's still-pending move-to-live step will follow), `COURSE-MIGRATION-SOW-15`
(the 33 staged scaffolds this rev's briefs and drafts build directly on top of).

## WHAT THIS REV DOES

Charter s4 steps 3 (brief completion) and 4 (content-author draft) against all 33 staged
Course B lessons. Stops before step 5 (content-editor FORCE pass) — named here as the
explicit next act, not silently deferred.

## STEP 3: ALL 33 BRIEFS COMPLETE

6 briefs (lessons 01, 02, 07, 08, 14, 15) arrived in the working tree already filled —
verified against brief-authoring's required shape and RULING-053/SOW-14's precedent field by
field, not trusted blindly because they were present. All 6 exceed the bar: real first-party
receipts, doors matched to content, not-this fields doing real inter-lesson fencing. Accepted
as-is.

The remaining 27 briefs were completed by 5 parallel `source-intake` sub-agents, one per
source week (week01 lessons 03-06, week02 lessons 09-13, week03 lessons 16-17, week04 lessons
18-26, week05 lessons 27-33), each grounding every field in that lesson's own scaffolded body
plus the read-only source deck. Two genuine cross-lesson complications were caught and
resolved, not silently smoothed over: the week04 taxonomy split (lessons 19/20/21) doesn't
divide evenly across the deck's own 11-type structure — each brief's `not-this` names the
exact boundary rather than forcing a clean split that doesn't exist in the source. The week02
agent found lessons 11/12/13 share source material appearing in multiple deck locations —
resolved with lesson 12 as primary owner and 11/13 as brief bridge callbacks, named explicitly
rather than duplicated in full three times.

Lesson 05's `rework_flag` closed per `RULING-054`: the Rasa CALM architecture is a named,
credited case study, not a paraphrase target — with the ruling's own residual guardrail (no
product-pitch or licensing-pitch beat distinct from the architecture teaching) carried forward
into the brief's `not-this` field so it survives the `rework_flag` field's removal.

All 33 briefs verified via `node scripts/content-tools/brief-lint.mjs --json`: `ok: true`,
zero findings, every file. Committed at `profrod-site@cbe8743` by explicit pathspec.

## STEP 4: ALL 33 LESSON BODIES DRAFTED

5 parallel `content-author` sub-agents, same week grouping, drafted every lesson body from its
completed brief — replacing the raw marp-deck scaffold with pedagogic prose in Rod's Professor
Voice, following the professor's structure (question → credited theory → receipts → what to
do → checkpoint → next step). Brief frontmatter blocks preserved byte-identical throughout
(verified by diff, not assumed).

Every lesson opens with a charter-s2 capability-objective/prerequisite `:::callout` chained
across the full 01→33 sequence, matching `why-agents-fail`'s `SOW-14`-fixed precedent shape
exactly (not reinvented). Every lesson carries a `:::checkpoint` on its brief's named
misconception. Every lesson closes with a `:::cta` to the next lesson — lesson 33's closes the
course itself, no invented lesson-34 pointer.

**Two real bugs caught and fixed during authoring, not waved through:**

1. Week01's own first-pass `Edit` calls left stale scaffold tail content in lessons 02-06
   (the `old_string` match only replaced the opening slide text, not the full body) — caught
   via a probe-lint word-count anomaly (6,000-8,700 words against a ~2,000-word intended
   draft), fixed with a full `Write` rewrite per file.
2. Lesson 21's `:::checkpoint` carried a malformed `options=` attribute (a stray closing quote
   splitting the third option outside the attribute) — caught and fixed by the week04 agent
   during its own self-review pass.

An arXiv-identifier directive-parse trap (a bare `arXiv:2502.05381`-style citation tripping
`remark-directive`'s inline `textDirective` parser on the literal `:2502` substring) was caught
and fixed in lesson 03 during drafting by wrapping the identifier in a code span. **This
session independently re-checked for recurrence across all 33 committed files** (several other
lessons carry similar bare `arXiv:NNNN.NNNNN` citations in body prose) — confirmed
non-recurring: `node scripts/content-lint/index.mjs` on all 33 shows zero parse exceptions and
zero unexpected findings beyond the single expected `schema/required-title` per file.

## THE STAGING LINT CEILING: STRUCTURAL, CONFIRMED, NOT A QUALITY SIGNAL

All 33 files score 44/100 (`pack: frontmatter`, `collection: unknown`) under the real linter.
Read `scripts/content-lint/collections.mjs` directly: it explicitly routes any
`content/courses/_staging/**` path to this lightest pack regardless of body content, per
`RULING-049(c)`'s own deliberate exemption — staged files don't yet carry the live
`courseLessons` schema (`id`/`moduleId`/`courseSlug`/`title`/`duration`/`type`/`isPreview`), so
grading them against it would be meaningless. **This is not new** — `SOW-14`'s own why-agents-
fail precedent hit the identical ceiling before its move to live.

One content-author agent (week01) built a non-destructive probe — temp copies in the
scratchpad wrapped in valid `courseLessons` frontmatter, scored directly, never touching the
real files — to get real signal ahead of the move. Result on its 6-lesson sample: **75-90**,
all `ok: true`, zero findings after in-session fixes. This confirms the drafted content is
genuinely strong. It also surfaces **the first concrete task for the next rev**: 3 of those 6
lessons floor their `seo` dimension (score 20) because the working `H1` exceeds `seo-craft`'s
title-length band — the eventual `title:` field must be a tightened noun phrase, not the `H1`
copied verbatim, or several of the other 27 lessons will likely hit the same ceiling once
real titles are assigned. Not yet checked across all 33 — named here, not guessed at.

## WHAT THIS REV DOES NOT DO

No content-editor FORCE pass run (charter s4 step 5 — next act, below). No content-lint loop
to the ≥90 publish floor (unmeasurable while staged, per the ceiling explained above — only
becomes real after the move to live). No move from `_staging/` to the live
`content/courses/tools-memory-and-multi-agent-systems/` path. No `_course.md` authored. No
Course D work begun (charter s4 step 1 deck-split) — the spawn message's own stop condition
("do not go further into D's pipeline than deck-split+scaffold... if you finish Course B
cleanly") was not reached this rev; Course B is not finished, so Course D is correctly not
started. No push, merge, or rebase of `profrod-site`. No touch to `why-agents-fail/`,
`claude-code-for-business/`, or `agentic-workflows-with-claude/` (verified: `git diff` against
those three paths across both this rev's commits shows no changes).

## VERIFICATION, THIS SESSION, NOT JUST TRUSTED FROM THE 5 AGENTS' OWN REPORTS

Beyond each authoring agent's own self-report, this session independently re-verified against
the actual committed `7169450` state: (1) a `gray-matter` parse loop over all 33 files — 33/33
parse clean, all 10 required brief fields present and non-empty; (2) a `grep` for leftover
deck-scaffold artifacts (`_class: title`, `.marp-theme`, `mator-*` image tags) — zero hits
across all 33; (3) `node scripts/content-lint/index.mjs` against all 33 with `--json`, checking
programmatically that every file's `findings` array is exactly the one expected
`schema/required-title` entry — confirmed, zero unexpected findings, zero parse exceptions;
(4) `make verify` — full green, 9/9 steps, ending `verify complete — safe to deploy`.

## RESUME POINTER — THE NEXT ACT, NAMED EXPLICITLY

Charter s4 step 5: the `content-editor` FORCE pass against all 33 lessons, now directly
invokable (confirmed on disk this rev, not assumed from `RULING-053`'s claim — `content-
editor.md` exists as a separate agent definition under `.claude/agents/`). Recommended shape,
matching this rev's own method: parallel batches, findings filed and fixed per charter s5's
"findings, not silent rewrites" rule. Then: content-lint loop on each lesson **after** moving
it to the live `courseLessons` schema (the ≥90 floor cannot be meaningfully chased while
staged — chase it post-move, matching why-agents-fail's own sequencing). Then `make verify`
clean post-move. Then `_course.md`, grounded in the actual 33 lessons' content, following
`SOW-14`'s brief-carry-forward pattern (`brief:` frontmatter block travels with each lesson to
its live path, not severed the way `44b4761` severed it the first time). Only once all of that
holds does Course B's move from `_staging/` to live complete, and only then does the ratchet
question (Course D's deck-split) become live again per the spawn message's own stop condition.

**Why this rev stops here rather than pushing further:** the brief-completion and
content-author passes alone consumed 10 parallel sub-agent dispatches across two full rounds,
each running several minutes to over a quarter hour per agent on the largest batches — a
substantial fraction of a single session's realistic budget. Attempting the editor pass, the
lint loop, the live-schema move, and `_course.md` authoring in the same session risked an
incomplete, context-exhausted mid-pipeline state exactly the kind RULING-202's `done_when`/
`restaufwand` discipline exists to prevent. Checkpointing cleanly here, with `make verify`
green and everything committed, lets a fresh spawn (or Master) pick up the editor pass without
re-deriving any of this rev's own findings from scratch.

## RECEIPT

`resolved_by: "ruling: RULING-054"` — the ruling that authorized this rev's brief-completion
and content-author work on all 33 lessons, both now done. This rev does not itself produce a
new ruling or escalation; the next act (content-editor pass) proceeds directly per charter s4's
own pipeline order, no new authorization needed.

## CHANNEL AUDIT

All findings — the 6 pre-filled briefs' verification, the 27 completed briefs' cross-lesson
complications (the taxonomy split, the shared-material resolution), the two real bugs caught
and fixed during authoring, the arXiv directive-parse recurrence check, the staging-ceiling
structural explanation, and the seo-title finding for the next rev — are filed here in full,
not left in a sub-agent transcript or summarized only in chat.

— `course-migration` stream, 2026-08-17.
