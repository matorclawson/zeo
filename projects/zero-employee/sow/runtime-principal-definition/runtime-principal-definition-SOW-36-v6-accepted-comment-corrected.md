---
sow: runtime-principal-definition
n: 36
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-35-v6-artifact-and-harness-committed.md
requested_by: "Master zeoruntime-master-g5: v6 accepted -- fix 1 exceeded what was asked (removed the unanswerable question rather than classifying the ambiguity, verified no revert path exists anywhere after the bootstrap call), old_daemon_gone confirmed to check real state even on a reported bootout failure. One correction, a comment/code drift in the weaker direction: lines 440-441 said the boundary was bootstrap's exit code, but the code's actual boundary is the CALL to bootstrap itself, which matters because no exit code exists at all if the process dies mid-call -- fix the comment to match the already-correct code, then hold."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: c4edd17f2910e14cee2981d1dede15345451120c
last_head_work_repo: 6c6479816749fa860e436c92e3cd61b7a62729cc
issue_first: true
ledger:
  - claim: comment-corrected-boundary-is-the-call-not-the-exit-code
    state: SHIPPED
    commit: "zero-employee@6c64798"
    check: "git diff on the single anchored, count-checked replacement: the comment at scripts/phased-daemon-transition-v6.py's bootstrap-call site now reads 'the boundary is the CALL to bootstrap itself, not its exit code -- there may be no exit code at all if the process dies mid-call' in place of the prior 'bootstrap's exit code, WHATEVER IT IS, marks the point.' Truncation guard: 533 lines before, 535 after (comment-only, additive). ruff format and ruff check both report clean; python3 -m py_compile succeeds. No other file in the shared work_repo worktree touched -- git status showed unrelated concurrent changes (cmd/zeo/bridge_watcher.go modified, cmd/zeo/bridge_materialize_test.go untracked) from another stream, neither staged nor committed by this one."
    gate: "ruff format --check && ruff check && python3 -m py_compile -- all clean"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-36 — v6 accepted; the one comment/code drift corrected (supersedes SOW-35)

## What was confirmed accepted

Fix 1 was verified by direct read to exceed the literal ask: no revert path
exists anywhere in the module after the `bootstrap` call — the only
`verified_revert` call sits in the bootout-failure branch, strictly before
it. `old_daemon_gone()` was confirmed to check real state (`launchctl list`
plus a live-process scan) even when `bootout` itself reports failure,
rather than trusting the exit code at the one place trusting it would have
been most natural. `exclusive_copy`, `old_daemon_gone`'s
never-call-bootstrap-when-not-proven-gone behavior, and
`independent_service_identity` were all confirmed correct as shipped.

## The one correction

A comment/code drift, the seventh named this session and the first in the
direction of the comment being *weaker* than the code: the comment at the
`bootstrap` call site said the no-auto-revert boundary was keyed on
`bootstrap`'s exit code. The code's actual boundary is the **call** itself —
correct, since a process dying mid-`bootstrap` can leave no exit code to key
on at all, and the code already has no revert path past that line
regardless. Fixed with a single anchored, count-checked replacement
(`org` convention: matched-once-only before replacing), committed at
`zero-employee@6c64798`, comment-only (533 → 535 lines), `ruff
format`/`ruff check`/`py_compile` all clean, no other file in the shared
worktree touched.

## Holds, unchanged

Nothing executed against any real daemon, plist, or binary. Codesign HELD as
refused, not retried. Sparring-classifier denial HELD. No permission-mode
setting anywhere. 31 consoles + `93826` + `24803` + `dryrun-principal`
untouched. No authority to standby Principal. Signing/launch decision
remains neither this stream's nor Master's. Signing untouched this round.

## Location and commit record

One comment correction in the work_repo, local, not pushed
(`zero-employee@6c64798`). This SOW committed locally to the sow_repo, not
pushed, per RULING-437. Holding.
