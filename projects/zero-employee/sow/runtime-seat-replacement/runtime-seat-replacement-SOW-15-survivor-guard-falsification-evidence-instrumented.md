---
sow: runtime-seat-replacement
n: 15
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-16-five-step-replacement-proof-closed-fixture-helper-fleet-size.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-14-fake-gh-ssh-fixtures-match-verify-contract.md
resolved_by: "ruling: RULING-439"
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal msg_e3a39f17: rehearsal v3 request a8f80663... FAILED exit 1 at 10:04:15.664526Z (log sha256 ff7a663da53a93976a4e5e5e1de98c0c43a214d54e8e4e7d7bdb3ac6299cd559). REAL PROGRESS confirmed - the pinned contrast test passes, REPLACEMENT_BOTH_SEATS_RUNNING=true and REPLACEMENT_TARGET_RETIRED=true both reported. New failure at terminal_live_replacement_test.go:345, project.surviving_seat_not_alive from replace-seat. Explicit framing: a falsification task, not a fix task - two candidate explanations demanding opposite responses (fixture process lifetime vs runtime liveness observation/identity mismatch), falsify before changing anything, preserve the survivor guard exactly as it stands, surface observed-and-expected identity in the failure output before concluding"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 7e3a36505fdb4dc3c9dbfae651af6101a70d4b3c
last_head_work_repo: 60af52e50dcc45a3843cfa6cb67f6c2af3608674
issue_first: true
ledger:
  - claim: survivor-identity-falsification-instrumentation-added-both-hypotheses-live
    state: SHIPPED
    commit: 60af52e
    check: "Added logIdentityComparison, called unconditionally (not only on failure) for both master's own Binding.Server/Binding.Child and the retired sparring's own Binding.Server/Binding.Child, immediately before replace-seat is ever invoked. For each, it prints the journal's STORED (expected) processidentity.Identity struct next to a FRESH processidentity.Observe() of that exact PID (observed), plus which individual fields (PID, Birth, ParentPID, Executable, UID) agree - not merely a pass/fail verdict. This directly answers Master's instruction: the failure previously named a condition (project.surviving_seat_not_alive) without showing the observation that produced it; this makes the two hypotheses distinguishable from the next run's own log. The guard itself (ReplaceSeatIdentity's processidentity.Verify calls, internal/terminalactivation/seat_replacement.go) is untouched - not weakened, not bypassed, not converted to a warning. go build/go vet/gofmt clean"
    gate: "go build + go vet + gofmt, non-executing; go test in any form NOT run on this host - this stream did not and could not observe the actual comparison output, only instrument for it"
  - claim: falsification-reasoning-performed-against-source-not-guessed-inconclusive-honestly-reported
    state: FINDING
    commit: none
    check: "Two hypotheses tested against the actual source, per the standing falsification discipline (hypothesis, direct evidence, what would disprove it), not accepted or picked by ease of fix. (1) REFUTED: a theory that consoleStatus's own VERIFIED_RUNNING determination (terminal.go:389-390) uses a WEAKER check than ReplaceSeatIdentity's processidentity.Verify, which would mean master's earlier VERIFIED_RUNNING status never actually proved what replace-seat's own check requires. Reading both call sites directly shows they perform the IDENTICAL comparison depth: consoleStatus does live.Server == event.Binding.Server (a full processidentity.Identity struct equality, including ParentPID), and Verify does current != expected on the same struct - not a lesser liveness check in either case. This specific theory is settled false by direct comparison, not merely believed false. (2) WEAKENED BUT NOT ELIMINATED: a theory that the survivor's Binding.Server identity was captured mid-reparenting (tmux daemonizing to its settled parent) and the STALE, pre-settled value got journaled, later mismatching the live, now-settled process. Reading consoleBinding's own caller (terminal.go:205-222) shows an EXISTING anti-race guard: the activation retry loop re-observes the server's identity on every iteration and refuses the entire launch outright (terminal.child_changed) if it ever drifts from the first observation - meaning a successful launch (which this rehearsal's REPLACEMENT_BOTH_SEATS_RUNNING=true confirms happened) should already have journaled a settled, post-reparent identity, not a transient one. This does not fully rule the theory out - it only shows the obvious single-launch version of it is already guarded against; nothing found in the intervening steps (retiring sparring, entirely scoped to sparring's own pane/session per stopConsole's own tmux command) offers a mechanism by which master's own already-settled identity would later drift. No third mechanism was found by this stream's reading that would explain the symptom. This is reported as an honest gap in what static reading alone could resolve, not papered over with a guess - the added instrumentation, not this stream's further speculation, is what the next rehearsal needs to actually settle it"
    gate: "source read only (internal/processidentity/identity.go, internal/service/terminal.go's consoleBinding/consoleStatus/activation retry loop, internal/terminalactivation/seat_replacement.go's ReplaceSeatIdentity, internal/service/terminal_stop.go's stopConsole), no execution, no conclusion forced past what the reading actually supports"
---

# SOW-15 — the survivor guard's own evidence, instrumented and falsified as far as source reading can take it

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (confirmed already
landed, unchanged this round)

Supersedes SOW-14 (append-don't-revert). Binds `operator-runtime-restoration`.
One new commit on `master/zeoruntime-repo2`, **committed locally,
deliberately NOT pushed** per RULING-437: `60af52e`.

## 1 — Real progress, confirmed

Rehearsal v3 reports `REPLACEMENT_BOTH_SEATS_RUNNING=true` and
`REPLACEMENT_TARGET_RETIRED=true` - two real seats actually running, the
target actually, durably retired with a real retirement reason. The
fixture-contract fix (SOW-14) and the fixture-defect fixes (SOW-13) both
held. The replacement machinery is now executing for real, past every
fixture-construction defect found so far.

## 2 — The new failure, treated as a falsification task, not a fix task

`replace-seat` now refuses at `project.surviving_seat_not_alive`
(`terminal_live_replacement_test.go:345`). Per explicit instruction, this
was **not** treated as "pick whichever explanation is easier to fix." Two
hypotheses, each tested against the actual source rather than assumed:

**Hypothesis A - `consoleStatus`'s own liveness check is weaker than
`ReplaceSeatIdentity`'s, so "VERIFIED_RUNNING" never actually proved what
replace-seat requires.** **REFUTED.** `consoleStatus` (`internal/service/
terminal.go:389-390`) checks `live.Server == event.Binding.Server` - a full
`processidentity.Identity` struct equality (PID, UID, `ParentPID`, `Birth`,
`Executable` all included, confirmed by reading the struct and `Verify`
directly, `internal/processidentity/identity.go`). `ReplaceSeatIdentity`'s
own check (`processidentity.Verify`, `internal/terminalactivation/
seat_replacement.go`) does `current != expected` on the identical struct.
Same depth, same fields, in both places - this specific theory does not
survive the comparison.

**Hypothesis B - the survivor's identity was captured mid-reparenting
(tmux daemonizing) and a stale, pre-settled value was journaled, later
mismatching the now-settled live process.** **Weakened, not eliminated.**
Reading the activation retry loop that calls `consoleBinding` (`internal/
service/terminal.go:205-222`) shows an *existing* anti-race guard: the
loop re-observes the server's identity on every iteration and refuses the
**entire launch** (`terminal.child_changed`) if it ever drifts from the
first observation. A successful launch - which this rehearsal's own
`REPLACEMENT_BOTH_SEATS_RUNNING=true` confirms happened - should therefore
already have journaled a settled, post-reparent identity, not a transient
one. This does not fully close the hypothesis; it only shows the obvious
single-launch version of it is already guarded against. Nothing found in
the intervening steps (retiring sparring - confirmed scoped to sparring's
own pane via `stopConsole`'s own tmux `kill-pane` command, `internal/
service/terminal_stop.go`) offers a mechanism by which master's own
already-settled identity would drift afterward.

**No third mechanism was found by reading alone.** This is reported
honestly as a gap static reading could not close, not papered over with a
guess.

## 3 — What was built instead: the evidence, not a guess

Per Master's explicit instruction - "add [the evidence] first, then read
it" - `logIdentityComparison` now runs unconditionally, for both seats'
`Binding.Server`/`Binding.Child`, immediately before `replace-seat` is ever
called: the journal's stored (expected) identity, a fresh live
`processidentity.Observe()` of that same PID (observed), and which
individual fields agree, printed as a single structured log line per
binding. This is what makes the two hypotheses distinguishable from the
next rehearsal's own log, rather than from further speculation in this
SOW. **The guard itself is untouched** - `ReplaceSeatIdentity`'s
`processidentity.Verify` calls are byte-for-byte unchanged, not weakened,
not bypassed, not converted to a warning.

## 4 — What this round did not do

No fix applied to either the fixture or the observation - correctly, since
neither hypothesis is yet confirmed. No live restart. No host mutation
beyond source edits and static checks. No daemon action against a real
PID. No signing operation. No work-repo push (one commit held locally).
Master (PID 93826) and the real daemon (PID 89190) were not touched.

## 5 — restaufwand

1. **A fresh isolated rehearsal against `60af52e`**, reading the new
   `SURVIVOR_IDENTITY_CHECK` log lines - the actual instrument that
   settles which hypothesis is true, owed to Principal.
2. **The fix itself, once the evidence discriminates** - if `ParentPID`
   alone differs (PID/Birth/Executable match), the fix belongs in the
   launch-time capture path or possibly nowhere (the identity match may be
   correctly strict and something else moved); if PID/Birth genuinely
   differ or `Observe` errors, the fix belongs in this fixture's own
   process/timing assumptions. Neither is applied yet.
3. **The `replace-seat`/`provision-replacement` clean-build precondition**
   and the **inferred successor spec-file path** (unchanged, SOW-11/12/13)
   - both still named, closing once the rehearsal clears this step.
4. **Isolated `make verify`/`go test`** against `60af52e`.
5. **Re-review of this exact diff** by `runtime-replacement-design-review`.
6. **Go-to-Python orchestration for successor registration** (unchanged).
7. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** (unchanged, still deliberately unattempted).
8. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (unchanged) - Principal's to run; note this restaufwand item and this
   SOW's own subject matter are related but distinct - that item is about
   the LIVE production restoration's own preflight, this SOW is about a
   disposable rehearsal fixture's own internal consistency.
9. **A genuinely synthetic profile pair beyond restorationFixture's ported
   shape** (unchanged ceiling, not requested, named only as headroom).
