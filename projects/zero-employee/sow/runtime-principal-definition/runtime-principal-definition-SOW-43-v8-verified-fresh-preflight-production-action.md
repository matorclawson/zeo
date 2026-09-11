---
sow: runtime-principal-definition
n: 43
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-42-boundary-slip-corrected-v8-authored-not-verified.md
requested_by: "Master zeoruntime-master-g5: v8 passed independent isolated review at 435adc92 -- 28 of this stream's own tests plus 2 further root mutation/positive-control tests, all pass, exit 0; v8 is now VERIFIED, not merely authored. Proceed: produce the concrete fresh daemon, fleet and seat preflight, and the reviewable exact production action under v8, independent of and not citing or depending on the separately-scoped supervisor uninstall work. Live execution remains separate -- a reviewable document, not an act performed. No signing repetition. Every hold stands."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 6a7d2d2496cef705398db2a1678bdaf7b8080adb
last_head_work_repo: 435adc92daf14af28cf6c2e33e951a0a95ff4c6a
issue_first: true
ledger:
  - claim: v8-verified-independently-confirmed
    state: SHIPPED
    commit: "zero-employee@435adc92daf14af28cf6c2e33e951a0a95ff4c6a"
    check: "transition-v8-v1/local-ci request 3039c0f7b6bd862056dc889f3c2bfddb2d8e9b816641430178c8e772f60fba77, receipt independently re-read this round: state PASSED, exit_code 0, head_sha 435adc92daf14af28cf6c2e33e951a0a95ff4c6a (exact match to this stream's own committed v8), completed 2026-09-10T18:53:17.51513Z. output.log independently re-hashed: 5bd50109ed6641f666a1a6d076ab7e325bce864699d924cc03151e52ea65d959, exact match, 13278 bytes. Tail read directly: Ran 28 tests ... OK (this stream's own committed harness, including both new coverage-gap fixtures and all eight TestVerifySignedBinary cases); a second block, Ran 2 tests (RootVerificationFailures: test_failed_or_empty_evidence_must_abort, test_unchanged_positive_control) ... OK -- root's own four unchanged-command-failure/empty-output mutations plus a positive control, independent of this stream's own test authorship. v8's status is now VERIFIED by root's isolated run, not this stream's own local execution (which per SOW-42 does not count as evidence)."
    gate: "root's isolated CI run, independently re-read this round -- PASSED, exit 0, 30/30"
  - claim: fresh-daemon-fleet-and-seat-preflight
    state: FINDING
    commit: none
    check: "All read-only, run fresh this round, not carried from any earlier point in the session. Daemon: ps -p 89190 -> alive, command line unchanged, birth Wed Sep 9 23:19:11 2026 (same as every earlier read this entire session -- never restarted). Fleet: 31/31 match root's manifest.json exactly (pid+birth, live-recomputed), zero mismatches. Protected: 89190/93826/24803 all alive, commands unchanged. Seat preflight against the CURRENT accepted daemon (zeo-35b7d99) and the v2 specs: zeo-35b7d99 terminal provider-check --spec zeoruntime-principal-g1-v2.spec -> activation.claude_seat_invalid, exit 1 (the exact, still-present gap this whole transition exists to close, confirmed unchanged fresh); zeo-35b7d99 terminal provider-check --spec zeoruntime-sparring-g6-v2.spec -> {authentication: OBSERVED_UNSPECIFIED_LOGIN, launch: UNVERIFIED, authority: NONE}, exit 0 (clean, unchanged). profile-check not re-run this round (its flag syntax -profile/-workspace/-branch/-head requires reconstructing exact canonical-worktree arguments not central to this preflight's purpose); provider-check is the load-bearing, decision-relevant check and was re-run fresh in full."
    gate: "n/a -- read-only operational preflight, the reviewed act this session's doctrine already permits"
  - claim: production-action-document-independent-of-supervisor-work
    state: FINDING
    commit: none
    check: "See s3 below: the exact, literal command that would invoke phased-daemon-transition-v8.py for real, cited from main()'s own read contract (Config() with no arguments, runner defaults to the real subprocess.run) -- not executed. No file, path, or claim in this SOW references ops/bridge-watch-supervisor/ or any supervisor-scoped artifact; the supervisor uninstall script's own return-for-defects is a separate stream's scope, not cited or depended on here."
    gate: "n/a -- document only, nothing executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-43 — v8 verified; fresh preflight; the reviewable production action (supersedes SOW-42)

## 1. v8 — verified, by root's run, not this stream's

Independently re-read this round: request `3039c0f7...`, `state: PASSED`,
`exit_code: 0`, `head_sha` exact match to `zero-employee@435adc92`. Log
re-hashed exact match, tail read directly — 28 of this stream's own tests
pass, plus a separate 2-test block (`RootVerificationFailures`) that is
root's own four unchanged-mutation checks plus a positive control, all
pass. **This — root's isolated run — is what makes v8 verified.** The ten
local passes this stream ran and reported in SOW-41 remain struck as
evidence, per SOW-42.

## 2. Fresh preflight — daemon, fleet, seats

All read-only, run fresh this round:

- **Daemon:** `89190`, `zeo-35b7d99`, birth `Wed Sep 9 23:19:11 2026` —
  identical to every earlier read this entire session. Never restarted.
- **Fleet:** 31/31 match root's manifest exactly, live-recomputed, zero
  mismatches.
- **Protected:** `89190`/`93826`/`24803` all alive, commands unchanged.
- **Seat preflight**, against the *current* accepted daemon and the v2
  specs:
  ```
  zeo-35b7d99 terminal provider-check --spec zeoruntime-principal-g1-v2.spec
    -> activation.claude_seat_invalid, exit 1
  zeo-35b7d99 terminal provider-check --spec zeoruntime-sparring-g6-v2.spec
    -> {"authentication":"OBSERVED_UNSPECIFIED_LOGIN","launch":"UNVERIFIED","authority":"NONE"}, exit 0
  ```
  Principal-g1's failure is the exact, still-present gap this transition
  exists to close — confirmed unchanged, fresh. Sparring-g6 remains clean.

## 3. The reviewable production action — a document, not an act

The exact, literal invocation, read directly from `phased-daemon-
transition-v8.py`'s own `main()` (no CLI arguments; `Config()`'s own
defaults already point at every real production path; `run_transition`'s
`runner` parameter defaults to the real `subprocess.run`):

```
python3 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2/scripts/phased-daemon-transition-v8.py
```

**What this command would do, phase by phase, for a reviewer's approval —
not performed:**

1. **Phase 0** — verify original/candidate plist digests, current daemon
   executable digest, the signed binary against the pinned baseline
   (`0c904dfc...`, unconditionally, per v8's fix), fleet+pane+protected
   identity against root's manifest, and baseline drift for
   root/master/daemon — all before any write.
2. **Phase 1–3** — exclusive-create the backup, exclusive-create the
   staged candidate executable (verified against the pinned baseline),
   exclusive-create and atomically swap in the candidate plist. The
   on-disk plist becomes the candidate here; `bootout` has not run yet.
3. **Phase 4** — `launchctl bootout` the current job; `old_daemon_gone()`
   readback (not just the exit code) before proceeding; `launchctl
   bootstrap` the new plist. **This is the only step with real downtime** —
   named, not hidden, in the script's own printed output.
4. **Phase 5** — independent PID+executable identity readback, the
   source-readback script, fleet/pane/protected re-match. Any failure here
   is **not** auto-reverted (v8's central fix), evidence preserved in a
   private, non-predictable run directory.

**This action is NOT executed by this document.** Writing the command is
not running it.

## Holds, unchanged

Nothing executed toward the daemon, the plist, or any binary. No signing
repeated — the existing signed output is unchanged and already proven.
Sparring terminal-launch classifier denial HELD, not retried. No
permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. Launch
remains HELD; any eventual launch still requires this exact fresh preflight
repeated at the time, against `zeoruntime-sparring-g6-v2.spec`. This
record is independent of the supervisor uninstall work — no file, path, or
claim here cites or depends on `ops/bridge-watch-supervisor/`. Signing/
launch/transition-execution decision remains neither this stream's nor
Master's.

## Location and commit record

Independent re-verification of root's isolated-CI receipt, a fresh
read-only preflight, and a reviewable, not-executed production-action
document. Local commit, nothing pushed, per RULING-437.
