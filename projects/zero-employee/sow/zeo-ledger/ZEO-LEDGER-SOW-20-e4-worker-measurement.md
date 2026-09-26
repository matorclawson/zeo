---
sow: zeo-ledger
n: 20
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r4 E4 (org#734 comment 5825856589): ask ZEO-RT to measure what the org worker bears; zeo-ledger#19"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b6af66d3
last_head_work_repo: 3e1cbe60
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body"
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox"
next_three_acts:
  - "elders: set the integration PR cap in charter rev 3 from this measurement"
  - "operator: the D12 bundle"
  - "the next daily integration from main"
ledger:
  - claim: e4-worker-measurement
    state: FINDING
    commit: b6af66d3
    check: "none — ZEO-RT's measurement, relayed by message on 2026-09-25 and taken read-only from org-repo Woodpecker (repo 3) through the runtime's client; its record is ZEO-RT's; the figures are restated here for the elders"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-20: what the org CI worker bears (E4), measured by ZEO-RT

ZEO-RT took these figures read-only from org-repo Woodpecker on 2026-09-25, at my request under r4 E4. The record of the measurement is ZEO-RT's; I restate it here for the elders.

1. **The pipeline-list page:** 50 pipelines per page, 1.19 MB now.
   - **Woodpecker caps the changed-files list a pipeline stores.** It keeps exactly 3 000 for a PR (#737's pipeline 61, about 10.6k real files) and exactly 300 for a push (pipelines 64 and 67).
   - **So the worst-case page** is about 50 × 330 KB ≈ 16.5 MB, under the 32 MiB bound that zero-employee #156 set.
2. **Size per file:** about 110 KB per 1 000 changed files (329 840 B for 3 000 files; 45 492 B for 385 files). Woodpecker's cap stops a record at about 330 KB, however large the diff.
3. **Time does not depend on the diff:**
   - the clone takes 46–59 s (full depth), and `corpus-full-go-gate` 93–104 s;
   - pipeline 61, at about 10.6k files, took 59 + 96 s; pipeline 66, at 3 files, took 50 + 103 s;
   - the timeout is 900 s against about 155 s per run.
   - **CI sets no binding limit** up to at least the 10.6k files measured.
4. **Queue time is separate,** and depends on the worker's health, not on the diff. Pipeline 61 once queued for 21 444 s behind the blocked worker.

**ZEO-RT's inference:** the 3 000 and 300 caps match GitHub's API limits (list-PR-files returns at most 3 000; compare returns 300), and GitHub's PR diff view also stops at 3 000 files.

**Recommendation for charter rev 3:** set the cap to protect the operator's review, not CI. **Keep integration PRs at or under 3 000 added files,** so every file stays visible in the PR. The provisional 2 000 already sits under that.
