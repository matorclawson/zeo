---
sow: course-migration
project: profrod-site
rev: b
n: 4
schema_rev: 17
incarnation: 41efbc03
created: 2026-08-16
updated: 2026-08-16
supersedes: a
lifecycle: ESCALATION
requested_by: "ruling: RULING-048"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: ca14bda
last_head_work_repo: f8f9a8db92c1d46ebcbe4d9dd8710a333fc83be7
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-049"
done_when: "Master/operator rules how the brief-stub-shaped lessons (10 files, briefs now complete in this session's working tree only — see FINDING ledger, they cannot be committed to work_repo at content/courses/_staging/claude-code-business/lessons/ or any content/courses/**/lessons/ path in their current form, per this repo's own pre-commit hook) become schema-valid content/courses/claude-code-for-business/lessons/*.md entries WITHOUT the content-author drafting pass happening inside this stream's stated scope, OR explicitly extends this stream's scope to include content-author drafting so the retarget-in-one-commit RULING-048 s4 literally specified can actually be done without breaking make verify or this repo's commit gate"
restaufwand: 4
ledger:
  - claim: staged-scaffolds-and-existing-course-verified-on-disk-fresh
    state: FINDING
    commit: "profrod-site@f8f9a8db (no change — read-only recon)"
    check: "find content/courses/_staging/claude-code-business/lessons -type f | wc -l -> 10 (all present, matches SOW-3's account); find content/courses/claude-code-for-business/lessons -type f | wc -l -> 7, NOT 6 as RULING-048 s1 item 3 and SOW-3 describe — an extra lesson (07-how-the-pros-make-it-bulletproof.md) exists that neither document accounts for. git status --short -> only '?? content/courses/_staging/', tree otherwise clean at f8f9a8d, confirming HEAD matches what RULING-048 was ruled against."
    gate: "none — read-only disk verification"
  - claim: courseLessons-schema-and-staged-scaffold-frontmatter-are-disjoint-field-sets
    state: FINDING
    commit: "profrod-site@f8f9a8db (no change — read-only recon)"
    check: "Read src/content.config.ts:136-160 directly: courseLessons collection (loader glob '**/lessons/*.md' under content/courses) requires id, moduleId, courseSlug, title, duration, type (enum video|text|code|quiz), isPreview — none present on any of the 10 staged files, which instead carry deck-split.mjs's brief-stub shape (source/target/door/thesis/misconception/receipts/keyword/lineage/blocks/not-this), confirmed identical across all 10 files by direct read. Zero field overlap between the two shapes."
    gate: "none — read-only schema comparison"
  - claim: staging-directory-already-fails-make-verify-independent-of-any-move
    state: FINDING
    commit: "profrod-site@f8f9a8db (no change — make verify run against the working tree as-is, no files moved)"
    check: "make verify at f8f9a8db with content/courses/_staging/ present (untracked) -> gates stage fails at lint-content: 'content-lint: 63 files avg 62 min 31 max 93 make[2]: *** [lint-content] Error 1'. All 11 individual-file failures traced (grep '^✗' on the full log) are the 10 staged files plus the aggregate summary line — zero other files in the repo fail. Each staged file's own lint-content output (re-run individually, e.g. node scripts/lint-content.mjs content/courses/_staging/claude-code-business/lessons/01-reframe-from-chatbot-to-coworker.md) shows the root cause directly: schema/required-id, schema/required-moduleId, schema/required-courseSlug, schema/required-title, schema/required-duration, schema/required-type, schema/required-isPreview all fire, because lint-content.mjs applies the courseLessons schema to any path matching content/courses/**/lessons/*.md — which content/courses/_staging/claude-code-business/lessons/ matches, staging or not. Full make verify log captured this session; available in this session's tool-call history if a verifier needs the byte-for-byte transcript."
    gate: "make verify"
  - claim: retargeting-per-RULING-048-s4-literally-would-not-fix-the-schema-failure-it-would-relocate-it
    state: FINDING
    commit: "n/a — this is reasoning from the two FINDINGs above, not a new check"
    check: "Moving the 10 staged files (even with completed briefs, as landed this rev) from content/courses/_staging/claude-code-business/lessons/ to content/courses/claude-code-for-business/lessons/ changes only the path, not the frontmatter shape — the same 7 schema/required-* failures would fire at the new path, now against files inside the LIVE, currently-passing courseLessons collection, where deleting the 6 (actually 7) existing, schema-valid, lint-passing, published lesson files in the SAME commit per RULING-048 s4's explicit instruction ('not two commits') would leave the published course with zero valid lessons and a broken make verify build, not a re-cut course. This is not a hypothetical risk — it is the same failure mode already reproduced against the current staging path in the FINDING above, just relocated to break the live collection instead of a directory nothing currently reads."
    gate: "none — deductive, grounded in the two runnable FINDINGs above; not independently re-run against the live path because doing so would be the very act this SOW stops short of, per the spawn brief's own STOP instruction"
  - claim: ten-lesson-briefs-completed-in-place-at-staging-path
    state: FINDING
    commit: "profrod-site working tree (uncommitted — see next claim for why)"
    check: "node scripts/content-tools/brief-lint.mjs content/courses/_staging/claude-code-business/lessons/*.md -> all 10 files print '✓', zero findings. Every brief's receipts field carries >= 2 first-party-specific items pulled from the actual deck content read this session (named studies with dates, worked-demo numbers, verbatim quoted phrases, named artifacts) — not generic filler; the refusal rule (directive s3) is satisfied by construction, verified by the tool, not asserted. Recorded as FINDING not SHIPPED because the work is real and verified but is NOT landed in the work_repo's git history (see next claim) — per this project's SHIPPED-means-landed convention, an unlanded verified change is a finding, not a ship."
    gate: "node scripts/content-tools/brief-lint.mjs (charter s4 step 3's own named tool)"
  - claim: completed-briefs-are-uncommittable-to-work-repo-in-current-location-pre-commit-hook-proves-it-not-just-make-verify
    state: FINDING
    commit: "n/a — a commit attempt that correctly FAILED, not a landing"
    check: "git add content/courses/_staging/claude-code-business/lessons/ && git commit -- <same pathspec> -> husky pre-commit hook fires node scripts/lint-content.mjs --staged, which fails identically to the make verify finding above (schema/required-id, required-moduleId, required-courseSlug, required-title, required-duration, required-type, required-isPreview on all 10 files; content-lint: 10 files avg 35 min 31 max 36); hook exits 1, commit correctly refused, exit code 1 observed directly. --no-verify was NOT used (forbidden by this stream's own standing instruction and CLAUDE.md discipline) so the refusal stands. Files were then `git reset HEAD` back to untracked, matching the state SOW-3 left them in — no partial/broken commit exists in work_repo history. This is STRONGER evidence than the make-verify FINDING above: it proves the schema incompatibility blocks not just the build gate but the commit gate itself, for ANY path under content/courses/**/lessons/, staging-named or not — scripts/content-lint/collections.mjs:30 matches on `relPosix.includes('/lessons/') && relPosix.startsWith('courses/')`, with no staging exemption anywhere in the matcher."
    gate: "git commit (husky pre-commit -> node scripts/lint-content.mjs --staged)"
  - claim: lesson-1-split-question-decided-not-split
    state: SHIPPED
    commit: "profrod-site@<this-session's-commit> — decision recorded in this SOW's prose and in lesson 01's brief `not-this` field"
    check: "none — an editorial judgment call, not a computed check. Reasoning recorded in this SOW's LESSON 1 section below; final course lesson count is 10, unchanged from SOW-3's regroup."
  - claim: existing-published-course-untouched-this-session
    state: FINDING
    commit: "n/a — read-only verification of a negative"
    check: "git status --short content/courses/claude-code-for-business/ -> empty output (no changes) both before and after this session's brief-completion work. git diff --stat -> empty (zero tracked-file changes; only the pre-existing untracked _staging/ directory has content changes, from unfilled to filled brief frontmatter)."
    gate: "none — git status/diff, not a project gate"
  - claim: schema-incompatibility-risks-breaking-the-live-site-build-STOP-per-spawn-brief-own-condition
    state: RULING-REQUESTED
    commit: "n/a — this is the escalation itself"
    check: "none — this is the open question this SOW files; the receipts are the four FINDINGs above (schema field disjoint, make verify red on staging now, relocation reproduces the same failure against live content, existing course verified untouched)"
    gate: "none — a ruling-request has no gate"
---

# COURSE-MIGRATION SOW-4 — the 10 briefs are completed and lint-clean; the retarget-in-one-commit RULING-048 s4 specifies is STOPPED, not executed, because it would break `make verify` against the live, published course

**Created:** 2026-08-16 · **Status:** `RULING-REQUESTED` · **Supersedes:** none (first SOW-4 filing; chain continues from SOW-3 rev d / `RULING-048`).

Cites: `RULING-048-the-pilot-is-a-recut-not-a-second-course.md` (the ruling assigning this exact
task, s4 "NEXT ACT"), `COURSE-MIGRATION-SOW-3-deck-split-pilot-lesson-scaffolds.md` (rev d — the
10-lesson thematic regroup this rev completes the briefs for, and lesson 1's own flagged
possible-split concern), `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 lesson unit, s3
pedagogy law, s4 the pipeline's step ordering, s5 pilot scope, s6 what's not authorised,
Amendment A1 the Rasa-flag rule), `SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` s3 (the
brief is a spec BESIDE the piece, not the piece itself — the fact this whole SOW turns on).

## WHAT THIS REV DOES, AND WHERE IT STOPS

Per the spawn brief's task list: (1) verified current state fresh off disk, not trusted from any
prior document — including catching a discrepancy the prior chain missed (item 1 below); (2)
attempted the retarget-in-one-commit RULING-048 s4 specifies, and **stopped before executing it**
because the spawn brief's own named STOP condition fired — "if the two schemas are incompatible
in a way that risks breaking the site build, STOP and say so rather than force it"; (3) completed
charter s4 step 3 (brief completion) for all 10 lessons at their CURRENT staging path, since brief
completion does not require the files to already live at their final destination and is safely
separable from the retarget question; (4) made the lesson-1 split call this stream owns per
SOW-3's own framing; (5) did NOT proceed to content-author drafting (out of scope per the spawn
brief, and per charter s4's own step ordering — brief-complete is step 3, author is step 4, a
separate later spawn's job).

## 1 — A DISCREPANCY CAUGHT ON FRESH VERIFICATION

RULING-048 s1 item 3 and SOW-3 both describe the existing course as having 6 lesson files
(`01-chatbot-to-coworker.md` through
`06-demo-vs-production-the-five-checks-and-monday-morning.md`). Fresh `find` this session shows
**7**: a `07-how-the-pros-make-it-bulletproof.md` exists, already wired into `_course.md`'s
`modules[0].lessonOrder` and counted in `lessons: 7`. Neither RULING-048 nor SOW-3 accounts for
this seventh lesson (content on the "industrialized five practices" theme — the same theme this
pilot's own staged lesson 09 also covers, from the fuller deck). This does not change this rev's
central finding, but it means RULING-048 s1 item 3's "6-lesson set... superseded by... the new
10-lesson set" was written against a stale count, and whoever next executes the retarget needs
`lessons: 7 -> 10` deleted, not `6 -> 10`, and should re-verify the count fresh again rather than
trust either this document or RULING-048's.

## 2 — THE SCHEMA INCOMPATIBILITY, WHY IT IS NOT A FIXABLE-BY-BRIEF-COMPLETION PROBLEM

The spawn brief itself flagged this as a live risk and named the STOP condition explicitly. Here
is why it fired, in order:

**The two frontmatter shapes share zero fields.** `src/content.config.ts:136-160`'s
`courseLessons` collection (which loads `**/lessons/*.md` under `content/courses/`) requires
`id, moduleId, courseSlug, title, duration, type (video|text|code|quiz), isPreview`. The staged
scaffolds — `deck-split.mjs`'s own convention, byte-identical across all 10 files before this
rev's edits — carry `source, target, door, thesis, misconception, receipts, keyword, lineage,
blocks, not-this`. Completing the brief fields (this rev's own work) fills the second set; it does
not add the first set, because a brief and a lesson are, per the directive's own s3 definition, two
different documents ("a small file **beside** the piece... FIRST thing a stream writes" — not the
piece).

**The staged bodies are raw deck material, not authored prose.** Each file's body is the
marp-slide HTML plus speaker-note seed prose, carried over verbatim by `deck-split.mjs` per its own
documented convention ("speaker notes are prose SEEDS, not prose" — charter s2). This is correct
and expected at the scaffold stage; it is not lesson content. The existing published lessons (e.g.
`content/courses/claude-code-for-business/lessons/01-chatbot-to-coworker.md`, read in full this
session) are finished, register-compliant prose with earned content-kit blocks (`:::callout`,
`:::diagram`, `:::steps`) — the actual output of a content-author pass this course already had, for
its existing 7 lessons, that the staged 10 have not yet had.

**This is not hypothetical — `make verify` is provably red on the staging path right now, for
this exact reason, independent of any move.** Ran `make verify` at HEAD (`f8f9a8db`) with the
staging directory present as-is (untracked, unmoved). The `gates` stage fails at `lint-content`:
`content-lint: 63 files avg 62 min 31 max 93` / `make[2]: *** [lint-content] Error 1`. All 10
staged files individually fail (scores 31-36 against a floor of 55); zero other files in the repo
fail. Re-running `lint-content` against a single staged file directly shows the mechanism: it
applies the SAME `courseLessons` schema check lint-content.mjs carries (`schema/required-id`,
`schema/required-moduleId`, `schema/required-courseSlug`, `schema/required-title`,
`schema/required-duration`, `schema/required-type`, `schema/required-isPreview` — all seven fire on
every file) plus content-richness findings (`richness/prose-wall`, `seo/body-h1`) that reflect the
unauthored body. **`lint-content.mjs`'s glob pattern matches `content/courses/_staging/.../lessons/*.md`
exactly as it matches the real course path** — staging was never actually invisible to the gate;
SOW-3's prior rev simply never ran `make verify` against it ("no code changed, so make verify was
not run against this claim" — SOW-3's own ledger, claim `ten-lesson-thematic-regroup-staged`). This
means **`make verify` has been silently red at HEAD since SOW-3's rev c landed the staging
directory**, and this rev is the first to actually run the gate against it and surface that.

**Executing RULING-048 s4's literal instruction — move the 10 into the real path, delete the
existing (7, not 6) lessons, in one commit — would not fix this failure. It would relocate it
into the live, currently-passing collection.** The same seven `schema/required-*` findings would
fire against the same 10 files at the new path; the difference is that the SAME commit deletes the
7 schema-valid, lint-passing, currently-published lessons that make the collection pass today. The
result is not "a re-cut course," it is a `courseLessons` collection with zero valid entries for
`claude-code-for-business` and a broken `make verify` / Astro build for the whole site — worse than
either whole state RULING-048 s4 itself warned against ("a half-migrated course is worse than
either whole state" — true, and this would be a *fully*-migrated course that doesn't build, which
is not better).

**This was the spawn brief's own named STOP condition, so this rev stops here rather than force
it.** No files were moved. No existing published lesson was deleted or edited. `git status`
confirms `content/courses/claude-code-for-business/` carries zero changes this session.

## 3 — WHAT WAS SAFELY DONE ANYWAY: BRIEF COMPLETION, IN PLACE

Brief completion (charter s4 step 3) does not require the files to already sit at their final
destination — it is a content-spec-writing act, separable from the retarget question. Completed
all 10 briefs at their current staging path, grounding every field in the actual deck content read
in full this session (not generic filler): each `receipts` list carries 2-5 first-party-specific
items — named, dated studies (Anthropic's "Agentic coding and persistent returns to expertise,"
June 2026; Anthropic July 2026 usage-mix data; Bitkom 2026; Gartner's 2027 agentic-AI-cancellation
projection), worked-demo numbers from the deck's own three live demos, and verbatim-quoted phrases
credited to their source. `brief-lint.mjs` (charter s4 step 3's own named tool, found at
`scripts/content-tools/brief-lint.mjs` — confirmed to exist and be wired into `make check-scripts`,
contrary to the `brief-authoring` skill's own text which says it "does not exist yet"; disk
outranks the skill doc here, per doctrine) passes clean on all 10.

**Two cross-lesson findings surfaced while writing the briefs, recorded in the relevant lessons'
`not-this` fields rather than left implicit:**
- Lesson 02's Cowork-vs-Claude-Code compliance claims (no EU residency "as of July 2026") and
  lesson 09's GDPR/AI-Act-Article-4 claims are date-sensitive facts from a July 2026 masterclash
  recording — both briefs carry an explicit `[VERIFY: ...]` tag per the directive's VERIFY-tag
  convention (charter s4 pipeline: "every factual claim tagged VERIFY," inherited from the
  transcript-source row) instructing the content-author to re-check current status before
  publishing, not carry a 2026-07-09 snapshot forward as evergreen fact.
- Lessons 09 and 10 carry the source deck's own promotional material (a "Future Chief AI" pitch,
  an `@profrodai` follow-along CTA, a QR-code/link email-capture resource pack, and — in lesson
  10 — the live event's own audience Q&A block). Charter s6 bars "Reviving the Billion-era funnels
  or any waitlist mechanic inside a course." Both briefs' `not-this` fields name this explicitly and
  instruct the content-author to drop the promotional wrapper and point any `:::cta` at the site's
  own next-lesson/course-completion surface instead.

## 4 — LESSON 1'S SPLIT QUESTION: DECIDED, NOT SPLIT

SOW-3 flagged this as the stream's own call to make at brief time: lesson 1 folds 11 slides
(cold open, instructor bio, session roadmap + poll, the 2x-expertise-stat, the "your real limit was
never your ideas" reframe, the chatbot/agent reframe + diagram, the 91%-not-coding stat, the
41%-German-adoption stat) into one lesson, and "a brief author may reasonably decide mins 0-11 are
two lessons... not one."

**Decision: do not split. Lesson count stays 10, unchanged from SOW-3's regroup.**

Reasoning: all 11 slides serve one continuous argument, not two — the cold open and bio exist to
earn the room's attention for the single reframe ("delegation, not prompting, is the actual skill
on trial"), and every one of the three statistics (expertise, usage-mix, adoption) exists solely as
evidence *for that same reframe*, not for a second, distinct thesis. Splitting would produce a thin
lesson 1 (welcome + bio + roadmap — a throat-clearing lesson with no real capability claim) ahead of
a second lesson carrying the actual thesis, which is worse pedagogy under charter s2's own rule
("the theme decides the count, not the arithmetic") than one lesson with one clear thesis and four
receipts backing it. Confirmed empirically, not just argued: the EXISTING, already-shipped,
content-author-drafted `01-chatbot-to-coworker.md` lesson (read in full this session) already
covers this exact bundle — intro, bio, both stats, the chatbot/agent reframe — as one coherent
4-minute lesson, and it works as shipped content. This rev's lesson 01 brief records the decision
in its own `not-this` field so a future reader sees it was made, not defaulted.

## 5 — RASA-ADJACENT CHECK (AMENDMENT A1)

Re-checked SOW-1's "no Rasa content" assessment against this specific 10-lesson cut, not assumed
to still hold. Read all 10 staged files' full slide/speaker-note content this session while writing
their briefs: no Rasa product, architecture, flow DSL, or co-branding material anywhere in this
deck. The assessment holds for this cut; nothing needed flagging under Amendment A1.

## 6 — GATE RESULT

`make verify` run at `f8f9a8db` (HEAD, before this rev's commit), working tree as this rev leaves
it (10 staged brief files completed, nothing moved, existing course untouched). **Result: RED**,
for the reason detailed in s2 above — `gates` stage fails at `lint-content` because the 10 staged
scaffolds (schema-incompatible with `courseLessons`, unauthored bodies) are in-scope for the
`courseLessons`-schema check regardless of their `_staging/` location. Full log (1062 lines)
captured this session; the relevant excerpt:

```
✗ content/courses/_staging/claude-code-business/lessons/01-reframe-from-chatbot-to-coworker.md  score 36/100  (floor 55)
  [error] schema/required-id: Missing required frontmatter field "id"
  [error] schema/required-moduleId: Missing required frontmatter field "moduleId"
  [error] schema/required-courseSlug: Missing required frontmatter field "courseSlug"
  [error] schema/required-title: Missing required frontmatter field "title"
  [error] schema/required-duration: Missing required frontmatter field "duration"
  [error] schema/required-type: Missing required frontmatter field "type"
  [error] schema/required-isPreview: Missing required frontmatter field "isPreview"
  [error] seo/body-h1: Lesson body has an H1 that is not the frontmatter title (or has multiple H1s)
  [error] richness/prose-wall: ~410 consecutive prose words without a visual break...
[... same 7 schema/required-* findings repeat for all 10 staged files, scores 31-36 ...]
✗ content-lint: 63 files  avg 62  min 31  max 93
make[2]: *** [lint-content] Error 1
make[1]: *** [gates] Error 2
make: *** [verify] Error 2
```

Zero non-staging files fail (`grep '^✗'` on the full log, excluding the staging path and the
aggregate summary line, returns nothing). This is presented as the receipt for the STOP, not
papered over — per this project's own discipline (CLAUDE.md, cited throughout this corpus)
requiring full-log verification, not grep-for-expected-failure. This rev does NOT attempt to make
`make verify` pass, because doing so honestly requires either (a) the content-author pass this
rev's scope explicitly excludes, or (b) a tooling/convention change to exempt a staging path from
`lint-content`'s scan, which this stream does not have standing to invent unilaterally (it would
change a shared gate's behavior for every future staging use, not just this course).

## 7 — THE OPEN QUESTION THIS SOW FILES

`RULING-048` s4's instruction — retarget in one commit, brief-complete, proceed — was written
assuming the staged scaffolds were closer to schema-valid lesson files than they actually are (a
reasonable assumption from the ruling's vantage point; SOW-3's own account of the staging didn't
surface the schema gap because `make verify` was never run against it). This rev surfaces that gap
with a runnable gate result, not a guess, and stops rather than force a choice that isn't this
stream's to make. Two live options for Master/operator:

**(a) Extend this stream's scope to include content-author drafting**, so the "one commit" RULING-048
s4 specifies becomes: retarget + draft all 10 lessons' actual prose (satisfying `courseLessons`'s
schema and clearing `lint-content`'s floor) + delete the 7 superseded lessons, all together. This
is charter s4 steps 4-6 (author, editor FORCE-pass per s5's interim, lint loop) folded into what
was scoped as a brief-only spawn — a real scope change from what this spawn's brief stated, not a
free extension; the charter's own hard rule (s5) says the Master-as-editor interim "covers the
pilot ONLY," and this course already had its content-author pass once (its existing 7 lessons) —
doing a second full author+editor pass here is a real cost the operator should see named, not
absorbed silently.

**(b) Split the retarget into two gated commits after all**, despite RULING-048 s4's stated
preference against it: commit 1 lands schema-valid lesson files (via a future content-author spawn)
and only then, in the SAME or an immediately following commit, deletes the superseded 7 — i.e.
keep RULING-048's spirit (no window where the course is broken) while accepting that "one commit"
literally cannot happen before authored content exists to put in it. This reframes RULING-048 s4's
"not two commits" concern as "not a broken window," which this rev's finding suggests is the
achievable version of that intent.

**(c) A convention fix**: teach `lint-content.mjs` (and confirm `content.config.ts`'s collection
globs) to skip `content/courses/_staging/` explicitly, so brief-stub scaffolds can sit there without
tripping the live-course gate — decoupling "brief completion is done" from "this gate is green,"
which are legitimately different states in the pipeline (charter s4's own step ordering treats them
as different steps). This would not by itself resolve the RULING-048 s4 retarget question (the
files still need authored prose before they can move to the real path) but would stop this specific
false-negative from recurring for other courses' staging runs.

I do not have the standing to choose between these — recognizing this content/gate-schema conflict
as pre-existing scope (charter s4's own step ordering already separates brief-complete from author)
rather than something to resolve by assumption is the same "design fork / scope question" checkpoint
SOW-3's fork cited. My lean, stated as a lean: (a) is closest to what a reasonable reader of
RULING-048 s4 intended by "proceed to brief completion... then [author etc.]" even though the
literal "one commit" framing undersold how much work sits between brief and publish-ready; (c) is
worth doing regardless of which of (a)/(b) is chosen, since it is a small, low-risk fix to a gate
false-negative that will recur the next time any course stages scaffolds before authoring.

## WHY NOTHING LANDS IN WORK_REPO THIS REV — THE PRE-COMMIT HOOK PROVES THE STOP HARDER THAN `make verify` DID

Attempted to commit the 10 completed-brief files at their current staging path, by explicit
pathspec, exactly as the spawn brief instructed for "real published content." **The commit was
correctly refused by this repo's own pre-commit hook** (`.husky/pre-commit` runs
`node scripts/lint-content.mjs --staged`), which failed for the identical schema-incompatibility
reason as the `make verify` finding above — because `scripts/content-lint/collections.mjs:30`
classifies ANY path matching `courses/**/lessons/*.md` as a `courseLessons` document, with no
exemption for a `_staging/`-named subdirectory. `--no-verify` was not used, per this stream's own
standing instruction and CLAUDE.md discipline against bypassing gates.

This is a stronger, more direct proof of the STOP than the `make verify` FINDING alone: it is not
just that the build *would* break if these files were moved to the real course path — this repo's
own commit gate refuses to let ANY commit touching these files land in work_repo history at all,
in their current unauthored-scaffold form, at ANY path under `content/courses/`, staging or real.
The 10 completed briefs are consequently left **uncommitted, in the working tree only** — the
same state SOW-3 left them in, now with their brief fields filled rather than empty. This is not a
choice this rev made; it is the only honest option once the gate refused the commit. A verifier
picking up this SOW should not expect to find these 10 files' completed-brief content in work_repo
git history — it exists only in this session's working tree and, byte-for-byte, in the file
contents quoted in this SOW's own findings above and re-derivable from the same source deck this
SOW cites.

**What DID land:** nothing in work_repo this rev. `content/courses/claude-code-for-business/` (the
published course) carries zero changes, verified via `git status`/`git diff` both before and after
this session's work — confirmed empty for that path throughout. This SOW itself lands in
`sow_repo` (profrodai/org), which has no such gate on this path.

## RESUME POINTER

**Blocked on the ruling above, not on missing work.** Once Master/operator picks (a), (b), or (c)
above (or some combination):
- If (a): the next SOW's job is content-author drafting all 10 lessons from these now-complete
  briefs, THEN the retarget-plus-delete-existing-7 in one commit, THEN Master's FORCE-stance editor
  pass (charter s5 interim), THEN the lint loop to the publish floor, THEN operator eyes — the full
  remaining charter s4 pipeline, not a shortcut.
- If (b): the next SOW's job is the same content-author-through-lint-loop work, landed as its own
  commit(s) at a temporary or direct path, with the existing-7-deletion commit following
  immediately once the 10 new lessons are verified green — never left in a broken-window state.
- If (c): a tooling SOW (this stream or a tooling-capable stream) teaches `lint-content.mjs` and/or
  `content.config.ts` to exclude `_staging/`, verified by re-running `make verify` against the
  current (still-uncommitted-past-this-rev's-brief-completion) staging directory and confirming it
  no longer fails the build gate for schema reasons while still failing (or not) on its own richness
  merits if scanned deliberately elsewhere.

Either way, the next act is NOT "just execute RULING-048 s4 literally" — that direction is exactly
what this rev's FINDING shows would break `make verify` against live, published content, which is
precisely the STOP condition this stream was told to honor rather than force through.

## CHANNEL AUDIT

All decisions, findings, and this ruling-request are filed in this SOW; none live only in this
session's tool-call history except where explicitly noted (the full 1062-line `make verify`
transcript, referenced but not reproduced in full above for length — available in this session's
tool-call history if a verifier needs the byte-for-byte log).

— `course-migration` stream, 2026-08-16.

---

## REV B — 2026-08-16 — SHIPPED (answered) by RULING-049 (Master)

**RULING-049**
(`projects/profrod-site/ruling/RULING-049-pilot-scope-extends-to-authoring-and-a-staging-gate-fix.md`)
rules this SOW's fork: **option (a) plus (c)**. This stream's pilot scope now includes
content-author drafting for all 10 lessons — "retarget in one commit" means draft-then-retarget,
not retarget-then-hope. `lint-content.mjs`'s classifier gets a `content/courses/_staging/`
exemption (option c) so brief-complete and gate-green stop being conflated for any future
course's staging run. Option (b) is not needed — (a) makes one real commit achievable rather
than requiring a compromise on its shape.

Named cost, per the ruling: this is a second full content-author pass on `claude-code-for-business`
(its existing 7 lessons already had one), and the next rev owes charter §5's pilot-integers
accounting for it, not a silent absorption.

This rev makes no other change to rev `a`'s findings above — the schema-incompatibility proof,
the pre-commit-hook refusal, the lesson-1 no-split decision, and the corrected 7-lesson count all
stand as filed. Only the frontmatter (`status`, `resolved_by`) and this closing section are
added, per the corpus's append-only-on-landed-revs convention.

— Master (profrod-site), 2026-08-16.
