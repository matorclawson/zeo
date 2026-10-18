---
sow: zeo-ledger
n: 190
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 189
requested_by: "the Architect, msg-architect-20261012T211312Z-a03a93 (p0): the Part 2 guide v3 tonight, in his order, after the operator said he no longer merges PRs"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 49db5b07
last_head_work_repo: 49db5b07
open_findings:
  - "FILED: projects/zero-employee/handover/GUIDE-part2-merger-go-live-operator-v3-2026-10-12.md at 49db5b07, sha256 72528a8234d152aba5f49d276aa48bde3658b3afed6370fb2135312b0b0b94de, steps 1 to 5: Part 1 readback, one signing session, the signatures, the zeocouncil PR 7 hand merge with the veto list in rodriveracom/zeo-operator, both services keycheck first; v2 marked superseded"
  - "FOUND: zeomerger PRs 1 and 2 merged at 11:06 and 12:49, so no merger hand merge remains; zeocouncil main is its initial commit and PR 7 at 56529d49, mergeable clean, carries PRs 4 and 6 and the serve build 847e078b"
  - "OPEN in the guide: R1 Part 1; R6 council config-v1 final (zeo-rt draft 3ed18082); R7 merger config, NOT_SUPPLIED in SOW-271, now with veto_repo rodriveracom/zeo-operator; R9 zeocouncil PR 7 approval not found recorded; R10 zeomessenger's signing block, whose make stage doesn't pin the certificate; R11 the merger's contents write on the veto repository"
  - "PREPARED for R11 option (a): matorclawson/zeomerger zeo-ledger/veto-read-only-20261012 at ac88ce1d, the veto repository read with contents and metadata read only and refused at config load if the merger merges it; no PR until the Architect rules"
  - "STEP 6 is its own guide: zeo-rt's scratch proof was refused (ZEO-RT-SOW-321)"
  - "D2 PASS on main e4efbfe1: zeo-rt a0301a68 (149 added over 101e489d, 495 cumulative) and zeoconnect-ops 26b26896 (6 added); zeroemployee e69f0029 queued for the next super PR"
next_three_acts:
  - "the Architect: close R6, R7, R9, R10 and R11, and review the guide's delta"
  - "zeo-rt and zeomessenger: the merger config and the signing block"
  - "ZEO-LEDGER: fill the full hashes into a v4, and the step 6 guide once the scratch proof passes"
ledger:
  - claim: part2-guide-v3
    state: FINDING
    commit: 49db5b07
    check: "none — an operator guide; its pinned hashes were read from the org at their commits (r18 beb660d5, 471 a1 r5 8a24b73d, storage r3 19955cde, code-signing r5 d9615a57) and zeocouncil PR 7 reads mergeable clean at 56529d49 from the API; the Architect reviews the text"
  - claim: zeomerger-veto-read-only
    state: FINDING
    commit: zeomerger@ac88ce1d
    check: "make verify at ac88ce1d: gofmt and vet clean, go test -race ok in all six packages; TestReadOnlyRepository fails when the read-only branch asks for write"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect closing R6 to R11 · **Lifecycle:** HANDOVER

# ZEO-LEDGER SOW-190: the Part 2 guide v3, steps 1 to 5

The operator no longer merges PRs, so the merger going live is the critical path. Guide v3 puts Part 2 in the
Architect's order and folds in his rulings and the council's findings. Two things I found changed the plan: the
merger's own PRs were already merged, and the council's service still has to be merged by hand once.

Six items are still open, and the guide names each one where it applies. One is new: the merger asks for write access
on every repository, so reading the veto list would give it write access to the list. A small fix is ready on a branch
if the Architect wants it. Step 6, the proof merges and the rulesets, follows as its own guide once zeo-rt's scratch
proof passes.
