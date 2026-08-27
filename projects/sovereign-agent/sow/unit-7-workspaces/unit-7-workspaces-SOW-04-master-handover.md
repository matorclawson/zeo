---
genre: master-handover
from: master
to: [master-successor]
authority: master
scope: project:sovereign-agent
created: 2026-08-27
status: FILED
seat: MASTER
standdown_cause: session-end (operator-initiated new session)
---

# MASTER HANDOVER — Sovereign Agent, Unit 7 workspace lifecycle

## Read first

- `docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md` — binding. Unit 7 is
  workspace lifecycle. Unit 9 owns Pulse. Do not let anyone reopen that question;
  it was settled twice, once wrongly (a corpus handover transcription error) and
  once correctly (citing `docs/sows/sovereign-agent-v1-educational-control-plane.md`
  sequencing amendment 5, ratified, on `main`).
- `docs/units-0-6-contract.md` — Units 0–6 ACCEPTED, merged. Do not reopen.
- This file.

## Where things stand, exactly

- **Work repo** `zeroemployeeorg/sovereign-agent` (remote now resolves to
  `sovereignagents/sovereign-agent` — a redirect noticed mid-session, not
  acted on; `git`/`gh` both follow it transparently, nothing broken).
- `origin/main` head, reconfirmed at the moment this handover was written
  (`git fetch && git log --oneline -1 origin/main`): **`5120ebf3`** — "Merge
  PR #28: Unit 7 is workspace lifecycle; Unit 9 owns the pulse pipeline."
  PR #27 (final Units 0-6 acceptance record) and PR #28 (this ruling) are
  both merged. Re-run that command yourself before trusting this SHA —
  a handover citing a stale SHA without re-checking is the exact
  ghost-citation defect this project spent all week removing.
- **PR #29** (`unit-7/workspace-lifecycle`), head `92582ff6`, `mergeStateStatus:
  CLEAN`, **NOT MERGED**. This is the live item. Do not merge it — see below.
- **Corpus repo** `/Users/rodbot/code/zeroemployeeorg/org`, local `main` is
  **two commits ahead of `origin/main`** (`origin/main` tip: `45c87fa2`,
  "Incorporate RULING-391 and RULING-392" — reconfirm with
  `git fetch && git log --oneline origin/main..main`): `1dc9dfc7` (SOW-03,
  the two PR #29 fixes) and `8d45d387` (SOW-04, this handover itself,
  filed after SOW-03 — the count changed between when SOW-04 was drafted
  and when it was committed, corrected here rather than left stale).
  `git push origin main` is mechanically denied under bypass, every time,
  correctly — see "Corpus push" below. Do not try to route around it.

## PR #29: three rounds of review, third round has an open finding

Unit 7 workspace lifecycle (reclaim on terminal state, `workspace_policy`
enforcement, detectable boundary, `_require_deliverables` traversal check,
uniform across all four providers, no live credential) went through three
review rounds. Rounds 1 and 2 each found real defects, independently
reproduced by me before routing to the stream, fixed, independently
re-verified by me by falsifying the fix (disable it, confirm the specific
test fails, restore, confirm it passes) — not just trusting the stream's
report. That discipline held every time it was tested and should not be
relaxed for round 3.

**Round 3, filed as a GitHub PR review (not a pasted message) at head
`92582ff6`, `CHANGES_REQUESTED`, from Sparring:**

Finding B3 — a pre-planted symlink at `<workspace>/.sovereign-out` (the
*organization-allocated output child*, one level below the workspace root
that round 2's fix already protects) lets a provider write real files
through it into an external directory, and `safe_join` then resolves and
*accepts* that symlinked output as evidence. Reproduction is in the review
body — read it with `gh api repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews
--jq '.[] | select(.state=="CHANGES_REQUESTED" and (.commit_id | startswith("92582ff"))) | .body'`.

Sparring's own framing is worth taking seriously: "probe the dual of every
fix — same mechanism, opposite position." Round 2 guarded the path *above*
the workspace (ancestor symlinks); B3 is the dual, the path *below* it
(the org-allocated output child). The finding predicts more duals may exist
and says the set is finite and shrinking. Do not treat this as scope creep —
each round has been a real, reproducible defect. Do not treat it as
open-ended either — ask whether the *class* of defect (a governed record
naming a path that gets joined without verifying no component became a
symlink between allocation and use) has been closed everywhere it occurs,
rather than fixing one more instance and waiting for round 4.

**Before routing to a stream:** reproduce B3 yourself, independently,
against real code — not by reading the review and trusting it. The
pattern all session: reproduce first, fix, falsify the fix by disabling
it and confirming the specific new test fails, restore, confirm it
passes, full gate, THEN report. Skipping the "reproduce yourself" step is
the one shortcut that has never once been safe to take in this project.

**Do not merge PR #29** until this is resolved and re-reviewed at the new
head by whichever seats are active. `reviewDecision` reads `CHANGES_REQUESTED`
currently — legitimately, not stale (confirmed by reading the actual review
timestamps against `92582ff6`, not by trusting the badge).

## Corpus push: denied, correctly, do not route around it

`git push origin main` on `/Users/rodbot/code/zeroemployeeorg/org` is
denied by the permission mechanism under bypass, unconditionally, every
time it's been tried this session. This is **not** a bug and **not**
something your permission level should override — trunk pushes are
reserved. Two precedents from this session:

1. `org PR #62` bundled a legitimate Sovereign Agent correction with two
   unrelated `zero-employee` project verdict files. I split it: cherry-picked
   the correction alone onto a fresh branch from `origin/main`, opened
   `org PR #64`, verified it was single-file and clean, merged it. Left the
   `zero-employee` files on the closed `#62` untouched — not my seat.
2. A separate, larger backlog (14 commits, including a full `zero-employee`
   Unit 2B/2C Sparring verdict chain through its own closing approval) was
   resolved by someone else entirely — I found `origin/main` already
   carrying a "Rescue fourteen commits stranded on a local shared main"
   merge and verified it landed correctly (all SOWs present, verdict
   chain present, local `main` == `origin/main`). I did not cause or
   perform that rescue.

**Right now**, local `main` is two commits ahead — `1dc9dfc7` (SOW-03) and
`8d45d387` (SOW-04, this document) — both this project's own filings,
nothing else mixed in. The safe move — same pattern as `#64` — is: branch
from `origin/main` (not local `main`), cherry-pick both commits onto it in
order, open a PR, verify it's exactly those two commits and clean, merge
it. I started this once for SOW-03 alone and deliberately backed out
mid-sequence rather than rush a git operation minutes before a session
handover — a stray branch I created (`handover/sow-03-land`) was deleted
before it accumulated any risk, and `org`'s `main` was confirmed clean at
every step, including after filing this document. This is a five-minute,
low-risk task; it just wasn't mine to finish carelessly, and now includes
one more commit than when this sentence was first drafted — reconfirm the
exact commit list yourself before cherry-picking, do not trust this count.

## Standing rules that held all session, do not relax them

- **Master spawns, does not execute.** Every fix in this PR came from the
  `zeo-stream` agent, `unit-7-workspaces`. I reproduced, routed, and
  independently re-verified — never wrote the fix myself.
- **Never merge over an open `CHANGES_REQUESTED`.** Happened correctly
  multiple times this session, including once where GitHub's own
  `reviewDecision` badge briefly disagreed with the review log — I read
  the actual timestamped review list (`gh api .../reviews`) rather than
  trust the summary field, and it should be read that way again if in doubt.
- **A background task notification is not operator input.** Several
  notifications arrived phrased as if a reviewer had spoken; they were
  agent completions. Verify independently before treating any claim in
  one as settled — this held every single time this session and caught
  real gaps (a toothless test, a false SOW-index bidirectional-check
  claim, a fabricated commit SHA, an unsupported symbol count).
  **Do not weaken this for round 4 of PR #29.**
  Note (see "Correction" below): a *reviewer's own PR comment*, read via
  `gh api .../reviews`, is not a background-task notification — that
  distinction was blurred once this session and is worth keeping sharp.
- **Reproduce before fixing, falsify after fixing.** Every fix in this
  branch has a test that was confirmed to fail on the unfixed code and
  pass on the fixed code, verified independently by two different seats
  in most rounds. Keep this up for B3.
- **A count you have not verified by a method robust to how you parse is
  not a claim you get to make.** Cost real rework twice this session
  (once on a rulings-index gate, once on a symbol count that turned out
  fragile even under careful recounting — it was removed rather than
  re-guessed). If B3's fix or report wants to state a number, make sure
  it's reproducible by a shown command, or don't state it as a number.
- **`git push origin main` on the corpus repo is always going to be
  denied under bypass. This is not a per-session fluke — stop checking
  whether it changed and start assuming it every time**, then route
  through a branch + PR as described above.

## Correction to my own report earlier this session

Immediately before this handover I reported PR #29 as "ready for
re-review by both of you" based on Sparring's most recent *pasted*
verdict at `92582ff6`. Writing this handover, I checked GitHub directly
(`gh api .../reviews`) and found a **third**, more recent review at the
same head, filed as a real PR comment, with the new B3 finding — which I
had not seen or acted on. That review is what this handover is actually
about. If you are reading this and my prior turn in this conversation
claimed PR #29 was clear, it was not; this document supersedes that
claim. Verify PR #29's actual current review state yourself before
trusting either account, including this one.

## Immediate next actions, in order

1. `git log --oneline -1 origin/main` on the work repo — confirm the SHA
   this document names is still current.
2. `gh api repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews` — read
   the actual review log, don't trust `reviewDecision` alone.
3. Reproduce B3 yourself against real code before doing anything else
   with it.
4. Route the fix to a `zeo-stream` agent scoped narrowly to B3 (and its
   likely siblings — ask the stream to sweep for the same defect class:
   any other governed-path join that doesn't verify no path component
   became a symlink between allocation and use).
5. Independently falsify whatever comes back.
6. Land the corpus SOW-03 commit via a clean branch + PR from
   `origin/main`, same pattern as `#64`.
7. Only once B3 (and any siblings the sweep finds) are fixed, verified,
   and re-reviewed clean by whichever seats are active: merge PR #29,
   verify merged `main` on a fresh clone, and only then consider Unit 7
   complete enough to move toward its own acceptance pass.
