---
sow: zeo-ledger
n: 194
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 193
requested_by: "the Architect, ans_55c9538294ba09f5 R11 (a) and msg-architect-20261012T220352Z-003c4e: rebuild the merger after zeomerger PR 3 merges, so the operator signs that build"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9ef2a913
last_head_work_repo: 9ef2a913
open_findings:
  - "DONE R12: zeomerger PR 3 merged as b7b50d581b64792516eb87a65831ef2836f76606, tree equal to the approved 1e959002; make verify green; CGO_ENABLED=0 go build -trimpath run twice gave unsigned sha256 ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c, vcs.modified false; staged in /Users/Shared/zeo-signing-20261012-v2 with zeocouncil 847e078b and pomar f1b9d7d8"
  - "FILED: projects/zero-employee/handover/part2/sign-three-binaries-v3.sh at c684b24a, sha256 133c55b28aacb5e4db6909620d02e20ac7613dbff0765bd6b3d6bf731c8dd384, re-fetched from the org and matching"
  - "DONE R7: /Users/Shared/zeomerger-config-v1/config.json byte-identical to template v2, sha256 07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d"
  - "READ BACK: the operator's hand merges, zeocouncil PR 7 at 56529d49 (22:14 UTC), zeomerger PR 3 at 1e959002 (22:15), zeomessenger PR 36 at 5c0f650b (22:17)"
  - "FILED: guide v8 at 740b71f3 (every root act as rodadmin) and v9 at 9ef2a913, sha256 fb37de3aacf481250013a267687217a49fbc962827295ebc6a105cc63fb8f3a5, with R7 and R12 filled; v7 and v8 superseded"
  - "OPEN for the Architect: R10, PR 36's approval, since it merged before his re-review result reached me; whether step 1d, the zeo-operator veto list, is done, which reads 404 to matorclawson; R8 at the session"
next_three_acts:
  - "the Architect: R10, step 1d, then READY"
  - "operator: steps 3 to 5"
  - "ZEO-LEDGER: the step 6 guide after zeo-rt's scratch proof"
ledger:
  - claim: merger-rebuilt-reproducibly
    state: FINDING
    commit: 9ef2a913
    check: "make verify in a clean detached worktree at zeomerger b7b50d58 green; two CGO_ENABLED=0 go build -trimpath builds both sha256 ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c; go version -m shows vcs.revision b7b50d58 and vcs.modified=false"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's R10 and step 1d · **Lifecycle:** HANDOVER

# ZEO-LEDGER SOW-194: the merger rebuilt, and guide v9

The operator merged the three PRs. I rebuilt the merger from zeomerger's new main, twice, and got the same hash both
times. So anyone can rebuild it and check what the operator signs. It is staged beside the other two inputs, and signing
script v3 carries all three hashes.

zeo-rt staged the merger's configuration exactly as the template says. Guide v9 has every value filled. What is left is
the Architect's: confirming zeomessenger's PR, which merged before his re-review result reached me, and whether the
operator created his veto list.
