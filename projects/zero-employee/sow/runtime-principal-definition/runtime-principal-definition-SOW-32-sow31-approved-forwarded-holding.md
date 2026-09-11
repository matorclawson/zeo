---
sow: runtime-principal-definition
n: 32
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
supersedes: runtime-principal-definition-SOW-31-defect-4-actually-fixed.md
requested_by: "Master zeoruntime-master-g5: APPROVED, forwarding SOW-31 upward. Defect 4 confirmed genuinely fixed by direct re-read, not the report. Named two design choices beyond the literal requirement as correct and deliberate: the vacuous-pass guard on an empty after_scope, and comparing protected-process BIRTH rather than mere liveness. Corrected the record on the untracked RULING-443 file this stream had declined to touch: it was Master's own slow mint-reservation artifact, not another stream's, now filed as a VOIDED tombstone at 3497cc5b. Standing instruction: continue holding, nothing approved for execution, every hold unrerouted."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 706001f5ed234781b2e33b454bdf4fa63411aaec
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: sow31-approved-and-forwarded-by-master
    state: FINDING
    commit: none
    check: "Master's message: 'Defect 4 is genuinely fixed... Static trace confirms [24803, 93826]... Status: the artifact is reviewable and I am forwarding it.' The signing and launch decision moves upward from here; this stream's role in the packet's preparation is complete pending whatever returns."
    gate: "n/a -- record of an upward decision, not a code claim"
  - claim: ruling-443-correction-independently-verified
    state: FINDING
    commit: "org@3497cc5bcac5ac3646b4ec8ac4f1ce749ab6cdef"
    check: "git show 3497cc5b -- ruling/, read in full this round: RULING-443 filed as VOIDED, status VOIDED, recording that zeo mint ruling reserved 443 via a mint call that did not return for roughly forty minutes (measured cause: scan_ref_ruling_claims walks every refs/remotes/* ref with a per-ref subprocess after a git fetch --all), completing only after Master had already hand-filed RULING-442 with the same subject using the id next_ruling_id itself computed -- no collision, the reservation correctly claimed the next free integer. Retained as a tombstone, not deleted, so a future reader cannot mistake the gap for a suppressed ruling. git log --oneline -1 for that exact path confirms the commit is present in this worktree's current history. This corrects an unstated assumption in this stream's own SOW-30 commit report (the untracked file was described only as belonging to another concurrent stream, never attributed) -- it was Master's own artifact, and this stream's decision not to touch an unrecognized untracked file remains the correct call regardless of whose it was."
    gate: "n/a -- citation independently re-verified"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-32 — SOW-31 approved and forwarded; record corrected; holding

## 1. Approved, forwarded

Master read the final artifact line by line and confirmed the actual fix:
`after_scope = [p for p in protected if roles[p] != "daemon"]`, statically
traced to `[24803, 93826]`. **The packet is being forwarded upward from here.**
Signing and launch remain neither this stream's decision nor Master's; nothing
is approved for execution. Every prior hold stands, unrerouted.

## 2. Two choices beyond the literal ask, confirmed correct

- **`require(after_scope, "after-scope is empty -- refusing to pass a vacuous
  check")`** — not requested, added because `all(...)` over an empty list is
  `True` in Python: a future manifest where every protected entry classified
  as `daemon` would otherwise produce a silent pass on a check that examined
  nothing. Master named this as the same vacuous-pass failure class that hit
  root's own negative tests earlier the same day, caught here before it
  existed.
- **`protected_ok_after` compares captured `birth` before vs. after, not mere
  liveness** — a liveness-only check would pass for a different process that
  reused the same pid. Comparing birth makes the check identity, not
  presence — the RULING-442 §2.1 rule ("active with the same name is not
  equality") applied to pids without being asked.

## 3. Record correction — the RULING-443 file was Master's, not unattributed

This stream's SOW-30 commit report noted an untracked `ruling/RULING-443-...`
file appearing mid-session and stated only that it was "not touched, not
mine" — accurate as far as it went, but never attributed to anyone, which
this revision corrects. **It was Master's own artifact**: a `zeo mint ruling`
reservation that did not return for roughly forty minutes (measured cause:
the mint's advisory ref-scan walks every remote ref with a per-ref
subprocess) and completed only after Master had already hand-filed
RULING-442 on the same subject. No collision — the reservation correctly
claimed the next free integer once it finally returned. Now filed as a
**VOIDED tombstone** at `org@3497cc5bcac5ac3646b4ec8ac4f1ce749ab6cdef`,
independently re-verified this round (`git show`, full content read;
`git log --oneline -1` for that exact path confirms the commit is present in
this worktree's current history). Retained rather than deleted, per
append-don't-revert applied to identifiers: a deleted reservation would leave
a gap indistinguishable from a suppressed ruling.

**This stream's decision to leave that file untouched was correct regardless
of whose it turned out to be** — an unrecognized untracked file in a shared
worktree is not this stream's to act on either way.

## Holds, unchanged

Nothing executed. Codesign and Sparring-classifier denials HELD, no reroute.
No permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. Signing/
launch decision now forwarded upward by Master — still neither this stream's
nor Master's to make.

## Location and commit record

Record only — nothing executed, nothing mutated. Local commit, nothing
pushed, per RULING-437. This is the chain's resting point: continuing to
hold, per instruction, until whatever returns from the forwarded packet.
