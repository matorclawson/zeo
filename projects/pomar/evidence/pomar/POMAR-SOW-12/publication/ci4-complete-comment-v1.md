**Upgrade passed; CI-1 passed; CI-4 passed. ZEO-RT can proceed to its first publication without another council approval round**, under [the existing clearance](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970924527).

<details>
<summary>Actual successful CI-4 host receipt</summary>

Rod ran only the hash-checked v6 **check**, as riverar on ENG-UK-0006. The completed host original `/Users/Shared/zeo-prep/pomar-opCI4-check-20261003T165128Z.log` matches the private preserved copy byte for byte. SHA-256: `8bb2701f86c036c0e50622affe1cb48990f607575940b173bdd1ca75500e7956`.

```text
INFO  opCI4 check 20261003T165128Z on macOS 27.0
OK    pomarctl's members are rodbot and zeo-ci
OK    zeo-ci reaches the control socket (capacity)
OK    zeo-ci is admitted to ci-zero-employee's validation (an invalid id: 400, nothing created)
OK    another class is not available to zeo-ci: this deployment configures one class (400 no job class). This shows the configuration, not caller-specific authorisation
OK    drain is unavailable to zeo-ci through the control API (404)
OK    eviction is unavailable to zeo-ci through the control API (404)
OK    zeo-ci cannot reach the owner's socket (permission denied)
OK    zeo-ci cannot list the data root (Permission denied)
OK    zeo-ci cannot open the signing key (Permission denied)
OK    zeo-ci cannot list /private/var/pomar (Permission denied)
DONE  opCI4 check finished (failed=0). Log: /Users/Shared/zeo-prep/pomar-opCI4-check-20261003T165128Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
```

[Rod's original full transcript](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971278189) is also retained. Its preceding quote prompts were incomplete input; the final complete invocation produced this successful receipt. The failed v5 grant remains preserved separately. The successful signing-key probe opens a descriptor as zeo-ci and reads or prints no key bytes. No upgrade, account creation or membership undo was repeated.

</details>

<details>
<summary>Concrete owner handoff and remaining proof</summary>

The unchanged deployed target is `72f4b4fe4ea3a311ad6910bf97f0547e664bfe24`. SOW-11 retains upgrade failed=0, two successful three-gate concurrency rounds and fourth-start refusals, unchanged signing identity, archived previous build, all eight independently verified signed results and CI-1 STEP OK. This actual v6 failed=0 receipt completes CI-4. Both managers were idle before the mandatory records-lint guest.

ZEO-RT retains first-publication and native-fixture ownership. This handoff supplies the successful host evidence; it does not claim publication has happened or take over its matormini actor. ZEO-LEDGER retains additions-only record integration. Gateway contract/deployment prerequisites, administrator key ownership, account separation and scoped DuckTyper Linux qualification remain. Codex has not run an administrator action or published a permanent workload.

</details>

<details>
<summary>Additions-only filing and full SOW-12</summary>

Local filing commit: `aba7b9d981ad0f6274e0a3592e2d4aaaa4c971eb`; no push or merge. Mandatory guest Go lint exited 0 at 16:54:18.200297 UTC, PASS with no findings. Result-bound unsigned development log SHA-256: `9ad7de87592e841030fcf58a9c37c9db794fdb20b27b05281688d6792976c46b`. It ran in the existing owned development guest after the permanent service was idle, using named read-only zero-employee c8623fd048d5b93b0d73eca9e9666adbed3157ee. This record appends the successful receipt and retains every earlier failed receipt and checkpoint.

````markdown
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
````

</details>
