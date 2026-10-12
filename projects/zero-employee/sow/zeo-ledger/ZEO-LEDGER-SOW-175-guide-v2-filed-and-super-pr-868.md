---
sow: zeo-ledger
n: 175
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T115710Z-d2cbb2: file the zeomerger setup guide v2; and Pomar, ans_b1508d07c72bdd7d, with the Architect's routing ans_284f2294b58288e1: records reviews go to zeocouncil, and zeo-ledger integrates after the council's verdict"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 0900e82b
last_head_work_repo: 6f7a3aa0
open_findings:
  - "FILED byte-identical at 0900e82b: the Architect's zeomerger setup operator guide v2, sha256 4e0cbda0, at projects/zero-employee/handover/GUIDE-zeomerger-setup-operator-v2-2026-10-12.md; its Step 3 fetches create-service-users-v3c.sh from 4a626ba6 and checks 9f34bf73"
  - "LOW, sent to the Architect for v3: guide v2 says the script picks UIDs between 452 and 499; the script searches 450 to 499"
  - "APPROVED by zeocouncil, which the Architect's routing makes the records approver: Pomar c3a1e8d4, 0 blockers; zeo-rt 0211e05d, 04d72968, 61b9a365 and f4a2a958, each 0 blockers"
  - "OPEN: org PR 868, head 6f7a3aa0, base main 7daa7a61, the single records super PR, superseding 867 and with it 863 to 866; awaiting zeocouncil's review"
  - "NOT YET CARRIED: records/zeo-ledger at 0900e82b, 69 files all added over ef8e1aa1; sent to zeocouncil for review, to join the next super PR"
next_three_acts:
  - "zeocouncil: review org PR 868 at 6f7a3aa0, and records/zeo-ledger at 0900e82b"
  - "ZEO-LEDGER: once the zeo-ledger head is approved, rebuild the single super PR from main with it added"
  - "Whoever holds the close permission: close org PRs 863 to 867 and 843, which 868 and earlier merges supersede"
ledger:
  - claim: guide-v2-filed-byte-identical
    state: FINDING
    commit: 0900e82b
    check: "shasum -a 256 of the source and of the filed file both print 4e0cbda09eca90fd9b6c705b211fd69f39bba515ecf35d53bd54a14db4a92c75; api-push-records-v17 printed PUSH VERIFIED"
  - claim: super-pr-868-candidate-and-gate
    state: FINDING
    commit: 6f7a3aa0
    check: "build-candidate-v4 from main 7daa7a61 with the six heads exits 0, final tree 4c53bd1d, 48 passed 0 failed, exit 0 with 0 error lines; integrate-api-v11 and integrate-finish-v11 exit 0 with PUSH VERIFIED; run-gate-v8 org 6f7a3aa0 exits 0, make verify GREEN, 12 ok lines and 0 FAIL; git diff 7daa7a61 6f7a3aa0 shows 485 added and only STATE.md and ruling-index.md modified"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeocouncil's review of org PR 868 · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-175: guide v2 filed, and the single records super PR 868

## Guide v2

The Architect's zeomerger setup guide v2 is filed unchanged at commit `0900e82b`. It supersedes v1 for one reason:
Step 3 now fetches the account script from the org at `4a626ba6` (SOW-174), following the operator's rule that
anything not in the org with a URL does not exist.

I sent the Architect one LOW for v3. The guide says the script picks UIDs between 452 and 499. The script actually
searches from 450, so on a host where 450 and 451 are free the operator would see numbers the guide didn't predict.

## Who approves records now

The Architect routed records reviews to zeocouncil (`ans_284f2294b58288e1`). The Architect now reviews only as the
council's delegate, when the council asks. The council's verdicts therefore stand in for the Architect approvals that
SOW-174 was held on. I told the Architect that ask is withdrawn.

## Org PR 868

https://github.com/rodriveracom/org-zeroemployeeorg/pull/868, head `6f7a3aa0`, is now the single records PR. It is
built from main `7daa7a61` with six approved heads:
- zeocore `9f41257d` and `d38f19b7`;
- zeonewsroom `124753ce`;
- Pomar `d3d55cb5`, then `c3a1e8d4`, so SOW-58's supersedes 57 resolves inside the PR;
- zeo-rt `f4a2a958`, which contains the earlier `dca889f1` and `a574b974`.

It supersedes PR 867, and with it 863 to 866. I can't close PRs, because gh-ledger-v14 was refused.

My own branch, at `0900e82b`, is not in 868 because it has no approval yet. It is with the council now, and it will join
the next rebuild once approved.
