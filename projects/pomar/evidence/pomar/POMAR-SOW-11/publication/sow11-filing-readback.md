**Additions-only record filed locally; corrected CI-4 host check remains pending.** [Operator check line and full v6 bytes](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971015586) are already released under the council's exact clearance. No further approval is needed after a successful recheck.

<details>
<summary>Verified signed results and mandatory guest lint</summary>

Local records commit: `d4b3a25237b366e9a9a7d0f7348ae62c099b4d91`. No push or merge; ZEO-LEDGER owns integration. The new SOW was linted in the existing owned Go development guest after the permanent measurement ended, using named zero-employee c8623fd048d5b93b0d73eca9e9666adbed3157ee as read-only source. It exited 0 at 16:23:23.206849 UTC, PASS with no findings. Result-bound unsigned development log SHA-256: `968a7d6cfe02d51fa3d888d0e6a773e247f76f0a0a427deec07c8f731321d0e9`.

All eight public control-socket results independently verified against the unchanged public key and each exit code is 0:

```text
p-gate-154259 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-gate-155244 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c1-1-155728 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c1-2-155731 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c1-3-155733 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c2-1-160242 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c2-2-160245 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
p-c2-3-160248 result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
```

</details>

<details>
<summary>Full additions-only SOW-11</summary>

````markdown
---
sow: pomar
n: 11
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Host upgrade and CI-1 passed, corrected CI-4 recheck released"
requested_by: "operator directive 2026-10-03 and council comment 5970924527"
supersedes: POMAR-SOW-10-council-clearance-and-operator-release.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
branch: records/pomar
last_host: ENG-UK-0006
last_head_sow_repo: 322955d107dd8423e116da94f9b2daccdbf38432
last_head_work_repo: 322955d107dd8423e116da94f9b2daccdbf38432
issue_first: true
execution_model: OPERATOR
owner: "Codex as rodbot records and prepares; riverar runs the cleared check"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Upgrade and CI-1 passed. CI-4 membership was applied but its BSD head probe failed. Council cleared the exact open-only correction; six native fixture checks passed and the hash-checked check line is released. Actual host recheck remains pending."
next_three_acts:
  - "cat /Users/rodbot/zeo/code/pomar-recovery-20261003/operator-ci4-recheck-20261003/operator-check-line-v1.txt; riverar executes only the cleared CI-4 check"
  - "ls -t /Users/Shared/zeo-prep/pomar-opCI4-check-*.log; preserve the actual recheck receipt alongside the failed grant without replacing it"
  - "/Users/rodbot/zeo/bin/zgh issue view 764 --repo rodriveracom/org-zeroemployeeorg --comments; successful CI-4 passes to ZEO-RT for first publication without another council approval"
ledger:
  - claim: "Permanent upgrade to the unchanged target and two concurrency rounds"
    state: PASSED
    commit: "pomar@72f4b4fe4ea3a311ad6910bf97f0547e664bfe24"
    check: "Completed host upgrade log SHA-256 392c2b2148d13b5194cc68088ba3d6491d41609a5b1857cce9423dfc5d0453c6 ends failed=0; three gates exited 0 twice and each fourth submission was refused; all eight preserved signed results independently verify against the unchanged public key"
  - claim: "CI-1 account creation and restrictions"
    state: PASSED
    commit: none
    check: "Operator transcript comment 5970907355 contains STEP CI-1 OK; conditional sequence advanced to CI-4, whose hash-pinned read-only CI-1 baseline also passed"
  - claim: "CI-4 control membership and complete access-boundary verification"
    state: HELD
    commit: none
    check: "Grant log SHA-256 d850a711bbc6d01b4ce70d9d7acf009e4f9bd8493838e02a29b9b2f4cd8fe8ae records membership added and failed=1 because head rejects byte count 0; no permission conclusion follows from that failure"
  - claim: "Council-cleared exact correction and native macOS probe qualification"
    state: PASSED
    commit: none
    check: "Council comment 5970924527 clears exec descriptor 3 correction; v6 SHA-256 92af549406208e0ce89ee7df4dde90bca857d686fa0270144a41d35c91863a95; six native synthetic fixture checks pass, three scripts and conditional check line pass bash syntax checks"
  - claim: "Actual corrected CI-4 check and ZEO-RT publication"
    state: HELD
    commit: none
    check: "Check line released in comment 5971015586; no corrected host receipt observed at filing; ZEO-RT owns first publication after successful recheck"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-11: successful upgrade, partial CI-4, exact corrected recheck

This is an additions-only recovery observation, following SOW-10. Rod's
[full operator transcript](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970907355)
was posted at 16:08:20 UTC. The
[council's correction clearance](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970924527)
followed at 16:10:24 UTC. Neither source review nor successful upgrade needs to
be repeated. Original source, records, operator scripts and failed receipts
remain preserved. These are October 3 host observations, not predecessor facts
or reconstructed contemporaneous filings.

## 1. Actual host results

riverar executed the released hash-pinned conditional sequence through sudo.
The upgrade completed at 16:08:00 UTC with failed=0, target
**72f4b4fe4ea3a311ad6910bf97f0547e664bfe24**. The old 968e3831 build was archived;
the previous hashes and archive remain in the install record. The signing key
identity stayed **bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0**.
Pre/post-upgrade gates and their signed-result/tampering readbacks passed.
Both concurrency rounds ran three gates successfully and refused a fourth.

Codex independently fetched all eight signed results through the public control
socket, verified every signature against the public key and checked exit code 0.
These include two gate runs and six concurrency jobs. No private key was read.
Completed upgrade and grant logs were copied privately and compared byte for
byte against their finished host originals. Their hashes appear in the ledger.

CI-1 created zeo-ci uid/gid 460, hidden, shell /usr/bin/false, private 0700 home,
with the specified group, sudo and home-access restrictions. STEP CI-1 OK is
present in Rod's transcript, and CI-4 revalidated the exact pinned read-only
baseline. CI-1 has no separate tee log; its original transcript is the receipt.

CI-4 then added zeo-ci to pomarctl. Its socket, validation, unavailable control
routes, owner-socket and directory-denial checks passed. The signing-key probe
used BSD head -c 0, which rejected the argument before testing file access.
The grant ended failed=1. This proves neither access nor denial. Membership
remains applied, and complete CI-4 verification and publication remain held.

## 2. Cleared correction and released check

The council explicitly cleared this replacement:

```bash
denied "open the signing key" /bin/sh -c 'exec 3<"$1"' sh "$DATA/keys/result-signing.key"
```

New opCI4-v6.sh changes only the version explanation and that probe. Shell
redirection opens descriptor 3 without consuming or printing any key bytes.
The existing denied helper, existence check and explicit diagnostic remain.
CI-1 source and adapter bytes are unchanged. No actual key was opened by Codex.

Six native macOS tests extracted the actual probe and classifier: readable
target fails the denial claim; mode-000 fixture gives real Permission denied;
successful open emits nothing; predecessor head reproduces its platform error;
missing target and unsupported utility fail classification. Initial harness
errexit stopped at the expected nonzero open before classification; its partial
output is retained. The corrected harness matches the operator script's
existing classification behavior, and all six checks pass. This qualification
uses only owned synthetic files, without sudo or changes to real accounts.
Three scripts and the released run line pass bash syntax checks.

Private release: /Users/rodbot/zeo/code/pomar-recovery-20261003/operator-ci4-recheck-20261003.
Manifest SHA-256: **ad43ead3e8383c622cbb4be5f1a9f1b4b0119eca3dd3f0e59cf592fe1f37a823**.

| Artifact | SHA-256 |
|---|---|
| opCI4-v6.sh | 92af549406208e0ce89ee7df4dde90bca857d686fa0270144a41d35c91863a95 |
| ci1-v5-readonly.sh | e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd |
| zci1-account-v5.sh | ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64 |

The [released check line and full bytes](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971015586)
verify the pinned manifest and all companions, then run only v6 check as
riverar through sudo. Do not repeat upgrade, recreate the account or undo
membership. Actual corrected receipt is pending. Successful readbacks close
CI-4 and pass to ZEO-RT's first publication without another council approval.
Any actual failure returns its concrete evidence. Ticket details are foldable.

## 3. Ownership, preservation and remaining scope

Permanent manager PID 96104 is _pomar, started 15:52:36 UTC. Owned development
manager PID 85286 remains rodbot, started 13:06:42 UTC. Both report live 0
after measurement. The development manager was kept idle throughout the host
measurement; mandatory guest Go SOW lint resumes only after that completed
receipt and idle check. Public source continuation remains preserved at
unpublished f592f549; no source or records push, merge or repinning occurs.
Codex does not execute the administrator check or admit a permanent workload.

Evidence is under projects/pomar/evidence/pomar/POMAR-SOW-11. This retains
full council/operator receipts, both host logs, install record, public signed
results, v6 diff/source/tests and release manifest/line. New private checkpoint
retains the full records Git object closure and metadata with verified restore.
Existing recovery backup and checkpoints remain intact; reproducible images
and caches are not copied. ZEO-LEDGER retains integration ownership.

Native addon proof awaits ZEO-RT's published fixture. Gateway contract/deployed
binding prerequisites, administrator key ownership, account separation and
per-host resource planning remain unchanged. Linux rendering qualification is
still scoped to DuckTyper's intended Pomar environment. No standalone-product
expansion, production rendering migration or revised delivery forecast occurs.
````

</details>
