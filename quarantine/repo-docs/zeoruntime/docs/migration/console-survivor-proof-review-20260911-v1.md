# Console replacement survivor proof review

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

Scope: audit the survivor identity claim in the isolated five-step replacement
proof at source `31f3eaa022f7a974759632d6e70d06350100efa6`, request
`77960c41f2ec541baabaf80369484a097531a7cab12dd94857a456ab8696c2a6`.
Doctrine: CLAUDE.md Rev 17. No host candidate execution occurred in this review.

The reported executable mismatch is the expected initial provider handoff.
The survivor proof also had a material blind spot, now strengthened in the test;
the stronger assertions still require an isolated execution receipt.

## Expected handoff

The request log's verification line L30 observes master PID 3817 with unchanged
UID 65534, parent 3815, and birth
`linux:fc8ec430-c79a-4ef7-acea-3d7bc9cb23ad:16260943`. Only its executable differs:
the stored `Binding.Child` names `/tmp/zeo-go-migration/zeo`, while the observed
process names the fixture's `consoleprobe`.

At the reviewed source, `cmd/zeo/terminal_console.go:166` invokes `syscall.Exec`
after activation. `internal/terminalactivation/store.go:255` constructs the
settled identity from the original child with exactly one permitted change:
the pinned provider executable. `RecordProvider` requires complete identity
equality and live kernel verification, then records that identity as `Provider`.
The historical `Binding.Child` is retained. `processidentity.Verify` compares
every identity field, so verifying the historical wrapper after exec correctly
returns `processidentity.incarnation_changed`.

The runtime survivor gate already selects `event.Provider` when the state is
`ProviderStarted` (`internal/terminalactivation/seat_replacement.go:426`). It
verifies the server and settled provider without relaxing executable, parent,
UID, birth, or PID matching. `consoleStatus` likewise checks the live tmux pane
against the settled provider (`internal/service/terminal.go:390`). This review
does not identify a runtime identity-fence defect.

## Material test finding

At source `31f3eaa`, `terminal_live_replacement_test.go:359` captures the survivor
baseline only after retiring the target. Lines 442–447 then compare only the
stored `Provider` identity before emitting `REPLACEMENT_SURVIVOR_UNCHANGED=true`.
They do not inspect live processes, the server, the pane, or the full event.
No survivor assertion follows the attachment and automatic-projection interval.

A survivor that exits during successor provisioning can retain the same journal
and therefore satisfy the old final comparison. The earlier `replace-seat`
precondition proves liveness at its own observation time, not after later
operations. Thus the passing receipt establishes the five operations occurred,
but its survivor marker overstates the demonstrated end-to-end survival interval.

Falsification condition: this finding would be wrong if the final assertion
performed a fresh kernel/pane observation or if the journal necessarily changed
when the survivor exited. The actual comparison performs neither observation;
`consoleStatus` reports unavailable processes without rewriting that settled
event. Blind spot: the original receipt does not prove that the survivor died;
the finding concerns what the test could detect, not an observed death.

## Strengthened proof

The test now captures a fully settled, live baseline before target retirement.
At that baseline, after retirement, after successor launch, and after attachment
and relay resolution, it requires the original spec digest, `ProviderStarted`
state, exact settled identity, live server/provider kernel verification, and the
same actual tmux session/pane binding. Every subsequent check compares the full
journal event with the baseline. The final survivor marker is emitted only after
the last of these observations.

Diagnostics label the wrapper identity `master_child_pre_exec_historical` and
show `master_provider_settled` separately. The expected historical executable
mismatch remains visible; the settled provider must verify successfully.
All real project CLI, target retirement, successor reattachment, automatic
projection, same-byte relay lookup, and fallback-absence checks remain intact.

Formatting and diff checks passed. Root must rerun the existing isolated
`TestLiveSeatReplacementThroughActualProjectPath` qualification at the new
source. The proof remains sampled at named operation boundaries; it does not
claim continuous monitoring of transient changes between observations.
