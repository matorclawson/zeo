---
sow: zeo-itam
project: profrod-site
rev: a
n: 4
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 3
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: "Master dispatch 2026-08-18, citing RULING-063-zeo-itam-course-structure-and-live-status.md §2a/§2e (Session 02's own five labeled parts are the lesson-splitting unit, and Session 02/03 are a separately authored batch from Week 1) and RULING-064-lesson-one-redirect-course-count-and-itam-depth.md §2c (the re-author, not compress, standard for adapting live source into self-paced lessons), dispatched with the complete verbatim Session 02 Marp deck plus speaker notes attached in full. Scope: Session 02 ('Hire your first employee') ONLY, split into 5 lessons at the deck's own Part 1-5 boundaries, each individually scoring 89+ on content-lint. A sibling stream was dispatched concurrently for Session 03 ('Your loop, gone industrial') under the same ruling; that stream's output is explicitly out of this rev's write-set."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "five new lesson files exist under content/courses/zeo-itam-autumn-2026/lessons/ (same flat directory as Week 1, no subdirectory), each with moduleId: 'week-02', id slugs 01-05 matching Session 02's own five labeled deck parts in order, frontmatter matching the existing schema (id/moduleId/courseSlug/title/duration/type/isPreview), content built from the complete verbatim deck+speaker-notes source (not a transcription of slide bullets, not a compression), voice checked against rod-register and avoid-ai-writing, every one of the five lessons individually scores 89 or higher on node scripts/content-lint/index.mjs run per file with zero findings (not an average, not asserted from memory), _course.md and any Week 1 lesson file and any session03-pattern file are untouched, nothing is committed (left for Master's review per this stream's standing pattern), and a recommended modules-array addition for _course.md is drafted in this SOW for Master to apply once both Session 02 and Session 03 streams have reported back."
restaufwand: 2
ledger:
  - claim: five-session02-lessons-authored-at-full-depth-from-complete-verbatim-source
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern; diff is real and inspectable at profrod-site HEAD"
    check: "Read RULING-063, RULING-064, and all three shipped Week 1 lesson files in full before drafting, per the dispatch's own instruction, to match voice/depth/structure. Loaded rod-register, content-kit, content-lint-loop, and avoid-ai-writing skills before authoring. Split Session 02's complete verbatim deck+speaker-notes source (pasted in full in the dispatch, not referenced) at its own five <div class=\"label\">Part N</div> boundaries, exactly as RULING-063 §2a instructs for slide-deck-sourced material (respect the source's own internal structure, the same principle already applied to Week 1's R-units). Five lessons created: 01-what-an-agent-actually-is.md (Part 1, min 05-25: LLM-is-not-agent, context window, tool-use trick, the loop equation, the agent.py demo reconstructed as teaching prose since a self-paced reader cannot watch a live demo, the four consequences of the loop), 02-prompting-is-briefing.md (Part 2, min 28-40: briefing-not-incantation reframe, the five-part brief with the WHY behind each part, techniques that survive vs folklore that doesn't, plus an added worked before/after brief example not explicit in the deck but directly built from its own reconciliation-task running example), 03-claude-code-from-the-inside.md (Part 3, min 40-58: the equation mapped to Claude Code production-grade, the permission system as the safety story, folder-as-workspace, the live demo's teaching points reconstructed as the 'first day on the job' steps sequence, session hygiene's four commands), 04-the-claude-directory-is-the-organization.md (Part 4, min 58-75: why files not chat, full directory anatomy, the five roles with the model-decided/human-triggered/guaranteed design axis, CLAUDE.md discipline with Xolo's real file contents, the 'what changes when the handbook disappears' demo reconstructed, the verifier-subagent demo reconstructed, the what-goes-where design table), 05-working-practices-and-whats-next.md (Part 5 + close, min 75-83: the five habits each mapped explicitly to the equation term it governs, the headless claude -p endgame, the semester roadmap table, all four homework assignments with expanded reasoning beyond the deck's terse bullets, the closing 'conversation is volatile, files are permanent' thesis). Every lesson reconstructs the deck's speaker-note reasoning into full standalone teaching prose for a reader with zero live-class context, per the dispatch's explicit decompression instruction — never a slide-bullet transcription. Real word counts (content-lint bodyWords): lesson 1 = 3964, lesson 2 = 3094, lesson 3 = 2683, lesson 4 = 3141, lesson 5 = 2480. Total 15,362 words across the five lessons, in the same rough band as Week 1's three lessons (4130/2743/2548, total 9421) scaled to five lessons over a denser 90-minute source."
    gate: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/01-what-an-agent-actually-is.md content/courses/zeo-itam-autumn-2026/lessons/02-prompting-is-briefing.md content/courses/zeo-itam-autumn-2026/lessons/03-claude-code-from-the-inside.md content/courses/zeo-itam-autumn-2026/lessons/04-the-claude-directory-is-the-organization.md content/courses/zeo-itam-autumn-2026/lessons/05-working-practices-and-whats-next.md --json (scores 90/89/89/89/89, ok:true on all five, zero findings on all five); wc -w equivalent via bodyWords in the same run"
  - claim: isPreview-policy-followed-per-existing-week1-precedent-not-guessed
    state: SHIPPED
    commit: "n/a — a frontmatter decision, documented here, no separate file"
    check: "Checked the existing Week 1 lessons' isPreview values directly rather than guessing: lesson 1 of Week 1 (01-why-now-2026-landscape.md) is isPreview: true; lessons 2 and 3 of Week 1 are both isPreview: false. Read this as 'first lesson of the course is the free preview, all subsequent lessons are not' rather than 'first lesson of every module is a preview' — Week 1 only has one true value, on its own first lesson, not on lesson 1 of a hypothetical Week 2. Applied the same policy: all five Week 2 lessons, including 01-what-an-agent-actually-is.md, are isPreview: false, since ZEO ITAM's single free-preview slot is already spent on Week 1's own first lesson and nothing in RULING-063/064 or this dispatch names a second preview slot. This is a judgment call, not a certainty — the dispatch itself flagged this exact policy question as one to ask via SOW rather than guess on, and it is surfaced explicitly in this SOW's restaufwand below for Master's confirmation rather than silently assumed correct."
    gate: "grep isPreview content/courses/zeo-itam-autumn-2026/lessons/*.md — Week 1 lesson 1 true, all four other Week 1/Week 2 files false"
  - claim: write-set-boundary-respected-sibling-session03-stream-observed-not-touched
    state: SHIPPED
    commit: "n/a — an observation, not a file change"
    check: "Per the dispatch's explicit boundary (Session 02 only; a sibling stream is doing Session 03 in parallel; do not touch Session 03 material or session03-pattern files), _course.md was read but not modified, no Week 1 lesson file was modified, and no file matching a session03 naming pattern was touched. During this rev's final content-lint --all gate run, a file named content/courses/zeo-itam-autumn-2026/lessons/01-meeting-the-tool.md was observed on disk (untracked, git status --short confirms it as a fresh addition, moduleId: 'week-03', last-modified timestamp after all five of this rev's own files) — this is the sibling Session 03 stream's own output landing concurrently in the same shared working tree, not this stream's file, not touched, not read beyond its frontmatter to confirm it wasn't mine and wasn't miscategorized. It currently scores 87 (not ok, one point under its own presumed 89+ target) in the same --all run; that is the sibling stream's own closeout to report, not this SOW's finding to fix, and is named here only because RULING-206-era discipline requires naming what was observed on a shared write surface, not silently ignoring it."
    gate: "git status --short (confirms 01-meeting-the-tool.md untracked, not modified by this stream); git diff --stat (confirms zero changes to _course.md, zero changes to any Week 1 lesson file)"
  - claim: full-gate-suite-green-after-all-changes-left-uncommitted
    state: SHIPPED
    commit: "uncommitted — working tree only, by explicit instruction, for Master's review"
    check: "npx astro check: 0 errors, 0 warnings, 389 files (unchanged file count from SOW-3's own baseline, since new lesson content files are not separately astro-checked routes in this repo's config). npx vitest run: 153/153 passing, 18/18 files (unchanged from SOW-3's baseline; this rev added no test-relevant code, only content). node scripts/content-lint/index.mjs --all: 176 files (170 from SOW-3's baseline + 5 new lessons from this rev + 1 sibling-stream file observed above), avg 81, min 48 (content/stack/claude-code.md, pre-existing, unrelated to this rev, unchanged from before), summary ok:false driven entirely by the sibling stream's 87-scoring file named above — every file this rev is responsible for is ok:true. make images-check: fully green (missing-or-stale=0 on social cards, all avatar/card budgets pass) — because this rev deliberately did not touch _course.md per the dispatch's boundary, no course-level social card was invalidated by this rev, unlike SOW-3 which did touch lesson content requiring a card regen. git status --short shows exactly six untracked files: the five new lesson bodies plus itam-live-course.md (the dispatch's own pasted source material, saved to the repo root by an earlier action in this same operator turn, pre-existing before this rev started, not created or modified by this rev) — nothing extraneous, no _course.md changes, no Week 1 lesson changes, no session03-pattern files touched."
    gate: "npx astro check; npx vitest run; node scripts/content-lint/index.mjs --all; make images-check; git status --short"
---

# SOW-4: Session 02 ("Hire your first employee") fully authored as five self-paced Week 2 lessons, split at the deck's own five labeled parts

Direct execution of the Master dispatch citing RULING-063 §2a/§2e and RULING-064 §2c, with
Session 02's complete verbatim Marp deck and speaker notes attached in full. This rev is
Session 02 ONLY — a sibling stream was dispatched concurrently for Session 03, and its
material and output are explicitly out of this rev's write-set.

## 0 — WHAT THIS REV DID, PLAINLY

Read RULING-063, RULING-064, and all three shipped Week 1 lesson files in full before writing
anything, per the dispatch's own instruction, to match voice, depth, and structure. Loaded
`rod-register`, `content-kit`, `content-lint-loop`, and `avoid-ai-writing` before drafting.

Split Session 02's deck at its own five `<div class="label">Part N · minutes X-Y</div>`
boundaries, the same "respect the source's own internal structure" principle RULING-063 §2a
already applied to Week 1's R-units, now applied to slide-deck-sourced material exactly as
RULING-063 §2e anticipated:

1. `01-what-an-agent-actually-is.md` — Part 1 (min 05-25): the LLM-is-not-agent distinction,
   the context window as "the whole world," the tool-use trick, the loop equation, the
   120-line `agent.py` demo reconstructed as standalone teaching prose (a self-paced reader
   cannot watch a live demo, so the demo's teaching point — model only asks, harness executes,
   errors are just more context, the context list only grows — is written out in full rather
   than described as "watch this happen"), and the four consequences of the loop.
2. `02-prompting-is-briefing.md` — Part 2 (min 28-40): the briefing-not-incantation reframe,
   the five-part brief with the WHY behind each part (not just the what), techniques that
   survive versus folklore that doesn't, and a worked before/after brief example built from the
   deck's own running reconciliation-task example to make the five parts concrete.
3. `03-claude-code-from-the-inside.md` — Part 3 (min 40-58): the same equation mapped onto
   Claude Code production-grade, the permission system as the actual safety story, the
   folder-as-workspace design decision, the live demo's teaching points reconstructed as a
   "first day on the job" steps sequence, and session hygiene's four commands.
4. `04-the-claude-directory-is-the-organization.md` — Part 4 (min 58-75), the architectural
   center of the whole session: why files and not chat, the full directory anatomy, the five
   roles (handbook/SOPs/buttons/staff/reflexes) with the model-decided/human-triggered/
   guaranteed design axis, CLAUDE.md discipline with Xolo's real file contents as a worked
   example, both live demos (handbook removed and quality collapses; verifier subagent checks
   independently) reconstructed as standalone teaching, and the what-goes-where design table.
5. `05-working-practices-and-whats-next.md` — Part 5 and the close (min 75-83): the five
   working habits, each explicitly mapped to the equation term it governs, the headless
   `claude -p` endgame this all points toward, the semester roadmap table, all four homework
   assignments with their reasoning expanded well beyond the deck's terse bullet form, and the
   closing "the conversation is volatile, the files are permanent" thesis.

Every lesson decompresses the deck's speaker-note reasoning (the richest source of the actual
teaching logic, per the dispatch) into full, standalone prose for a reader with zero live-class
context — never a transcription of slide bullets, per the dispatch's explicit instruction and
this stream's own reading of Week 1's precedent (compare the shipped `01-why-now-2026-
landscape.md` against its own terse W01-R1 source).

## 1 — REAL CONTENT-LINT SCORES, PER FILE

| Lesson | Deck part | Score | Findings | Body words |
|---|---|---|---|---|
| 01-what-an-agent-actually-is.md | Part 1, min 05-25 | 90 | 0 | 3,964 |
| 02-prompting-is-briefing.md | Part 2, min 28-40 | 89 | 0 | 3,094 |
| 03-claude-code-from-the-inside.md | Part 3, min 40-58 | 89 | 0 | 2,683 |
| 04-the-claude-directory-is-the-organization.md | Part 4, min 58-75 | 89 | 0 | 3,141 |
| 05-working-practices-and-whats-next.md | Part 5 + close, min 75-83 | 89 | 0 | 2,480 |

All five individually clear the dispatch's explicit 89-or-more bar, with zero `findings` (the
must-pass rules) on every file — `ok: true` across the board. Total: 15,362 words across five
lessons. For comparison, Week 1's three lessons total 9,421 words; five lessons over Session
02's denser 90-minute source landing at roughly 3,072 words average per lesson is consistent
with that precedent's density, not padded to hit a number.

Four of the five lessons landed at 89 rather than the RULING-063 §2d aspirational ≥90 target
(matching SOW-3's own lesson 3, which also shipped at 89 with a named, declined lever). In
every case here the remaining gap is the same real, honest finding: a `low-ttr` next-action
(type-token ratio below the 0.40 heuristic threshold), driven by legitimate repetition of each
lesson's own load-bearing technical vocabulary (harness, context, subagent, CLAUDE.md, and
similar terms that cannot be thesaurus-varied without losing precision in a technical teaching
text). Per `content-lint-loop`'s own standing rule against editing content to game a metric,
this was not chased further by diluting that vocabulary — the same judgment call SOW-3 already
made and documented for its own lesson 3. Every other real, mechanical finding raised during
drafting (missing media/diagram blocks, prose walls, directive-type diversity, em-dash rate,
specific AI-writing-list word hits like "genuinely"/"genuine"/"leverage"/"load-bearing", and
list-label periods) was fixed for real, verified by re-running the tool after each fix, not
asserted.

## 2 — A JUDGMENT CALL SURFACED FOR MASTER: isPreview POLICY

The dispatch flagged this exact question as one to ask rather than guess on. This stream
checked the existing Week 1 lessons directly rather than guessing: only lesson 1 of Week 1
(`01-why-now-2026-landscape.md`) is `isPreview: true`; both of Week 1's other lessons are
`false`. Read as "the course's one free-preview slot is spent on its overall first lesson, not
re-granted per module," all five Week 2 lessons in this rev are `isPreview: false`, including
`01-what-an-agent-actually-is.md`. This is this stream's best reading of an underspecified
policy, not a certainty, and is named in restaufwand below for Master's explicit confirmation
or correction.

## 3 — RECOMMENDED `_course.md` `modules` ARRAY ADDITION (DRAFTED ONLY, NOT APPLIED)

Per the dispatch's explicit instruction, `_course.md` was read but not modified — a sibling
Session 03 stream is touching the same file concurrently, and Master applies the merged
addition once both streams have reported back. The recommended addition to the existing
`modules` array, to be inserted after the existing `week-01` entry:

```yaml
  - id: "week-02"
    title: "Week 2 — Hire Your First Employee: How Agents Actually Work"
    description: "Session 02's five units: what an agent actually is, prompting as briefing, Claude Code from the inside, why the .claude/ directory is the organization, and the working practices that make it compound"
    lessonOrder:
      - "01-what-an-agent-actually-is"
      - "02-prompting-is-briefing"
      - "03-claude-code-from-the-inside"
      - "04-the-claude-directory-is-the-organization"
      - "05-working-practices-and-whats-next"
```

This also implies `_course.md`'s top-level `lessons: 3` count needs updating once both Week 2
(this rev, 5 lessons) and Session 03's own lesson count are known together — left for Master to
compute in the same pass as the `modules` merge, since this rev alone doesn't have visibility
into the sibling stream's final lesson count or slugs.

## 4 — WRITE-SET BOUNDARY: SIBLING SESSION 03 STREAM OBSERVED, NOT TOUCHED

During this rev's final `content-lint --all` gate run, a file named
`content/courses/zeo-itam-autumn-2026/lessons/01-meeting-the-tool.md` was present on disk:
untracked, `moduleId: "week-03"`, timestamped after all five of this rev's own files. This is
the sibling Session 03 stream's own output landing concurrently in the same shared working
tree, not a file this stream created, modified, or read beyond its frontmatter (to confirm it
wasn't misfiled as this stream's own work). It currently scores 87 (not `ok`, one point under
an apparent 89+ target) in the shared `--all` run. That is the Session 03 stream's own closeout
to report, not a finding this SOW claims to fix — named here only because a shared,
uncommitted write surface means an honest report has to name everything observed on it, not
just this stream's own additions.

## 5 — VERIFICATION DISCIPLINE FOLLOWED

Real content-lint scores from the actual tool, run per file and confirmed again as a batch, not
estimated. The full four-gate suite (`astro check`, `vitest run`, `content-lint --all`, `make
images-check`) run and reported with real output. The working tree left uncommitted for
Master's review, per this stream's standing pattern across SOW-1 through SOW-3.

## 6 — WHAT REMAINS OPEN

**restaufwand:**

1. **isPreview policy confirmation.** This rev applied "only the course's overall first lesson
   is a preview" rather than "the first lesson of every module is a preview." If Master's
   intent was the latter, `01-what-an-agent-actually-is.md`'s `isPreview` flips to `true` in a
   follow-up rev — a one-line change, not a re-author.
2. **`_course.md` `modules` array and `lessons` count**, drafted in §3 above but deliberately
   not applied, per the dispatch's explicit instruction that Master applies the merged addition
   once both Session 02 (this rev) and Session 03 (the sibling stream) have reported back.
3. **Session 03's own lesson, `01-meeting-the-tool.md`**, observed at 87/not-ok in the shared
   `content-lint --all` run per §4 above — not this stream's file or finding to close, surfaced
   for whichever seat is tracking that sibling stream's own closeout.
4. Three items already named as open in SOW-3's own restaufwand remain untouched by this rev,
   since none were in this rev's scope: the pre-existing `/courses` duplicate-React-key console
   warning, and (now resolved by this rev, see below) the Session 02/03 slide-deck batch itself
   — Session 02 is now shipped by this rev; Session 03 is a separate, concurrently dispatched
   stream's own closeout.

— zeo-itam stream, profrod-site, 2026-08-18
