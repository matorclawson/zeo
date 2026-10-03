---
sow: pomar
n: 9
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Council review corrections to the held permanent-service and gateway drafts"
requested_by: "operator directive 2026-10-03"
supersedes: POMAR-SOW-08-codex-recovery-and-guest-toolchain.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
branch: records/pomar
last_host: ENG-UK-0006
last_head_sow_repo: cdd8ca2ce6efceef7aa47f279985622e3b943d00
last_head_work_repo: cdd8ca2ce6efceef7aa47f279985622e3b943d00
issue_first: true
execution_model: AGENT
owner: Codex as rodbot on ENG-UK-0006
standdown_cause: GATE-CLOSED
standdown_ground: "The corrected drafts and isolated failure evidence are prepared for council issue 764; substantive clearance and actual host results remain required before permanent-service execution. Native acceptance separately awaits ZEO-RT's fixture."
next_three_acts:
  - "/Users/rodbot/zeo/bin/zgh issue view 764 --repo rodriveracom/org-zeroemployeeorg --comments; read review of the exact SOW-09 artifact hashes before any host action"
  - "git -C /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/pomar status --short; recheck recorded process ownership and the development socket before another authorized guest attempt"
  - "/Users/rodbot/zeo/bin/zgh api repos/rodriveracom/zero-employee/contents/testdata; locate the published ZEO-RT native fixture and reviewed commit without taking fixture ownership"
ledger:
  - claim: "Upgrade, CI account-baseline, inbox and public-file correction cases"
    state: PASSED
    commit: none
    check: "POMAR-SOW-09/operative-SHA256SUMS binds the corrected drafts; focused receipts show 23, 25, 18 and 18 passes with zero failures and the predecessor controls reproduce the reviewed defects"
  - claim: "Permanent-service clearance and host execution"
    state: HELD
    commit: none
    check: "Council 764 comment 5969669866 clears only CI-1 v5 source, with successful-upgrade prerequisite; corrected upgrade, CI-4 and gateway await review; installed daemon remains 968e3831"
  - claim: "Native-addon acceptance"
    state: HELD
    commit: none
    check: "SOW-08 compiler/header receipt is retained; fixture publication and lifecycle install, addon load and database operation remain outstanding with ZEO-RT"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-09: bounded response to the council's full-file review

This new recovery-time filing follows the operator's “the elders have spoken”
and council issue 764 comment 5969669866, posted at **13:33:55 UTC** on October 3.
The full comment is preserved in the accompanying evidence, separately from
predecessor observations. The council reconstructed and reviewed the original
three packets and cleared CI-1 v5 source, subject to a successful upgrade.
It held the other drafts for seven concrete corrections. It did not grant
host execution or permanent-service clearance.

Codex implemented those draft corrections in the recovered records workspace.
The public Pomar source remains clean at `f592f549a42b93d8b97b5c402016eabf8017300f`;
this phase changes private operator drafts and records, not the implementation.
The original source, linked worktree, original records, SOW chain and sealed
recovery backups remain preserved. The existing Codex-owned development manager
is distinct from `_pomar`'s permanent daemon; ownership/process readbacks are
included. No predecessor release is needed, and no old Claude is relaunched.

## 1. Corrections returned for review

The full focused packet is
`../../evidence/pomar/POMAR-SOW-09/REVIEW-20261003.md`. Exact operative bytes,
SHA-256 checksums, predecessor diffs, test sources and outputs accompany it.

- `opP-v12.sh` qualifies launchd, process, `pgrep` and `lsof` probe status,
  keeps PID/start-time/executable/owner identity through final idle and stop,
  records missing-socket blind rollback before stopping, and verifies the
  temporary record's contents and root:wheel 0644 before replacement. It
  distinguishes pre-replacement, post-replacement and uncertain failures.
- `opCI4-v5.sh` calls the new `ci1-v5-readonly.sh` adapter before granting
  membership. The adapter copies/hash-checks the unchanged cleared CI-1 v5
  source and extracts its baseline and final policy/access checks without
  entering creation code. Its password sentinel, primary-group record,
  home symlink/ACL, effective-group allowlist and sudo checks have one source.
  CI-4's unreadable/missing SSH access-group refusal remains.
- `pomar-inbox-v2` requires durable request/operation IDs before sending,
  retains recoverable start evidence after storage failure, checks required
  writes, serializes commands sharing one state directory and emits fixed
  diagnostic codes instead of remote stderr substrings. The boundary canary
  is present. A stale lock requires owner/process inspection, never automatic
  reaping; no wake mechanism or gateway session is activated here.
- `opGK-v3.sh` reads and validates regular non-symlink public files as rodbot,
  prints only validated Ed25519 fields/fingerprints, and applies that boundary
  to public-half reporting and retirement. Local retirement still requires
  separate gateway-owner revocation and operator session release.

## 2. Verification and limits

The focused corrected suites pass **84 cases**: upgrade/record/blind rollback
23, CI baseline 25, inbox 18, and public-file/retirement 18. Running the same
cases against the reviewed predecessor drafts produces respectively 16, 14,
10 and 11 failures. Those are expected negative controls. Each operative and
test file also passes its own Bash syntax check. The retained broader upgrade
regression receipt covers whole synthetic install, check, measure, reboot
readback, upgrade/rollback and recovery paths.

All account, service, SSH, process-inspection and ownership commands in these
tests are stubbed. Only synthetic fixture files and test-owned listener/sleep
children are changed or cleaned up. No operative draft is executed on the
real host. Initial harness failures are retained and explained in the packet;
they are excluded from passing claims. This document is linted using Go in the
already-owned development guest; its result, pins and result-bound log are
retained alongside the tests.

## 3. Gates and handoff

The target remains **`72f4b4fe4ea3a311ad6910bf97f0547e664bfe24`**. The adopted
order remains **substantive review → corrected upgrade → CI-1 v5 → corrected
CI-4 → first real publication**. The updated version names identify new bytes;
they do not change that sequence or permit execution of held scripts. CI-1
v5 is unchanged at SHA-256
`ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64`.
ZEO-RT retains both CI-1 and native-fixture ownership.

The r25 receipt has resolved guest Python's compatibility with R-32e. The
successful SOW-08 C++20/local Node-header toolchain check is preserved. Native
acceptance still needs the published named fixture, locked dependencies,
lifecycle scripts enabled, compilation against local headers without external
downloads, addon loading and the database operation. Nothing here completes it.

rodbot, the build account and administrator separation remains intact. The
permanent daemon, CI admission, per-host capacity plan, Linux rendering scope,
historical conditional forecasts and October 11 bridge decision are unchanged.
Standalone-product and inside-Pomar Codex support discussions remain strategic.

The local records commit and a new private checkpoint preserve this filing;
no push or merge is performed. ZEO-LEDGER owns integration. The council receives
the actual revised bytes, focused diffs and failure receipts in issue 764,
with byte-verified readback, rather than another summary-only transfer.
