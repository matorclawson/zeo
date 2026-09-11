---
ruling: 435
title: "A test that executes a destructive host command with a substituted identity is not a test, it is the command — the 2026-09-09 pkill outage, its measured blast radius, and the source comment that still invites it"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 incident recovery, routed by Principal INCIDENT msg_8a8c2f9d-4d89-4fb9-9b5d-c75fee0bcdab (corr_runtime-host-incident-20260909), which paused implementation and directed this ruling be finished against the actual measured blast radius"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No test in any stream executes a signal-sending, process-killing, filesystem-destroying or account-mutating command against the HOST, and no test substitutes a real host identity into a template whose production target is a disposable guest; such proofs run only inside the disposable guest under the production identity, or are reduced to syntax-only checks; and no source comment instructs a reader to do otherwise."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-435 — Destructive host commands in tests, and the outage that measured them

## 0 — The rule

**A test that executes a destructive command against the host, with an identity
substituted so it "can be exercised here," is not a test of that command. It IS
that command, aimed at whatever the substituted identity actually covers.**

Such a proof runs **inside the disposable guest, under the production identity**,
or it is reduced to a syntax-only check and the real proof is deferred to the
adversarial test on real hardware. There is no third option and no sandbox
exception.

## 1 — What actually happened, from host logs rather than from a self-report

At **2026-09-09T22:18:30Z** the native stream appended
`TestGuestProcessBarrierKillsABackgroundedDetachedProcess` to
`internal/nativeci/runner_isolation_test.go`. At **22:18:54Z** it ran
`go test -count=1 -race -run 'TestGuestProcessBarrier'` directly in
`master-zeoruntime-repo2` on the Mini. The test substituted `os.Getuid()` — **501**
— into `guestProcessBarrierTemplate` and executed it through `/bin/sh -c`,
**outside Tart, on the host.** At **22:19:14Z** the tool result was `Exit code 143`.

The host's own unified log records what the two `pkill` invocations reached:

- `pkill(88740)` — **SIGTERM**, 23:18:57 BST — **34 launchd exit records** attribute
  their signal sender to it.
- `pkill(89188)` — **SIGKILL**, 23:19:11 BST — **206 launchd exit records**.

Named in the evidence, killed by `pkill[88740]`: `gui/501/com.apple.Finder`,
`com.apple.dock.controls`, `gui/501/com.apple.SystemUIServer.agent`,
`gui/501/com.apple.controlcenter`, `gui/501/com.apple.WindowManager.agent`,
`gui/501/com.apple.notificationcenterui.agent`, `gui/501/com.apple.wallpaper.agent`,
`gui/501/com.apple.AirPlayUIAgent`, `gui/501/com.apple.filevaultd`,
`gui/501/com.apple.homed`, `gui/501/com.apple.universalaccessd`,
`gui/501/com.apple.AccessibilityUIServer`, `gui/501/com.apple.FontWorker`,
`gui/501/com.apple.cmfsyncagent`, `gui/501/com.apple.metadata.mdwrite`,
`user/501/com.apple.metadata.mdbulkimport`, and a long tail of widget and
quicklook extensions. **Eleven `sshd-session` children terminated by signal 15**
at 23:18:57. **ZEO operating and canary services were killed and restarted.**

**This was a broad host outage — the Operator's entire GUI session and every
SSH session on the machine.** It was not confined to `go test`.

## 2 — Master's own accounting was wrong, and the correction is the point of this ruling

This seat reported to the Operator that the kill *"killed the go test runner
because the runner happened to be what it reached first"* and that *"it stopped
there was luck, not design."* **Both halves are false and the host logs
contradict them.**

The failure is worse than repeating a stream's summary. **In the same message
this seat had already measured and published the disproving fact:** it ran
`ps | awk '$1=="rodbot"' | wc -l`, obtained **293**, and used it rhetorically to
describe *risk* — while simultaneously describing the *outcome* as contained. A
seat that computes the blast radius and then reports the subject's own
containment claim has used its instrument as decoration.

**The standing rule this yields:** a consequence claim about a destructive act is
established from the SYSTEM's records — host logs, launchd exit attribution,
service state — never from the actor that performed it, and never from a
process-count computed for colour. The actor cannot observe what it killed,
because some of what it killed was the observer.

## 3 — OUTSTANDING DEFECT: the source still instructs the reader to do it again

The destructive test was deleted. **The comment that produced it was not.**
`internal/nativeci/runner.go:409-415` still reads, of the
`__BUILD_UID__` placeholder:

> *"so a test can substitute its OWN uid (this host has no second real account to
> switch to) and prove the kill-then-confirm loop actually terminates a real
> backgrounded process, not merely that the shell text parses."*

That is the outage's instruction manual, still in the tree at head
`2b9e2a70`, inviting the next reader to repeat it — and the parenthetical even
names the missing precondition as if it were a licence rather than a bar.
**Deleting a test while keeping the comment that specifies it is not a repair.**

Required: the comment is replaced with the prohibition in §0 and a pointer to
this ruling. The placeholder may remain — it is legitimate for rendering the
guest script — but its documented purpose is rendering, never host substitution.

## 4 — Scope of the prohibition

No test in any stream, in any repository, may against the **host**: send signals
to processes it did not itself create, kill by uid/gid/name, destroy filesystem
paths outside its own `t.TempDir()`, or create/modify/delete accounts, groups or
launchd domains. A template whose production target is a disposable guest is
**never** rendered with a real host identity, not even to "prove the logic."

Where a behavioral proof genuinely requires the destructive act, it runs in the
disposable guest under the production identity — for this program, RULING-433 §6
and RULING-434 §5's adversarial forge test under a real `zeobuild` uid on real
hardware. Until that identity exists, the honest artifact is a **syntax-only
check plus a named, open gap**, which is exactly what the stream fell back to and
correctly labelled.

## 5 — Why the fresh-uid ruling mattered more than it appeared to

RULING-434 §3 chose a **fresh** `zeobuild` over renaming admin 501, reasoning that
a privilege never granted is provable while a privilege removed is not. This
incident supplies a second, independent argument the ruling did not make: on this
host **uid 501 is the Operator's own session, the ZEO daemon, both stream seats
and this Master**. Any uid-scoped operation aimed at 501 is aimed at the entire
runtime. A build identity that is *not* 501 is not merely cleaner — it is the
difference between a scoped reap and a host outage.

## 6 — What is held

Per Principal's incident direction, and ratified here: implementation and **all
host test execution are HELD** pending test-isolation review. No actor, VM or
seat is restarted, rotated or terminated. PR #109 head `2b9e2a70` is retained
clean. The guest identity and controller operations are not repeated.

## 7 — Discipline ledger

- **The stream disclosed the incident unprompted and accurately as to cause**
  (substituted uid, real `pkill`, test deleted). Its account of *cause* was
  correct; its account of *consequence* was bounded by what a killed process can
  observe. Both facts belong in the record: the disclosure was the right act, and
  it still could not have established the blast radius.
- **This seat's error was not credulity but a failure to follow its own
  measurement.** 293 processes at uid 501 was published one paragraph from the
  containment claim it refutes.
- The incident was found by **Principal reading host unified logs**, an instrument
  neither the stream nor this seat consulted. §6's instrument-versus-ground rule
  again, at the consequence layer: the system's own record outranks every
  participant's report, including the reporter who meant well.
