---
sow: course-week-zero-retrofit-a
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: 46e25264
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: SHIPPED
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 2c7402ede9f4dd94f77f35b215c955991496e629
last_head_work_repo: a272684a5634dba51d1ada41f59794a66dd1c726
done_when: "n/a — all three chartered courses complete this rev; see restaufwand"
restaufwand: "Zero courses remain in my chartered scope (why-agents-fail, two-architectures, voice-agents-not-chatbots). All three: Week 0 lesson authored isPreview true, _course.md m0 module inserted before m1, content-lint --json ok:true score>=89 findings:[], render-check OK against the live route, DOM-order confirmed on the course curriculum page. voice-agents-not-chatbots additionally had its lesson-01 gating bug fixed (see s3). Trend: n/a, this is genesis and closeout in the same rev."
abweichung: none
ledger:
  - claim: why-agents-fail-week-0-shipped
    state: SHIPPED
    commit: profrod-site@4143542
    check: "node scripts/content-lint/index.mjs content/courses/why-agents-fail/lessons/00-the-question-you-should-be-asking-before-you-fund-or-build-one.md --json -> ok:true, score:91, floor:55, findings:[], nextActions:[]; ROUTE=/courses/why-agents-fail/lesson/00-the-question-you-should-be-asking-before-you-fund-or-build-one make render-check -> render-check OK, HTTP 200, real render confirmed (title tag + chrome markers present); curl-based DOM check confirmed 'Week 0: Before You Start' precedes 'The Demo Worked, the Project Failed' (lesson 01) on /courses/why-agents-fail"
    gate: "make gates; content-lint index.mjs --json; make render-check; pre-push CI (lint:ci + test), 0 errors"
  - claim: why-agents-fail-gating-already-correct
    state: SHIPPED
    commit: profrod-site@4143542
    check: "grep -m1 '^isPreview:' content/courses/why-agents-fail/lessons/*.md (run pre-edit) -> exactly 01-the-demo-worked-the-project-failed.md was isPreview:true, all 8 others isPreview:false; no fix needed on any existing lesson"
    gate: "none — a grep-based frontmatter audit, the grep itself is the verification"
  - claim: two-architectures-week-0-shipped
    state: SHIPPED
    commit: profrod-site@4143542
    check: "node scripts/content-lint/index.mjs content/courses/two-architectures/lessons/00-the-2x2-you-already-need-and-dont-have-yet.md --json -> ok:true, score:91, floor:55, findings:[]; nextActions had one residual craft/paragraph-uniformity suggestion (est +3) left unaddressed at 91, above the 89 floor, not gamed further; ROUTE=/courses/two-architectures/lesson/00-the-2x2-you-already-need-and-dont-have-yet make render-check -> render-check OK, HTTP 200, real render confirmed; curl-based DOM check confirmed 'Week 0: Before You Start' precedes 'The Question Nobody Asks Before Building' (lesson 01) on /courses/two-architectures"
    gate: "make gates; content-lint index.mjs --json; make render-check; pre-push CI, 0 errors"
  - claim: two-architectures-gating-already-correct
    state: SHIPPED
    commit: profrod-site@4143542
    check: "grep -m1 '^isPreview:' content/courses/two-architectures/lessons/*.md (run pre-edit) -> exactly 01-the-question-nobody-asks-before-building.md was isPreview:true, all 10 others isPreview:false; no fix needed on any existing lesson"
    gate: "none — grep-based frontmatter audit, the grep is the verification"
  - claim: voice-agents-not-chatbots-week-0-shipped
    state: SHIPPED
    commit: profrod-site@4143542
    check: "node scripts/content-lint/index.mjs content/courses/voice-agents-not-chatbots/lessons/00-your-agent-passes-in-text-and-fails-on-a-real-call.md --json -> ok:true, score:90, floor:55, findings:[], nextActions:[]; ROUTE=/courses/voice-agents-not-chatbots/lesson/00-your-agent-passes-in-text-and-fails-on-a-real-call make render-check -> render-check OK, HTTP 200, real render confirmed; curl-based DOM check confirmed 'Week 0: Before You Start' precedes 'The Two Numbers Behind Every Voice Failure' (lesson 01) on /courses/voice-agents-not-chatbots"
    gate: "make gates; content-lint index.mjs --json; make render-check; pre-push CI, 0 errors"
  - claim: voice-agents-not-chatbots-gating-bug-fixed
    state: SHIPPED
    commit: profrod-site@4143542
    check: "grep -m1 '^isPreview:' content/courses/voice-agents-not-chatbots/lessons/*.md (run pre-edit) -> ALL 10 lessons isPreview:false, including 01-the-two-numbers-behind-every-voice-failure.md — a real gating gap (zero previewed lessons, not the one-lesson-deep tier the course should already have had). Fixed: 01-the-two-numbers-behind-every-voice-failure.md isPreview flipped false->true in this commit, combined with the new Week 0 lesson's isPreview:true this brings the course to the required exactly-two-previewed state (00 + 01)."
    gate: "grep -m1 '^isPreview:' <lessons>/*.md post-commit -> confirms exactly 00-*.md and 01-*.md are isPreview:true, all others false"
  - claim: gates-and-social-cards-clean-before-commit
    state: SHIPPED
    commit: profrod-site@4143542
    check: "make gates (run pre-commit) failed first pass on check-social-cards: missing course-level and lesson-level .webp for two-architectures, voice-agents-not-chatbots, and both new Week 0 lessons; make social-cards generated=4 already-current=28; make gates re-run -> '✓ static gates green' (202 content files linted, avg 82, min 48, all above their per-collection floors, no regression from my changes)"
    gate: "make gates"
  - claim: pushed-clean-no-foreign-work-swept
    state: SHIPPED
    commit: profrod-site@4143542
    check: "git status --short pre-stage showed THREE sibling streams' uncommitted work in this shared checkout (langgraph-agent-orchestration, nvidia-nim-in-production, zeo-itam-autumn-2026 — none mine); staged and committed ONLY my 14 explicit paths via git add -- <paths> + git commit ... -- <same paths>; git diff --cached --name-only printed before commit confirmed exactly 14 files, all under my three courses; git status --short printed after commit confirmed the three sibling streams' files remained untouched (still M/?? in the tree); git push origin main -> 0e979d8..4143542 main -> main, pre-push CI (lint:ci, typecheck, vitest, 433 files) 0 errors, 0 warnings, 137 pre-existing hints unrelated to this change"
    gate: "git diff --cached --name-only; pre-push CI"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-a — Rev a (SOW-1: all three chartered courses' Week 0 shipped)

Cites `RULING-072` (my governing charter, read in full before any work —
`/Users/rodbot/code/profrodai/org/projects/profrod-site/ruling/RULING-072-week-0-motivator-standard-
and-gating-policy.md`). Also binds per `zeo --inbox course-week-zero-retrofit-a`'s enumeration:
RULING-045, RULING-200, RULING-038, RULING-039, RULING-041, RULING-042, RULING-043, RULING-046,
RULING-025, RULING-019, RULING-013, RULING-014, RULING-017, RULING-002, RULING-003, RULING-001 — none
change this stream's scope; recorded for the channel-audit, not re-litigated here. Inbox showed zero
open questions and zero prior chain (genesis, `n: 1`, `supersedes: none`).

## 0 — Boot notes, for the record

`roles/BOOT-LITTLE-CLAUDE.md` **is absent from disk** in this checkout of `profrodai/org` — confirmed
directly (`ls roles/BOOT-LITTLE-CLAUDE.md` -> No such file or directory), matching the spawn message's
own named contingency and the gap sibling streams (`course-week-zero-retrofit-b`) also flagged the same
session. Covered via `claude-md/CLAUDE.md` (read in full) + `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`
(read in full) + `roles/TOOL-RUNBOOK.md` (read in full). Not fabricating the missing file's content;
flagging the gap for Master, not fixing it — outside this stream's scope.

`zeo --locate course-week-zero-retrofit-a` (run from inside the org corpus) confirmed **no chain dir
existed** before this filing — genesis, `n: 1`. `zeo --inbox course-week-zero-retrofit-a` showed 0
open/answered/resolved questions.

## 1 — RULING-072 read in full, before any drafting

Read at `/Users/rodbot/code/profrodai/org/projects/profrod-site/ruling/RULING-072-week-0-motivator-
standard-and-gating-policy.md`. Two rules held apart deliberately (s0): every course gets a genuine,
short Week 0 motivator (s1), and the gating boundary is exactly Week 0 + Week 1 Lesson 1 previewed,
nothing else, no exceptions (s2). Week 0 is explicitly exempted from needing its own new first-party
receipt — it may reuse the course's own existing hook (s1 item 5).

## 2 — Recon before drafting, all three courses, read in full

For each of `why-agents-fail`, `two-architectures`, and `voice-agents-not-chatbots` I read the course's
`_course.md` and its first 1-2 lessons in full before writing a word of Week 0, per the ruling's own
explicit ban on a mail-merge motivator:

- **`why-agents-fail`** — the executive/engineer two-door split (lessons 01-03 non-technical, 04-09
  technical), the demo-vs-production harness distinction (S&P Global 17%->42% abandonment figure,
  compounding-error math: 0.95^10 ≈ 0.60, 0.95^20 ≈ 0.36), four architectures including a named Rasa
  CALM case study. Week 0 grounds "why this course" in the harness/model distinction directly, reusing
  the same receipts lesson 01 already establishes (s1 item 5 exemption).
- **`two-architectures`** — the two independent axes ("who's waiting", "who decides"), crossed into a
  2x2, Gartner's 40% cancellation figure, Kate Jensen's Feb 2026 quote, Sarah's running triage-system
  example spanning all four quadrants. Week 0 grounds "why this course" in the same two-axes framing
  lesson 01 opens with.
- **`voice-agents-not-chatbots`** — the six named voice-specific failures (turn-taking, backchannel
  misclassification, split state, premature goodbye, spoken hallucination, handoff amnesia) collapsing
  into five reusable orchestration patterns, the two timing-research numbers (200ms/600ms) lesson 01
  opens with, the ASR/TTS-are-now-production-grade-but-orchestration-isn't thesis from lesson 02. Week 0
  grounds "why this course" in the transcript-blind-spot framing (text testing cannot see turn-taking).

None of the three Week 0 lessons is a templated paragraph with the course name swapped in — each is
built from that specific course's own real receipts, misconception, and capability list, confirmed by
the recon above before any drafting began.

## 3 — Gating audit, all three courses (RULING-072 s2 item 3)

Ran `grep -m1 '^isPreview:'` / `'^id:'` across every existing lesson file in all three courses **before**
any edit (recon-before-build):

- **`why-agents-fail`** (9 lessons) — already correct: exactly lesson `01` was `isPreview: true`, all 8
  others `false`. No fix needed.
- **`two-architectures`** (11 lessons) — already correct: exactly lesson `01` was `isPreview: true`, all
  10 others `false`. No fix needed.
- **`voice-agents-not-chatbots`** (10 lessons) — **a real gating bug**: ALL 10 lessons, including lesson
  `01`, were `isPreview: false`. Zero previewed lessons on a shipped course, not the one-lesson-deep tier
  the site should already have had before this retrofit. **Fixed this rev**: `01-the-two-numbers-behind-
  every-voice-failure.md`'s `isPreview` flipped `false` -> `true`, named explicitly here per the spawn
  instruction not to change gating silently. Combined with the new Week 0 lesson's `isPreview: true`,
  this brings the course to RULING-072's required exactly-two-previewed state.

## 4 — What shipped this rev: all three Week 0 lessons

**`why-agents-fail`** — `content/courses/why-agents-fail/lessons/00-the-question-you-should-be-asking-
before-you-fund-or-build-one.md`, `id: "00-the-question-you-should-be-asking-before-you-fund-or-build-
one"`, `moduleId: "m0"`, `isPreview: true`, `duration: "5 min read"` (979 words). Names the demo-vs-
production mistake directly, states capability outcomes as "before/after" table entries lifted from the
course's real architecture list, ends `:::cta` into lesson 01. Linted to **91/100** (`ok:true,
findings:[], nextActions:[]`).

**`two-architectures`** — `content/courses/two-architectures/lessons/00-the-2x2-you-already-need-and-
dont-have-yet.md`, `id: "00-the-2x2-you-already-need-and-dont-have-yet"`, `moduleId: "m0"`, `isPreview:
true`, `duration: "4 min read"` (798 words). Names the "architecture chosen by accident, via tutorial
copying" mistake, states capability outcomes as a before/after table, ends `:::cta` into lesson 01.
Linted to **91/100** (`ok:true, findings:[]`, one residual craft nextAction at +3 estGain left
unaddressed above the 89 floor per content-lint-loop's own stop-at-plateau guidance, not ground further).

**`voice-agents-not-chatbots`** — `content/courses/voice-agents-not-chatbots/lessons/00-your-agent-
passes-in-text-and-fails-on-a-real-call.md`, `id: "00-your-agent-passes-in-text-and-fails-on-a-real-
call"`, `moduleId: "m0"`, `isPreview: true`, `duration: "4 min read"` (774 words). Names the transcript-
testing blind spot directly, states capability outcomes as a before/after steps block, ends `:::cta`
into lesson 01. Linted to **90/100** (`ok:true, findings:[], nextActions:[]`).

**All three `_course.md` files** updated with a new `m0` module (`title: "Week 0: Before You Start"`,
single-lesson `lessonOrder`) inserted **before** `m1` in the `modules` array — schema pattern
cross-checked against `two-architectures/_course.md`'s own pre-existing `m1`-`m6` shape and
`why-agents-fail/_course.md`'s `m1`-`m4` shape (both read in full before writing) before drafting each
new `m0` block, per the spawn instruction not to guess the shape. **No existing lesson ID was
renumbered** — Week 0 was inserted structurally as a new module + a new `00-`-prefixed file in every
case, exactly per RULING-072 s5's requirement; renumbering was never necessary and never became a live
question, so no escalation is filed on this point.

## 5 — Pipeline discipline run, per RULING-065's inherited standard (RULING-072 s2 item 5)

Per lesson: **draft** (s4) -> **self-review FORCE stance** against `first-party-specificity` and
`rod-register` (both skills loaded and read this session before drafting any of the three) -> **content-
lint-loop to the 89 floor** -> **`make render-check` against the real live route**.

Self-review notes, all three lessons: clause (a) receipt density satisfied via the s1-item-5 exemption
(reusing each course's own already-established receipts, never inventing a new one); clause (b) a
position stated in each ("you were probably wrong, and it probably wasn't the model's fault" /
"nobody asked two questions... so the team answered both by accident" / "if you've tested your agent by
reading its transcripts, you've tested the wrong thing"); clause (e) structure (hook -> mistake named ->
capability outcomes -> who it's for -> checkpoint -> CTA) matches the professor's shape in all three.
`rod-register`: zero hype vocabulary, zero exclamation marks, zero manufactured urgency, zero fabricated
numbers, verbs over adjectives — checked line by line against the banned list on all three, clean.

`content-lint-loop` iteration path (all three plateaued in the same shape — the tool's own mechanics are
identical across lessons, not a coincidence of my drafting): each lesson started in the 74-85 range on
first pass (missing a `:::diagram` for the `media` dimension, 3 h2 headings capping `structure`, thin
`engagement`/type-diversity). Fixed by adding content the lesson genuinely needed to say — a diagram
explaining a real structural relationship already described in prose (two doors / two axes / six-
failures-to-five-patterns), one more genuine h2 section, a before/after table, a `:::steps` block for the
two-doors framing — never a block added solely to move a number, checked against content-lint-loop's own
anti-gaming rule each time. `why-agents-fail` and `voice-agents-not-chatbots` both plateaued at empty
`nextActions` (the tool's own stop signal); `two-architectures` plateaued at one residual +3 craft
suggestion (paragraph-uniformity) left unaddressed since 91 already clears 89 with margin and further
grinding solely for paragraph-length variance risks exactly the gaming the skill bans.

`make render-check` run against all three live routes, all three returned `render-check OK ... HTTP 200,
real render confirmed (title tag + chrome markers present)`. Beyond the single-lesson check the spawn
instruction named, I additionally curl-verified the course curriculum page's DOM order for all three
courses (`/courses/<slug>` HTML fetched from a locally-started `npm run dev`, `re.findall` over the raw
HTML) — in every case "Week 0: Before You Start" appears before the corresponding lesson-01 title,
confirming RULING-072's positioning requirement is not just structurally correct in `_course.md` but
actually renders in the visible order a reader sees.

## 6 — `make gates` before commit (spawn instruction, explicit)

First run failed on `check-social-cards`: missing `public/social/two-architectures.webp`,
`public/social/voice-agents-not-chatbots.webp`, and both new Week 0 lessons' per-lesson cards — exactly
the failure mode the spawn message named as having bitten every other stream tonight. Fixed with `make
social-cards` (`generated=4 already-current=28`); re-ran `make gates` -> `✓ static gates green` (202
content files linted fleet-wide, avg 82, min 48/100, every file above its own per-collection floor, no
regression traceable to my changes).

## 7 — Concurrency observed, handled per §EXPLICIT-PATHSPEC (CLAUDE.md §2)

This is a **shared checkout, not an isolated worktree** — `git worktree list` showed exactly one
worktree for the whole repo, on `main`. `git status --short` at commit time showed **three sibling
streams'** work uncommitted in the same tree: `langgraph-agent-orchestration`, `nvidia-nim-in-
production`, and `zeo-itam-autumn-2026` (`_course.md` modifications and new `00-`-prefixed lesson files,
none of them mine — later confirmed as `course-week-zero-retrofit-c`/`-d`-family work by the commits that
landed on `main` immediately after mine: `a272684` and `84ff5dd`, both authored by other streams after my
push).

Staged and committed **only** my 14 explicit paths (3 lesson files, 3 `_course.md` files, 3 course-level
social cards, 4 lesson-level social cards, plus one existing lesson's frontmatter fix for the gating bug)
via `git add -- <14 explicit paths>` followed by `git commit ... -- <same 14 paths>`, never `git add -A`
or `git add .`. `git diff --cached --name-only` printed before the commit confirmed exactly those 14
files staged; `git status --short` printed after the commit confirmed the three sibling streams' files
remained untouched (`M`/`??` in the tree, unaffected by my commit). Pushed clean: `0e979d8..4143542
main -> main`, pre-push CI (lint:ci, typecheck, vitest — 433 files) 0 errors, 0 warnings, 137 pre-existing
hints unrelated to this change.

**Flagging for Master, not fixing myself (outside this stream's chartered scope):** this shared-checkout
concurrency pattern is the same occupancy hazard `org/ruling/RULING-041` already ruled on for a different
pair of streams — multiple parallel `course-week-zero-retrofit-*` streams working one working directory
on one branch under what may be one git identity, with no isolation and no mutual visibility beyond
`git status` at the moment each stream happens to check it. Nothing broke this session because every
stream appears to have followed §EXPLICIT-PATHSPEC discipline (confirmed for my own three courses;
inferred, not verified, for the others from the clean sequential commit history `4143542 -> a272684 ->
84ff5dd` with no merge conflicts or overwritten files). Whether RULING-041's occupancy-marker mechanism
should extend to this Week 0 retrofit's four parallel streams is a Master call, not mine to resolve
unilaterally.

## 8 — Channel audit

All decisions and findings this session are filed in this SOW; none left in chat prose only. The
shared-checkout concurrency observation (s7) is the one item that reads as a live question for Master —
filed here explicitly, not left implicit.

**Resting state:** all three chartered courses (`why-agents-fail`, `two-architectures`, `voice-agents-
not-chatbots`) are complete — Week 0 authored and linted to the 89+ floor, gating audited and the one
real bug fixed, `_course.md` updated, render-check verified against live routes and DOM order, `make
gates` green, pushed to `origin/main` clean. Zero restaufwand remains in my chartered scope. This SOW
rests at `SHIPPED`, not a WORKING status, per CLAUDE.md §5's terminal-state rule — closeout in the same
rev as genesis.
