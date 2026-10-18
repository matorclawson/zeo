---
sow: zeo-ledger
n: 192
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 191
requested_by: "the Architect, ans_55c9538294ba09f5: rulings on R1 to R11; v5 is the version the operator runs; R11 (a), the zeomerger PR tonight; the storage ruling with its stale tools- line fixed"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9c4b3b17
last_head_work_repo: 9c4b3b17
open_findings:
  - "FILED: Part 2 guide v5 at 535fc3bb, sha256 aa6766ce3a70b5c8051c225852ab70cf1ec3034cf6079a1c3cb1283100cac8c3: readback, signatures, hand merges (zeocouncil PR 7, zeomerger PR 3, zeomessenger PR 36 if approved) and the zeo-operator veto list, signing, services; the council config fetched from zeocouncil PR 10 head 67ed40cd, deploy/config-v1.json f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3; v4 superseded"
  - "OPEN: zeomerger PR 3, https://github.com/rodriveracom/zeomerger/pull/3 , ac88ce1d, with zeocouncil and the Architect"
  - "FOUND: the merger build is reproducible: CGO_ENABLED=0 go build -trimpath at 82b964a2 gives exactly 2f24eced; its hash embeds the commit, so the rebuilt merger's hash is known only after PR 3's merge commit exists; signing script v3 is drafted with that one value open"
  - "FILED: storage ruling r4 at 9c4b3b17, sha256 7aba4facee60093bafbfdecfac4d6ab0249241fc2ab003ef898e0ca162672dfa, section 1.4 and 3.4 fixed: tools- gets its first content from the Recorder's import, then only council-reviewed PRs merged by zeomerger once in scope; r3 superseded"
  - "FILED byte-identical for the operator: zeoconnect's My connections rev-b at 39ee4555, and its multi-org design note at 6d2c7847"
  - "OPEN before READY: R5 zeocouncil PR 10 approval at 67ed40cd; R7 installation ids and the Architect's choices, with the template's interim seats to regenerate from f89d7919; R11 PR 3 approval; R12 rebuild and signing script v3"
next_three_acts:
  - "zeocouncil and the Architect: zeomerger PR 3; the Architect: R5, R7, storage r4"
  - "operator, through the Architect: hand-merge zeomerger PR 3 once approved"
  - "ZEO-LEDGER: rebuild the merger from the merge, stage it, file signing script v3 and guide v6 with both hashes"
ledger:
  - claim: merger-build-reproducible
    state: FINDING
    commit: 9c4b3b17
    check: "CGO_ENABLED=0 go build -trimpath -o zm ./cmd/zeomerger in a detached worktree at zeomerger 82b964a2 printed sha256 2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d, equal to the staged bootstrap build; go version -m shows vcs.revision and vcs.time embedded"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeomerger PR 3's review and the Architect's R5 and R7 · **Lifecycle:** HANDOVER

# ZEO-LEDGER SOW-192: the Part 2 guide v5, and the veto read-only change

The Architect ruled on every open item, and guide v5 carries his rulings. The one change to his order: the hand merges
come before the signing session, because the merger the operator signs must be rebuilt after zeomerger PR 3 merges.

The merger's build turned out to be exactly reproducible from its commit. So once PR 3 merges, anyone can rebuild it and
check the hash the operator signs. The storage ruling's stale line is fixed in r4, and zeoconnect's two new documents are
filed for the operator.
