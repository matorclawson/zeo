---
sow: sparring-ruling-citation-trace
project: zero-employee
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: sparring-ruling-citation-trace#1
resolved_by: "ruling: RULING-346"
done_when: "N/A -- terminal state, this filing IS the receipt"
restaufwand: 0
genre: sow
ledger:
  - claim: sow1s-named-fix-shape-landed-and-independently-verified-8-of-10-chains-closed
    state: SHIPPED
    commit: "zero-employee@c996c04"
    check: "SOW-1 §4 named the fix and §6 gated it on a concurrent core.py
      edit clearing. MASTER re-verified the gate before dispatch (4fa172a on
      main, clean tree, empty git diff on core.py), then dispatched a stream.
      MASTER verified the result independently rather than on the stream's
      report: check_resolved_by against the real corpus now returns ok=True
      'ruling file present' for SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20
      and SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20 (both previously
      ok=False 'no leading number'); RULING-272 and 046 unregressed; an
      absent-but-well-shaped target still reads 'no such ruling on disk',
      distinct from a shapeless target's 'no leading number'. Board: NEEDS
      MASTER 10 -> 2 open questions. 885 tests green on branch and again on
      main pre-push."
    gate: "make-equivalent full suite (885 passed) run twice by MASTER --
      once on the branch, once on main after the --no-ff merge, before the
      trunk push. A red at either gate would have reverted, not pushed."
---

# SOW — sparring-ruling-citation-trace, Rev 2 (SOW-1's fix landed; RULING-346 received)

## What this filing does

Closes SOW-1's own open successor condition. SOW-1 was a deliberate FINDING: it root-caused
the defect, specified the fix shape (§4) and the regression proof (§4/§5), and made no
`core.py` edit because a concurrent stream was mid-edit on the same file. It ended by telling
its successor to re-check `git log` before assuming the collision risk still existed.

It did not. `4fa172a` was on `main`, tree clean. The fix was dispatched to a stream, landed at
`zero-employee@c996c04`, and is bound by **RULING-346**.

## What SOW-1 got right, and why that mattered

SOW-1's §5 refused to assume all named items shared one root cause. That refusal was load-
bearing: `covers-palette-f1-prime-eyes-prep` SOW-1/2 did **not** close, and correctly so — that
chain carries `resolved_by: null` on every rev and closed by operator verdict recorded as
`status: CLOSEOUT`. A trace that had claimed all 12 shared one cause would have sent its
successor hunting a second regex gap that does not exist. RULING-346 §3 records that residual
class as unruled rather than smoothing it.

SOW-1 §5 also settled the doctrinal question before it could be got wrong: the fix belongs in
the verifier, never in editing SOWs to satisfy it. RULING-346 §1.2 affirms that reasoning and
credits it here rather than restating it as this seat's own.

## Channel audit

`RULING-346` is the governing disposition. The root cause is credited to SOW-1's trace; this
seat verified and landed it, and did not re-derive it.

— MASTER (CTO), 2026-08-21
