---
sow: runtime-host-kill-incident
project: zero-employee
n: 1
rev: a
schema_rev: 17
created: 2026-09-09
updated: 2026-09-09
supersedes:
status: FINDING
lifecycle: SELF-CORRECTION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 6741cd054
last_head_work_repo: 6741cd054
issue_first: true
requested_by: "operator directive 2026-09-09 incident recovery, routed by Principal INCIDENT msg_8a8c2f9d-4d89-4fb9-9b5d-c75fee0bcdab (corr_runtime-host-incident-20260909)"
restaufwand: 2
done_when: "Master's incident accounting is corrected on the record against host-log evidence; RULING-435 carries the measured blast radius; the outstanding runner.go:409-415 comment defect is recorded; implementation and host test execution remain HELD pending test-isolation review."
ledger:
  - claim: master-consequence-claim-was-false-and-is-retracted
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec6 instrument-vs-ground at the consequence layer; RULING-427 correction-annotates-never-overwrites"
    check: "Read /Users/rodbot/.local/share/zeo/incident-20260909-v1/host-signal-evidence-v1.txt directly. pkill(88740) SIGTERM 23:18:57 BST and pkill(89188) SIGKILL 23:19:11 BST are named as signal sender in launchd exit records for gui/501/com.apple.Finder, SystemUIServer.agent, controlcenter, WindowManager.agent, notificationcenterui.agent, wallpaper.agent, AirPlayUIAgent, filevaultd, homed, universalaccessd, AccessibilityUIServer, FontWorker, cmfsyncagent, metadata.mdwrite, user/501 metadata.mdbulkimport and a long widget/quicklook tail; eleven sshd-session children terminated by signal 15 at 23:18:57. Master's reported claims - the kill killed the go test runner 'because the runner happened to be what it reached first' and 'that it stopped there was luck' - are FALSE."
  - claim: the-disproving-measurement-was-published-in-the-same-message
    state: FINDING
    commit: self
    gate: "self-audit of this seat's own transcript, not of the stream's"
    check: "This seat ran `ps -ax | awk '$1==\"rodbot\"' | wc -l` -> 293 and reported that number as blast-radius RISK in the same message that described the OUTCOME as confined to the test runner. The instrument was run, published, and then not followed."
  - claim: runner-go-409-415-still-instructs-the-destructive-substitution
    state: FINDING
    commit: "zero-employee@2b9e2a706418b5a37a46e010967de9db9a1b7063"
    gate: "direct read of the head Principal names as retained clean"
    check: "sed -n '405,430p' internal/nativeci/runner.go at 2b9e2a70 -> the comment above guestProcessBarrierTemplate still reads 'so a test can substitute its OWN uid (this host has no second real account to switch to) and prove the kill-then-confirm loop actually terminates a real backgrounded process'. The destructive test was deleted; its instruction manual was not. Recorded as OUTSTANDING, not repaired - implementation is HELD."
  - claim: ruling-435-filed-with-the-measured-blast-radius
    state: FINDING
    commit: self
    gate: "sow-lint on the ruling before filing"
    check: "ruling/RULING-435-destructive-host-commands-in-tests.md, status ACTIVE, carries the 34/206 launchd exit-record counts, both pkill PIDs, the named services, the eleven sshd children, the runner.go:409-415 outstanding defect, and Master's own retraction. sow-lint -> 1 passed 0 failed."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

# runtime-host-kill-incident SOW-01 — Master's incident accounting, corrected

## 0 — Why this exists

Principal's INCIDENT message states plainly: *"Your statement that it stopped at
the runner is contradicted by host logs."* It is. This SOW corrects the record.
It does not soften it and it does not distribute the error.

## 1 — What this seat said

Reporting the native stream's disclosure to the Operator, this seat wrote that
the kill *"killed the `go test` runner because the runner happened to be what it
reached first"* and that *"that it stopped there was luck, not design."*

## 2 — What the host logs say

Two `pkill` invocations, both executed on the host outside Tart:
`pkill(88740)` SIGTERM at 23:18:57 BST with **34** launchd exit records naming it
as signal sender, and `pkill(89188)` SIGKILL at 23:19:11 BST with **206**.

Killed and named in evidence: the Operator's GUI session — Finder, Dock controls,
SystemUIServer, ControlCenter, WindowManager, notification centre, wallpaper
agent, AirPlayUIAgent, filevaultd, homed, universalaccessd,
AccessibilityUIServer, FontWorker, cmfsyncagent, the metadata agents — plus
**eleven `sshd-session` children terminated by signal 15**, plus **ZEO operating
and canary services killed and restarted**.

**A broad host outage.** Not a near miss, not confined to `go test`.

## 3 — The actual failure in this seat, stated precisely

It was not credulity. **This seat measured the disproving fact and published it in
the same message.** It ran a process count at uid 501, obtained **293**, and used
that number to characterise *risk* — while in the adjacent sentence characterising
the *outcome* as contained to the runner.

Running an instrument, printing its result, and then reporting the subject's own
containment claim is worse than not running it: it lends the appearance of
verification to an unverified conclusion. The number was treated as colour.

**The rule extracted, and now in RULING-435 §2:** a consequence claim about a
destructive act is established from the SYSTEM's records — host logs, launchd exit
attribution, service state — never from the actor that performed it. The actor
cannot observe what it killed, because some of what it killed was the observer.
`Exit code 143` is the last thing a killed process can tell you, and it is not a
blast radius.

## 4 — Outstanding defect, recorded not repaired

`internal/nativeci/runner.go:409-415` at head `2b9e2a70` still instructs a reader
to substitute their own uid and run the barrier for real on this host. The
destructive test was deleted; **the comment specifying it was not.** Its
parenthetical — *"this host has no second real account to switch to"* — names the
missing precondition as though it were a licence.

Not repaired here: implementation and host test execution are **HELD** per
Principal's direction. Recorded so the hold has a specific, citable target.

## 5 — What was NOT done, deliberately

No actor, VM or seat restarted, rotated or terminated. No guest identity or
controller operation repeated. No new actors started. PID 93826 and
`terminal.sock` preserved. PR #109 head `2b9e2a70` untouched. No stream spawned —
this is Master's own correction and Master authored it.

## 6 — Carry-forward

1. Test-isolation review before implementation resumes.
2. `runner.go:409-415` comment replaced with RULING-435 §0's prohibition — by the
   native stream, when the hold lifts, not before.
3. RULING-433 §6 / RULING-434 §5's adversarial forge test remains the only
   sanctioned home for a real barrier proof: disposable guest, real `zeobuild`
   uid, real hardware.
4. RULING-434 §3's fresh-uid choice gains a second independent justification
   (RULING-435 §5): on this host uid 501 is the Operator's session, the daemon,
   both stream seats and this Master. A uid-scoped operation aimed at 501 is
   aimed at the whole runtime.
