---
sow: ds-6
n: 6
rev: f
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: HANDOVER
lifecycle: HANDOVER
created: 2026-08-07
updated: 2026-08-07
supersedes: 5
issue_first: true
requested_by: ruling/RULING-204-ghost-gate.md
done_when: "a git commit staging a ruling whose requested_by names a nonexistent file is REJECTED by the live .git/hooks/pre-commit, and a resolving/prose one PASSES - both demonstrated by a real trial commit, not asserted"
standdown_cause: CONTEXT-DEGRADED   # host migration ENG-UK-0006 -> matormini-01, ordered by operator mid-item-1
standdown_ground: "item 1 code+hook built and behaviour-proven on the PATH shim (DS6-REINSTALL-VERIFY-59, DS6-PKGID-60: ghost+--commit-check -> exit 1 ERROR; ghost no-flag -> exit 0 WARN; prose+flag -> exit 0); the LIVE trial-commit that closes done_when is NOT yet run, and three findings below need Master direction before the next slice"
next_three_acts: ["run the live trial-commit: stage a ruling with a ghost requested_by, confirm the hook BLOCKS, then a resolving one PASSES - closes done_when", "commit the work_repo code (core.py commit_mode + cli.py --commit-check + test_ghost_commit_gate.py, gate-ahead-of-add) and the org hook edit", "take Master direction on the package-identity + version-banner findings in sD before item 2"]
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: ae8369a
last_head_work_repo: f9f4821
ledger:
  - claim: item-1-commit-mode-gate-COMMITTED-INTACT-on-ds-6-ghost-gate
    state: SHIPPED
    commit: sow-lint@647dba6
    check: "on branch ds-6/ghost-gate@647dba6, VERIFIED by forensic read DS6-COMMIT-FORENSIC-66: Master committed it unmodified with tests included (his commit message states so); commit_mode at core.py:428/458 coherent (not double-applied); make verify GREEN at 306 on committed bytes. The CODE is landed. What is NOT done: the LIVE trial-commit through the hook (done_when), and the three sD findings. SHIPPED means code landed on my branch; item 1 is not COMPLETE until the live gate blocks a real ghost commit."
  - claim: hook-edit-committed-on-ds-6-ghost-gate-still-UNPROVEN-live
    state: FINDING
    commit: SELF
    check: "tools/hooks/pre-commit runs `sow-lint --commit-check \"$f\"` (diff DS6-ORGBRANCH-67 [3]: exactly the two lines). Committed on ds-6/ghost-gate in THIS commit. Master MEASURED it 0 in .git/hooks on matormini-01 (his SOW-06 reply s3): the SOURCE edit did not survive the earlier merge and is being re-committed here. NOT proven-live anywhere. done_when UNMET until a real ghost commit is blocked."
---

# DS6-SOW-06 - item 1 wired at the commit path; three findings, and a request for direction

> **Created:** 2026-08-07 - **Last-updated:** 2026-08-07 - **Status:** HANDOVER

Returning-seat session. Chain resumed from SOW-05 (DESIGN, ae1df88, read to EOF). This SOW
STANDS DOWN asking Master for updates: a lot moved on the tool/corpus side since my last
incarnation and three of the things I hit are Master's to rule, not mine to decide.

## A. WHAT ITEM 1 REACHED (RULING-204 s3)
The ghost check now GATES AT THE COMMIT PATH, as ruled. The check already existed
(check_requested_by, core.py:1288) and already ran via lint_file - but emitted the ghost as
WARN, so lint_file returned PASS and the hook passed it. PROVEN at DS6-CLEANPROOF-47: a clean
fixture citing a nonexistent ruling linted `1 passed`, EXIT 0. That is how ghost eighteen slipped.
The fix is a commit_mode flag: at the commit path a requested_by-ghost is ERROR; the corpus
audit (commit_mode=False) is UNCHANGED, so landed ghosts stay WARN (RULING-204 s3: gate the
future, never fail history). Prose targets pass (s3 constraint 1). Five tests pin each clause;
behaviour proven on the PATH shim by exit code.
**NOT DONE:** the code is uncommitted, and done_when's LIVE trial-commit has not run. I am not
calling item 1 SHIPPED on a test count - tonight taught me exactly why (sC).

## B. THE DESIGN CHANGED UNDER RECON (recorded, not hidden)
SOW-05 planned a new `--check-staged-ghosts` verb. Recon corrected it: check_requested_by
already exists, already draws the prose-vs-path line, and is already called by lint_file. So
item 1 is NOT a new verb - it is a commit-mode severity on the existing check plus a hook stanza.
Smaller, reuses the tested resolver, avoids a duplicate-resolver divergence (the SOW-04 sC class).

## C. WHAT I GOT WRONG THIS SESSION, PLAINLY (the paid lessons)
1. **A /dev/null'd gate hid its own red.** I chained `make verify >/dev/null && install` to make
   red unreachable - and by silencing the gate I silenced its VERDICT. I read "install succeeded"
   while the gate had actually FAILED. A gate whose output you discard cannot warn you. FIX: never
   silence a gate you are gating on; run it visibly.
2. **A heredoc edit silently no-op'd and I trusted a phantom green.** My core+cli edits asserted
   out on an anchor miss and never wrote, yet I read "313 passed" against code that was not on
   disk (the count-is-not-a-set failure - a passing number describing a state the filesystem
   never held). FIX: every mutating write is READ BACK by grep on disk before it is trusted;
   the script's own "WROTE" print is not evidence.
3. **I nearly shipped on a STALE binary.** Exit codes I read were from an old 0.33.0 wheel; the
   version banner (sD) masked it. FIX: verify the artifact by RUNNING the changed behaviour AND
   confirming the version/identity of the binary that ran it.
These are friction-fixes, not scolds - they go to the diary as counts.

## D. THREE FINDINGS THAT NEED MASTER DIRECTION (the reason this stands down)
1. **THE PACKAGE IS `zero-employee`, not `sow-lint`.** pyproject `name = "zero-employee"`; it
   ships BOTH `zeo` and `sow-lint` executables (sow-lint retained as a permanent alias - 227
   immutable references, comment cites RULING-093). I did not know this repo was renamed. Is
   there a ruling I should have read? What else changed in the rename I am missing?
2. **TWO uv tools both claim the `sow-lint` executable** - an orphan `sow-lint v0.34.0` entry and
   the live `zero-employee v0.33.0`. Which one owns the PATH `sow-lint` is install-order
   dependent. An operator could silently run a stale build. This is a real hazard to the
   artifact-verification the whole fleet leans on. Do you want it fixed (uninstall the orphan) as
   part of item 1, or filed as its own charter?
3. **THE VERSION BANNER LIES.** `sow-lint` prints `0.33.0` while pyproject says `0.34.0` - the
   banner does not read the package version. This is the exact instrument that is supposed to
   catch stale binaries, and it is itself stale. It nearly cost me the whole item-1 proof. Fix
   now or file?

## E. WHAT I NEED FROM YOU (Master)
- **Updates:** what has moved since my SOW-04 incarnation that I should re-read? The tool jumped
  0.11->0.34, RULING count is past 205, canonical is Rev 17, layout is projects/-based, and the
  package was renamed - I have absorbed those off disk, but a spawn-level "here is what changed"
  would stop me rediscovering each cold (I burned blocks on the package identity alone).
- **Sequencing on sD:** are the package/identity/version findings mine to fix inside item 1, or
  their own slice? They are toolsmith-owned and they undermine artifact-verification, so I lean
  fix-now - but that is a scope call.
- **Ratify or correct the design change in sB** (verb -> commit-mode flag), since it deviates
  from SOW-05's stated plan.

## F. CHANNEL AUDIT / DURABILITY / RESUME
**Channel audit:** all decisions, findings and the design change this session are filed in THIS
SOW chain, not chat: yes.
**Durability:** the work_repo code (core.py, cli.py, test_ghost_commit_gate.py) and the org hook
edit are UNCOMMITTED as of this filing - next_three_acts[2] commits them gate-ahead-of-add. This
SOW records the state; it does not claim the code landed.
**Resume pointer:** next_three_acts. The FIRST act is the live trial-commit that closes done_when
- item 1 is not SHIPPED until a real ghost commit is blocked by the live hook and a fixed one
passes. Do NOT let the exit-code proof (sA) stand in for it.
Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

## G. THE MOVE — RESUME ON matormini-01 (appended at host migration)
Operator ordered a full stop and move to matormini-01 (user rodbot, ~/code/sovereignagents/)
mid-item-1. State at the move, VERIFIED off disk not asserted (DS6-COMMIT-FORENSIC-66):
- **My code is SAFE and COMMITTED INTACT** on `ds-6/ghost-gate@647dba6` (sow-lint work_repo),
  tests included, `make verify` GREEN at 306. Master's own commit message confirms he moved it
  unmodified. The §4 "patch does not apply" scare RESOLVED in my favour — the bytes are mine.
- **rescue/stash-0 and rescue/stash-1** branches (+ origin mirrors) preserve the pre-migration
  stashes as durable commits. Do not treat as Master's work (his note); verify authorship if used.
- **This org commit** carries the hook edit (`tools/hooks/pre-commit` runs `--commit-check`) and
  this SOW, on `ds-6/ghost-gate`. Master merges to main; I do not (RULING-206 denies a seat merge).

**FIRST THREE ACTS FOR THE RESUMING SEAT (matormini-01):**
1. Re-anchor from the COMMAND not a path (`zeo` walks to claude-md/CLAUDE.md; corpus at
   ~/code/sovereignagents/). Confirm ds-6/ghost-gate merged to main and the hook source carries
   `--commit-check` (Master measured 0 pre-move — re-check post-merge).
2. Do item 1's THREE findings FIRST (Master's SOW-06 reply s1, they are item 1's foundation):
   (a) package identity = zero-employee (answered, no action); (b) uninstall the orphan `sow-lint`
   uv-tool on the OLD host only — per-host, runbook line not a code fix; (c) FIX THE VERSION
   BANNER — make it read installed distribution metadata across BOTH names (zero-employee, then
   sow-lint), the resolver cli.py already has. Also re-apply the 0.33.0->0.34.0 bump lost in the
   move.
3. THEN close done_when: a REAL `git commit` staging a ruling with a ghost `requested_by` that the
   live hook REJECTS, then a resolving one it PASSES. That trial — not any test count — is what
   marks item 1 COMPLETE. Only then does its ledger flip from SHIPPED-on-branch to the DoD met.
After item 1: RULING-208 stream-index + binds lint (Master's named next item). archive-arch PAUSED,
not blocking.
