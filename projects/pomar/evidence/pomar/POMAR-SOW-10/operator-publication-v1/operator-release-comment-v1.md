# POMAR: cleared operator sequence released

The [15:11:25 UTC council clearance](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970443809) is recorded. All six released files match the cleared hashes. Source review is resolved; actual operator host receipts remain pending.

<details>
<summary>Operator run line — ENG-UK-0006, as riverar</summary>

This verifies the pinned manifest and all six artifacts, then executes **v12 upgrade → CI-1 v5 → CI-4 v5 grant**, advancing only after exit 0. v12 includes its readbacks and concurrency measurement. A failed step stops the chain; return its actual log. A successful step needs no additional council review. The unchanged target is `72f4b4fe4ea3a311ad6910bf97f0547e664bfe24`.

```bash
/usr/bin/sudo /bin/bash --noprofile --norc -c '
  [ "${SUDO_USER:-}" = riverar ] || { echo "Run as riverar with sudo"; exit 1; }
  cd "/Users/rodbot/zeo/code/pomar-recovery-20261003/operator-release-20261003" || exit 1
  [ "$(/usr/bin/shasum -a 256 SHA256SUMS)" = "26412f0515f8c4f9c544739fa7a648a9eeff27f64d8c3abcab616bc92c7f57eb  SHA256SUMS" ] || exit 1
  /usr/bin/shasum -a 256 -c SHA256SUMS || exit 1
  /bin/bash --noprofile --norc ./opP-v12.sh upgrade &&
  /bin/bash --noprofile --norc ./zci1-account-v5.sh &&
  /bin/bash --noprofile --norc ./opCI4-v5.sh grant
'
```

The private release directory keeps CI-4 and its two companion files together. Codex has not run this sudo line or changed the permanent service/account state. Development guest jobs are held idle for the operator measurement. ZEO-RT retains its first publication after CI-4 and owns CI-1/fixture integration. No gateway/key action is included.

</details>

<details>
<summary>Verified release hashes and idle handoff</summary>

Manifest SHA-256: `26412f0515f8c4f9c544739fa7a648a9eeff27f64d8c3abcab616bc92c7f57eb`.

```text
8544671b443f58a41fbbd72025b489dab6cdeaabec2f90dc5f142fa21103f109  opP-v12.sh
89bf2d53b215964dc996827b5d2be870c3fdf63b2c8c1c75965cbf75c8eb3e03  opCI4-v5.sh
e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd  ci1-v5-readonly.sh
a0afdfe1e8fea90f0a0fc27187c5f8b03d34c0e173fe4e389ca1caba6ea41bbc  opGK-v3.sh
c0d59f5857f3c87ec1760d1d0eba7f46cd65685d93c305a81c427436f35f349c  pomar-inbox-v2
ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64  zci1-account-v5.sh
```

Both managers report live 0; development VM orphans are empty. Permanent PID 601 remains at installed 968e3831; development PID 85286 retains its recorded owner/start time. zeo-ci is absent. Source remains clean at f592f549. No development guest will be started during permanent-service measurement.

SOW-10 guest Go self-lint exited 0 at 15:22:21.139546 UTC, PASS with no findings. Result-bound unsigned development log SHA-256: `305e35fbd17da9a947aaed199a6ec0c98f83a62dda84274e7da0d67894eca6e9`. Local filing commit: `024ca20ef089307025593d014453d2e6cd50e1ac`; no push/merge.

The gateway remains subject to committed-contract replay, D1/forced-command prerequisites, deployed seat binding, forwarding/PTY restrictions and revocation verification. Native acceptance awaits the published fixture and lifecycle install/local-header/load/database proof. Records integration remains ZEO-LEDGER-owned. No repinning, new product scope or forecast is introduced.

</details>

<details>
<summary>Full additions-only SOW-10</summary>

````markdown
---
sow: pomar
n: 10
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Council clearance received and the hash-checked operator sequence released"
requested_by: "operator directive 2026-10-03"
supersedes: POMAR-SOW-09-council-review-corrections.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
branch: records/pomar
last_host: ENG-UK-0006
last_head_sow_repo: 4bc74956e10575ba692b248037581a45648153dd
last_head_work_repo: 4bc74956e10575ba692b248037581a45648153dd
issue_first: true
execution_model: OPERATOR
owner: "Codex as rodbot prepares and records; riverar executes the cleared host sequence"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Source-review clearance is received. The verified run line is released for riverar on ENG-UK-0006; actual upgrade, CI-1 and CI-4 host results have not been observed. ZEO-RT owns the subsequent publication."
next_three_acts:
  - "cat /Users/rodbot/zeo/code/pomar-recovery-20261003/operator-release-20261003/operator-run-line-v1.txt; riverar executes that cleared conditional sequence on ENG-UK-0006"
  - "ls -t /Users/Shared/zeo-prep/pomar-opP-upgrade-*.log /Users/Shared/zeo-prep/pomar-opCI4-grant-*.log; retain actual host receipts and bind their hashes before claiming host success"
  - "/Users/rodbot/zeo/bin/zgh issue view 764 --repo rodriveracom/org-zeroemployeeorg --comments; return concrete failed-step evidence if a prerequisite changes, otherwise hand successful CI receipts to ZEO-RT for its first publication"
ledger:
  - claim: "Council clearance of corrected upgrade, CI-4 and companion baseline"
    state: PASSED
    commit: "records@11a94ec29574d01e95c300b676c4ef314e313b79"
    check: "Issue 764 comment 5970443809, 2026-10-03T15:11:25Z: verified hashes, 59 independently rerun focused passes, 106 supplied passes inspected; operator sequence cleared at unchanged 72f4b4fe"
  - claim: "Verified operator release bundle and conditional run line"
    state: PASSED
    commit: none
    check: "All six copied artifacts pass the cleared SHA256SUMS; manifest SHA-256 26412f0515f8c4f9c544739fa7a648a9eeff27f64d8c3abcab616bc92c7f57eb; run line checks that manifest and all artifacts before executing v12 then CI-1 v5 then CI-4 v5 on success only"
  - claim: "Actual permanent upgrade, CI account and control-socket grant"
    state: HELD
    commit: none
    check: "Read-only preflight still shows installed 968e3831, permanent PID 601/live 0, development PID 85286/live 0/orphans empty, and no zeo-ci directory record; no operative script run by Codex"
  - claim: "Gateway connected proof and native-addon acceptance"
    state: HELD
    commit: none
    check: "Gateway source is cleared but contract replay/deployed binding prerequisites remain; native acceptance still awaits ZEO-RT's published fixture and actual lifecycle install/load/database proof"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-10: review gate closed, operator host sequence released

This is a new filing following the operator's “the elders have spoken” and
[council comment 5970443809](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970443809),
posted at **15:11:25 UTC** on October 3. The council closed all seven findings.
The source-review hold recorded in SOW-09 is now resolved; this filing is held
only for the actual operator-run host results and separate proof prerequisites.
No previous SOW, script, checkpoint or source worktree is rewritten.

## 1. Exact clearance

The council verified the extracted files against their declared hashes,
reviewed changes and syntax, and independently reran 59 focused cases with a
test-only BSD-to-GNU stat adaptation. All 59 passed. It inspected the other
106 supplied CI-4 and whole-upgrade passes without independently rerunning them
or performing a Mac host action.

The cleared bytes are:

| Artifact | SHA-256 |
|---|---|
| opP-v12.sh | 8544671b443f58a41fbbd72025b489dab6cdeaabec2f90dc5f142fa21103f109 |
| zci1-account-v5.sh | ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64 |
| opCI4-v5.sh | 89bf2d53b215964dc996827b5d2be870c3fdf63b2c8c1c75965cbf75c8eb3e03 |
| ci1-v5-readonly.sh | e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd |
| opGK-v3.sh | a0afdfe1e8fea90f0a0fc27187c5f8b03d34c0e173fe4e389ca1caba6ea41bbc |
| pomar-inbox-v2 | c0d59f5857f3c87ec1760d1d0eba7f46cd65685d93c305a81c427436f35f349c |

v12's planned upgrade and associated rollback are cleared. CI-1's earlier
clearance remains conditional on the successful upgrade. CI-4 is cleared with
its two exact companion files. Gateway source is cleared, while its existing
deployment and connected-proof prerequisites remain. Key actions remain Rod's.

## 2. Prepared operator release

The private bundle is
`/Users/rodbot/zeo/code/pomar-recovery-20261003/operator-release-20261003`.
It contains unchanged copies of all six cleared artifacts and their manifest.
CI-4, `ci1-v5-readonly.sh` and the unchanged `zci1-account-v5.sh` stay together.
The prepared `operator-run-line-v1.txt` is also retained in this filing's evidence.

The line runs as **riverar through sudo on ENG-UK-0006**. It checks SUDO_USER,
the manifest's exact SHA-256 and all six artifact hashes before invoking the
reviewed scripts. It executes **v12 upgrade → CI-1 v5 → CI-4 v5 grant** with
conditional chaining: a nonzero result prevents the next step. The v12 script
includes full readbacks and concurrency measurement; the next script starts
only if those checks succeed. The line was syntax checked, not executed.

The target remains **72f4b4fe4ea3a311ad6910bf97f0547e664bfe24**. It is not
repinned to the development head. A successful step needs no further council
review to advance through the cleared sequence. An actual failure or changed
prerequisite stops progression and returns concrete evidence. ZEO-RT still
owns its first publication after successful CI-4; this line does not publish.

This is the established operator process, not a request for a new approval
cycle. Codex remains rodbot and does not assume administrator identity, alter
accounts/permissions or execute the host sequence under the recovery charter.

## 3. Current readiness and coordination

Read-only recovery observations at **15:13:47 UTC** show ENG-UK-0006 as rodbot,
permanent `_pomar` PID 601 with its September 29 start time, and Codex's
development manager PID 85286 with its recorded October 3 start time. Both
report live 0; the development manager reports no VM orphans. The permanent
record remains pinned to 968e3831 and its control socket is `_pomar:pomarctl`
0660. `zeo-ci` remains absent; its creation has not been claimed.

The existing Go installation reports Go 1.27.0 darwin/arm64. The target commit
exists in the preserved source object store. Recovery storage and the reviewed
operator script's `/private/var/tmp` share the MacBook data filesystem, with
273 GiB available. No matormini volume path is borrowed. Original source and
private records remain preserved; the public continuation is clean at f592f549.

The mandatory SOW self-lint runs in the existing owned Go development guest
during preparation. Its result-bound receipt is retained. After that job ends,
Codex starts no further development guest during the operator's permanent-service
measurement. Final capacity/orphan receipts establish the idle handoff. The
development manager itself need not be restarted or signalled to release a run
line; no wake mechanism, session or actor admission is added.

## 4. Remaining boundaries

Gateway correction tests do not replace replay against ZEO-RT's committed
contract or deployed binding checks. D1/forced-command prerequisites, seat
binding, forwarding/PTY restrictions and revocation verification remain before
connected proof. Native-addon acceptance still needs ZEO-RT's published named
fixture, locked lifecycle install, local headers without external downloads,
addon load and database operation. The guest-Python question remains resolved.

Record integration stays with ZEO-LEDGER. No source/records push, merge, new
product work, production-rendering migration or revised delivery promise is
performed. Existing backups and historic forecast timestamps remain intact.
The clearance receipt, run line and current evidence are filed additions-only;
the council receives a compact collapsible release comment with the exact line.

````

</details>
