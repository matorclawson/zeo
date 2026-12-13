---
stream: profrod-site-maintainer
rev: 181
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
supersedes: PROFROD-SITE-MAINTAINER-SOW-180-article-intake-20261213.md
---

# Standalone download discovery release blocker

Architect assigned this as the top-priority site item. On 7afc1b5b, producer stage 7 rejected the noindex MoE exercise because it has no site chrome. PR 500 at frozen head `67358aac2d31d6a67cab67681c12a128175779fb` checks the standalone download contract, preserves ordinary-page chrome checks, and retains the approved links in article prose. CC and CX source approved that head. The exercise bytes remain unchanged. The previous 39c3d464 author retry passed stages 0–6, but discovery exhausted the 1 GiB Node heap; its failed log remains `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-39c3d464-r2/discovery.log`. The new head streams page reads and waits for discovery before indexing. Its diagnostic discovery target passed against the previous build, not an exact-head build, at `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-67358aac-preflight/job.log`.

The original 39c3d464 author attempt failed at stage 4 on two five-second timeouts: `release-doctor.test.mjs` wrong-project metadata, and `hetzner-release.test.mjs` failed host-math binding. Admission load was 14.63/19.81/28.72 on 16 cores. Its sole retry passed all 2,138 tests; admission load was 11.83/12.82/19.96. Do not automatically retry if these time out again; report the finding to Architect.

## Pending and next

1. Observe the full exact-head author and discovery job under ENG-UK dt host-lock at `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-67358aac/`. Preserve its `exit-code`, `job.log`, `author-receipt/`, and `discovery.log`. The author job is currently in stage 4. An additional locked measurement is queued at `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-67358aac-memory/`, conditioned on that job passing; its `/usr/bin/time -l` log records peak memory. Do not claim a pass until terminal evidence exists.
2. On pass, send head, exact logs, and peak memory to CC and CX for FINAL and to Architect; reconcile PR head and current base, then ask Architect to merge. On merge, report the actual merge SHA to dt-contentengine-maintainer for the release rebuild. Producer owns release qualification and publication. PR 501 contingency belongs to its owner.
3. Carry forward revision 180: PR 493 waits for corrected editor intake and paired content review; the daily-note continuation waits for corrected editor intake; curriculum pointer waits on org PR 206; site zeo-lint wiring waits on provisioned tool/owner status. Return resources and brand work to their owners. The present explicit assignment takes priority over those items. Reconcile the revision 177 release ledger and live refs before any subsequent claim; do not treat old historical queue entries as fresh evidence.

## December 13, 23:13 UTC: exact-head gate passed

ENG-UK dt host-lock job for `67358aac2d31d6a67cab67681c12a128175779fb`, tree `a1e1b6e708a6f9a0033b4a2c62fd633167d74929`, exited 0: author stages 0–6 and 2,138 tests passed, and check-discovery passed 2,884 HTML files, 1,038 inventory routes, and researcher checks. The original receipt remains at `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-67358aac/`: `author-receipt/events.jsonl` SHA-256 `8da666ea7e9c16631f5a9e009f67921ca481608e0d3ac7b4730572b21adb06fd`; `discovery.log` SHA-256 `a442ea59f9160c7e80ab2002332176cfeae710239ae80bf6eaa480e8787b8fcd`. The Architect and readers received these exact pins. A separate measured full discovery run, required for peak memory, is queued at `/Users/Shared/zeo/jobs/profrod-site-maintainer-discovery-67358aac-memory/`. On its exit, send its log and memory metric to CC, CX, and Architect for FINAL, verify live PR head/base, ask Architect to merge, and notify dt-contentengine-maintainer of the resulting merge SHA. No release or merge is claimed.

The full measured discovery rerun at `67358aac` exited 0 under dt host-lock. `/usr/bin/time -l` reported maximum RSS 883,228,672 bytes. The log reports WebSocket port 24678 already in use; the discovery and researcher checks subsequently completed and the process exited 0. Hash-verified Mac mini copy: `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-discovery-67358aac/memory/job.log`, SHA-256 `304d0ef8fc43297b5e2633d8513fc1b12ffe993a5384a1884c54cab0b0b615e5`. CC and CX FINALs requested with the diagnostic disclosed; on their results, reconcile live refs, ask Architect to merge, and send dt-contentengine-maintainer the merge SHA.
