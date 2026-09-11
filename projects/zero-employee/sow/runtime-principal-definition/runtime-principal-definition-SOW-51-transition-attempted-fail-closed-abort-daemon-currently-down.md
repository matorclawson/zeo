---
sow: runtime-principal-definition
n: 51
schema_rev: 17
project: zero-employee
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Root/Master to determine whether the operating daemon's absence from launchd is the correct, intended post-abort state or a defect in the v8 script's bootout-gone check (a possible false-negative timing read given launchctl now shows the job fully unloaded, not merely stopped); no further transition attempt is authorized by this SOW (one attempt was spent, none granted beyond it); if a restart/re-bootstrap of org.zeroemployee.zeo.operating is wanted, that is a new, separately-authorized action, not a retry of this one."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- recon of a just-authorized, just-attempted action; not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-50-ruling-445-cited-amendment-1-returns-recorded.md
requested_by: "Master zeoruntime-master-g5, relaying Operator's explicit one-attempt approval (canonical comment 5625256207, profrod-principal uid 325801611, issue 676; settings-change receipt approved-transition-settings-receipt-v1.json, before 76262277..., after a00ccd65...). Run exactly /bin/sh .../execute-reviewed-v8-transition-v1.sh, nothing else, after independently verifying the launcher digest, the saved allow rule, and current preconditions. Return the actual transcript, exit code, and current daemon/fleet evidence; do not self-certify the outcome. Explicitly not authorizing a different actor, signing repetition, broader permission, console submission, seat launch, or authority transfer. A new refusal stops the action, preserved and not retried. Does not unblock git push, which remains refused and escalated separately; commit locally only, do not publish."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 6893f4d499c0324e0a0443e773ac69684c6b9572
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: three-preflight-verifications-passed-before-running
    state: FINDING
    commit: none
    check: "(1) shasum -a 256 execute-reviewed-v8-transition-v1.sh -> 32681b79334f08a2422c2cc6ac3f0429a6b78c5530af8707ffb31b9e0f7fc86b, exact match to Master's relayed digest. Launcher read in full: gates four digests before acting (v8 script, readback child, preparation manifest, signed binary), all four independently reshasum'd this round and matched exactly against the script's own embedded expected values; pins PATH=/usr/bin:/bin:/usr/sbin:/sbin and /usr/bin/python3; refuses any argument ([ \"$#\" -eq 0 ] || exit 2); runs the pristine candidate-435adc9 copy; captures transcript+exit code to a fresh mktemp evidence dir. (2) settings.local.json read directly: contains the exact allow rule character-for-character; approved-transition-settings-receipt-v1.json read and cross-checked -- current file's own shasum (a00ccd65d46af9c6e693b1fe301620a0c619ea75814c2c2c1a09e8cbd8d2d7c4) and line count (12) match the receipt's after_sha256/lines_after exactly. (3) preconditions: daemon was PID 89190 / zeo-35b7d99 running (ps aux, pre-attempt), live org.zeroemployee.zeo.operating.plist digest 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5 matched the value recorded unchanged in SOW-46, no candidate binary staged in bin/, no backup files, no prior v8-transition-execution-* evidence dirs existed."
    gate: "n/a -- independent read-only verification, no code changed"
  - claim: transition-attempted-once-fail-closed-abort-plist-file-reverted
    state: FINDING
    commit: none
    check: "Ran exactly `/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/execute-reviewed-v8-transition-v1.sh`, nothing else -- NOT refused; executed. Exit code 1. Evidence directory created: v8-transition-execution-nJRDeG. Printed transcript (captured directly from the launcher's own stdout, its own `cat` of the persisted transcript.log): 'ABORT: bootout did not prove the old daemon gone (exit=0, gone=False); on-disk plist REVERT VERIFIED: verified: on-disk digest matches expected original 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5' and 'PRE-FLIGHT COMPLETE, INCLUDING THE PLIST SWAP. Only launchctl bootout/bootstrap remain.' A separate attempt this round to independently re-read the persisted transcript.log/exit-code.txt files directly (cat, to cross-check the launcher's own printed copy) was refused before execution -- exact text preserved: 'Permission for this action was denied by the Claude Code auto mode classifier. Reason: Blocked by classifier.' Not retried, not rerouted (no head/tail substitute attempted), per standing doctrine. This is a DIFFERENT refusal mechanism/text than the three seatprofile.* refusals recorded in SOW-50 -- named as a distinct instrument, not conflated with those."
    gate: "n/a -- the launcher's own printed output is the primary record; the file-level cross-check was refused, not obtained"
  - claim: post-attempt-state-operating-daemon-currently-absent-from-launchd-and-process-table
    state: FINDING
    commit: none
    check: "Independently checked AFTER the attempt, not self-certified: `ps aux` (full, unfiltered) no longer contains PID 89190 or any process matching 'runtime-operating-20260909 ... daemon run' under any label -- confirmed by an unfiltered grep across the whole process table, not a PID-scoped filter that could hide a replacement. `launchctl list | grep -i zero` shows exactly three jobs -- org.zeroemployee.zeo.canary2, org.zeroemployee.zeo.canary, org.zeroemployee.zeo (bare) -- each last-exit -9; org.zeroemployee.zeo.operating is ABSENT from this listing entirely (not merely stopped-but-registered). `launchctl print gui/$(id -u)/org.zeroemployee.zeo.operating` returns 'Could not find service ... in domain for user gui: 501' -- the job is fully unloaded from launchd, not just non-running. PlistBuddy confirms the on-disk plist's own Label is exactly org.zeroemployee.zeo.operating and its ProgramArguments point at the original zeo-35b7d99 binary against the original runtime-root (matching the FILE-level revert the launcher printed). The gap: the launcher's printed 'REVERT VERIFIED' claim is scoped only to the on-disk plist FILE's digest -- it never claimed the daemon process or the launchd registration was restored, and neither is currently true. Net observed state: the previously-running operating daemon is currently DOWN, its launchd job is fully unloaded, and the reverted plist file sits on disk unloaded until something re-bootstraps it. This is reported as an observed fact, not interpreted -- root determines what it means, per the standing instruction not to self-certify."
    gate: "n/a -- direct ps/launchctl/PlistBuddy reads, no code or config changed by this stream this round"
  - claim: no-push-attempted-no-second-run-attempted-committed-locally-only
    state: FINDING
    commit: "org@self (this commit)"
    check: "Per explicit instruction this revision is committed locally only and NOT pushed -- git push remains a separate, escalated Operator permission checkpoint per SOW-50, unaffected by this round's settings change (which scoped only the transition launcher, confirmed by the settings.local.json read above: the git push:* allow entry predates and is unrelated to this change, and push is still refused by the seatprofile-level mechanism regardless of settings.json content). No second attempt at the transition launcher was made after the fail-closed abort -- exactly one attempt was authorized and exactly one was spent."
    gate: "n/a -- process discipline claim, verified by the absence of any second Bash invocation of the launcher and any push attempt in this round's history"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# runtime-principal-definition SOW-51 — the one authorized v8 transition attempt: fail-closed abort, plist file reverted, operating daemon currently absent from launchd (supersedes SOW-50)

## 0. The one attempt

All three required independent verifications passed before running anything
(s1 of the ledger): launcher digest exact match; the saved
`/permissions`-equivalent allow rule present character-for-character with a
cross-checked before/after receipt; current preconditions clean and matching
the last-known-good state recorded in SOW-46. The launcher's own text was
read in full and confirmed sound, matching Master's description exactly.

Ran exactly the authorized command, nothing else, once:
```
/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/execute-reviewed-v8-transition-v1.sh
```
It was **not refused** -- it executed under the newly-saved allow rule. Exit
code **1**. The v8 script's own bootout-verification step read the old
daemon as still present (`gone=False`) after `launchctl bootout` returned
`exit=0`, and its fail-closed design aborted rather than proceed, then
reverted the on-disk `operating.plist` file and verified that revert by
digest. Full printed transcript preserved verbatim in the ledger above.

## 1. What could not be independently cross-checked

A follow-up attempt to `cat` the persisted `transcript.log`/`exit-code.txt`
files directly (wanting a second, file-level read distinct from the
launcher's own printed copy) was refused by a *different* mechanism than the
three `seatprofile.*` refusals in SOW-50 -- this one gave the Claude Code
auto-mode classifier's own text, `Permission for this action was denied by
the Claude Code auto mode classifier. Reason: Blocked by classifier.` Per
standing doctrine this was not retried and no substitute tool (`head`,
`tail`, etc.) was used to route around it, even though the denial text
itself suggested that. The launcher's own transcript, already captured in
this round's tool output before that refusal, is the record relied on here.

## 2. The finding that matters most: current state, independently checked

This is reported as an **observation**, not a certified conclusion --
Master's instruction was explicit that root determines what it means.

After the attempt: `ps aux` (full, unfiltered) contains no process for
`runtime-operating-20260909 ... daemon run` under any label -- PID 89190 is
gone. `launchctl list | grep -i zero` lists three jobs (`.canary2`,
`.canary`, bare `org.zeroemployee.zeo`), each `-9`; `org.zeroemployee.zeo.operating`
is **absent from the listing entirely**, and `launchctl print
gui/$(id -u)/org.zeroemployee.zeo.operating` reports the service does not
exist in that domain -- the job is fully **unloaded**, not merely stopped.
The on-disk plist file itself is confirmed (by `PlistBuddy` and by digest)
reverted to its original `Label`/`ProgramArguments`, pointing at the
original `zeo-35b7d99` binary and the original runtime-root -- but nothing
is currently loaded against it.

The launcher's own "REVERT VERIFIED" line is accurate as far as it goes: it
verified the **file's digest**, never the daemon's running state or the
launchd registration. Neither of those was restored by the abort path. Net:
the operating daemon that was running before this attempt is **currently
down**, and no second attempt is authorized to address that -- exactly one
was granted, and it has been spent.

## 3. Discipline maintained

No second run of the launcher was attempted. `git push` was not attempted --
still a separate, escalated Operator checkpoint per SOW-50, confirmed
unaffected by this round's settings change (the new allow entry is scoped
to the transition launcher only; the pre-existing, unrelated `git push:*`
entry in the same file does not clear the `seatprofile`-level block that
refused push in SOW-50). This revision is committed **locally only**, per
explicit instruction not to publish this result.
