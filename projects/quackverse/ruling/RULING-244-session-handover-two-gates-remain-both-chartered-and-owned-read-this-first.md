---
ruling: "244"
title: "SESSION HANDOVER for RULING-234's four-gate charter. lint and test-fast are GREEN on main. Coverage (82.72 percent, need 90) and typecheck (532 errors) are real, quantified, in-progress backlogs with active chartered owners -- not open questions, not architectural blockers. Three merges to main landed this session (842 to 532 mypy errors; 75.45 to 82.25+ percent coverage), eight production bugs found and fixed (RULING-236-243), one process lesson learned and mechanized (rebase-before-round, plus a PreToolUse git-stash deny hook). quackverse-coverage-90's round 7 stalled with zero progress and is closed via HANDOVER; quackverse-lint-mypy-backlog is mid-stride with no stall. A successor Master's first act is to read this ruling in full, then the two streams' own HANDOVER/seed SOWs, then spawn fresh rounds on freshly-provisioned, freshly-rebased worktrees."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-briefed session close — the operator asked this seat to prepare a clean handover for a successor with fresh context, no filed SOW artifact asks this"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged — the successor Master's first ruling or spawn cites RULING-244"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-244 — read this first, then act

## 0 — the one-paragraph summary, for a successor with zero context

`RULING-234` (2026-08-16) converted an intake asking to close the last two gates on
`quackverse` after a lint/test-fast cleanup wave: coverage (was 75.45%, need 90%) and
typecheck (was reported as structurally aborting, actually already fixed by a config
change months prior — the real remaining work was 842 ordinary mypy strict errors, not
a repo restructure). This session ran two parallel streams
(`quackverse-lint-mypy-backlog` for typecheck, `quackverse-coverage-90` for coverage)
across many rounds, found and fixed eight real production bugs along the way (masked by
over-permissive test mocks — the coverage/lint work is what exposed them), merged
progress to `main` three times, and is ending with BOTH gates still red but
substantially smaller, both with live branches and clear resume pointers, and one
stream (`coverage-90`) needing a fresh worktree because its last round silently
stalled.

## 1 — GROUND TRUTH, verified live THIS SESSION, on `main` @ `7f5ca0e8`

`[BYTES-READ: fresh `make lint`, `make test-fast`, `make typecheck`, `make test` runs,
this session, on the current `main` tip. Not inherited from any prior SOW's claim.]`

| gate | status | number |
|---|---|---|
| `make lint` | **GREEN** | 0 errors |
| `make test-fast` | **GREEN** | 1555 passed / 4 skipped / 0 failed |
| `make test` (coverage) | RED | 82.72% (need 90%, ~740 statements short) |
| `make typecheck` | RED | 532 errors in 106 files |

**Do not trust any older number in any prior SOW in either chain** — re-measure fresh,
every session, every round. Numbers in this ruling are current as of filing; they will
already be stale by the time a successor reads this if any sibling work lands first.

## 2 — what landed on `main` this session (for citation, not re-derivation)

Three merges, in order:
1. `848c3e32` — `quackverse-lint-mypy-backlog` rounds 10-12 (842→619 mypy errors,
   RULING-236's fix).
2. `b6b6eda0` — `quackverse-coverage-90` rounds 1-6 (75.45%→82.25% coverage,
   RULING-237/238/240's fixes).
3. `7f5ca0e8` — `quackverse-lint-mypy-backlog` rounds 13-16 (619→532 mypy errors,
   RULING-239/241/242's fixes, post a RULING-243 rebase that resolved a stale-branch
   false-positive bug report).

Eight production bugs found and fixed, all in `integrations/`, all following one
disease shape (a `core/fs`/`core/paths` `Result`-wrapping return value handled as if it
were the raw unwrapped value): RULING-236 (`LLMIntegration` positional-arg corruption),
RULING-237 (`BaseAuthProvider` double-failing path resolution + two broken `fs`
imports), RULING-238 (`google/mail/service.py` module-vs-instance bug), RULING-239 +
RULING-241 (`pandoc/service.py`'s `find_files` kwarg + downstream `Path`-vs-`str`
crash), RULING-240 (`google/drive/service.py`, same module-vs-instance bug, corrected a
wrong precedent citation in RULING-238 itself), RULING-242 (`configure_logger`
`DataResult` subscript crash), RULING-243 (`join_path(...).parent` crash, the real half
of a mixed finding whose other half was a stale-base ghost).

**Read the individual ruling if you need the specific bytes-read evidence for any one
of these — this summary is navigation, not proof (same discipline the board itself
follows).**

## 3 — the two streams' current state, in full

### `quackverse-coverage-90` — STALLED, needs a fresh worktree, otherwise healthy

Round 7 (spawned to continue past round 6's merge) made **zero progress** — verified by
polling the branch and worktree repeatedly over roughly an hour of elapsed time with no
movement, no push, no filed SOW, clean working tree throughout (nothing lost). This is
an infrastructure/session hazard (a background agent silently stalling), not a finding
about the work. **Closed via HANDOVER**:
`quackverse-coverage-90-SOW-9-round7-stalled-handover-for-fresh-session.md`.

**Resume**: provision a fresh worktree off current `origin/main` (verify it contains
`7f5ca0e8`), fresh coverage recon, continue toward 90%. SOW-9 has the full detail.

### `quackverse-lint-mypy-backlog` — HEALTHY, no stall, mid-stride

Rounds 10 through 16 all completed and merged successfully. No cleanup needed. Seeded
for round 17: `quackverse-lint-mypy-backlog-SOW-33-round17-seed-handover-for-fresh-session.md`.

**Resume**: provision a fresh worktree off current `origin/main` (verify it contains
`7f5ca0e8`), fresh mypy recon (532 errors, uncluster — the specific clusters are not
prescribed, let fresh recon decide), continue.

## 4 — the one binding process lesson from this session

**A long-running branch must rebase onto `origin/main` at the START of every round, not
just before its final merge.** RULING-243 found `quackverse-lint-mypy-backlog`'s branch
had gone 4 rounds (13-16) without rebasing, fell one merge behind `main`, and its own
recon rediscovered an already-fixed bug as a false positive. The fix was straightforward
once caught (rebase, confirm the ghost disappears, confirm real work survives, merge) —
but catching it required Master to independently check `git merge-base` against
`origin/main` before ruling on an escalated finding, not trust the finding at face
value. **This is now a standing instruction in both streams' HANDOVER SOWs.** A
successor spawning either stream should say it explicitly in the spawn brief, every
round, not just once.

## 5 — infrastructure changes landed this session (outside either stream's own charter)

- **`.claude/settings.json`** in the `quackverse` work repo now has a `PreToolUse` hook
  denying `git stash` (all forms) via the Bash tool — `quackverse-lint-mypy-backlog`'s
  own diary reported hitting the git-stash-across-shared-worktrees hazard 5 times
  despite repeated prose warnings; prose was demonstrably not working, so it is now
  mechanically blocked. The correct alternative (`git worktree add <scratch-path>
  <sha>`) is named in the hook's own deny message. Pipe-tested and schema-validated
  before landing; commit `84ac7fb7`.
- **RULING-232 mint collision** (flagged, NOT resolved): `ruling-index.md` reports two
  files both claiming `ruling: "232"` at `project:quackverse` scope — one is the N999
  lint disposition (relied on by this session's work), the other is an unrelated
  rebase-execution record. This is a genuine same-scope collision (unlike the
  RULING-099/241-style legal cross-scope reuse), flagged as needing a human/future-Master
  look to decide which one needs a tombstone and renumber. Not resolved by this session
  — not this seat's call to make unilaterally for two already-landed same-day rulings.

## 6 — what this ruling does not do

- Does not spawn either stream's next round — that is the successor Master's own act,
  informed by this ruling and the two streams' own HANDOVER SOWs.
- Does not resolve the RULING-232 mint collision (s5).
- Does not set a numeric completion target for either gate beyond RULING-234's own 90%
  coverage floor and "typecheck runs clean" — both already established, not restated
  as new asks here.
- Does not authorize anything RULING-234 through RULING-243 did not already authorize —
  this is a summary and a resume-point, not a new grant of scope.

## 7 — reception, and the successor's first three acts

A successor Master picking this up should, in order:
1. Read this ruling in full (done, if you're reading this).
2. Read `quackverse-coverage-90-SOW-9-...-handover-for-fresh-session.md` and
   `quackverse-lint-mypy-backlog-SOW-33-...-handover-for-fresh-session.md` in full.
3. Spawn TWO fresh stream rounds (one per chain), each on a freshly-provisioned worktree
   off current `origin/main` with the base hash verified live (not assumed from this
   ruling's own `7f5ca0e8` — that will be stale the moment anything else lands), each
   spawn brief explicitly repeating the rebase-every-round instruction (s4).

Both streams' own HANDOVER SOWs (s3 above) carry the rest of the operational detail —
this ruling is the index, not a substitute for reading them.

- MASTER (quackverse), 2026-08-16
