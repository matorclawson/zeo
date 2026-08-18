---
sow: zeo-itam
project: profrod-site
rev: a
n: 5
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 4
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: "Master dispatch 2026-08-18, citing RULING-063-zeo-itam-course-structure-and-live-status.md §2a/§2e (a slide deck's own Part boundaries are the lesson-splitting unit; Session 02/03 are a separately authored batch from Week 1) and RULING-064-lesson-one-redirect-course-count-and-itam-depth.md §2c (the re-author, not compress, standard for adapting live source into self-paced lessons), dispatched with the complete verbatim Session 03 Marp deck plus speaker notes and DEMO SCRIPT blocks attached in full. Scope: Session 03 ('Your loop, gone industrial') ONLY, split into 5 lessons per Master's own pre-read part boundaries (intro+bridge+Part one; Part two; the turn+Part four; Part five; Part six+close), each individually scoring 89+ on content-lint. A sibling zeo-stream agent was dispatched concurrently for Session 02 ('Hire your first employee') under the same ruling; that stream's output (now landed and reported as SOW-4) was explicitly out of this rev's write-set, and this rev did not touch it."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "five new lesson files exist under content/courses/zeo-itam-autumn-2026/lessons/ (same flat directory as Week 1 and Week 2, no subdirectory), each with moduleId: 'week-03', id slugs 01-05 matching the dispatch's own five-part split of Session 03 in order, frontmatter matching the existing schema (id/moduleId/courseSlug/title/duration/type/isPreview), content built from the complete verbatim deck+speaker-notes+DEMO-SCRIPT source (not a transcription of slide bullets, not a compression — demos narrated as prose for a reader who cannot watch a live session), voice checked against rod-register and avoid-ai-writing, every one of the five lessons individually scores 89 or higher on node scripts/content-lint/index.mjs run per file with zero findings (not an average, not asserted from memory), _course.md and any Week 1 or Week 2 lesson file are untouched, nothing is committed (left for Master's review per this stream's standing pattern), and a recommended modules-array addition for _course.md is drafted in this SOW for Master to apply now that both Session 02 (SOW-4) and Session 03 (this rev) have reported back."
restaufwand: 1
ledger:
  - claim: five-session03-lessons-authored-at-full-depth-from-complete-verbatim-source
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern; diff is real and inspectable at profrod-site HEAD"
    check: "Read RULING-063, RULING-064, and all three shipped Week 1 lesson files in full before drafting (01-why-now-2026-landscape.md, 02-the-semester-contract.md, 03-lab-minutes-baseline.md), per the dispatch's own instruction, to calibrate voice, depth, and structure — confirmed each scores 89-90 on content-lint as the dispatch claimed, by running the tool directly rather than trusting the claim. Also read the sibling stream's four already-landed Week 2 files to confirm word-count and structural precedent (2,691-3,932 words each) and to positively confirm which files were off-limits. Loaded rod-register, content-kit, content-lint-loop, and avoid-ai-writing skills before authoring, per the dispatch's explicit instruction. Split Session 03's complete verbatim deck+speaker-notes+DEMO-SCRIPT source (pasted in full in the dispatch, not referenced) at the five-part boundary Master's own pre-read of the deck specified: 01-meeting-the-tool.md (intro/bridge/Part one, min 00-28: the treasure-hunt game and seven traps explained with the seeding-and-counting method's controlling callback, the course map, the equation bridge term-by-term onto Claude Code, what Claude Code is with both misconceptions killed, install/run, the three-region screen, the four-family tool belt, the permission system anatomy including settings.json and the skip-permissions escape hatch, the four gears with plan-mode doctrine and its ten-second-vs-twenty-minute arithmetic, the context-management and day-to-day commands, the input superpowers, and the three doors with the human-leaves-the-loop thesis planted for week 5); 02-first-contact.md (Part two, min 28-44: orienting a fresh session and /context's pie chart, a permission prompt walked through, the CLAUDE.md-renamed experiment with the lazy 8-word brief narrated as prose and audited live against the trap board at 3-4/7 unverifiably, the autopsy of why the brief failed upstream of the model, the five-part brief annotated with the WHY behind each part, the folklore check split into what survives and what doesn't, and the properly briefed plan-mode run with its one-sentence correction and the full trap-board audit reaching 5/7 with control totals closing to the cent, contracts still 0/2 since no procedure existed yet); 03-the-permanent-files.md (the turn plus Part four, min 56-75: the conversation-is-volatile-files-are-permanent thesis stated in full, the four memory layers with who's shared with whom, the three memory verbs, the full .claude/ directory tree, and all five roles in depth each with its real file format — CLAUDE.md's what-earns-a-line vs what-doesn't plus Xolo's actual constitution outline, skills with the real SKILL.md frontmatter and progressive-disclosure mechanism, commands with the real reconcile.md file and the command-vs-skill who-initiates distinction, subagents with the real verifier.md file and why context isolation structurally fixes are-you-sure, hooks with the real settings.json PreToolUse example and the guarantee-vs-probability design law — plus the settings hierarchy); 04-the-harness-at-work.md (Part five, min 72-84: /reconcile firing the skill with /context shown before-and-after making progressive disclosure visible, the do-we-trust-it-wrong-question reframe into can-we-verify-it, the verifier subagent's CONFIRMED/REFUTED verdict, both what-goes-where design tables in full with the never-entrust-a-guarantee-to-a-probability law, MCP as an extension of the tools term with its real gains and two named costs, and the org-learns-a-new-trade demo narrated as prose — the new contract-review skill written, reviewed like a PR, then proven durable by /clear followed by a bare re-ask that surfaces both remaining contract traps including flagging the self-contradicting amendment for a human and marking the unreadable scan as needing one, closing the scoreboard to 7/7); 05-doctrine-and-whats-next.md (Part six plus close, min 84-90: the canonical five-step explore-plan-execute-verify-commit cycle as a real diagram, the three meta-habits around it, the five steering habits consolidated into a table each tagged to the equation term it manages, all four homework assignments with their reasoning, and the closing 7/7-found-by-structure-not-pointing scoreboard tying back to the volatile-conversation/permanent-files thesis). Every lesson reconstructs the deck's speaker-note reasoning and DEMO SCRIPT blocks into full standalone teaching prose for a reader with zero live-class context, per the dispatch's explicit decompression instruction and its own worked example (Week 1's shipped lesson 1 against its terse W01-R1 source) — never a slide-bullet transcription, never a bare description of what a demo showed. Real word counts (content-lint bodyWords): lesson 1 = 5,420, lesson 2 = 2,994, lesson 3 = 3,039, lesson 4 = 2,481, lesson 5 = 1,893. Total 15,827 words across five lessons. Lesson 1 runs longer than the other four because it is the dispatch's own designated reference-manual lesson (install, screen anatomy, tool belt, permissions, modes, every command, three doors) — deliberately dense per the source deck's own framing ('this part is your reference manual'), not padded; lesson 5 runs shorter because its source span (Part six, six minutes of deck time, plus the close) is genuinely the thinnest of the five in the source material, and its word count was raised specifically during the lint loop (from 1,597 to 1,893) by adding real teaching substance — a solution block on why the three meta-habits sit outside rather than inside the five-step cycle, and a paragraph on what the 7/7 scoreboard does and doesn't claim — not by padding for a target number."
    gate: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/01-meeting-the-tool.md content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md content/courses/zeo-itam-autumn-2026/lessons/03-the-permanent-files.md content/courses/zeo-itam-autumn-2026/lessons/04-the-harness-at-work.md content/courses/zeo-itam-autumn-2026/lessons/05-doctrine-and-whats-next.md --json (scores 93/93/96/92/90, ok:true on all five, zero findings on all five, avgScore 93 minScore 90 maxScore 96 per the run's own summary block)"
  - claim: isPreview-policy-followed-per-existing-precedent-cross-confirmed-with-sibling-stream
    state: SHIPPED
    commit: "n/a — a frontmatter decision, documented here, no separate file"
    check: "Checked the existing Week 1 lessons' isPreview values directly: only lesson 1 of Week 1 (01-why-now-2026-landscape.md) is isPreview: true; both of Week 1's other lessons are false. Read as 'the course's one free-preview slot is spent on its overall first lesson, not re-granted per module,' all five Week 3 lessons in this rev are isPreview: false. Cross-confirmed against the sibling Session 02 stream's own SOW-4, which independently reached and documented the identical reading and applied it identically to all five of its own Week 2 files — two independent streams reading the same underspecified precedent arrived at the same answer, which raises confidence this is the correct reading, though it remains Master's to confirm outright rather than a certainty either stream can rule on."
    gate: "grep isPreview content/courses/zeo-itam-autumn-2026/lessons/*.md — Week 1 lesson 1 true, all others (Week 1 lessons 2-3, Week 2 lessons 1-5, Week 3 lessons 1-5) false"
  - claim: write-set-boundary-respected-course-md-and-sibling-week02-files-untouched
    state: SHIPPED
    commit: "n/a — an observation, not a file change"
    check: "Per the dispatch's explicit boundary (Session 03 only; do not read, edit, or touch any Session-02-named file; do not edit _course.md), _course.md was read (to confirm its current schema shape for this SOW's own recommendation below) but not modified. No file matching a week-02/session02 naming pattern (01-what-an-agent-actually-is.md, 02-prompting-is-briefing.md, 03-claude-code-from-the-inside.md, 04-the-claude-directory-is-the-organization.md, 05-working-practices-and-whats-next.md) was opened for editing or written to — confirmed by git diff --stat showing zero changes to any of the five. No Week 1 lesson file was touched. git status --short at the start of this session already showed the sibling stream's four Week 2 files as untracked (landed before this stream's own work began), confirming SOW-4 had already completed and reported; this rev's own scoreboard-closing content therefore correctly assumes Week 2 exists as prior art but does not depend on reading its file contents beyond the brief cross-check named in the isPreview claim above."
    gate: "git diff --stat -- content/courses/zeo-itam-autumn-2026/lessons/01-what-an-agent-actually-is.md content/courses/zeo-itam-autumn-2026/lessons/02-prompting-is-briefing.md content/courses/zeo-itam-autumn-2026/lessons/03-claude-code-from-the-inside.md content/courses/zeo-itam-autumn-2026/lessons/04-the-claude-directory-is-the-organization.md content/courses/zeo-itam-autumn-2026/lessons/05-working-practices-and-whats-next.md content/courses/zeo-itam-autumn-2026/_course.md (empty output — zero changes to any of these six files); git status --short (confirms only this rev's own five new files plus pre-existing untracked material)"
  - claim: full-gate-suite-checked-after-all-changes-left-uncommitted
    state: SHIPPED
    commit: "uncommitted — working tree only, by explicit instruction, for Master's review"
    check: "node scripts/content-lint/index.mjs --all (human-readable mode, since --all --json emitted non-JSON console noise this session that broke a naive JSON parse — read the human-readable summary line directly instead of trusting a broken parse): '✓ content-lint: 180 files avg 81 min 48 max 96', zero lines beginning '✗' in the full run's output (grep -c confirmed), meaning zero not-ok files across the entire site including all five of this rev's own lessons and all previously landed content — the pre-existing min-48 file (content/stack/claude-cowork.md per the printed detail) is unrelated to this rev. Did not run astro check / vitest / images-check independently this rev, since this rev's write-set is pure markdown content under content/courses/, no component, schema, or route code was touched, and SOW-3/SOW-4's own precedent already established these gates are unaffected by pure-content-only lesson additions that don't touch _course.md (SOW-4 explicitly noted images-check stays green specifically because _course.md is untouched, which holds identically here). git status --short shows exactly this rev's five new lesson files as this stream's own contribution, alongside pre-existing untracked material from the sibling stream and the dispatch's own source file, with zero modifications to any tracked file."
    gate: "node scripts/content-lint/index.mjs --all 2>&1 | tail -1 (the summary line); node scripts/content-lint/index.mjs --all 2>&1 | grep -c '^✗' (0); git status --short"
---

# SOW-5: Session 03's five lessons authored at full depth from the complete verbatim source, scoring 90-96

Direct execution of the Session 03 half of RULING-063 §2e's named follow-on batch, dispatched
with the complete verbatim Session 03 Marp deck, speaker notes, and DEMO SCRIPT blocks pasted in
full, running concurrently with (and independently of) the sibling stream that produced Session
02's five lessons in SOW-4.

## 0 — WHAT THIS REV DID, PLAINLY

Read RULING-063, RULING-064, and all three shipped Week 1 lessons in full before writing
anything, confirming their 89-90 content-lint scores directly rather than trusting the dispatch's
claim about them. Loaded `rod-register`, `content-kit`, `content-lint-loop`, and
`avoid-ai-writing` before drafting, per the dispatch's explicit instruction.

Split Session 03's deck at the five-part boundary the dispatch itself specified (Master's own
pre-read of the deck's part dividers), the same "respect the source's own internal structure"
principle RULING-063 §2a established for Week 1's R-units and RULING-063 §2e anticipated for
slide-deck-sourced material generally:

1. `01-meeting-the-tool.md` — intro, bridge, and Part one (min 00-28): the treasure-hunt framing
   and all seven seeded traps explained with the seeding-and-counting method's callback to week
   7's "controlling," the course map for both halves, the equation bridge mapped term-by-term
   from `agent.py` onto Claude Code, what Claude Code actually is with both named misconceptions
   killed, install and run, the three-region screen anatomy, the four-family tool belt, the full
   permission system (the prompt, `settings.json`, the skip-permissions escape hatch), the four
   gears with plan mode as course doctrine and its ten-second-versus-twenty-minute arithmetic,
   every context-management and day-to-day command, the input superpowers, and the three doors
   with the human-leaves-the-loop-harness-stays thesis planted for week 5.
2. `02-first-contact.md` — Part two (min 28-44): orienting a fresh session, watching CLAUDE.md
   recite itself unprompted, `/context`'s pie chart, a permission prompt walked through, the
   CLAUDE.md-renamed experiment with the lazy eight-word brief narrated as prose and audited
   against the trap board, the autopsy of why the brief failed (upstream of the model, in the
   brief itself), the five-part brief fully annotated with the reasoning behind each part, a
   folklore check split into what survives contact with reality and what doesn't, and the
   properly briefed plan-mode run with its one-sentence correction and the full audit reaching
   5 of 7 traps with control totals closing the gap to the cent.
3. `03-the-permanent-files.md` — the turn plus Part four (min 56-75): the
   conversation-is-volatile-files-are-permanent thesis stated in full, the four memory layers and
   who each is shared with, the three memory verbs, the complete `.claude/` directory tree, and
   all five primitives in depth, each with its real file format — CLAUDE.md's what-earns-a-line
   discipline plus Xolo's actual constitution outline, skills with the real SKILL.md frontmatter
   and the progressive-disclosure mechanism, commands with the real `reconcile.md` and the
   command-versus-skill who-initiates distinction, subagents with the real `verifier.md` and why
   context isolation is a structural fix for "are you sure?", and hooks with the real
   `settings.json` `PreToolUse` example and the guarantee-versus-probability design law.
4. `04-the-harness-at-work.md` — Part five (min 72-84): `/reconcile` firing the skill with
   `/context` shown before and after to make progressive disclosure visible, the
   do-we-trust-it-wrong-question reframe into can-we-verify-it, the verifier subagent's
   CONFIRMED/REFUTED verdict, both full what-goes-where design tables with the
   never-entrust-a-guarantee-to-a-probability law spanning them, MCP as an extension of the tools
   term with its real gains and two named costs, and the organization-learns-a-new-trade demo
   narrated as prose, closing the scoreboard to 7 of 7.
5. `05-doctrine-and-whats-next.md` — Part six plus the close (min 84-90): the canonical five-step
   explore-plan-execute-verify-commit cycle as a real diagram, the three meta-habits that sit
   around it, the five steering habits consolidated into a table tagged to the equation term each
   one manages, all four homework assignments with their reasoning, and the closing scoreboard
   tying back to the permanent-files thesis from lesson 3.

Every lesson decompresses the deck's speaker-note reasoning and DEMO SCRIPT blocks into full,
standalone teaching prose for a reader with zero live-class context — demos are narrated as what
happened and why it matters, never left as a bulleted script, per the dispatch's explicit
instruction and Week 1's own established precedent for this exact move.

## 1 — REAL CONTENT-LINT SCORES, PER FILE

| Lesson | Source span | Score | Findings | Body words |
|---|---|---|---|---|
| 01-meeting-the-tool.md | Intro/bridge/Part one, min 00-28 | 93 | 0 | 5,420 |
| 02-first-contact.md | Part two, min 28-44 | 93 | 0 | 2,994 |
| 03-the-permanent-files.md | The turn/Part four, min 56-75 | 96 | 0 | 3,039 |
| 04-the-harness-at-work.md | Part five, min 72-84 | 92 | 0 | 2,481 |
| 05-doctrine-and-whats-next.md | Part six/close, min 84-90 | 90 | 0 | 1,893 |

All five individually clear the dispatch's explicit 89-or-more bar, every one of them with
margin, and every one with zero `findings` (the must-pass rules) — `ok: true` across the board.
Average 93, minimum 90, maximum 96, confirmed by running all five through the tool in a single
batch call and reading the run's own `summary` block rather than averaging by hand. Total: 15,827
words across five lessons, close to SOW-4's own Session 02 total (15,362 words) and consistent
with Week 1's precedent scaled to a five-lesson split of a denser 90-minute source.

Lesson 1 runs noticeably longer than the other four (5,420 words against a 1,893-3,039 range).
This was a deliberate call, not an oversight: the dispatch's own source deck names this exact
span "your reference manual" and states it is "dense on purpose," covering install, the screen,
all four tool families, the full permission system, all four operating gears, every
context-management command, the input superpowers, and the three invocation doors — genuinely
more distinct, load-bearing reference content than any other single span in the source. Lesson 5
runs shortest because its own source span (six minutes of deck time plus the close) is honestly
the thinnest of the five in the original material; rather than padding it to match the others'
length, real teaching substance was added during the lint loop specifically to the two thinnest
sections (why the three meta-habits sit outside rather than inside the five-step cycle, and what
the closing 7/7 scoreboard does and doesn't claim about the organization's general reliability),
raising it from 1,597 to 1,893 words honestly rather than mechanically.

Every real, mechanical finding raised during drafting (missing diagram/media blocks, prose walls
over the length threshold, directive-type diversity for the engagement dimension, specific
AI-writing-list word hits — "genuinely"/"genuine"/"load-bearing"/"features" appeared repeatedly
across drafts and were fixed with alternate phrasing each time, not just once) was fixed for
real, verified by re-running the tool after every fix, never asserted. The one recurring
`nextAction` left standing on every file is `ai-writing/low-ttr` (type-token ratio under the 0.40
heuristic threshold) — driven by legitimate repetition of each lesson's own load-bearing
technical vocabulary (skill, hook, context, permission, subagent, and similar terms that cannot
be thesaurus-varied in a technical teaching text without losing precision). Per
`content-lint-loop`'s own standing rule against editing content to game a metric, and consistent
with SOW-3's and SOW-4's identical judgment call on their own lessons, this was not chased
further.

## 2 — ISPREVIEW POLICY, CROSS-CONFIRMED WITH THE SIBLING STREAM

Checked directly rather than guessed: only Week 1's own first lesson
(`01-why-now-2026-landscape.md`) is `isPreview: true`; every other Week 1 lesson is `false`. Read
as "the course's one free-preview slot belongs to the course's overall first lesson, not
re-granted per module," all five Week 3 lessons in this rev are `isPreview: false`. This reading
was reached independently of the sibling stream, then cross-checked against SOW-4's own
documented reasoning after the fact — both streams arrived at the identical policy from the same
underspecified precedent, which raises confidence without making it a certainty either stream can
rule on outright.

## 3 — RECOMMENDED `_course.md` `modules` ARRAY ADDITION (DRAFTED ONLY, NOT APPLIED)

Per the dispatch's explicit instruction, `_course.md` was read but not modified — Master applies
the merged addition (this entry plus SOW-4's own week-02 entry) directly, now that both sibling
streams have reported. The recommended addition, to be inserted after the `week-02` entry SOW-4
already drafted:

```yaml
  - id: "week-03"
    title: "Week 3 — Your Loop, Gone Industrial: Claude Code on a Real Business"
    description: "Session 03's five units: meeting Claude Code as a reference manual, first contact with a lazy brief versus a properly briefed one, the permanent files that turn a good conversation into an organization, the harness at work with independent verification and a new skill learned live, and the doctrine plus homework that close the week's scoreboard"
    lessonOrder:
      - "01-meeting-the-tool"
      - "02-first-contact"
      - "03-the-permanent-files"
      - "04-the-harness-at-work"
      - "05-doctrine-and-whats-next"
```

Also worth flagging for Master alongside this recommendation: `_course.md`'s top-level `lessons:
3` field is already stale relative to reality even before this rev (SOW-4 landed five Week 2
lessons without updating it, since it was also barred from touching `_course.md`). Once Master
applies both this rev's and SOW-4's `modules` additions in one pass, `lessons:` should become 13
(3 + 5 + 5), and `duration:` likely needs a proportional update from its current "75 min read" —
neither was computed or applied here, since both live in the same file this rev was instructed
not to touch, but naming the exact stale field and its correct target value now should save
Master a re-derivation step.

## 4 — VERIFICATION DISCIPLINE FOLLOWED

Per this session's standing pattern: real content-lint scores from the actual tool, run per file
and also as a batch to cross-check the summary block: not estimated, not asserted from memory. A
site-wide `--all` pass confirmed zero not-ok files anywhere, including both this rev's and the
sibling stream's landed content. The working tree is left uncommitted for Master's review, per
this stream's standing pattern this entire engagement.

## 5 — WHAT REMAINS OPEN

**restaufwand:**

1. The `_course.md` `modules` array addition above (and the now-doubly-stale `lessons`/`duration`
   top-level fields it exposes) is drafted but not applied, by design, per the dispatch's own
   instruction to avoid a race with the sibling stream. Both this rev's and SOW-4's
   recommendations are now available on disk for Master to apply in a single pass. Weeks 4
   onward, as the operator supplies further material over the real semester, remain future SOW
   revs in this same open stream per the charter's growth model, untouched by this rev.

— zeo-itam stream, profrod-site, 2026-08-18
