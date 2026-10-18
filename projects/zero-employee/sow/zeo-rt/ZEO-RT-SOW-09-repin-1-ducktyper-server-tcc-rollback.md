---
sow: zeo-rt
rev: i
n: 9
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: h
requested_by: "operator 2026-09-23 ~17:41Z, item 1: finish re-pin 1; if the DuckTyper server rolled back, diagnose read-only, file a FINDING, and prepare a one-job retry script for the operator to run while watching the screen"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: ff99288f
last_head_work_repo: 675f265c
issue_first: true
next_three_acts:
  - "operator runs /Volumes/ZeoWork/tmp/zeo-rt/repin-1/repin-1-ducktyper-server-v1.sh (sha256 8115252f) while watching the screen"
  - "ZEO-RT verifies re-pin 1 live acceptance (worker tunnels at 15 min) and files it"
  - "item 3: a stable code-signing identity so that a Removable Volumes grant survives new builds (proved with two builds) before re-pin 2"
ledger:
  - claim: repin-1-v2-three-pass-ducktyper-server-rolled-back
    state: FINDING
    commit: ff99288f
    check: "runs/20260923T171758Z/repin-1.log: RESULT org worker, org controller, DuckTyper worker PASS; DuckTyper server ROLLED-BACK (not healthy within 1200s), restored 17:41:01Z pid 63415 on its previous program; plist sha256 9a61f7a5 back in place; no hold"
  - claim: blocked-in-first-open-on-external-volume
    state: FINDING
    commit: ff99288f
    check: "new server pid 51507 wrote nothing 17:19:42Z-17:39:50Z; lsof showed no file, socket or lock on /Volumes/ZeoWork; sample 17:23Z shows a thread in open() for the whole sample; on cancel it printed phase=cycle duration=1207.806s and phase=discover duration=0.000s, so it was blocked before discovery, in the tick's first reads of the policy and plan on /Volumes/ZeoWork"
  - claim: grant-is-pinned-to-cdhash
    state: FINDING
    commit: ff99288f
    check: "TCC.db (read-only): kTCCServiceSystemPolicyRemovableVolumes for .../zeo-standing-main-e0892043-20260923/zeo-darwin-arm64, auth_value 2, last_modified 2026-09-23 17:39:50; its csreq decodes to cdhash H\"d90a6a06…\"; codesign: Identifier=a.out, Signature=adhoc, flags adhoc,linker-signed, no team"
---

# ZEO-RT-SOW-09: re-pin 1, DuckTyper server rolled back on a macOS volume-access prompt

## Result of the v2 run (operator, 17:17:58Z)

| job | result |
|---|---|
| org worker v3 | PASS: enabled 17:18:06Z (`phase=worker.enable outcome=ok`) |
| org controller | PASS: first cycle 17:18:54Z, `candidates=2 passed=1 blocked=1 outcome=ok`, 13.6 s |
| DuckTyper worker | PASS: enabled 17:19:08Z |
| DuckTyper server | **ROLLED-BACK**: no cycle within 1200 s. The previous plist and program were restored at 17:41:01Z and run healthy (pid 63415, no hold) |

Three of the four jobs now run binary `e98daa88…` (e0892043) with `KeepAlive: true`. The DuckTyper
server runs its previous binary `c1894690…` with its previous plist.

## Why the DuckTyper server hung (read-only diagnosis)

1. **It was stuck in `open()`.** From 17:19:42Z the new server wrote nothing. `lsof` showed no
   file, socket, lock or kqueue on the external volume. A native `sample` at 17:23Z showed one
   thread inside `open()` for the whole sample. A blocking `open()` ignores Go context deadlines, so
   R-27a's 2-minute discovery deadline could not fire. This is a gap: a phase deadline cannot bound
   a blocking system call.
2. **It was stuck before discovery.** When the script booted the job out at 17:39:50Z, the process
   printed `phase=cycle … duration=1207.806s` and `phase=discover … duration=0.000s
   outcome=context_canceled`. The first cycle had been open for 20 minutes, and discovery only began
   at cancellation. So the block was in the tick's first reads: the policy and the plan, both on
   `/Volumes/ZeoWork`.
3. **The cause was the macOS Removable Volumes permission (TCC).**
   - This is the only one of the four jobs whose runtime root is on an external volume.
   - The operator allowed a `zeo-darwin-arm64` prompt on the Mac mini's screen. TCC.db records the
     grant for the new binary with `last_modified 2026-09-23 17:39:50`: the same second the rollback
     stopped the job.
   - The old DuckTyper binaries hold grants dated 02:25Z.
4. **Why preflight did not catch it.** Preflight's `ci local list` over the same store succeeded,
   because a binary started from a terminal is judged by the terminal's own access. The launchd job
   is judged by its own binary.
5. **The grant is pinned to the build, not the path or name.**
   - The binaries are ad-hoc, linker-signed (`Identifier=a.out`, no team). TCC stored the code
     requirement `cdhash H"d90a6a06…"`, which matches exactly one build.
   - Every new build therefore prompts again, wherever it lives. This is the operator's item 3,
     confirmed from the database.

## Retry (prepared, not run)

`/Volumes/ZeoWork/tmp/zeo-rt/repin-1/repin-1-ducktyper-server-v1.sh`, sha256 `8115252f…`.

- **What it is:** v2 with its job list reduced to the DuckTyper server and a header explaining why.
  Preflight, health check, rollback and RESULT lines are unchanged.
- **Tested:**
  - live preflight PASSED at 17:42:05Z;
  - sandbox: the pass case gives `PASS`, and a hold written by the new version gives
    `ROLLBACK-FAILED`.
- **Expected outcome:** the grant now covers this exact binary, so it should pass without a prompt.
  If a prompt appears anyway, answering it is the operator's call.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-09/`: the v2 run log, the process sample, the
server's progress lines, the Removable Volumes grant rows for `zeo-darwin-arm64` clients, the
decoded code requirements with `codesign` output, and the retry script. `SHA256SUMS` lists 6 files.
