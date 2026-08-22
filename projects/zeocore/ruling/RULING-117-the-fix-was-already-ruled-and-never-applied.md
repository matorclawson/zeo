---
ruling: "117"
title: "The repo-hygiene mypy-scope fix RULING-111 ordered eight days ago was never applied - Makefile:219 still carries the pre-ruling three-target form and that is why make typecheck aborts today, contracts-typing's spawn gate stays CLOSED because the measured floor moved from 314 to 342 (the wrong direction), a repo-hygiene stream is spawned to execute RULING-111 s7's already-ruled steps rather than re-litigate them, and two live hazards - a stripped-down uncommitted .claude/settings.json on shared main and a zeo --locate defect - are flagged, not fixed, by this seat"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator (in-chat, 2026-08-15, no filed artifact - CLAUDE.md s14 / RULING-109 s3: an operator instruction is not a request an artifact answers, and the honest record of that is stated provenance, not a guessed path)"
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-repo-hygiene, contracts-typing]
genre: ruling
conformance: "Makefile:219 reads $(PYTHON) -m mypy -p quack_core with a RULING-111 comment, make typecheck no longer aborts rc=2, and quackverse-repo-hygiene's next filed SOW cites this ruling"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no landed byte outside quackverse's own chains, no other project's counter."
---

# RULING-117 - the fix was already ruled, eight days ago, and nobody applied it

## 0 - WHAT WAS ASKED, AND WHY IT WAS NOT RULED AS POSED

The operator asked to "continue with repo-hygiene and contracts-typing" and stated the repo
"currently neither passes the tests nor the format and is unusable." **Both halves of that
claim are TRUE, measured live this session, not assumed from the ask.** But "continue" implied
open work needing new decisions. It mostly does not. **Two doctrine forks that looked live were
already ruled eight days ago (RULING-111), and the reason the repo is still broken is that the
ruling's own ordered execution steps were never carried out** - not that a new question exists.

`[BYTES-READ this session: quackverse-repo-hygiene SOW-34 (n:34, the chain's true tail) in full;
CONTRACTS-TYPING-CHARTER-01-held.md in full; RULING-109 in full including all three amendments;
RULING-111 in full; RULING-113 in full including both amendments; track-B SOW-11 (the closeout
that moots the board's stale "NEEDS MASTER" flags on SOW-4/5/9) in full. LIVE MEASURED, this
session, in the work repo at commit bb311152: `make typecheck` (rc=2, abort reproduced
verbatim), `make format-check` (rc=2, 214 files), `make lint` (rc=2, 3055 errors),
`mypy -p quack_core` with MYPYPATH set (342 errors, 57 files), `make test-fast` (rc=4, collection
ImportError), `git status`/`git diff --stat` on the working tree, `zeo --triage` and
`zeo --locate` against the corpus.]`

## 1 - THE BOARD TOOL'S "NEEDS MASTER" ROW FOR TRACK-B IS STALE, NOT LIVE

`zeo --triage` lists `quackverse-track-B` SOW-4/5/9 (asked 2026-07-10) under NEEDS MASTER. Read
in full: `quackverse-track-B` closed out at rev 10 (n:11, 2026-07-11) - **one day after these
asks** - merged and certified into `feat/7` at `b1d9680d`, four-hinge cert, durable. The three
asks are MOOT-BY-EVENTS, same class SOW-34 used for repo-hygiene's own stale rows. **No ruling
owed.** Recorded here so the next Master reading the triage output does not re-open it.

## 2 - THE TWO "UNRULED" DOCTRINE FORKS SOW-34 NAMED WERE ALREADY RULED, HOURS LATER, THE SAME DAY

SOW-34 (filed 2026-08-07) measured the `f1c0f9ea` mypy gate-scope fork and the hygiene-check
gate-widening fork as STILL-LIVE and recommended both to Master. **RULING-111, filed the same
day, rules both:**
- s1: Option A ratified - `Makefile:219` becomes `$(PYTHON) -m mypy -p quack_core`, tests/examples
  coverage loss recorded as a debt routed to repo-restructure, one Option-D recon block
  authorized alongside it.
- s2: Option B ratified - delete all test-fakery (not just the ten gate-visible sites), widen
  `hygiene-check` under three binding conditions (A/A-diagnose new patterns; the gate declares
  its own blind spot on value-based fakery; junit per-id transition diff, never a count).

SOW-34 could not have known this - it was filed before RULING-111 landed. **This is not a new
doctrine question. It is a ruling that landed and was never executed.**

## 3 - MEASURED, LIVE, TODAY: RULING-111 s7 STEP (1) WAS NEVER APPLIED

`Makefile:219` reads, right now: `$(PYTHON) -m mypy $(SRC) $(TESTS) examples/` - the pre-ruling
three-target form. `make typecheck` aborts rc=2: `quack-core contains __init__.py but is not a
valid Python package name` - the exact `f1c0f9ea` abort RULING-111 s1 diagnosed and ordered
fixed. **Eight days elapsed between the ruling and this session; the one-line Makefile edit it
ordered was never committed.** This is the direct, measured cause of "the repo does not pass
format or tests" as posed by the operator: `verify`'s step 3/8 aborts the whole gate before
tests are ever reached.

**Also measured: the mypy-A floor moved the WRONG direction.** RULING-109 s4 recorded 314 at
repo-hygiene rev 32 (2026-07-23). Today, `mypy -p quack_core` (MYPYPATH corrected per that same
ruling's own tell) measures **342** in 57 files. Twenty-three days, and the floor is 28 errors
worse, not better. No chain evidence explains the regression; it is recorded as a fact for the
executing stream to account for, not diagnosed here from outside the work.

**Full gate state, measured, all eight `make verify` stages accounted for, none assumed:**

| stage | result |
|---|---|
| format-check | FAIL - 214 files would reformat |
| lint | FAIL - 3055 ruff errors |
| typecheck | ABORT rc=2 - the `f1c0f9ea` fork, RULING-111 s1's fix unapplied |
| arch-check | not reached (verify halts at typecheck) |
| hygiene-check | not reached |
| hygiene-secrets | not reached |
| plugin-boundary | not reached |
| test | ABORT rc=4 - `ImportError: cannot import name 'OutputFormatMixin'` at collection, a
  **pre-existing break already at HEAD** (`output_handler.py` itself unmodified in the working
  tree and already reads "OutputFormatMixin has been removed" at `bb311152`; `conftest.py`,
  also unmodified, still imports the retired name) - not caused by anything in today's session |

The operator's assessment is correct and, on the ruled evidence, understated: the gate fails at
stage 1 of 8, and even bypassing straight to tests (`make test-fast`) hits a second, independent,
pre-existing collection failure.

## 4 - CONTRACTS-TYPING: THE GATE STAYS CLOSED. NO SPAWN. THIS SEAT DID NOT SELF-AUTHORIZE ONE.

RULING-109 s4's predicate is unchanged and re-confirmed live: contracts-typing spawns when the
mypy-A floor reads 0. It reads 342 today, worse than the 314 last recorded. **CHARTER-01 stays
`status: HELD`.** Per CLAUDE.md s7 and RULING-109 s4's own words, no seat self-authorizes a spawn
here, this one included. The path to opening this gate runs through repo-hygiene's grind, which
is s5 below.

## 5 - ORDERED: A REPO-HYGIENE STREAM EXECUTES RULING-111 s7, NOT A RE-LITIGATION

**Spawned this session** (`zeo-stream`, chain `quackverse-repo-hygiene`, own worktree per s10,
branch off `origin/main`), scoped narrowly to RULING-111 s7's own sequence, already ruled:
1. Apply s1 Option A to `Makefile:219`, with the comment s1 binding condition 2 requires
   (names this ruling and RULING-111, states the lost tests/examples scope). Commit.
2. Run s1's ONE authorized Option-D recon block (the `explicit_package_bases`/`mypy_path`
   hypothesis) and report the abort or its absence VERBATIM - a behavioural claim, run not
   guessed.
3. Execute s2 Option B in full: delete all fakery (ten gate-visible plus six value-based sites
   named in s2), widen `hygiene-check` under s2a's three conditions.
4. Report `make verify`'s actual per-stage state afterward. **Format-check's 214 files and
   lint's 3055 errors are NOT addressed by RULING-111 and are not this block's scope** unless
   trivially entangled with the stream's own edits - the stream is instructed to name what
   remains red rather than imply completion beyond its ordered scope.

This is EXECUTION of a standing ruling, not a new ruling-request. The stream does not re-open
s1 or s2's dispositions; RULING-070 s4's rule (closing a row is not answering a question) cuts
the other way here too - a row already answered on the merits does not get re-asked because
time passed.

## 6 - TWO HAZARDS FLAGGED, NEITHER FIXED, BY DESIGN

**6a - `.claude/settings.json` sits uncommitted on shared main, stripped to near-nothing versus
HEAD.** The working tree (checked-out `main`, not a worktree) carries this alongside ~157 files
of unrelated mechanical `typing.Set`→`set` modernization and three other modified files. This
seat's own boot instructions are explicit that the deny-list in this file is what makes a stream
seat MECHANICALLY unable to push a trunk, not merely told not to - and it is sitting modified,
unexplained, on the one branch every seat shares. **Not reset, not committed, not touched** -
whose change this is and why is not evident from bytes alone, and guessing would be exactly the
kind of unilateral act on shared main this corpus's doctrine forbids. Flagged for the operator
and for whichever seat's work this is to reconcile.

**6b - `zeo --locate quackverse-repo-hygiene` reports "NO CHAIN DIR" for a chain that demonstrably
exists** (33 files, `org/projects/quackverse/sow/repo-hygiene/`, confirmed on disk this session).
`stream-index.md` and `STATE.md` both resolve it correctly; the locate tool does not. Routed to
the tool's owner (`sow-lint`, sibling repo), not fixed here - out of this seat's scope, and
DS-6/RULING-016 s5 govern (a seat does not rename or patch the tool it happens to be running).
The spawned repo-hygiene stream was instructed to reconfirm and record this, not repair it.

## 7 - WHAT THIS RULING DOES NOT DO

- **Does not touch the uncommitted 157-file modernization diff.** Not this seat's work, not
  attributed, not built on. If it is a stream's WIP it should be filed and committed on that
  stream's own branch per s10; if it is stray it is the operator's call, not mine.
- **Does not re-rule RULING-111 s1 or s2.** Both stand exactly as written; this ruling's only
  addition is naming that they were never executed and ordering that they now are.
- **Does not open contracts-typing.** s4 stands; the floor moved the wrong way.
- **Does not fix `zeo --locate` or install a pre-push hook.** Both routed, neither mine.

## 8 - RECEPTION

`quackverse-repo-hygiene`: execute RULING-111 s7 per s5 above; your floor is 342 today, not 314 -
account for the drift in your own filing, do not inherit the old number.
`contracts-typing`: unchanged, still HELD; RULING-109 s4 is still the whole answer.
Operator: the repo's broken state has one direct, already-ruled cause (Makefile:219) plus one
pre-existing, unrelated break (`OutputFormatMixin` import) plus format/lint debt RULING-111 never
claimed to fix. All three are now named and the first is in flight.
Next Master in this lane: before treating a stream's "still-live fork" as a fresh ruling-request,
check whether a same-day or later ruling already answered it - SOW-34 and RULING-111 landed hours
apart and nobody had connected them until this session.

- MASTER (quackverse), 2026-08-15
