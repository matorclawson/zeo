---
sow: zeo-rt
rev: a
n: 75
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-74-preserved-remote-branch-retirement.md
requested_by: "Operator: spend time on the 301 unmatched patches to identify useful work and things to preserve."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Inventory verification covers exactly 301 unique commits and 251 patch bodies, with a preserving remote tag and bounded disposition for every row."
restaufwand: "Two narrow Runtime ports; current-owner disposition of ten App/Pomar commits; deeper behavioural review only for specific retained evolved-source deltas; complete Messenger transaction extraction and fenced Codex wake remain pending."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: codex/rt-messenger-separation-20261009
last_host: matormini
last_head_sow_repo: bce386c6a3ac7d5f7f51d7e85ae628b835d32ad4
last_head_work_repo: 0794dd024f306a1e8ddbd66dd6386ee1ebaa23c9
ledger:
  - claim: All 301 previously unmatched commits have a preserving ref and bounded disposition
    state: FINDING
    commit: zero-employee@8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85
    check: "inventory-verification-v1.json PASS: 301 unique rows, 251 patch bodies, 50 extra duplicate instances, category sum 301, JSON/CSV SHA sets equal, every row reachable from provider-verified archival tags."
  - claim: Two specific native CI source gaps are worth narrow ports
    state: FINDING
    commit: zero-employee@8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85
    check: "Protected source admission is 256 MiB versus shared host 1 GiB; both native base validators reject safe slash-containing refs. Source review only; new failing regressions and exact-head qualification NOT_RUN."
---

# ZEO-RT-SOW-75: unmatched patch salvage inventory

Created: 2026-10-09. Status: FINDING. Add-only after SOW74. Detailed disposition report, complete JSON/CSV inventory and verification: ../../recon/rt-unmatched-patches-20261009/report-v1.md.

## What the review establishes

All 301 previously patch-unmatched historical non-merge commits are individually catalogued against main8ab0e44c. They contain 251 stable patch bodies and 50 additional duplicate instances. Primary dispositions sum exactly to301:32complete final-state blob identities,22changed-function identity rows,8manually reviewed successors,147evolved-source retention rows,78historical-records rows,10owner-review candidates,2confirmed source gaps and2superseded policies. Identity counts across categories overlap and are not added. Of2133identified changed Go function instances,1449are token-identical to current same-package functions; all tracked non-vendor Go packages, including contracts, were indexed in the corrected v2 comparison. This is source evidence, not a fresh behavioural PASS.

Two narrow Runtime candidates are retained for ports:4b9e0f84e4dc shared native source bound and21d4087d237c safe slash-containing short base refs. The protected controller's256MiB ceiling disagrees with the host/shared1GiB bound; the validators reject legitimate stacked bases. Current request/expiry/digest/ownership/ref refusals must survive a port. Boundary/framing and request-identity regressions need no GiB allocation. No source edit, failing-regression execution or new gate was performed during the review; any resulting changed head requires fresh shared-lock qualification and the trusted publisher, with protected installation/capacity/deployment excluded.

## Preservation and owner coordination

All14archive tags were provider-read again, every reviewed commit maps to a containing tag, and all444outside-main commits remain reachable. Remote Runtime still has only main8ab0e44c; clean working0794dd02has exactly the same tree. Original backups, recovery metadata, dirty snapshots and retained evidence remain intact. Earlier independent restoration/full strict fsck and24dirty-file hash checks stay historical preservation evidence.

Pomar receives msg-zeo-rt-rt-archive-301-pomar-20261009 asking whether the old server candidate-to-Pomar executor is still required. Four commits preserve executor wiring, same-attempt recovery, signed-result/log tamper controls, commit-reach refusal and client-contract evolution. Current signed-result client existence is not executor invocation. Restore no route merely because the archive has code; no live attempt, owner socket call or login requested.

App receives msg-zeo-rt-rt-archive-301-app-20261009 asking for current source/test anchors for corrupt-model-before-loader, helper isolation and owned APFS installer alias controls. Six owner candidates include two unfinished inference prototype copies, two installer patches, the venue workflow and staging hygiene. Model weights/signing are absent; the prototype is not a release. No retired App tree or binary is returned to Runtime.

LEDGER receives msg-zeo-rt-rt-archive-301-ledger-20261009 and answers ans_6976aed39ecebf34: documentary lineage stays intact, add-only integration, queue SOW75 when its records head arrives, in integration10 if not yet built. That is an integration intention, not an observed main merge. Historical packet/log/script contents were not re-inspected or copied; metadata is retained under exact tags. Canonical documentary successors require bounded sanitisation rather than replay of expired grants.

## Avoided regressions and limits

The old doctrine resolver moved to shared physicalpath; provider custody projections are exported and fenced; pre-supervision absence checks were split to keep external observation bounded; checkpoint recovery_root/schema-count intent survives; envelope/poll/batch controls have Go successors. The report records current paths and test intentions. Restoring the old second-transient-failure hold would violate current R-28a/R-29a, and restoring four-worker configuration would exceed the current two-worker shared route. Those policies remain historical.

The147evolved rows and22function-identity rows retain individual current-source evidence, not a blanket claim of full hunk equivalence. Types/globals/removals/non-Go changes and actual behaviour need bounded review before any proposed port. Name presence never proves execution. No historical gate is stretched over main or a future port. No merge, deployment, protected install/restart, runtime admission, credential-store access or archival private-content publication occurred. Runtime state/fences/resources remain Runtime; communication transactions remain assigned to Messenger. Complete transaction extraction and fenced Codex wake remain pending alongside the two bounded salvage ports.

All decisions and requests in this review are recorded here and in the linked inventory: yes.
