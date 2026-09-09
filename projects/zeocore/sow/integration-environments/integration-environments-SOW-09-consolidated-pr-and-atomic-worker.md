---
sow: integration-environments
n: 9
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator one super PR 2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Advances SOW08. The single consolidated Zeocore code approval target is PR61 at 7c87fc441df674ea02bc241f6d81f850e8cf2183, combining original PR60 4fc56b46, PR61 492e67b6 and PR62 bc7b3d73 on main e630cc5c. All three component heads remain ancestors. The initial no-commit merge had 29 disjoint changed paths, each equal to its owning component's bytes; full gate and build passed before merge continuation committed b97e9310. The index was enumerated and clean of unrelated work. Native merge continuation preserves ancestry and commits the complete verified merge index.

Normal pre-push then failed one real notebook descendant-cleanup case: the result had the generic EXECUTION_REQUEST_OR_WORKER_FAILED code and no receipt. Hypothesis: parent polling result.json can read incomplete JSON because worker writes it directly. Direct bytes prove an exists/read race; the progress file already uses atomic replacement. Falsifier: pausing the result writer after one byte would leave no visible partial result. Two controlled worker-main publication tests instead failed on both success and failure results. Blind spot: the intermittent run sanitized its original exception, so its exact cause was not captured; the publication defect itself is deterministic.

Repair commit 7c87fc44 writes result.pending and atomically replaces result.json only after the full write closes. The two new tests check visibility during the write and final valid success/failure records. The initial focused suite passed 21 tests. The new test's first full gate found four ANN401 annotations; explicit types repaired these without behavior changes. Final make verify and normal pre-push pass 4,007 tests, four skips, 16 warnings, 90.26 percent coverage. Final make build passes and every changed packaged Python module matches source. Original failed pre-push and lint logs remain in the packet alongside the successful gates.

Final diff has 30 files. All original component paths remain byte-identical except worker.py, whose intentional atomic-publication repair is recorded separately with the new regression module. No old code rollback or scope reduction occurred. The committed dependency lock was installed with uv sync --frozen --all-extras; notebook dependencies were already approved in authoring-substrate SOW02. Existing other-stream worktrees and branches were preserved.

Consolidated flat Markdown packet: projects/zeocore/reviews/consolidated-pr61-code-review-7c87fc44-v3-20260909.md, 83 complete records, 3549277 bytes, SHA256 674f9e880617e7e77b293f8494cdbb1cb62c4b5bb09e494777d6691ee7b620e7. It includes every changed file, supporting conversion/environment source, authoring tests, lockfile, actual sample receipt, combined diff, original/final component proofs and complete gate/review evidence. Records round-trip and all changed paths are present. No ZIP. Earlier component packets are retained as history. SOW09 is the subsequent handover pointer, not an embedded record.

Publish the verified commit-pinned download in the rewritten PR61 and issues608/621/639. Close PR60 and PR62 as superseded only after publication, exact-head checks and final ancestry checks against their live remote heads; do not delete their branches. Verify only PR61 remains open in profrodai/zeocore and record the actual close receipts in those issues. Other org repository PRs are separate governance/product scopes; this consolidates the three Zeocore code PRs identified by the Operator.

The E1/E2 elders endorsed the unchanged environment component only. Do not extend that approval to the whole combined implementation or the new race repair. Normal protected Operator approval remains the requested next step. Trusted-code, bounded observed cleanup, unavailable OS/network isolation, staging-only receipts, external marketing credentials/recipient qualification and ZeoTutorial classroom/release-cost adoption limits remain explicit. No release or live delivery is claimed. All decisions this session are filed in this SOW chain: yes.
