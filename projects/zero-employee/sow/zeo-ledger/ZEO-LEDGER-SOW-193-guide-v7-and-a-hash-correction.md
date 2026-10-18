---
sow: zeo-ledger
n: 193
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 192
requested_by: "the Architect, msg-architect-20261012T220352Z-003c4e: hand merges first in one sitting, then the rebuild, then signing, signatures and services; and msg-architect-20261012T220537Z-84aba2: guide v6's config hash is wrong"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 48d4c017
last_head_work_repo: 48d4c017
open_findings:
  - "CORRECTION: guide v5 and v6 abbreviated zeocouncil PR 10's deploy/config-v1.json hash as f89d7919…201e, and so did my 21:53 message to the Architect. The real hash is f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3. No file has a hash ending 201e: I typed a wrong tail when shortening it. The check the operator runs in step 5a always carried the full, correct hash. From now on, ready checks print full hashes, not shortened ones"
  - "FILED: guide v7 at 48d4c017, sha256 82f8aed3461e407dd9bdfb71e1aa08487d1a7ca6afd2476f1ebbfeb78fa96705: hand merges first (zeocouncil PR 7 56529d49, zeomerger PR 3 1e959002, zeomessenger PR 36 if approved, the zeo-operator veto list), readback and a stop for the rebuild, signing, signatures, services; v6 superseded"
  - "APPROVED: zeomerger PR 3 at 1e959002 (zeocouncil ans_95b82179d1bf388b, the delegate's APPROVE-WITH-LOWS); zeocouncil PR 10 at 67ed40cd (the delegate's APPROVE-WITH-LOWS). Their LOWs are follow-ups after tonight"
  - "OPEN: the operator's step 1 merges; then R12, the rebuild with CGO_ENABLED=0 go build -trimpath and signing script v3; R7, the installation ids"
next_three_acts:
  - "operator, through the Architect: step 1, the hand merges"
  - "ZEO-LEDGER: R12, then guide v8 with the two values"
  - "the Architect: the installation ids for R7"
ledger:
  - claim: config-hash-correction
    state: FINDING
    commit: 48d4c017
    check: "grep of guide v6 found the abbreviated tail only at its ready check line 39, and the full hash at line 237, the operator's check; git show 67ed40cd:deploy/config-v1.json | shasum -a 256 printed f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the operator's hand merges · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-193: guide v7, and a hash I shortened wrongly

The Architect noticed that guide v6 abbreviated a hash with the wrong ending. The command the operator would actually run
had the right one, but the summary line didn't, and neither did one of my messages. That was a slip of mine when
shortening it, not a second file, and ready checks now print hashes in full.

Guide v7 follows the Architect's order. The operator does every hand merge in one sitting, then waits while I rebuild the
merger from the merged code. Then he signs, signs the rulings, and starts the services.
