---
sow: course-migration
project: profrod-site
rev: d
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: c
lifecycle: ESCALATION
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
resolved_by: "ruling: RULING-048"
done_when: "operator/Master rules the claude-code-business vs claude-code-for-business fork (this SOW's open question); until then, no further pipeline step (brief-complete, content-author, content-editor) proceeds on the staged scaffolds at content/courses/_staging/claude-code-business/lessons/"
restaufwand: 7
ledger:
  - claim: deck-split-tool-interface-verified-against-source
    state: FINDING
    commit: "profrod-site@f8f9a8db (no change — read-only recon)"
    check: "Read scripts/content-tools/deck-split.mjs in full: strips marp frontmatter via gray-matter (matter(raw).content) before slide-splitting, so the deck's own opening --- fence is NOT a slide separator; splits on /\\n---\\n/; groups start on H1 ONLY (depth===1), an H2 attaches to the running group rather than starting a new one — more conservative than the task brief's summary of 'H1/H2 boundaries', verified by reading groupSlides() at deck-split.mjs:81-94 directly, not trusted from the spawn prompt's paraphrase."
    gate: "none — read-only source review, no project gate applies to reading a file"
  - claim: source-file-verified-on-disk
    state: FINDING
    commit: "n/a — read-only source, never a work_repo"
    check: "wc -l ~/code/ducktyper-ai/quackslides/weeks/claude-code-business/slides.md -> 1618 lines, 138k bytes; grep -c '^---$' -> 48 separators -> 47 non-empty slide bodies after frontmatter strip, matching the tool's own raw-group slide-count sum (47) exactly; 42 distinct H1 headings present via grep -nE '^#{1,2} '"
    gate: "none — read-only disk verification of a source outside work_repo, no project gate applies"
  - claim: mechanical-deck-split-run-and-rejected-as-pedagogically-wrong
    state: FINDING
    commit: "profrod-site (uncommitted, staged only — see below)"
    check: "node scripts/content-tools/deck-split.mjs ~/code/ducktyper-ai/quackslides/weeks/claude-code-business/slides.md --out content/courses/_staging/claude-code-business/lessons --course claude-code-business --json  -> lessonCount: 42 (near-1:1 with the deck's 47 slides). Deleted (rm -rf) rather than shipped: charter s2 bans slide-per-lesson and this was one step short of it — every marp title/transition slide (poetic section breaks like 'Stop prompting. Start delegating.') carries its own H1, which the tool's groupSlides() correctly treats as a new-lesson boundary per its OWN documented contract, but the deck's H1 usage does not track lesson-theme boundaries the way charter s2 assumes. This is a pedagogy-vs-mechanism mismatch, not a tool bug — flagged per SOW-3's own instructions, not silently patched into the tool."
    gate: "none — the tool has no dedicated CLI gate beyond its own vitest suite (content-tools.test.mjs), which this run did not touch or need; make verify is the repo's code gate and does not apply to a content-scaffolding run"
  - claim: ten-lesson-thematic-regroup-staged
    state: SHIPPED
    commit: "profrod-site (uncommitted — staged for Master/operator review, see WHY UNCOMMITTED below)"
    check: "find content/courses/_staging/claude-code-business/lessons -type f | wc -l -> 10; each file opens with the deck-split.mjs-identical brief stub (source/target/door/thesis/misconception/receipts/keyword/lineage/blocks/not-this, all unfilled per charter s4 step 2 — brief NOT completed, that is SOW-3's successor's job); regroup script (run once, not committed — see below) reused deck-split.mjs's own splitSlides/extractNotes/renderLessonScaffold UNCHANGED (doctrine: proven instrument copied not reimplemented) and asserted programmatically that all 42 raw H1-titled slide-groups were consumed exactly once and total raw slide count (47) equals total regrouped slide count (47) before writing a single file — a silent slide loss would have thrown, not shipped quietly."
    gate: "none — staged content scaffolding outside content/courses/ proper is not yet subject to make verify's content gates (those run against published collections); no code changed, so make verify was not run against this claim"
  - claim: naming-collision-is-a-source-duplication-not-a-naming-coincidence-fork-filed
    state: RULING-REQUESTED
    commit: "n/a — this is the escalation itself"
    check: "none — this is the open question this SOW files; see FORK below for the receipts (byte-level content match between content/courses/claude-code-for-business/lessons/01-chatbot-to-coworker.md and the newly-split lesson 01 of claude-code-business/slides.md)"
    gate: "none — a ruling-request has no gate; the receipts are the byte comparison narrated in FORK below"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# COURSE-MIGRATION SOW-3 — deck-split run, 10-lesson thematic regroup staged, and a fork filed: the pilot source duplicates an already-shipped course

**Created:** 2026-08-16 · **Status:** `RULING-REQUESTED` · **Supersedes:** SOW-2 (`b`).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 lesson unit, s3 pedagogy law, s4
pipeline, Amendment A1 — the Rasa-flag rule), `COURSE-MIGRATION-SOW-2-map-ruled-pilot-opens.md`
(the pilot's resume pointer: "charter s4 step 1, deck-split... spawn a
zeo-stream/content-tools-capable seat," which is this session), `RULING-047-course-map-approved.md`
(Course C = claude-code-business, pilot, approved as proposed).

## WHAT THIS REV DOES

Charter s4 step 1 (deck-split) and its immediate follow-on (per-lesson scaffold + brief
stub) against `claude-code-business/slides.md` alone, per SOW-2's resume pointer. Stops
there — no brief completion, no content-author, no content-editor, no content-lint, per
this task's own scope fence and charter s4's step ordering.

**It also surfaces a fork that outranks continuing the pipeline**, found while doing the
work honestly rather than mechanically: see FORK below. Per CLAUDE.md's ESCALATE
discipline (§7) and the must-NOT probe (§3), this is filed as `RULING-REQUESTED` rather
than resolved by assumption, and the staged output is left **uncommitted** pending that
ruling (see WHY UNCOMMITTED).

## STEP 1 — deck-split, run and then REJECTED as shipped output

Ran the tool exactly as documented (`scripts/content-tools/deck-split.mjs
~/code/ducktyper-ai/quackslides/weeks/claude-code-business/slides.md --out
content/courses/_staging/claude-code-business/lessons --course claude-code-business
--json`). It produced **42 lesson scaffolds from 47 slides** — one step short of the
banned slide-per-lesson shape (charter s2: "never slide-per-lesson, never a deck as one
lesson").

**Why the tool did this, and why it isn't a tool bug.** Read `groupSlides()`
(`deck-split.mjs:81-94`) in full before concluding anything: it groups strictly on H1
depth (an H2 attaches to the running group, does not split it) — a conservative, correct
reading of its own documented contract ("a new group starts only at an H1"). The problem
is upstream of the tool: this specific deck (a marp masterclass export) puts an H1 on
*every* title/transition slide, including short poetic section-break slides ("Stop
prompting. Start delegating.", "The old ceiling", "What changed", "From chatbot to
coworker") that are sub-beats within one theme, not standalone lesson topics. The tool's
mechanism is sound; this deck's H1 usage doesn't track charter s2's lesson-theme boundary
the way the tool's grouping assumes. **Flagged, not silently patched** — per this task's
own explicit instruction not to fix a pedagogically-wrong mechanical split quietly.

Deleted the 42-file output (`rm -rf content/courses/_staging/claude-code-business`) rather
than ship it, verified by re-`find`ing the dir came back empty before the regroup ran.

## STEP 2 — thematic regroup to 10 lessons, staged

Read every H1 title in file order (`grep -nE '^#{1,2} '`) and clustered the deck's real
arc by hand against the content (not just titles) before committing to groups — the
deck's structure is legible once you read past the title slides: an opening reframe, a
tool-choice argument, a five-practices overview, five practice lessons (one per numbered
practice in the deck itself — 01 through 05, which the deck already labels), a
production-readiness/compliance section, and a close.

**The 10 lessons landed:**
1. Reframe: from chatbot to coworker (11 slides)
2. Why Claude Code, not the chat app (4 slides)
3. Five practices, one mindset (2 slides)
4. Practice 01: brief before you delegate (3 slides)
5. Practice 02: right-size the task (3 slides)
6. Practice 03: demand evidence, not assurances (5 slides)
7. Practice 04: durable instructions, reusable workflows (4 slides)
8. Practice 05: drafted, not sent (4 slides)
9. From demo to production: the compliance layer (8 slides)
10. Your Monday morning plan (3 slides)

This sits inside charter s2's own arithmetic guidance for a 90-minute deck ("roughly 6-10
lessons") — landed at the top of the band because the deck itself is unusually dense
(47 slides is a lot for 90 minutes; five numbered practices plus a compliance section
plus open/close is a real 10-theme structure, not an arithmetic default). **Lesson 1 (11
slides) is the widest** and the one most worth a second look at brief time — it currently
folds the speaker's intro, the session roadmap, and two research-stat slides into one
"reframe" theme; a brief author may reasonably decide mins 0-11 are two lessons (the
open/roadmap, then the expertise-not-coding-skill argument), not one. Flagged here, not
decided — this is exactly the "worth a possible future split" judgment call charter s3
puts on the brief, not on deck-split.

**Mechanism, so this is falsifiable, not asserted:** wrote a one-off script (not
committed to the repo — it was a scratch tool for this regroup, not a repo artifact;
its content and full run transcript are in this session's tool-call history if a
verifier needs to re-derive it) that imported `splitSlides`, `extractNotes`, and
`renderLessonScaffold` **unchanged** from `deck-split.mjs` (doctrine: a proven
instrument is copied, never reimplemented from memory) and only replaced the grouping
policy. It re-derived the same 42 raw H1 groups deck-split.mjs produces internally, then
asserted programmatically, BEFORE writing any file: every one of the 42 raw titles is
referenced in the regroup plan exactly once (an unknown or duplicate title throws), and
the total slide count is conserved (47 raw === 47 regrouped). Console output confirmed
both: `raw H1 groups from deck-split logic: 42` / `regrouped into 10 lessons (raw
slides=47, regrouped slides=47, all raw titles consumed exactly once)`. No slide was
silently dropped or duplicated by the regroup.

**Output location:** `content/courses/_staging/claude-code-business/lessons/`
(10 files, `01-reframe-from-chatbot-to-coworker.md` through
`10-your-monday-morning-plan.md`). Chosen as a staging path, not
`content/courses/claude-code-business/` (which would look like final published content
and isn't — no repo convention for a drafts/staging dir existed to follow; none was found
under `content/`, `scripts/`, or elsewhere in the repo, so this path was picked and is
named plainly as staging, under `content/courses/_staging/` so it sorts away from real
course dirs and the leading underscore signals non-content to anything scanning
`content/courses/*`).

Each file carries the tool's own brief-stub shape verbatim (verified against
`.claude/skills/brief-authoring`'s canon field list — `source, target, door, thesis,
misconception, receipts, keyword, lineage, blocks, not-this` — byte-identical, no drift),
all fields unfilled per charter s4 step 2 ("per-lesson scaffold + brief stub" — brief
COMPLETION is step 3, a later spawn's job, explicitly out of this task's scope). Speaker
notes are carried per-slide as seed prose under an HTML comment banner, matching the
tool's own convention (charter s2: "speaker notes are prose SEEDS, not prose").

## FORK — the pilot source duplicates an already-shipped course; this needs a ruling before the pipeline continues

**What I found, and did not expect to find.** While spot-reading the regrouped output for
sanity (lesson 01, `content/courses/_staging/claude-code-business/lessons/01-reframe-from-chatbot-to-coworker.md`)
against the *existing*, already-shipped `content/courses/claude-code-for-business` course
(shipped ~Aug 10, per the spawn brief — sourced from the TUM masterclass deck via the old
`slides` stream, explicitly flagged to me as unrelated to this pilot), the two are not
merely similar in topic. They are **the same underlying talk**:

- Both open with "chatbot vs. coworker" as the reframe, in nearly identical language.
- Both cite the identical Anthropic stat ("~400,000 real Claude Code sessions... novices
  ~15%, experts ~33%", "Agentic coding and persistent returns to expertise", June 2026).
- Both use "your real limit was never your ideas" as a section, verbatim as a phrase.
- Both structure around the same five numbered practices and the same three demos
  (spreadsheet reconciliation, contract folder to renewals tracker, monthly report that
  writes itself).
- Both credit the same instructor bio verbatim (15 years, Alibaba Cloud/Huawei/Samsung,
  Nebius Academy, ITAM).
- The quackslides deck's own cover slide names the event directly: **"AI Masterclass ·
  TUM Chair for Strategy & Organization · July 9, 2026"** — i.e. this `slides.md` IS a
  (or the) TUM masterclass deck, the same named source the existing
  `claude-code-for-business` course's own `_course.md` description claims as its
  provenance ("migrated from a live masterclass delivered at the TUM Chair for Strategy &
  Organization").

**This is not the naming collision I was warned about — it's the same source material,
twice, under two slugs.** I was told the existing course came from a *different* source
(the TUM deck via an old `slides` stream) and that quackslides' `claude-code-business/`
was a separate, cleaner recording. Read at the byte level, both claims cannot be fully
true: either the two source decks are two recordings of the same live talk (plausible —
Rod may have re-delivered or re-exported the same masterclass), or one provenance
attribution is wrong. Either way, **authoring a second full course from this deck risks
shipping a near-duplicate of a course that already exists on the site**, which is a
content-quality and operator-facing problem regardless of which provenance story is true.

**What I did NOT do:** merge, reuse, template against, or edit
`content/courses/claude-code-for-business/` in any way (per the spawn brief's explicit
instruction and charter s0's seat/lanes line). I also did not decide to proceed treating
`claude-code-business` as a fully independent course — that would be guessing the answer
to exactly the question the spawn brief told me to escalate instead of resolving.

**My lean, stated per CLAUDE.md's ESCALATE norm (a lean, not a decision):** given the
near-verbatim overlap, my lean is that `claude-code-business` should NOT become a second
full course. Two live options for Master/operator to choose between:
(a) treat this pilot as a **re-cut** of the existing `claude-code-for-business` course —
    i.e., this quackslides deck is a better or alternate source recording of the *same*
    course, and the pilot's real job is improving/replacing the existing course's
    lessons, not adding a sixth course to the map; or
(b) the two decks are confirmed-distinct sessions (different date, different cut) and
    intentionally stay as two separate courses, in which case the near-duplicate content
    across both needs an explicit differentiation edit at brief time (charter s3's
    misconception-first and worked-then-yours checks would otherwise fail on
    duplicated material) — and RULING-047's approval of Course C as "Delegation for
    Business" from `claude-code-business/slides.md` alone stands, but the operator should
    know before the pilot completes that its output will read as very close to content
    already live on the site.

I do not have the standing to pick between (a) and (b) — it is exactly the "design fork /
scope question" checkpoint (CLAUDE.md §8.3), and RULING-047 approved the course MAP
without this fact in view (SOW-1's inventory, read again, does not appear to have
cross-checked quackslides deck content against already-shipped site courses — that
comparison wasn't available until this session's byte-level read).

## WHY UNCOMMITTED

The 10 staged lesson-scaffold files at `content/courses/_staging/claude-code-business/lessons/`
are **left uncommitted**, staged only in the working tree, not `git add`ed. Two reasons,
stated per the spawn brief's own instruction to say so rather than guess: (1) the FORK
above may mean this exact output is the wrong shape entirely (option (a) above would mean
re-targeting these lessons at the existing course's slugs, not a new `_staging/` course);
committing now risks a "landed" artifact that a ruling then has to explicitly un-land,
which is worse than leaving it staged and reviewable in the working tree. (2) `git status`
confirms the tree is otherwise clean apart from this one new directory, so nothing is at
risk of being conflated with unrelated work — `git status --short` shows only `??
content/courses/_staging/`.

No `git commit`, `push`, `merge`, or `rebase` was run, per this task's explicit
instruction and CLAUDE.md §4 (never push without Master). This SOW itself IS committed
(see COMMIT below) — §SOW-COMMIT (CLAUDE.md §4) requires filing your own report
immediately regardless of whether the underlying work commits.

## THE RULING-COLLISION GATE DEFECT — not hit, noted as checked

Per the spawn brief's warning (`MASTER-SOW-11-the-blocked-list.md`,
`RULING-251` upstream), watched for a `ruling-collision` false-positive on any commit
touching a `ruling/` path. This SOW does not touch `ruling/` at all (it lives under
`sow/course-migration/`), and no commit was attempted against a `ruling/` path this
session, so the defect was not encountered. Noted for the record in case a future rev in
this chain does touch a ruling path.

## RESUME POINTER

**Blocked on the FORK ruling, not on missing work.** Once Master/operator rules (a) vs
(b) above:
- If (a): the next SOW's job is re-targeting the staged 10-lesson regroup at
  `content/courses/claude-code-for-business/`'s existing slug/module structure (7
  existing lessons vs. this deck's 10-theme regroup — a mapping/reconciliation exercise,
  not a fresh split) rather than opening a sixth course.
- If (b): the next SOW's job is charter s4 step 3 (complete the briefs) for the 10 staged
  lessons as-is, PLUS an explicit differentiation pass at brief time so the two courses
  don't read as duplicates (the `not-this` brief field is the natural place to encode
  "not a repeat of claude-code-for-business's treatment of X").

Either way, the next act is NOT "just proceed to brief completion blind" — that direction
is exactly what's fenced pending this ruling. Everything else (deck-split mechanics,
lesson-count judgment, staging location) is unfenced and done.

## CHANNEL AUDIT

All decisions and this ruling-request are filed in this SOW; none live only in chat. The
fork, the lean, and the two options are stated here, not summarized elsewhere.

— `course-migration` stream, 2026-08-16.

---

## REV D — 2026-08-16 — ANSWERED by RULING-048 (Master)

**RULING-048** (`projects/profrod-site/ruling/RULING-048-the-pilot-is-a-recut-not-a-second-course.md`)
rules this SOW's fork: **option (a)**, operator-selected directly. The pilot is a RE-CUT
of the existing `claude-code-for-business` course, not a second course. The canonical
`slides.md` (1618 lines) supersedes `slides_v1.md` as the deck of record, resolving
`SLIDES-SOW-7 §8` item 1 in the same act. The staged 10-lesson regroup at
`content/courses/_staging/claude-code-business/lessons/` is retargeted at
`content/courses/claude-code-for-business/`, superseding (not merging with) the existing
6-lesson set, in the course-migration stream's next rev (n:4).

This rev makes no other change to rev `c`'s content above — the recon, the deck-split
rejection, the 10-lesson regroup and its rationale, and the fork's own account all stand
as filed. Only the frontmatter (`status`, `resolved_by`) and this closing section are
added, per the corpus's append-only-on-landed-revs convention (`ruling-authoring-SKILL.md`;
same pattern `RULING-045`'s own Amendment A1 used).

— Master (profrod-site), 2026-08-16.
