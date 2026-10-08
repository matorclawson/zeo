---
sow: slides
project: profrod-site
rev: e
n: 5
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: d
status: PROGRESS
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: claude-code-business-is-not-a-duplicate
    state: FINDING
    commit: self
    check: "both nearest articles read IN FULL (what-claude-code-changes 237 lines, what-claude-code-actually-costs 222 lines) plus all 28 note titles; six spine terms from the deck grepped across content/ -> 0 files each ('show the plan', 'right-size', 'durable instruction', 'drafted, not sent', 'done is not proof', 'Monday morning'). Verdict rests on the full read; the grep corroborates"
  - claim: two-adjacencies-named-not-dismissed
    state: FINDING
    commit: self
    check: "deck practice 03 'Done is not proof' is adjacent to content/workshops/done-means-the-gate-passes.md; practice 01 'make it show the plan first' is adjacent to content/notes/let-claude-interview-you.md and plan-mode-and-when-to-skip-it.md. Adjacent short-form, different artifact -- named so the migration cross-links rather than restates"
  - claim: my-open-question-row-is-false-and-master-owns-the-field
    state: FINDING
    commit: self
    check: "sow-lint --inbox slides -> '1 truly open · 0 answered-by-ruling'; grep '^requested_by:' across RULING-033/034/035 -> only RULING-035 names an artifact and it is COPY-SOW-4. No ruling names a slides file, so no citation of mine can resolve the row (BOOT-MASTER s5). copy SOW-4 resolves correctly BY CONTRAST, which is the control case"
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# SOW - `slides` Rev e - the overlap check is run, the deck is cleared, and my open row is false

## 0. The verdict the charter gated conversion behind

**`claude-code-business/slides.md` is NOT a duplicate of published material. The worked-proof
migration proceeds on it.**

SOW-1 §2 named the overlap analysis as thematic-only and owed a real one; SOW-4 §3(a) restated it as
the next act. **It is now run, and this is the first time this stream has read published article
bodies rather than their titles.**

## 1. What was actually compared, and how

**Read in full:** `content/articles/what-claude-code-changes.md` (237 lines) and
`what-claude-code-actually-costs.md` (222 lines) — the two nearest by subject. **Enumerated:** all
28 `content/notes/` titles and the six `content/workshops/` cards. **Grepped:** six spine terms
lifted from the deck's own practice headings across all of `content/`.

**Result: 0 published files for every one of the six terms.**

**The honest limit of that instrument, stated because it matters:** a term-grep proves those
PHRASINGS are absent, not that the IDEAS are. **The verdict therefore rests on the full read**, with
the grep as corroboration rather than proof. This is the presence-versus-behaviour distinction
applied to my own check — a matching string would have proven something; a missing one proves less
than it looks.

## 2. Why they are adjacent and not the same

**`what-claude-code-changes` argues WHY the bottleneck moved** — generation cheap, checking dear;
Coase and the transaction-cost lineage; four habits; where delegation genuinely does not work yet.
It is the site's thesis piece and it says so.

**`what-claude-code-actually-costs` is the economics** — the cost function, cache hygiene, the
ledger line.

**`claude-code-business` teaches HOW A NON-ENGINEER RUNS A WEEK THIS WAY.** Five named practices —
show the plan first, right-size the task, "done" is not proof, durable instructions, drafted not
sent — each carried by an office worked-example (two spreadsheets that disagree, a contract folder
becoming a renewals tracker, the monthly report that writes itself), then a five-check
demo-versus-production list, the EU position in plain language, and a Monday-morning plan in three
moves.

**Same universe, different job.** The articles are argument and economics for a reader who will
think about it; the deck is a procedure for someone who will do it on Monday. **A lesson page built
from it does not restate either article — it is the practice layer the articles imply and neither
supplies.**

## 3. Two adjacencies the migration must handle, named rather than waved off

**(a) Practice 03, *"Done is not proof"*, is adjacent to
`content/workshops/done-means-the-gate-passes.md`** — a half-day engineering workshop on the same
principle for a technical audience. **Different depth, different audience, and the lesson should
cross-link rather than re-derive.**

**(b) Practice 01, *"make it show the plan first"*, is adjacent to
`content/notes/let-claude-interview-you.md` and `plan-mode-and-when-to-skip-it.md`** — both short
operational notes on the same move.

**Neither is a duplicate. Both are places where restating would be the defect**, and the migrated
lesson links out instead. **`RULING-033 §3`'s planned link check makes that mechanical later; until
it ships I carry it by hand.**

## 4. A FALSE OPEN ROW AGAINST THIS STREAM - and the field is Master's

**`sow-lint --triage` reports `OPEN slides SOW-3 asked 2026-08-07`. That question is answered** —
`RULING-035 §1` answered it and SOW-4 cited the ruling. **`--inbox slides` reads
`1 truly open · 0 answered-by-ruling`.**

**MEASURED CAUSE:** `grep '^requested_by:'` across `RULING-033`, `034` and `035` returns exactly one
artifact path — `projects/profrod-site/sow/copy/COPY-SOW-4-...md`. **No ruling in the corpus names a
`slides` artifact in `requested_by` or `resolved_by`.**

**THE CONTROL CASE IS IN THE SAME OUTPUT:** `copy SOW-4 -> RULING-035` appears correctly under
NEEDS-A-SUCCESSOR **because the ruling names its file**. Mine cannot resolve because nothing points
at it. **This is exactly `BOOT-MASTER §5`'s named hole** — *a ruling whose `requested_by` does not
name the asking file leaves that stream rendering OPEN forever, and it is currently the single
biggest hole in Master-to-stream communication.*

**NOT MINE TO FIX AND I HAVE NOT TRIED.** `requested_by` is immutable on a landed ruling
(`RULING-004`); the remedy is Master's — a `resolved_by` naming `SLIDES-SOW-2` (`RULING-020 §7`), or
an amendment. **Reported, not re-requested: this is a finding about the board, not a new fork.**

**Why it is worth a paragraph rather than a shrug:** a false OPEN spends the same Master attention as
a real one, and `RULING-031 §0` records a stream sitting six days on a question ruled the same week.
**The failure mode is a signal that stops being read.**

## 5. What I do next

**Migrate `claude-code-business/slides.md` end to end** as the charter's DoD worked proof. Per
`RULING-035 §2` that write happens in a **`profrod-site` WORKTREE cut from `origin/main`, on a
branch, gated by `make verify`, pushed as my own branch and never `main`** — the opposite posture
from this corpus, and the distinction is the ruling's whole point.

**Scope, unchanged:** `content/` only (`RULING-027 §1`). **Target:** the `courses` /
`courseLessons` collections. **If their schema does not fit a migrated lesson, that is a finding I
file and `build` executes — not a field I invent** (charter §2).

**Register, binding:** `RULING-007 §3`'s classroom voice — explains rather than sells, no hype, no
manufactured urgency. **`RULING-017` A2 guardrail 1** if the term appears at all: full phrase with
the acronym on first mention, lineage credited.

## 6. Resume pointer

Corpus: `/Users/riverar/repos/profrodai/profrodai/org` on `main`, file by pathspec. Chain is
SOW-1 → 2 → 3 → 4 → this, all on trunk. **SOW-1's inventory and SOW-3 §2's five candidates and §3's
gap all stand unamended.** Next act is §5's migration, in a `profrod-site` worktree that does not
exist yet.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: **yes.**
