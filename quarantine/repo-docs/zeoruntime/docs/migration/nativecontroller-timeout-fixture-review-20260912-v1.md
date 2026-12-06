**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — fixture correction ready for isolated validation

# Native timeout fixture scheduling correction v1

The failed assertion in `TestBoundedWaitTimeoutNeverBecomesPassEvenIfTermHandlerExitsZero` does not show a timed-out process becoming PASS. At source `636c06cbd4978b789e3d97eb283ca79322acb2b3`, Principal-reported full-gate request `efe74` failed at the termination-count assertion with `1 1`. The preceding assertion already required a nil wait error and `timed == true`. Only the zero-exit-on-TERM branch rejects those counts; the ignores-TERM branch expects them.

There is no Bash trap or read command in this test. Its fake process queues a nil wait result when signalled. Production `waitBounded` starts a goroutine that receives that fake result and forwards it to a separate completion channel. Queuing a result does not guarantee the forwarding goroutine reports it within the one-millisecond grace period. Under scheduler delay the production function legitimately sends one TERM and one Kill, retains `timed == true`, and ultimately returns either the observed wait result or its explicit unavailable-after-kill error.

The falsifiable hypothesis is that the old test confused process notification with promptly observed completion. Evidence against that hypothesis would be an actual `timed == false`, a caller result of PASS after cancellation, more than one TERM/Kill, a missing Kill when TERM is ignored, or a production source path that equates sending TERM with completed Wait. The reported count failure contains none of those observations. Root execution of the revised tests remains necessary; this review is source analysis, not a new runtime receipt.

## Correction and preserved contract

Only `internal/nativecontroller/runner_test.go` changes. Production `runner.go` remains byte-identical.

- The test names the zero-exit-on-TERM and ignores-TERM cases separately. It always requires `timed == true`, exactly one TERM and at most one Kill; ignoring TERM requires one Kill.
- A third case explicitly gates fake Wait completion until Kill, while TERM has already queued a zero exit. That recreates the delayed-observation ordering mechanically, without an arbitrary sleep or increasing the grace period. It must receive one Kill and remain classified as timed out.
- The fake's two-slot notification queue keeps synthetic Signal/Kill calls independent of the receiving goroutine's scheduling. Real process-signal syscalls do not wait for that goroutine to consume a channel notification.
- A wait result may be nil or the production function's named bounded unavailable-after-kill error. Both must retain timeout attribution. Any other error fails. This does not promote an unavailable outcome to success: the actual caller handles timeout before inspecting a wait result.
- A caller-level test supplies an already cancelled context and a zero-exit fake to actual `runCandidate`. It requires a nil operation error with `State == UNKNOWN`, reason `timeout_or_cancelled` and no exit code. A PASS result is a failure regardless of whether the zero exit or cancellation is selected first.
- Existing normal-exit/no-signal behavior and the 256-iteration already-expired-deadline/completed-zero arbitration test remain unchanged.

This preserves the deadline-first policy introduced in `32ab98c`; it changes the false fixture assumption that zero exit on TERM forbids a subsequent Kill even when completion has not yet been observed.

## Validation

The author performed source/history inspection, formatting and diff checks only. No candidate source, test, build or native command ran on the host. Principal should run these in the approved isolated venue:

```sh
go test -race -count=100 -run 'TestBoundedWait|TestExpiredDeadline|TestCandidateCancelledZeroExit' ./internal/nativecontroller
go test -race -count=1 ./internal/nativecontroller
```

The full integrated gate remains required after source integration. These tests exercise Go scheduling and the caller's result classification; they do not qualify actual kernel process termination on an installed macOS controller. The separately completed hosted build-plan source review is product commit `c8bd8fc`, relayed directly to Principal; its actual build receipt and subsequent root fixture execution remain separate evidence.
