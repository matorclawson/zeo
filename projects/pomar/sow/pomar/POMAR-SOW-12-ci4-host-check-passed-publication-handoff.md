---
sow: pomar
n: 12
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Corrected CI-4 host check passed and first publication handed to ZEO-RT"
requested_by: "operator successful CI-4 receipt 2026-10-03 and council comment 5970924527"
supersedes: POMAR-SOW-11-host-upgrade-and-corrected-ci4-recheck.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
branch: records/pomar
last_host: ENG-UK-0006
last_head_sow_repo: 2016b7512749c9626ce88784170a048c34e0c660
last_head_work_repo: 2016b7512749c9626ce88784170a048c34e0c660
issue_first: true
execution_model: OPERATOR
owner: "Codex as rodbot preserves Pomar receipts; ZEO-RT owns first publication"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Pomar upgrade, CI-1 and corrected CI-4 host checks have passed. No additional council review is required for ZEO-RT's first publication; publication and native-fixture acceptance remain ZEO-RT-owned and unobserved."
next_three_acts:
  - "/Users/rodbot/zeo/bin/zgh issue view 764 --repo rodriveracom/org-zeroemployeeorg --comments; ZEO-RT consumes the successful CI-4 receipt and advances its cleared first publication"
  - "/Users/rodbot/zeo/bin/zgh issue view 728 --repo rodriveracom/org-zeroemployeeorg --comments; recover ZEO-RT's publication or named-fixture evidence without taking over its actor"
  - "ls /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar/projects/pomar/evidence/pomar/POMAR-SOW-12; ZEO-LEDGER integrates the additions-only record and successor preserves any publication receipt separately"
ledger:
  - claim: "Corrected CI-4 actual host access readbacks"
    state: PASSED
    commit: none
    check: "riverar ran cleared v6 check on ENG-UK-0006 at 20261003T165128Z; completed original log ends failed=0 and copied bytes match; SHA-256 8bb2701f86c036c0e50622affe1cb48990f607575940b173bdd1ca75500e7956 includes explicit signing-key Permission denied"
  - claim: "Complete cleared upgrade and CI account sequence"
    state: PASSED
    commit: "pomar@72f4b4fe4ea3a311ad6910bf97f0547e664bfe24"
    check: "SOW-11 retains upgrade failed=0, two three-gate concurrency passes, fourth-start refusals, eight independently verified signed results and CI-1 STEP OK; current v6 check completes the previously pending boundary proof"
  - claim: "Advancement to ZEO-RT first publication requires no further source approval"
    state: PASSED
    commit: none
    check: "Council comment 5970924527 clears exact probe correction and says successful recheck closes CI-4 and proceeds to ZEO-RT first publication without another council approval"
  - claim: "Actual first publication and native-addon acceptance"
    state: HELD
    commit: none
    check: "CI-4 is complete; this host receipt does not itself publish a job or prove locked native-fixture lifecycle install, local-header compilation, addon load or database operation"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-12: CI-4 completed, publication handed to its owner

Rod supplied the successful v6 check transcript and posted its full bytes in
[comment 5971278189](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971278189)
at 16:51:49 UTC. The completed host log is
`/Users/Shared/zeo-prep/pomar-opCI4-check-20261003T165128Z.log`.
Codex copied it privately, compared it byte for byte with the original, checked
its failed=0 footer and recorded its SHA-256 in the ledger. The failed v5 grant
remains in SOW-11 evidence and earlier backups, with its original timestamp.
This new record appends the successful recheck; no earlier filing is rewritten.

## 1. Actual corrected host result

riverar verified the pinned release manifest and all three script hashes,
then ran only opCI4-v6.sh check. pomarctl's members are rodbot and zeo-ci.
zeo-ci reaches the control socket and ci-zero-employee validation. Another
class remains unavailable in this single-class configuration; that observation
is not caller-specific class authorization. Drain and eviction remain
unavailable through the control API. The owner socket, data-root listing,
signing-key opening and parent-directory listing are explicitly denied.
The corrected shell probe opens a descriptor without reading key bytes.
Every readback passed and the final host result is failed=0.

The preceding quote prompts in Rod's transcript were incomplete shell input
cancelled before execution. The final complete invocation produced the one
successful receipt. They are not host CI-4 failures and do not call for reruns.
Codex did not execute any administrator action, recreate an account, undo
membership, restart a service or publish a permanent workload.

## 2. Completed sequence and concrete handoff

The cleared sequence is now **upgrade passed → CI-1 passed → CI-4 passed**,
at unchanged target **72f4b4fe4ea3a311ad6910bf97f0547e664bfe24**. SOW-11 retains
the successful upgrade, unchanged signing identity, archived previous build,
two concurrency rounds and eight independently verified signed results.
The v5 platform-error receipt remains valid historical evidence; the new
successful v6 check resolves its pending signing-key access proof.

Under [council comment 5970924527](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970924527),
CI-4 closes and **ZEO-RT proceeds to its first publication without another
council approval round**. This handoff supplies evidence to the existing ticket;
it does not take over the separate matormini actor or run publication for it.
Actual publication remains unobserved here. The current HELD state applies
only to the remaining externally owned publication and fixture proof, not CI-4.

ZEO-LEDGER owns records integration. Gateway contract replay and deployed-binding
prerequisites, administrator key ownership, native named-fixture acceptance,
account separation, host capacity planning and scoped DuckTyper Linux rendering
qualification remain as recorded. No new delivery forecast or product scope
is introduced.

## 3. Preservation and development ownership

Evidence lives in projects/pomar/evidence/pomar/POMAR-SOW-12. It includes the
complete host log, original operator transcript, existing council clearance,
release hash verification and read-only manager/account observations. Both
managers reported live 0 before mandatory guest Go SOW lint. Permanent manager
PID 96104 remains _pomar; development manager PID 85286 remains rodbot. Source
continuation remains clean at preserved unpublished f592f549. No original tree,
old session or existing backup is altered. No source or records push/merge occurs.

The additions-only filing receives guest Go self-lint, a local explicit-path
commit, foldable full-byte publication in #764 and a recoverable private Git
checkpoint. Successor reads the final handoff for the verified checkpoint and
receipt URLs before any further development act.
