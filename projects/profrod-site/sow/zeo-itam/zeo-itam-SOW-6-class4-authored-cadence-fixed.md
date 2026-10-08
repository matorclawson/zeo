---
sow: zeo-itam
project: profrod-site
rev: a
n: 6
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 5
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
incarnation: 3370eedc
requested_by: "Master dispatch 2026-08-20, citing RULING-203-itam-cadence-is-two-classes-per-week-and-class-4-authoring.md in full — ZEO ITAM runs two classes per week, not one; rename modules week-N to class-N going forward (week-00 unaffected, per RULING-072); sweep lesson prose for 'Week N' used to mean a class session and correct to 'Class N'; author Class 4 as a new class-04 module, split at the source's own natural unit boundaries per RULING-063 §2a's still-good principle, every worked example re-grounded in Xolo Consulting and Claude Code rather than the raw source's Nebius-hosted Gemma-2B / Great Gatsby / fictional Edinburgh-pub material; every Class 4 lesson scored >=89 (RULING-065 §6, not a new number) and render-checked; name every departure from the transcript's literal examples in this SOW per RULING-203 §3.4."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: 2316b3a
last_head_work_repo: 85f80fe
issue_first: true
done_when: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/*.md --json | jq '.summary.minScore >= 89' on all 18 lesson files -> true, AND make render-check ROUTE=/courses/zeo-itam-autumn-2026/lesson/<id> -> render-check OK on all four new Class 4 lesson ids, AND grep -rn 'week-0[1-3]' content/courses/zeo-itam-autumn-2026/ -> empty (week-00 the sole surviving week-N id)"
restaufwand: 0
ledger:
  - claim: modules-renamed-week-to-class-and-lesson-prose-swept
    state: SHIPPED
    commit: 85f80fe
    check: "grep -rn 'week-0[1-3]' content/courses/zeo-itam-autumn-2026/ -> empty (week-00 untouched, confirmed present); grep -rn 'Week [0-9]' content/courses/zeo-itam-autumn-2026/ -> empty (zero session-meaning 'Week N' survivors; genuine calendar-week language — '17-week semester', 'week nine', 'week seventeen', the 'Week One baseline' term of art — deliberately left unmodified and re-confirmed present after the sweep by re-grep)"
    gate: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/*.md --json  → summary.ok:true, minScore 89, maxScore 96, avgScore 91 across all 18 lessons (14 pre-existing + 4 new), zero regressions below each file's pre-rev score"
  - claim: class-04-four-lessons-authored-regrounded-in-xolo-and-claude-code
    state: SHIPPED
    commit: 85f80fe
    check: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/01-tokens-generative-models-and-what-a-model-costs.md content/courses/zeo-itam-autumn-2026/lessons/02-context-windows-and-the-shape-of-forgetting.md content/courses/zeo-itam-autumn-2026/lessons/03-lab-the-needle-in-xolos-ledger.md content/courses/zeo-itam-autumn-2026/lessons/04-brackets-rotation-and-the-defended-document.md --json  → ok:true on all four, zero findings on all four, scores 90/94/94/91, summary avgScore 92 minScore 90 maxScore 94"
    gate: "make render-check ROUTE=/courses/zeo-itam-autumn-2026/lesson/<id> for each of the four new ids  → render-check OK, HTTP 200, real render confirmed (chrome markers present) on all four, plus the course index route and one pre-existing renamed lesson route re-checked as a regression probe, also OK"
  - claim: gate-suite-clean-committed-and-pushed-to-main
    state: SHIPPED
    commit: 85f80fe
    check: "git push origin main  → .husky/pre-commit (asset conversion + node scripts/lint-content.mjs --staged) and .husky/pre-push (npm run lint:ci, npm test, npm run typecheck) both ran and passed with zero errors on this exact push (0 errors / 0 warnings from lint:ci; full vitest suite green; astro check + tsc 382 files, only pre-existing repo-wide deprecation warnings unrelated to this rev's files); git log confirms e272652..85f80fe main -> main landed, git status --short empty, git log -1 on both local and origin/main match at 85f80fe"
    gate: "profrod-site .husky/pre-commit + .husky/pre-push (this repo's own trunk-landing gate, run for real on this exact commit and push, not simulated)"
---

# SOW-6: Class 4 authored, ITAM's cadence corrected from one class per week to two, per RULING-203

Direct execution of RULING-203 in full: the mechanical module rename (`week-0N` to `class-0N`,
`week-00` untouched), the lesson-prose sweep for session-meaning "Week N" language, and the
authoring of Class 4 as four new lessons under a new `class-04` module, every worked example
re-grounded in this course's own Xolo Consulting / Claude Code world rather than the raw
source's Nebius-hosted Gemma-2B, Great Gatsby, and fictional-Edinburgh-pub material.

## 0 — WHAT THIS REV DID, PLAINLY

Read RULING-203 in full before touching anything, per its own charter status, and re-read
`01-meeting-the-tool.md` and `03-claude-code-from-the-inside.md` in full to recalibrate this
course's voice and its established Xolo Consulting facts (the seven seeded errors, the exact
file paths `data/crm_invoices.csv` / `data/bank_deposits.csv` / `contracts/`, the MXN currency
convention, the `.claude/` architecture from Class 3) before drafting a single sentence of new
material.

**Part 1 — the rename.** In `_course.md`: `week-01`/`week-02`/`week-03` renamed to
`class-01`/`class-02`/`class-03`, titles changed from "Week N — ..." to "Class N — ...",
`week-00` left untouched per RULING-072. Every lesson file's `moduleId` frontmatter field
updated to match (`week-00` again excepted). A full-course grep for `Week [0-9]` was run and
every hit read individually before deciding: session-meaning hits (callout titles like "Week 3,
Unit 1", cross-references like "the first lesson of this week", "last week's equation") were
corrected to "Class N" or "this class"/"last class"/"next class" as appropriate; genuine
calendar-week language (the `longDescription`'s "17-week semester", `03-lab-minutes-baseline.md`
and `02-the-semester-contract.md`'s "Week One baseline" as an established term of art tied to
the real first calendar week, "week nine", "week seventeen", "fourteen weeks", "a few weeks"
used as vague real-time forward references) was left untouched. Roughly 60 individual sentence
edits across 15 files, each read in its original sentence context before deciding, not a blind
find-and-replace.

**Part 2 — Class 4.** Verified the ruling's suggested four-unit split (generative models/
tokens/economics; context windows/forgetting; needle-in-haystack lab; brackets/XML/rotation)
against the actual content shape named in RULING-203 §2 and confirmed it holds cleanly — each
unit has its own natural close and hand-off to the next, matching the granularity of Class 3's
five-unit split. Authored all four as real lessons:

1. `01-tokens-generative-models-and-what-a-model-costs.md` — generative vs. discriminative
   models, next-token prediction made concrete against a live Xolo-report-generation example,
   tokenization mechanics and cost, and model-selection economics using Xolo's own
   reconciliation task (plan with the large model, execute with the small one, verify with the
   large one again) as the worked case, plus prompt caching tied back to Class 3's
   lean-CLAUDE.md discipline.
2. `02-context-windows-and-the-shape-of-forgetting.md` — softmax as a fixed attention budget,
   the U-shaped lost-in-the-middle curve (Liu et al., named), the 2025 context-rot findings
   (named as a body of research under that informal name, not attributed to a specific paper —
   see the honesty note in §3.4 below), and the connection back to why Class 3's control-total
   design already defended against a failure this course hadn't yet explained.
3. `03-lab-the-needle-in-xolos-ledger.md` — a real, runnable Python needle-in-a-haystack lab:
   a synthetic 200-row Xolo transaction log generator, the currency-mismatch deposit planted as
   the needle at three positions, run against a small/weak model tier and a frontier tier, six
   cells recorded raw rather than averaged away.
4. `04-brackets-rotation-and-the-defended-document.md` — XML/bracket document boundaries as
   attention-structuring, the same mechanism argued explicitly as a prompt-injection defense
   tying back to Class 2's injection homework, document rotation as the direct engineering fix
   for the U-curve applied to Xolo's own contract set (paying off the near-duplicate-client-name
   trap seeded in Class 1), query injection as the same idea applied to what gets asked rather
   than what gets read, and a closing durability argument distinguishing the permanent theory
   from the perishable exact numbers.

Added the `class-04` module block to `_course.md`, positioned after `class-03`, with all four
lesson ids in order, `isPreview: false` on all four per RULING-072's unchanged gating rule.
Updated `_course.md`'s `lessons:` count (14 → 18) and `duration:` (329 → 417 min, the real sum
of all eighteen lessons' own `duration` frontmatter fields) to stay honest about what's live.

## 1 — EVERY RE-GROUNDING DEPARTURE FROM THE TRANSCRIPT'S LITERAL EXAMPLES (RULING-203 §3.4)

Per the ruling's explicit requirement, named here so a reviewer can see exactly what's
re-grounded invention versus carried-over theory, rather than trusting a summary claim:

1. **Model-selection economics** (Unit 1): the source ran this as a generic cost table. This
   rev built it entirely from Xolo's own reconciliation task, broken into its three real steps
   (plan the join/exception rules, execute the row matching, verify the control totals), with a
   table naming which tier suits which step and why. No generic SaaS cost example survives.
2. **Needle-in-a-haystack** (Unit 3): the source buries a secret sentence in a Great Gatsby text
   dump against a Nebius-hosted Gemma-2B endpoint. This rev buries the real currency-mismatch
   deposit (one of the seven seeded errors named in `01-meeting-the-tool.md`) inside a synthetic
   transaction log shaped like Xolo's own data, generated by a real Python script in the lesson.
   The pedagogical shape — primacy/recency/middle, filler volume as the independent variable —
   is preserved exactly; the cover story, the data shape, and the actual planted fact are new.
   New *scale* was invented freely per RULING-203 §5 (200 rows, three positions, synthetic
   client names drawn from a small fictional roster) — no new fact contradicting Xolo's seven
   published seeded errors was invented; the currency mismatch's own established shape (USD
   where MXN is expected) was reused, not altered.
3. **Brackets/XML/prompt-injection** (Unit 4): the source uses a generic restaurant/chatbot
   framing for the injection defense. This rev uses Xolo's own contracts by name — the
   self-contradicting amendment and the near-duplicate-client contract already named in Class 1
   — as the documents being tagged and defended, and ties the same structural fix explicitly
   back to Class 2's own prompt-injection homework exercise rather than presenting it as an
   unrelated new topic.
4. **Document rotation** (Unit 4): the source's RAG-structuring section uses fictional Edinburgh
   pubs with vegan/vegetarian capacity trivia. This rev drops that framing entirely and rotates
   Xolo's own contract set, explicitly naming this as a callback that pays off the near-
   duplicate-client-name trap seeded in Class 1's `01-meeting-the-tool.md`, per the ruling's own
   suggestion that this is "a good callback, not new invention."
5. **The small/weak model in the lab** (Unit 3): kept, per RULING-203 §3.2's explicit
   authorization, because the pedagogical point — a weaker model's failure making the mechanism
   legible before showing a frontier model's smaller-but-nonzero failure — genuinely needs a
   capability gap to demonstrate. Departure from the ruling's own phrasing: the lesson refers to
   "a small, fast model tier" and "a small, weak model" rather than naming Gemma-2B by brand,
   to stay consistent with this course's established `/model`-tier vocabulary (Class 3 never
   names a specific third-party model brand either) rather than importing an unexplained new
   product name into Xolo's world. The choice is still named explicitly as deliberate, in its
   own callout, per the ruling's requirement — the departure is in *how* it's named, not
   *whether* it's named.
6. **Context rot citation** (Unit 2): the ruling itself names this only as "2025 'context rot'
   findings," not a specific paper or author, unlike Liu et al.'s lost-in-the-middle paper,
   which the ruling does name. This SOW does not have the raw source transcript re-attached to
   pull a more precise citation, and rather than invent a plausible-sounding but unverifiable
   paper name, this rev kept the attribution honestly general ("research published through
   2025, gathered under the informal name context rot") — a smaller act of restraint worth
   surfacing explicitly rather than silently smoothing over.

## 2 — THE ONE JUDGMENT CALL MADE WITHOUT ESCALATING (per RULING-063's own established discipline)

`05-working-practices-and-whats-next.md` (Class 2's closer) carried a forward-looking roadmap
table written before Class 3 existed, predicting "Week 3 = prompting/context quantified,
Week 4 = tools/MCP, Weeks 5-6 = harness, Week 7 onward = Controlling." Two things are true at
once about that table: it needed a Week-to-Class label fix per this ruling, AND it was already
factually stale on its own terms even before this ruling, because Class 3 (`week-03`) actually
shipped as "Your Loop, Gone Industrial: Claude Code on a Real Business," not "prompting and
context engineering, quantified" — the content that table predicted for its own next slot is
much closer to what Class 4 actually turned out to be. Separately, `05-doctrine-and-whats-next.md`
(Class 3's own closer) told readers "next class: the tool belt gets real infrastructure through
MCP" — also not what Class 4 turned out to cover.

Rather than mechanically relabel stale week numbers as stale class numbers and leave a
factually wrong forecast standing, this rev (a) converted the `05-working-practices` table from
hard week/class numbers to a relative sequence ("Next" / "After that" / "A few classes on" /
"Later in the semester") with an explicit note that it's a Class-2-era forecast, not a record,
and (b) corrected the `05-doctrine-and-whats-next.md` forward pointer to describe what Class 4
actually covers, with an honest line that the MCP wiring it originally promised is still coming,
just not immediately next. This is a factual-accuracy fix riding alongside the cadence fix, not
strictly required by RULING-203's letter, but required by the same honesty argument RULING-203
opens with (§0: "a SERIAL course whose own navigation misstates ... is making a durability claim
... this specific course cannot keep"). Flagging this here rather than treating it as a silent
scope expansion.

## 3 — GATE RESULTS

All 18 lessons (14 pre-existing + 4 new), individually, `node scripts/content-lint/index.mjs
<file> --json`, zero findings on every file:

| Lesson | Score |
|---|---|
| 00-why-this-course.md | 91 |
| 01-meeting-the-tool.md | 93 |
| 01-tokens-generative-models-and-what-a-model-costs.md (new) | 90 |
| 01-what-an-agent-actually-is.md | 90 |
| 01-why-now-2026-landscape.md | 90 |
| 02-context-windows-and-the-shape-of-forgetting.md (new) | 94 |
| 02-first-contact.md | 93 |
| 02-prompting-is-briefing.md | 89 |
| 02-the-semester-contract.md | 90 |
| 03-claude-code-from-the-inside.md | 89 |
| 03-lab-minutes-baseline.md | 89 |
| 03-lab-the-needle-in-xolos-ledger.md (new) | 94 |
| 03-the-permanent-files.md | 96 |
| 04-brackets-rotation-and-the-defended-document.md (new) | 91 |
| 04-the-claude-directory-is-the-organization.md | 89 |
| 04-the-harness-at-work.md | 92 |
| 05-doctrine-and-whats-next.md | 90 |
| 05-working-practices-and-whats-next.md | 89 |

`avgScore 91, minScore 89, maxScore 96` — every file at or above the 89 floor (RULING-065 §6),
including all 14 pre-existing lessons touched only by the Week-to-Class prose sweep (none
regressed below its prior score; several improved slightly as a side effect of small rewording).

`make render-check ROUTE=/courses/zeo-itam-autumn-2026/lesson/<id>` run against each of the
four new lesson ids: all four returned `render-check OK ... HTTP 200, real render confirmed
(chrome markers present)`. Also re-ran against the course index route
(`/courses/zeo-itam-autumn-2026`) and one pre-existing renamed lesson
(`/courses/zeo-itam-autumn-2026/lesson/01-meeting-the-tool`) as a regression probe on the
module rename — both OK.

`make content-gen` (astro sync) ran clean, confirming the new `class-04` module and its four
lessons validate against the existing content-collection schema with no type errors.

## 4 — COMMIT AND LANDING

Committed as a single commit (`85f80fe`) covering the module rename, the full prose sweep across
15 pre-existing files, and the 4 new lesson files — one coherent unit of work, not split, since
the rename and the sweep are two halves of one honesty fix and Class 4 depends on the renamed
`class-04` module id existing. `.husky/pre-commit` ran `node scripts/lint-content.mjs --staged`
across all 19 staged files as part of the commit itself (visible in the commit's own console
output, not asserted after the fact) and passed. Pushed directly to `main`
(`e272652..85f80fe main -> main`): per this repo's trunk-guard hook
(`.claude/hooks/check-trunk-guard.sh`, operator directive 2026-08-16, "let them manage all their
branches and git operations as they see best... that's why we have our doctrine, our pre-commit
and pre-push hooks"), a trunk push is mechanically allowed and gated by `.husky/pre-push`
(`npm run lint:ci`, `npm test`, `npm run typecheck`) rather than requiring a separate merge
ritual through a Master-held tree — this stream was not given a worktree or a feature branch,
only a plain checkout of `main`, and the hook's own doctrine is explicit that gate-verified
trunk pushes are the landing act, not an escalation. No `--no-verify` used anywhere; all three
pre-push gates ran for real and passed (0 lint errors, full vitest suite green, typecheck clean
aside from pre-existing repo-wide deprecation warnings in files this rev never touched).
`git status --short` empty; local and `origin/main` both at `85f80fe`.

## 5 — CHANNEL AUDIT

All decisions and judgment calls made this session are filed in this SOW chain: yes. The one
real judgment call (§2 above, the roadmap-table and forward-pointer factual fix riding alongside
the cadence rename) is named explicitly with its own reasoning rather than folded silently into
the mechanical rename. No ruling-request was needed; RULING-203 itself pre-cleared both the
structural-surprise class of question (§3.3: "a stream confirms this split against the actual
byte content rather than assuming this ruling's own read is final") and named the exact standard
for judgment calls this rev had to make.

## 6 — RESUME POINTER

This SOW closes clean at `restaufwand: 0` — RULING-203's full execution order (§6: rename, sweep,
author Class 4, file this SOW) is complete. Nothing is held or blocked. A future stream picking
up Class 5 should cite RULING-203 for the `class-N` convention per its own §1.4 ("a stream does
not need to re-derive or re-litigate this per future class") rather than re-opening the cadence
question, and should read this SOW's §1 as the model for how to document re-grounding departures
when the next class's raw source again runs its own examples against a world this course doesn't
share.
