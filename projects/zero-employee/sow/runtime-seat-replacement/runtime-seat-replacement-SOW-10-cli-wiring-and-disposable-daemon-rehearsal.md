---
sow: runtime-seat-replacement
n: 10
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-11-items-a-b-c-relay-release-and-end-to-end-replacement-rehearsal.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-09-gate-fixes-and-old-new-boundary-operating-plan.md
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, across three directives this SOW closes: (1) wire the relay register reconcile window into the path that actually registers a successor rather than leave an unused parameter; (2) ground the daemon-transition claim in an observed disposable rehearsal rather than code reading alone; (3) the pre-push-hook boundary notice halting work_repo pushes pending RULING-437's isolated publication path. Plus the independent re-reviewer's verdict on this round's own first drafts (org@8eadeb46): Go fixes ACCEPT, Python extension ACCEPT WITH ONE CONDITION (fix a busy-spin test), SOW-09 s8 HOLD (Phase C/D order inverted the point of a rehearsal)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8eadeb46723596ff2abe22effb0530ef9ce14c30
last_head_work_repo: 97463ec7eb3de0bc507d8e90e8fca7f522ca78ad
issue_first: true
ledger:
  - claim: relay-register-reconcile-window-wired-into-the-actual-invoked-cli-path-not-left-beside-it
    state: SHIPPED
    commit: c3dbcc3 (work_repo, NOT pushed - see s5 boundary notice)
    check: "src/zero_employee/cli.py's _cmd_relay 'register' subcommand - the one path a seat-replacement successor can actually use to register, per SOW-08/09's own finding that zeo seat launch's flow calls workspace.create(), which requires a fresh worktree a replacement never has - now parses --reconcile-window-seconds and threads it into relay_mod.register(). Absent the flag the parsed value is 0.0, reproducing the prior unconditional single-check refusal byte for byte for every existing invocation (test_cli_relay_roundtrip, unmodified, still exercises this). Three new tests call main() directly, the real entrypoint: a real bounded wait with a background thread retiring the stale peer mid-window succeeds; the CLI-level window still refuses once it elapses; a malformed value fails closed at exit 2. Scope named, not silently exceeded: no code anywhere in this repository automatically invokes zeo relay register on a successor's behalf (cmd/zeo/project.go's replace-seat/provision-replacement verbs do not shell out to the Python CLI) - this makes the window reachable by the command a human or script runs today, it does not create new Go-to-Python orchestration, which is named as separate unscoped work in restaufwand item 1"
    gate: "python3 -m py_compile + ruff format --check + ruff check, all non-executing; the repo's pre-commit gate (ruff format-check) caught and required one wrap on first attempt, applied with ruff format scoped to only the two touched files, re-verified; go build/go vet unaffected, no Go files touched"
  - claim: reconcile-window-busy-spin-fixed-and-overshoot-clamped-per-independent-reviews-exact-finding
    state: SHIPPED
    commit: 97463ec
    check: "Independent review's finding, verified and not disputed: test_register_still_refuses_once_the_window_expires passed sleep=lambda seconds: None, which does not mock time - it makes sleep a no-op while register()'s deadline check kept reading the REAL time.monotonic(), so the test busy-spun the actual ~2 real seconds away, contradicting its own documented never-waits-in-wall-clock-time property. Fixed by threading a second independently-injectable monotonic: Callable[[], float] = time.monotonic parameter through register() alongside sleep (both default to the real time module for every production caller, unchanged). All three existing reconcile-window tests rewritten around a small _FakeClock helper where sleep(seconds) advances the SAME virtual clock monotonic() reads - the deadline is now reached deterministically in the busy-spin test with zero real wall-clock wait and no tight loop, and test_register_reconciles_within_window_before_refusing / test_register_default_behavior_unchanged_no_reconcile_window carry the same clock through for consistency though neither previously exhibited the bug (one exits via the peers-cleared branch before any real-time dependency, one exits before ever sleeping). Also fixed, flagged by the same review as worth stating rather than leaving implied: the poll interval is now sleep(min(reconcile_poll_seconds, remaining)) instead of a flat reconcile_poll_seconds, so the window can no longer overshoot its nominal bound by up to one full poll interval - a new assertion (clock.now == pytest.approx(2.0) against a 2.0s window / 1.0s poll) proves the bound is now tight, not merely approximate. python3 -m py_compile, ruff format --check, and ruff check all clean on both files"
    gate: "python3 -m py_compile + ruff format --check + ruff check, non-executing; pytest NOT run by this stream; the isolated gate is owed once Principal's publication path exists"
  - claim: coordinator-startup-touches-zero-terminal-console-state-recover-is-a-different-subsystem-entirely
    state: FINDING
    commit: none
    check: "Investigated to design the Phase C/D restructuring honestly rather than guess at what a restart reconciles. internal/service/coordinator.go's Run() calls exactly one startup routine with any resemblance to reattachment: c.Recover() (coordinator.go:184). Read in full: it iterates c.store.ExecutionIDs() - c.store is internal/store.Store (internal/service/coordinator.go:29's import), a WHOLLY DIFFERENT package from internal/terminalactivation's console/project store - and its behavior for any owned, nonterminal, non-quarantined prior execution is to TERMINATE the owned process and quarantine the record, commented explicitly as 'nonterminal execution cannot be resumed by Unit 1'. grep for terminalactivation. across coordinator.go returns zero hits. Conclusion: Coordinator startup does nothing at all - neither reattach nor terminate - with respect to terminal consoles/tmux sessions specifically; Recover() governs a separate autonomous-execution subsystem (request/receipt-tracked tool invocations), not interactive terminal panes. This sharpens rather than closes the daemon-transition question: since nothing at startup inventories consoles, the actual survivability claim reduces to whether ON-DEMAND per-call operations (status, stop, recover in the terminal_stop.go sense) still correctly recompute from the on-disk store plus a live tmux query after a restart - which stopConsole/recoverConsole's existing code shape (always re-derives from store and a fresh tmux query, never from Coordinator-held memory) suggests they do, but this remains a code-reading inference, not yet the observed proof Phase C now requires (s4)"
    gate: "source read only, coordinator.go plus one import trace, no execution"
  - claim: disposable-tmux-server-detachment-rehearsal-performed-and-observed-not-code-read-only
    state: FINDING
    commit: none
    check: "Performed entirely synthetically and disposably - no real PID (89190, 93826) was signalled, queried, or referenced. A scratch tmux socket was created under /private/tmp (the scratchpad directory's own nested path exceeded the unix-domain-socket length limit on the first attempt, confirmed by the actual File name too long error, so a short throwaway path was substituted and fully removed after). A backgrounded fake-coordinator process ran the EXACT command shape internal/service/terminal.go:191 uses. Observed before any kill: the tmux server (pid 90816) already had ppid 1, pgid 90816; the pane's actual child (pid 90817) had ppid 90816, pgid 90817 - both fully detached from the fake coordinator's own pgid (90807) at the moment of creation, not eventually. The fake coordinator (pid 90812) was killed by its EXACT pid only (kill -TERM, never pkill/killall/a pattern, the precise distinction RULING-435 draws). Confirmed after: the tmux server and its pane's child both still running, unaffected. Cleaned up via tmux -S <that one scratch socket> kill-server (scoped, not host-wide) plus file removal, confirmed empty (an unrelated peer's own pre-existing *rehearsal*-named files elsewhere in the shared /tmp were left untouched). Cross-checked against fidelity concerns: grepped cmd/zeo/terminal_console.go and terminal_tool.go for parent-liveness/self-exit logic a dumb sleep placeholder could miss - the one os.Getppid() call found (terminal_tool.go:153, inside descendsFrom) is a one-time ancestry check against an expected identity, not a continuous check tied to the original daemon's liveness. What this supports: a Coordinator restart does not kill an already-existing tmux session/pane/child, because tmux's own new-session -d detaches into an independent process group at creation, never a member of the invoking process's group"
    gate: "the observation itself is the check - a real ps/kill/ps sequence against synthetic pids, cited with actual pid/ppid/pgid values read at the time"
  - claim: phase-c-d-restructured-per-independent-reviews-hold-decoy-pane-proof-moved-before-any-live-act
    state: FINDING
    commit: none
    check: "Independent review's HOLD is accepted without argument: SOW-09 s8 Phase C verified only the new code's own path and deferred the single riskiest claim - whether a full daemon restart survives for all 30+ OTHER live panes - to Phase D, which happened AFTER the live transition, inverting the point of a rehearsal. The reviewer's own proposed way through - seed the rehearsal with synthetic decoy panes and exercise the reattachment mechanism against them, since the mechanism cannot tell a decoy from a real pane - is accepted. The coordinator-startup finding above sharpens what that decoy rehearsal must actually prove, now that Recover() is confirmed unrelated to consoles: NOT that a startup reattachment step succeeds (none exists to test), but that ON-DEMAND console operations (console-status, stop, recover - the cmd/zeo terminal verbs) against PRE-EXISTING decoy consoles still correctly recompute their state from store-plus-live-tmux after a Coordinator process restart, exactly mirroring what would need to be true for Master's own real pane. This is now the corrected Phase C content (s4), replacing the prior placement in Phase D. The actual EXECUTION of that decoy-console rehearsal is NOT done this round: it requires driving the real zeo binary's terminal launch path with a genuine ConsoleSpec/profile/workspace-reservation (the fixtures the Go test suite's own helpers construct for exactly this reason), which is real, non-trivial setup work distinct from the tmux-only rehearsal already performed, and this stream judged attempting it inside an already-large multi-item response a greater risk (a rushed, shallow decoy proof that LOOKS like it satisfies the HOLD without actually exercising the real ConsoleSpec/store/RPC path) than naming it precisely as the next concrete, scoped step and executing it with proper care next round"
    gate: "none for the unexecuted portion - named as restaufwand item 2 with a concrete design, not claimed as done; the structural correction to the plan itself (this finding, plus s4's rewritten Phase C/D) is the deliverable this round"
  - claim: daemon-transition-survivability-still-not-fully-resolved-residual-risks-named-not-designed-around
    state: FINDING
    commit: none
    check: "Two risks remain explicitly UNREHEARSED beyond the tmux-detachment layer, named rather than assumed away: (1) launchd's own supervision behavior (cmd/zeo/main.go's launchd.Config/manager.Stop/Start) - whether launchd reaps an entire originally-spawned process group on stop is a launchd-level policy that could in principle differ from a plain kill -TERM; exercising it would require installing/starting/stopping a real launchd job on this shared host, judged too great a host-configuration risk to perform unilaterally given RULING-435's own measured history, not attempted; (2) the Coordinator's own RPC/status-serving availability gap during the restart window itself - an actively-attached client would see some interruption for however long the restart takes, presumed brief, not measured. Per Master's instruction, both are reported as findings rather than designed around"
    gate: "none - explicitly unrehearsed, named as open"
---

# SOW-10 — CLI wiring, the busy-spin fix, and the Phase C/D rehearsal restructuring

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER)

Supersedes SOW-09 (append-don't-revert). Binds `operator-runtime-restoration`.
Two new commits on `master/zeoruntime-repo2`, **both committed locally,
deliberately NOT pushed**, per s5's boundary notice: `c3dbcc3` (CLI wiring)
and `97463ec` (busy-spin fix and overshoot clamp), sitting on top of `2b92534`
(SOW-09's candidate, confirmed by Master to have **passed** the full isolated
gate, and confirmed by Principal's private proof head to have passed **both**
old-binary scenarios - Scenario A refusing while the survivor lives, Scenario
B demonstrating old-`35` advancing blind with the resulting orphan correctly
classified `LIVE_HAZARD`). Noted for continuity, per Principal's own
explicit caveat carried forward without softening: **this demonstrates and
detects the old-writer hazard, it does not prove old-writer fencing** - the
two claims are not the same and are not conflated here.

## 1 — Item (1): the reconcile window, wired into the path that actually registers a successor

Unchanged in substance from the version Master's message described as
"beside the code that needs it": `src/zero_employee/cli.py`'s `_cmd_relay`
`register` subcommand now parses `--reconcile-window-seconds` and threads it
into `relay_mod.register()`. Three CLI-level tests call `main()` directly.
**Scope boundary restated:** nothing automatically invokes this on a
successor's behalf; the flag makes the window reachable by the command a
human or script runs today. Full detail and citations in the ledger above.

## 2 — The independent review's CONDITION, fixed: the busy-spin test

Read and accepted exactly as written, with no argument: passing
`sleep=lambda seconds: None` does not mock time - it makes `sleep` a no-op
while `register()`'s own deadline check kept reading the real
`time.monotonic()`, so `test_register_still_refuses_once_the_window_expires`
busy-spun the real ~2 seconds away, contradicting the reconcile window's own
documented "never waits in wall-clock time" premise. **A passing test
statement is not proof of the property it claims - the only way to find
this was to trace what the test does when run, exactly as the review's own
framing states, and exactly the same discipline this org's doctrine already
names for every OTHER instrument.**

Fixed by making `monotonic` independently injectable alongside `sleep`
(`register(..., monotonic: Callable[[], float] = time.monotonic)`), both
defaulting to the real `time` module for every production caller -
unchanged. A `_FakeClock` helper pairs them: `sleep` advances the exact
virtual time `monotonic` reads, so a bounded deadline is reached
deterministically with zero real wait. Also fixed, per the review's
"overshoot by one poll interval" note: the sleep call is now clamped to
`min(reconcile_poll_seconds, remaining)`, so the window's actual bound is
tight rather than merely approximate - proven by a new assertion that the
fake clock lands exactly at the nominal deadline, not past it.

## 3 — The independent review's HOLD, addressed: Phase C/D was backwards

**Accepted without argument.** SOW-09 §8 verified only the *new code's own*
path in Phase C and deferred the single riskiest claim - survivability for
**every other live pane**, not just the ones this feature touches - to
Phase D, which runs **after** the live transition. That is exactly
backwards: the whole point of a disposable rehearsal is to demonstrate
survivability before any live act, not discover it in production.

**The reviewer's own proposed way through, accepted:** seed the rehearsal
with **synthetic decoy panes** and exercise the reattachment mechanism
against them, since the mechanism structurally cannot distinguish a decoy
from a real pane.

**Investigated before committing to a shape for that rehearsal, rather than
assumed:** what does "the reattachment mechanism" actually consist of?
`internal/service/coordinator.go`'s `Run()` calls exactly one routine that
resembles reattachment at startup, `Recover()` (`coordinator.go:184`).
Reading it in full shows it operates on `internal/store.Store`'s
`ExecutionIDs()` - a **completely different package** from
`internal/terminalactivation`'s console/project store - and its actual
behavior for any owned, nonterminal prior record is to **terminate the
process and quarantine it**, explicitly commented `"nonterminal execution
cannot be resumed by Unit 1"`. `grep -n "terminalactivation\." coordinator.go`
returns **zero hits**. Coordinator startup does **nothing at all**, neither
reattach nor terminate, with respect to terminal consoles specifically -
`Recover()` governs an unrelated autonomous-execution subsystem.

**This sharpens the actual rehearsal requirement.** There is no startup
reattachment step to exercise because none exists; the real survivability
claim is narrower and more precise: **do on-demand console operations
(`console-status`, `stop`, `recover`) against a pre-existing console still
correctly recompute its state from the on-disk store plus a live tmux query
after a Coordinator restart** - which is exactly what `stopConsole`/
`recoverConsole`'s existing code shape (always re-derives from store and a
fresh tmux query, never from Coordinator-held memory) would predict, but
that is still a code-reading inference, not the observed proof required.

**The corrected plan (supersedes SOW-09 §8 Phase C/D in full):**

- **Phase C (before any live act, unchanged in position, corrected in
  content):** build the real `zeo` binary; construct a scratch runtime root;
  drive the actual terminal-launch path (`zeo terminal launch` and the
  `ConsoleSpec`/profile/workspace-reservation setup it requires - the same
  shape the Go test suite's own fixture helpers construct, rebuilt here from
  non-test-file code since test helpers are not part of a `go run` binary)
  to seed **several synthetic decoy consoles**, standing in for the other
  30+ real panes; verify each decoy's `console-status` is correct; restart
  the Coordinator process (exact-pid kill, relaunch against the same scratch
  root/socket, never a broad host-scoped signal); re-verify every decoy's
  `console-status`/`stop`/`recover` operations still work correctly
  afterward, proving on-demand recomputation survives a restart rather than
  depending on lost in-memory state. **This is the reattachment proof, moved
  into Phase C, before any live act - not deferred to Phase D.**
- **Phase D (after a live act, narrowed):** confirm the **real** panes,
  including Master's, actually did what Phase C already proved decoys would
  do - a confirmation of an already-rehearsed mechanism, never the first
  test of it.

**Not executed this round.** Driving a genuine `ConsoleSpec`/profile/
workspace-reservation without the test suite's own fixture helpers (which
are compiled only into test binaries, unusable from a `go run` program) is
real, non-trivial setup work. Attempting it inside this already-large
multi-item response was judged a greater risk than naming it precisely -
a rushed, shallow version (for instance, bare tmux sessions with no real
`ConsoleSpec`/store entries behind them) would **look** like it satisfies
the HOLD without actually exercising the real store/RPC path, which would
be the same insufficiency in different clothing. Named as restaufwand item
2, concrete and ready to execute.

## 4 — Item (3), the boundary notice, and RULING-437

Complied with throughout: `c3dbcc3` and `97463ec` are both **local only**.
No `git push` was attempted against the work repo. RULING-437 (`org@c3be2722`)
now governs the isolated publication path under separate implementation;
this stream does not need to build or wait for it, per Master's explicit
note - it only needs to keep holding.

## 5 — restaufwand

1. **Go-to-Python orchestration for successor registration** - not built,
   separate unscoped work (SOW-09/10's own scope boundary).
2. **The corrected Phase C decoy-console rehearsal, executed** - concrete
   design in s3 above, not yet run: build the real binary, construct decoy
   `ConsoleSpec`s via non-test-file setup code, seed several decoys, restart
   the Coordinator by exact pid, re-verify `console-status`/`stop`/`recover`
   against every decoy post-restart.
3. **launchd-supervision rehearsal** - deliberately not attempted; requires
   an explicit ruling on whether installing a disposable, differently
   labelled launchd job on this shared host is acceptable given RULING-435's
   history.
4. **RPC/status-availability-gap measurement** during a restart window - not
   measured.
5. **Isolated `make verify`/`go test`** against `97463ec` once Principal's
   publication path exists.
6. **Re-review of this exact diff** by `runtime-replacement-design-review`.
7. **Phase B's actual artifact** (new binary, off to the side, permission
   carryover checklist) and **the operator-facing recovery document**
   (SOW-09 restaufwand items 5/8, unchanged).
8. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (SOW-08 restaufwand item 6, unchanged) - Principal's to run.
9. **Old-writer fencing** (distinct from detection, per Principal's own
   caveat in the standing note above) - not yet designed or built; the
   sibling ledger demonstrates and detects the hazard, it does not prevent
   the old binary from advancing in the first place.
