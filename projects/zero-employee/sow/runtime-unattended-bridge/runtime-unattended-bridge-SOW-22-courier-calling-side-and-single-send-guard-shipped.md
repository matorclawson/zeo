---
sow: runtime-unattended-bridge
n: 22
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 21
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master relaying the corrected internal/nativecourier interface (work_repo 017baec377dd9e70b59e3f0848f04f889d537b65, signature unchanged: Send(ctx, Dispatch) (Outcome, error)) and its three binding changes on this stream's own calling side -- AMBIGUOUS now arrives from a multiplicity guard and from any short-of-clean capture, never blind-retried; error is strictly pre-send so err == nil never means success and Outcome.Kind must be read; and Outcome is evidence to verify on receipt, never self-authenticating -- with the explicit instruction to build the calling side against the interface, not against a passing test suite that does not exist yet, since none of the runner's own regression cases have been executed"
binds: [operator-runtime-restoration]
done_when: "a live ListAgents-based NativeTargetResolver production implementation exists and RULING-442 section 2.6's executed roundtrip proof lands -- neither is true yet, restaufwand below"
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 9091fa15
last_head_work_repo: 2927a7b58faf50cc0fb03b943460628b07233710
ledger:
  - claim: boundterminaldriver-calls-the-corrected-courier-interface-through-a-testable-abstraction
    state: SHIPPED
    commit: "zero-employee@2927a7b58faf50cc0fb03b943460628b07233710"
    check: "Read internal/nativecourier/courier.go directly at this stream's own current HEAD (confirmed 017baec3 is an ancestor via git log --oneline -1 -- internal/nativecourier/ scoped to HEAD, not git log --all, after an earlier confusion between the two) before writing any calling code, per Master's explicit instruction. Added CourierSender, a small interface BoundTerminalDriver depends on instead of the concrete *nativecourier.Runner -- the same depend-on-an-interface discipline Transport/Targets/Recipients/Messages already hold in this file -- so the calling side is unit-testable without a real subprocess, pinned binary, or guard, none of which this package may invoke in a test. A nil Courier field preserves the existing Transport.Deliver path byte for byte: go test ./internal/unattendedbridge/... -> ok, including TestBridgeSubprocess_BoundTerminalDriver_CrashDuringSend_ReconciledAmbiguousAcrossRestart (SOW-20's own gate-25 fix) unaffected."
    gate: "go build ./... && go vet (scoped to cmd/zeo, internal/lifecycle, internal/unattendedbridge, internal/nativecourier) && gofmt -l . && go test ./internal/unattendedbridge/..."
  - claim: all-three-outcome-kinds-and-the-strictly-pre-send-error-contract-handled-distinctly
    state: SHIPPED
    commit: "zero-employee@2927a7b58faf50cc0fb03b943460628b07233710"
    check: "Four tests against fakes only (no real subprocess/binary/guard): TestBoundTerminalDriver_Inject_CourierSuccess proves Courier.Send receives the exact resolved native target and the exact fenced payload, and Inject returns valid injection evidence on OutcomeSuccess; TestBoundTerminalDriver_Inject_CourierRefusal proves a confirmed non-send reconciles as an Inject error, the same shape a Transport.Deliver error already gets; TestBoundTerminalDriver_Inject_CourierAmbiguous proves Inject returns REAL injection evidence with NO error on OutcomeAmbiguous -- never collapsed into a failure that would invite a retry on top of a possibly-already-sent message -- letting relay.py's own already-proven ambiguity machinery resolve it later; TestBoundTerminalDriver_Inject_CourierPreSendError proves a bare error from Send itself (nothing could have been sent) is treated exactly like a Transport.Deliver error. All four PASS."
    gate: "go test ./internal/unattendedbridge/ -run TestBoundTerminalDriver_Inject_Courier -v"
  - claim: single-send-per-dispatch-guard-shipped-and-proven-atomic
    state: SHIPPED
    commit: "zero-employee@2927a7b58faf50cc0fb03b943460628b07233710"
    check: "New CourierCallStore (courier_call_guard.go): Claim uses os.O_CREATE|os.O_EXCL, called AFTER the native target is resolved and validated and BEFORE Runner.Send is ever invoked -- mirroring the runner's own corrected validate-then-claim ordering at its layer (Master's relayed correction). TestCourierCallStore_ClaimIsAtMostOnce proves a second claim for the same fence is refused as ErrCourierCallAlreadyClaimed even when byte-identical to the first (this guard's job is 'at most one CALL', not 'at most one distinct value' -- explicitly NOT writeImmutable's idempotent-on-match semantics, which would have been the wrong contract here), that a different fence claims independently, and that Lookup distinguishes never-claimed from claimed. PASS."
    gate: "go test ./internal/unattendedbridge/ -run TestCourierCallStore_ClaimIsAtMostOnce -v"
---

# SOW — runtime-unattended-bridge · Rev 22 · courier calling side and single-send guard shipped

## A. Read the interface directly, first

Per Master's explicit instruction ("build the calling side against the
interface, not against a passing test suite that does not exist yet"),
`internal/nativecourier/courier.go` was read in full at this stream's own
current HEAD before any calling code was written -- confirming
`Send(ctx, Dispatch) (Outcome, error)`'s unchanged signature and the three
binding changes directly from source: `Outcome` is not structurally
unforgeable (evidence to verify, not trust); the error channel is strictly
pre-send (every path past the subprocess start returns an `Outcome`,
`Ambiguous` at minimum); and `AMBIGUOUS` covers both interruption and any
correlation mismatch, never silently promoted or demoted.

## B. What shipped

- `CourierSender` -- a testable interface `BoundTerminalDriver` depends on
  instead of the concrete `*nativecourier.Runner`, matching this file's own
  existing discipline for `Transport`/`Targets`/`Recipients`/`Messages`.
- `NativeTargetResolver` -- the RULING-442 §2.5 live-resolution seam for
  `Dispatch.Target`, deliberately an interface so this build did not have to
  wait on the real `ListAgents`-based implementation.
- `CourierCallStore` (`courier_call_guard.go`) -- this stream's own half of
  RULING-440 Amendment 2's at-most-once guarantee: an atomic
  `O_CREATE|O_EXCL` claim before `Send` is ever called, refusing a second
  call for the same fence outright.
- `Inject`'s new courier branch (fully additive; `nil` `Courier` = the
  existing paste-transport path, byte for byte), handling `Success`,
  `Refusal`, and `Ambiguous` each distinctly -- see the ledger for the exact
  reconciliation each one gets.

## C. Restaufwand (2) -- what remains before the charter closes

1. The live `ListAgents`-based production `NativeTargetResolver`
   implementation (the interface exists and is wired; nothing implements it
   for real yet).
2. RULING-442 §2.6's executed roundtrip proof (courier-exit, receiver-
   submit, watcher-restart, completion) -- the one that closes the charter.

## D. Resume pointer

Next act: the live `NativeTargetResolver` (a `ListAgents` call, live,
verified, never guessed -- the same discipline `RelayInstanceID`'s own
resolution in the materialization flow already holds), since the executed
roundtrip proof needs a REAL native target to dispatch against, not a fake
one.

**Channel audit:** all decisions, ruling-acknowledgments, and findings from
this session are filed in this SOW chain — yes, this rev.
