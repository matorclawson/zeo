# Pomar council correction packet — part 7/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

Completed receipts and the additions-only SOW-09. All 165 corrected cases pass; predecessor failures are expected controls. Initial harness failures remain preserved locally and explained below. SOW self-lint passed inside the owned development guest.

### File: TEST-RESULTS-20261003.txt (2567 bytes; SHA-256 68a2999316b1c39dece1bd2dad0b9974941210f72426c0f7c5588c08dcbeaecd)

````text
Recovered-seat council corrections, 2026-10-03. No host-service execution.

Corrected actual-draft suites:
  upgrade-failure-tests-v2.out                  23 pass 0 fail
  ci4-baseline-tests-v1.out                     25 pass 0 fail
  inbox-failure-tests-v2.out                    18 pass 0 fail
  gateway-public-tests-v2.out                   18 pass 0 fail
  upgrade-integration-tests-v2.out             81 pass 0 fail
  Total                                      165 pass 0 fail
  syntax-v1.out                               10 individual Bash syntax passes

Same focused suites against the reviewed predecessors, expected nonzero exit:
  upgrade-failure-tests-against-v11.out          7 pass 16 fail
  ci4-baseline-tests-against-v4.out             11 pass 14 fail
  inbox-failure-tests-against-v1.out             8 pass 10 fail
  gateway-public-tests-against-v2-run2.out       7 pass 11 fail

The obsolete first broad-suite receipt has 31 passes/70 failures after its
absolute-path fixture socket exceeded macOS's Unix path limit. The corrected
fixture binds ctl.sock relative to its own run directory, beneath recovery/tmp.
The first gateway predecessor run was an invalid harness run: it required FIFO
release, then parsed a revised test file while still running. It is retained,
excluded and replaced by the completed run2 receipt. Failed logs are not rewritten.

All focused account/process/SSH/service/ownership tools are stubs. The broader
suite manages only synthetic test-owned listener/sleep children and fixtures.
No real account, permission, service, deploy-key or gateway action is performed.

SOW-09 mandatory self-lint:
  codex-sow09-lint-20261003
  source zero-employee c8623fd048d5b93b0d73eca9e9666adbed3157ee, named main,
  git bundle and read-only source; guest Go 1.27, implementation pomar f592f549.
  started 2026-10-03T14:42:52.52499Z; ended 2026-10-03T14:43:13.098967Z.
  state exited, exit_code 0, no host condition; PASS, findings [].
  result-bound output log 2519 bytes, not truncated, SHA-256
  ad41c02e782ddb6ca26f2fc49e7130ac8fa1b56d2cb7f9c8d13a40d210edb18f.
  This private development-manager result is unsigned; log content was checked
  against its recorded hash. No permanent-daemon authentication claim is made.

After checks: originals and source continuation remain clean; rodbot's owned
development manager PID 85286 retains its recorded start time and owner/socket,
live 0 and VM orphans []. Permanent _pomar PID 601 remains unchanged, live 0.
No Claude/zclaude/tmux development predecessor or writing descendants detected.

````

### File: POMAR-SOW-09-council-review-corrections.md (8084 bytes; SHA-256 ad981a0864d17ec1943675e14fc615a5cbc330d4057e82f61cda304143b567ea)

````markdown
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

````

### File: upgrade-failure-tests-v2.out (1245 bytes; SHA-256 b5e950fb1923cb4164a11469c5ce5f6d4f7258569b215e41b7a5de36b6f46a30)

````text
PASS  successful listener/no-sync inspection
PASS  missing PID cannot assert idle admission
PASS  launchctl partial failure cannot identify manager
PASS  pgrep error is not no match
PASS  lsof listener plus failure is not success
PASS  missing listener is unknown admission state
PASS  open connection blocks the stop window
PASS  failed process start-time probe blocks assertion
PASS  partial owner output with failure blocks assertion
PASS  PID replacement after idle prevents bootout
PASS  PID reuse after idle prevents bootout
PASS  same identified manager can be stopped in the stub
PASS  whole record replacement and clear succeed
PASS  chmod failure preserves original record bytes
PASS  chown failure preserves original record bytes
PASS  temporary metadata readback must pass before replacement
PASS  partial temporary stat output with failure cannot replace record
PASS  rename failing before replacement preserves original
PASS  post-replacement failure is reported as changed
PASS  partial post-replacement stat failure is reported as changed
PASS  rename completing then failing is reported as uncertain
PASS  missing socket writes blind record before bootout
PASS  blind record write failure prevents any stop
TOTAL pass=23 fail=0

````

### File: ci4-baseline-tests-v1.out (1178 bytes; SHA-256 ff408f4c83ceee41359c1a06c4af582ad7469bb17cad28670fecfda3b4767aad)

````text
PASS  complete pinned CI-1 v5 baseline permits synthetic grant
PASS  repeated grant revalidates without another edit
PASS  password sentinel changed: no grant
PASS  primary-group record changed: no grant
PASS  primary-group record absent: no grant
PASS  UID differs: no grant
PASS  login shell differs: no grant
PASS  home mode differs: no grant
PASS  home symlink: no grant
PASS  home ACL exists: no grant
PASS  home ACL inspection failed: no grant
PASS  effective group outside complete allowlist: no grant
PASS  sudo policy grants commands: no grant
PASS  sudo policy unknown: no grant
PASS  passwordless sudo probe succeeds: no grant
PASS  cannot run as CI account: no grant
PASS  CI account can list protected directory: no grant
PASS  listing inspection fails without denial: no grant
PASS  missing SSH access group remains fail-closed
PASS  failed sensitive-group probe remains fail-closed
PASS  sensitive-group membership remains refused
PASS  changed CI-1 source hash is rejected before baseline execution
PASS  check and undo retain qualified access readbacks
PASS  old daemon pin still refuses grant
PASS  missing drain state still refuses grant
TOTAL pass=25 fail=0

````

### File: inbox-failure-tests-v2.out (1046 bytes; SHA-256 68ed216d8a675be03b6178a9a98d46360c29e209ac3bc8e5c5510213dbd8ae93)

````text
PASS  start success persists generation and token
PASS  request-ID write failure sends nothing
PASS  token write failure retains reply, admission and request ID
PASS  start recovers retained reply without another SSH call
PASS  start recovers cleanup after an already committed matching token
PASS  conflicting held token blocks reply recovery without losing evidence
PASS  generation write failure cannot report success or commit token
PASS  operation-ID write failure sends nothing
PASS  admission write failure is not reported as kept
PASS  overlapping invocations cannot share replies or send twice
PASS  token crossing former 400-byte boundary never reaches diagnostics
PASS  gateway refusal stops immediately without retry
PASS  transport retry reuses durable request ID
PASS  successful answer reuses durable operation ID and exact body
PASS  secret-bearing body is refused before send
PASS  inbox stdout redacts held token
PASS  no secret appears in SSH process arguments
PASS  state directory/files remain 0700/0600
TOTAL pass=18 fail=0

````

### File: gateway-public-tests-v2.out (919 bytes; SHA-256 5731e381a834a5c0ab0e88637c1ee0b06a84bbc825a757f82bf45d962654c5b6)

````text
PASS  validated public fields/fingerprint omit untrusted comments
PASS  public bytes are read as rodbot
PASS  public symlink to private canary is refused
PASS  dangling public symlink is refused
PASS  public directory is refused
PASS  public FIFO is refused without reading it
PASS  substituted secret text never prints
PASS  multiline public file never prints
PASS  malformed public blob never prints
PASS  wrong-owner public file is refused
PASS  world-writable public file is refused
PASS  partial fingerprint output with failed status is refused
PASS  retire validates public bytes before moving either half
PASS  retire retains synthetic halves and reports only validated fingerprint
PASS  host pin uses the same validated public reader
PASS  host pin symlink never exposes target
PASS  substituted host-pin secret never prints
PASS  synthetic make/pin/show success retains public-only output
TOTAL pass=18 fail=0

````

### File: upgrade-failure-tests-against-v11.out (3061 bytes; SHA-256 6ac61514bc3cb746863ce5503747804edf7478563a81487390c6cbed79029cf8)

````text
PASS  successful listener/no-sync inspection
FAIL  missing PID cannot assert idle admission
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
FAIL  launchctl partial failure cannot identify manager
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
FAIL  pgrep error is not no match
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
FAIL  lsof listener plus failure is not success
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
PASS  missing listener is unknown admission state
PASS  open connection blocks the stop window
FAIL  failed process start-time probe blocks assertion
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
FAIL  partial owner output with failure blocks assertion
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
FAIL  PID replacement after idle prevents bootout
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
OK daemon stopped
FAIL  PID reuse after idle prevents bootout
OK no connection is open on the control socket: nothing can be admitted before the stop
OK no start is mid-admission: 0 s passed, and no mirror sync is running
OK daemon stopped
PASS  same identified manager can be stopped in the stub
PASS  whole record replacement and clear succeed
FAIL  chmod failure preserves original record bytes
FAIL the install record did not take probe (it is left as it was)
FAIL  chown failure preserves original record bytes
FAIL  temporary metadata readback must pass before replacement
FAIL  partial temporary stat output with failure cannot replace record
PASS  rename failing before replacement preserves original
FAIL  post-replacement failure is reported as changed
FAIL the install record did not take probe (it is left as it was)
FAIL  partial post-replacement stat failure is reported as changed
FAIL  rename completing then failing is reported as uncertain
FAIL the install record did not take probe (it is left as it was)
FAIL  missing socket writes blind record before bootout
INFO --- rollback to old, from /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/opP12-faults.T5QPlc/archive
OK check_ok, reboot_ok and concurrency cleared: the build is about to change
FAIL synthetic stop preceded blind record
FAIL bootout failed
PASS  blind record write failure prevents any stop
TOTAL pass=7 fail=16

````

### File: ci4-baseline-tests-against-v4.out (1179 bytes; SHA-256 47d52d019415c66bc4761e9f4b56654601de46af43ceb93dddf68d8a0c0d12f1)

````text
PASS  complete pinned CI-1 v5 baseline permits synthetic grant
PASS  repeated grant revalidates without another edit
FAIL  password sentinel changed: no grant
FAIL  primary-group record changed: no grant
FAIL  primary-group record absent: no grant
PASS  UID differs: no grant
PASS  login shell differs: no grant
PASS  home mode differs: no grant
FAIL  home symlink: no grant
FAIL  home ACL exists: no grant
FAIL  home ACL inspection failed: no grant
FAIL  effective group outside complete allowlist: no grant
FAIL  sudo policy grants commands: no grant
FAIL  sudo policy unknown: no grant
FAIL  passwordless sudo probe succeeds: no grant
FAIL  cannot run as CI account: no grant
FAIL  CI account can list protected directory: no grant
FAIL  listing inspection fails without denial: no grant
PASS  missing SSH access group remains fail-closed
PASS  failed sensitive-group probe remains fail-closed
PASS  sensitive-group membership remains refused
FAIL  changed CI-1 source hash is rejected before baseline execution
PASS  check and undo retain qualified access readbacks
PASS  old daemon pin still refuses grant
PASS  missing drain state still refuses grant
TOTAL pass=11 fail=14

````

### File: inbox-failure-tests-against-v1.out (1046 bytes; SHA-256 836640fbc0661908f8c575ef54a33587de99d57409d0ac20573915587e43f783)

````text
PASS  start success persists generation and token
FAIL  request-ID write failure sends nothing
FAIL  token write failure retains reply, admission and request ID
FAIL  start recovers retained reply without another SSH call
FAIL  start recovers cleanup after an already committed matching token
FAIL  conflicting held token blocks reply recovery without losing evidence
FAIL  generation write failure cannot report success or commit token
FAIL  operation-ID write failure sends nothing
FAIL  admission write failure is not reported as kept
FAIL  overlapping invocations cannot share replies or send twice
FAIL  token crossing former 400-byte boundary never reaches diagnostics
PASS  gateway refusal stops immediately without retry
PASS  transport retry reuses durable request ID
PASS  successful answer reuses durable operation ID and exact body
PASS  secret-bearing body is refused before send
PASS  inbox stdout redacts held token
PASS  no secret appears in SSH process arguments
PASS  state directory/files remain 0700/0600
TOTAL pass=8 fail=10

````

### File: gateway-public-tests-against-v2-run2.out (6901 bytes; SHA-256 972712e3902944794acf0cfcccf3126acedc8985812eaca5699a74125a04151a)

````text
FAIL  validated public fields/fingerprint omit untrusted comments
INFO  opGK show 20261003T143452Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143452Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  public bytes are read as rodbot
INFO  opGK show 20261003T143453Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143453Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
PASS  public symlink to private canary is refused
FAIL  dangling public symlink is refused
INFO  opGK show 20261003T143454Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143454Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
PASS  public directory is refused
FAIL  public FIFO is refused without reading it
INFO  opGK show 20261003T143454Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: 
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143454Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  substituted secret text never prints
INFO  opGK show 20261003T143454Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: 
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143454Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  multiline public file never prints
INFO  opGK show 20261003T143455Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143455Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  malformed public blob never prints
INFO  opGK show 20261003T143455Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: 
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143455Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
PASS  wrong-owner public file is refused
PASS  world-writable public file is refused
FAIL  partial fingerprint output with failed status is refused
INFO  opGK show 20261003T143456Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
INFO  no host pinned yet
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143456Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  retire validates public bytes before moving either half
INFO  opGK retire 20261003T143456Z on macOS synthetic-mac
OK    no key is at /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/home/.ssh/pomar-gateway_ed25519 any more: the client cannot use it
OK    kept aside as /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/home/.ssh/pomar-gateway_ed25519.retired-20261003T143456Z (rodbot, 0600; not read, not printed)
INFO  retired key fingerprint: 
INFO  LOCAL retirement only. Effective revocation: ZEO-RT removes or disables this fingerprint's line on the gateway, and the Operator revokes the live session; then POMAR verifies the retired key is refused (gateway-contract.md §7)
DONE  opGK retire finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-retire-20261003T143456Z.log. Say 'GK retire done' in the chat, or 'stuck at GK retire'.
PASS  retire retains synthetic halves and reports only validated fingerprint
PASS  host pin uses the same validated public reader
FAIL  host pin symlink never exposes target
INFO  opGK show 20261003T143457Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
FAIL  the host pin is rodbot 755, want 'rodbot 600'
INFO  pinned host: SECRET_CANARY_MUST_NEVER_BE_PUBLIC_20261003 
DONE  opGK show finished (failed=1). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143457Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
FAIL  substituted host-pin secret never prints
INFO  opGK show 20261003T143458Z on macOS synthetic-mac
OK    the private half is rodbot's, 0600 (not read, not printed)
INFO  public half: 
INFO  key fingerprint: SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
OK    the host pin is rodbot's, 0600
INFO  pinned host: SECRET_CANARY_MUST_NEVER_BE_PUBLIC_20261003 
DONE  opGK show finished (failed=0). Log: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/review-corrections-20261003-v1/test-tmp/gkv3-tests.Ve6CFq/prep/pomar-opGK-show-20261003T143458Z.log. Say 'GK show done' in the chat, or 'stuck at GK show'.
PASS  synthetic make/pin/show success retains public-only output
TOTAL pass=7 fail=11

````

### File: syntax-v1.out (315 bytes; SHA-256 7009bc886c6638e5b97812ba805510cabff6d031ce5c9373b1a4dc9c1f69c843)

````text
PASS syntax opP-v12.sh
PASS syntax opCI4-v5.sh
PASS syntax ci1-v5-readonly.sh
PASS syntax opGK-v3.sh
PASS syntax pomar-inbox-v2
PASS syntax upgrade-failure-tests.sh
PASS syntax inbox-failure-tests.sh
PASS syntax ci4-baseline-tests.sh
PASS syntax gateway-public-tests.sh
PASS syntax upgrade-integration-tests-v12.sh

````

### File: sow09-lint-output.log (2519 bytes; SHA-256 ad41c02e782ddb6ca26f2fc49e7130ac8fa1b56d2cb7f9c8d13a40d210edb18f)

````text
lint_start_utc=2026-10-03T14:42:53Z
uid=1000(pomar) gid=1000(pomar) groups=1000(pomar)
corpus_input_match=d479aafca2a75f3db1a89dc3b3ada8df4543cd74113243cf57e6c75a585d7157
go version go1.27.0 linux/arm64
go: downloading golang.org/x/sys v0.47.0
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading github.com/pelletier/go-toml/v2 v2.2.3
go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
go: downloading modernc.org/sqlite v1.57.0
go: downloading github.com/mattn/go-isatty v0.0.24
go: downloading github.com/google/uuid v1.6.0
go: downloading golang.org/x/text v0.14.0
go: downloading modernc.org/libc v1.74.4
go: downloading github.com/dustin/go-humanize v1.0.1
go: downloading modernc.org/mathutil v1.7.1
go: downloading modernc.org/memory v1.11.0
go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
zeo 0.13.0 (Go; c8623fd048d5b93b0d73eca9e9666adbed3157ee)
inbox_scope=preserved Pomar SOW chain only; current council read separately
INBOX: pomar
  ref: UNKNOWN (not a git repo - disk state cannot be attributed to any ref)
  COVERAGE: 8 documents, all readable
  0 truly open · 0 answered-by-ruling · 0 resolved · 0 by-supersession

OPEN (awaiting a ruling — nothing has closed these):
  (none)

ANSWERED-BY-RULING (cite it in your next SOW to close the loop):
  (none)

RESOLVED (closed by implementation/doctrine, verified resolver — not awaiting anything):
  (none)

RESOLVED-BY-SUPERSESSION (self-declared — sampled human audit, Sparring addition 2):
  (none)

OPEN QUESTIONS (per-file open_questions: rollup — RULING-268):
  (none)

BINDING RULINGS (bind you via `binds:` — asked or not; cite one in your next SOW to acknowledge):
  (none)
  ref: UNKNOWN (not a git repo - disk state cannot be attributed to any ref)
  stream      pomar
  project     pomar
  chain dir   /tmp/pomar-corpus/projects/pomar/sow/pomar
  files       8
  latest      POMAR-SOW-09-council-review-corrections.md
              n:9 rev:1 status:HELD
  YOUR NEXT   n: 10   supersedes: 9
  sow: field  pomar
  diary       (absent - create on first paid lesson)
  NOTE: derived from disk. A spawn message that disagrees with this is WRONG.
{
  "cannot_grade": 0,
  "failed": 0,
  "governance": [],
  "passed": 1,
  "reports": [
    {
      "path": "/tmp/pomar-corpus/projects/pomar/sow/pomar/POMAR-SOW-09-council-review-corrections.md",
      "status": "PASS",
      "genre": "sow",
      "findings": []
    }
  ],
  "skipped": 0
}
sow_lint=PASS
lint_end_utc=2026-10-03T14:43:12Z

````

### File: sow09-lint-result.json (2302 bytes; SHA-256 90776e0a9f971951d8dace3f51955d8388b6a9226029e12ad9c8876bb79a80cd)

````text
{"result":{"attempt":"codex-sow09-lint-20261003","class":{"concurrency":7,"disk_peak_bytes":3221225472,"log_cap_bytes":16777216,"measured":true,"memory_bytes":2147483648,"name":"ci","time_limit_s":1800,"vcpu":2,"vm_overhead_bytes":314572800},"command":["/bin/sh","/pomar/inputs/lint.sh"],"command_sha256":"334b258f74bbaf9ece7825ac4c541bc8f6176d3ce0b57b52d3b78fbefccee3c1","created":"2026-10-03T14:42:52.52499Z","ended":"2026-10-03T14:43:13.098967Z","env":{"GOPROXY":"http://127.0.0.1:7070","HOME":"/pomar/job","gid":1000,"uid":1000},"exit_code":0,"git":true,"host":"","host_bin_sha256":"12a836050afae3a79c9dbc26d208d933d3353571634315994b1a5aabe9f67bef","host_condition":"","image_arm64":"sha256:4220c5d84f685eb34a728d389bab47674b46f433b5218ae9a75a5fbd5e0be724","image_digest":"sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452","kernel_sha256":"fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d","mirror":"zero-employee","output_log":{"bytes":2519,"served_bytes":2519,"sha256":"ad41c02e782ddb6ca26f2fc49e7130ac8fa1b56d2cb7f9c8d13a40d210edb18f","truncated":false},"package_set":"e84c2b1a4e5326a92387c3cfcf6b61695edaea3c01cccc3f1a4cf1da0da6fca0","peaks":{"cpu_seconds":36.23,"disk_peak_bytes":735211520,"mem_peak_bytes":2097152000,"peak_cores":2.0371882981757117,"samples":9,"vm_pid":73344,"vm_start":"Sat Oct 3 15:42:52 2026"},"pomar_version":"f592f549a42b93d8b97b5c402016eabf8017300f","reach":{"head":"c8623fd048d5b93b0d73eca9e9666adbed3157ee","head_ref_count":6,"head_refs":["refs/heads/main d7589a71d05c85da9b16605b59a98e88311372ce","refs/pull/202/head 2140791368f8d32aac667771210fb20336dbbae6","refs/pull/203/head 7223156ae729e4d476c29aa2971dcca858285647","refs/pull/204/head 10f5f533e91c58fa3ef22d657284d3703e0ec4f0","refs/pull/205/head 8c9eabbfecbc441fecb75edd35fcc8d80239c43d","refs/pull/206/head 4bccac1d663d5b25187cee906823c6abed9570a3"]},"readonly_source":true,"reason":"","ref":"main","release_base":"main","repo":"https://github.com/rodriveracom/zero-employee.git","rootfs_sha256":"53531b4e9a6951766313f75d516da8e1d95339576694fcce17caa266a78beb14","schema":"pomar.result/v1","sha":"c8623fd048d5b93b0d73eca9e9666adbed3157ee","started_by_uid":503,"state":"exited","vminit_digest":"sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c"}}

````

### File: sow09-lint-pins.json (1147 bytes; SHA-256 32c4513d6be97a2e70a7670dd09746e6d62d50bb3da9583c2a7bfd43b2278a20)

````text
{"attempt":"codex-sow09-lint-20261003","class":{"concurrency":7,"disk_peak_bytes":3221225472,"log_cap_bytes":16777216,"measured":true,"memory_bytes":2147483648,"name":"ci","time_limit_s":1800,"vcpu":2,"vm_overhead_bytes":314572800},"pins":{"command_sha256":"334b258f74bbaf9ece7825ac4c541bc8f6176d3ce0b57b52d3b78fbefccee3c1","host_bin_sha256":"12a836050afae3a79c9dbc26d208d933d3353571634315994b1a5aabe9f67bef","image_arm64":"sha256:4220c5d84f685eb34a728d389bab47674b46f433b5218ae9a75a5fbd5e0be724","image_digest":"sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452","kernel_sha256":"fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d","package_set":"e84c2b1a4e5326a92387c3cfcf6b61695edaea3c01cccc3f1a4cf1da0da6fca0","pomar_version":"f592f549a42b93d8b97b5c402016eabf8017300f","rootfs_sha256":"53531b4e9a6951766313f75d516da8e1d95339576694fcce17caa266a78beb14","vminit_digest":"sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c"},"schema":"pomar.pins/v1","source":{"base":"main","git":true,"mirror":"zero-employee","readonly":true,"ref":"main","sha":"c8623fd048d5b93b0d73eca9e9666adbed3157ee"}}
````

### File: ownership-after.txt (985 bytes; SHA-256 c1da7ecdfb765b5b56087c15c5655dc47dcfddb7ffa364a85c2541c642a68184)

````text
observed_at=2026-10-03T14:45:04Z
_pomar   601 Tue Sep 29 22:17:07 2026     /usr/local/libexec/pomar/pomar
rodbot 85286 Sat Oct  3 14:06:42 2026     /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261003/bin/pomar
  601     1 _pomar           /usr/local/libexec/pomar/pomar
 3292     1 _pomar           /usr/sbin/distnoted
 3299     1 _pomar           /usr/libexec/lsd
 3300     1 _pomar           /usr/sbin/cfprefsd
 3303     1 _pomar           /usr/libexec/secd
85286 83405 rodbot           /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261003/bin/pomar
tree=/Users/rodbot/zeo/code/pomar
f592f549a42b93d8b97b5c402016eabf8017300f
tree=/Users/rodbot/zeo/code/org-pomar
a02a7a483becd43301c18ad85ffc040ef20ff574
tree=/Users/rodbot/zeo/tmp/pomar/wt-main-verify
968e38314590ab6aeba08c640eeb1a45853071ae
tree=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/pomar
f592f549a42b93d8b97b5c402016eabf8017300f
rodbot 600

````

### File: development-capacity-after.json (785 bytes; SHA-256 ff57f9e641f33d043bb6d1c00af8d5274e73eb9c8a250e7b59b196ca90608035)

````text
{
  "class": {
    "name": "ci",
    "vcpu": 2,
    "memory_bytes": 2147483648,
    "vm_overhead_bytes": 314572800,
    "disk_peak_bytes": 3221225472,
    "concurrency": 7,
    "measured": true,
    "time_limit_s": 1800,
    "log_cap_bytes": 16777216
  },
  "host": {
    "cpu_slots": 14,
    "memory_bytes": 42949672960
  },
  "space": {
    "used": 699336658944,
    "avail": 295325925376,
    "device": "/dev/disk3s5",
    "shared": true
  },
  "live": 0,
  "fits_idle": 7,
  "classes": [
    {
      "name": "ci",
      "vcpu": 2,
      "memory_bytes": 2147483648,
      "vm_overhead_bytes": 314572800,
      "disk_peak_bytes": 3221225472,
      "concurrency": 7,
      "measured": true,
      "time_limit_s": 1800,
      "log_cap_bytes": 16777216
    }
  ],
  "draining": false
}

````

### File: development-orphans-after.json (3 bytes; SHA-256 37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570)

````text
[]

````

### File: permanent-capacity-readonly.json (465 bytes; SHA-256 c138be0065afda4c609aaaa0ca2704abcfdd40957be98f04072c7be81e5c3e5d)

````text
{"class":{"name":"ci","vcpu":2,"memory_bytes":2147483648,"vm_overhead_bytes":314572800,"disk_peak_bytes":3221225472,"concurrency":7,"measured":true},"host":{"cpu_slots":14,"memory_bytes":42949672960},"space":{"used":699336675328,"avail":295325908992,"device":"/dev/disk3s5","shared":true},"live":0,"fits_idle":7,"classes":[{"name":"ci","vcpu":2,"memory_bytes":2147483648,"vm_overhead_bytes":314572800,"disk_peak_bytes":3221225472,"concurrency":7,"measured":true}]}

````

Please review the exact corrected bytes and failure evidence. CI-1 v5 source is already cleared; the other revised drafts remain held pending your substantive review. No product/forecast change is requested.
