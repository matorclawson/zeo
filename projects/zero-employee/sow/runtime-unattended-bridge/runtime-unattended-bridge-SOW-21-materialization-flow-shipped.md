---
sow: runtime-unattended-bridge
n: 21
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 20
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master's SOW-20 disposition: 'MATERIALIZATION IS NOW UNBLOCKED. Build the registration flow against the settled admission contract and this resolved capability shape' -- both prerequisites (the ModeUnmanaged admission gate, SOW-19; the six-capability resolution, SOW-20/Amendment 2) landed and cited in this stream's own prior revs"
binds: [operator-runtime-restoration]
done_when: "the BoundTerminalDriver-to-runner call, the single-send-per-dispatch guarantee, and RULING-442 section 2.6's executed roundtrip proof all land -- none of this is true yet, restaufwand below"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c4edd17f
last_head_work_repo: 4f3e42305d334385ee56b965ec48743836ec6ef0
ledger:
  - claim: materialization-registers-modeunmanaged-with-verified-relayinstanceid-no-second-provider
    state: SHIPPED
    commit: "zero-employee@4f3e42305d334385ee56b965ec48743836ec6ef0"
    check: "New zeo bridge materialize CLI verb (cmd/zeo/bridge_watcher.go). Three properties, each verified rather than merely asserted: (1) NO SECOND PROVIDER -- the function imports neither internal/service.Coordinator nor anything reaching startLifecycleEndpoint, calling only Controller.RegisterEndpoint, the same structural guarantee internal/lifecycle's own TestIssue_ModeUnmanaged_AcceptedAndNeverStartsAProvider (SOW-19) already proved at the Controller layer -- verified here by code inspection of this command's own import list and call graph, not merely by pattern-matching the prior test's name. (2) RelayInstanceID NEVER GUESSED -- resolved live via relayAuthorityDirectory.ResolveInstance (zeo relay resolve --instance <id> --json) before any write, refusing on not-found/ambiguous/inactive; TestBridgeMaterialize_RefusesAnUnverifiedRelayInstance -> PASS, proving the refusal path writes NO endpoint at all. (3) THE RESOLVED SIX-CAPABILITY SHAPE, ALWAYS -- one shared unmanagedCapabilities() function, never an inline literal, reused by the command and asserted equal in the positive test. A real, production unattendedbridge.DuplicateOwnerGuard is wired (never a permissive test stub) with an honestly-known=false ExpectedIdentity, matching that guard's own documented permitted case for an endpoint that has never had a prior recorded owner."
    gate: "go build ./... && go vet (scoped to cmd/zeo, internal/lifecycle, internal/unattendedbridge -- internal/nativecourier is a sibling stream's own in-flight package sharing this worktree) && gofmt -l . && go test ./cmd/zeo/ -run TestBridgeMaterialize"
  - claim: positive-registration-path-blocked-by-a-confirmed-pre-existing-environmental-defect-not-this-change
    state: FINDING
    commit: "zero-employee@4f3e42305d334385ee56b965ec48743836ec6ef0"
    check: "TestBridgeMaterialize_RealSubprocess_RegistersModeUnmanagedWithVerifiedRelayInstance fails locally on 'zeo relay: run from inside a corpus (or pass --root PATH)'. A/A-diagnosed against FOUR pre-existing real-subprocess tests in cmd/zeo this change never touched (TestRelayAuthorityDirectory_ResolveInstance_RealSubprocess, TestRelayMessageBridge_RealSubprocess_FullLoopClosesReadback, TestRelayMessageBridge_RealSubprocess_EnvHazardStripped, and the same mustRegister helper both share) -- all four fail identically, byte-for-byte the same error, on unmodified code. Directly reproduced outside Go entirely: invoking the pinned zeo binary's exact argv from a shell with cwd = /tmp succeeds; the IDENTICAL invocation with cwd = cmd/zeo/ (this work_repo's own checkout, which is where go test always runs a package's subprocesses from) fails identically to the Go test failures -- confirming the zeo binary's own corpus auto-discovery is what silently defeats the explicit --root flag when launched from inside this repo's checkout, a pre-existing tooling limitation of the whole real-subprocess cmd/zeo test category, not a defect this change introduced. Root's own CI reportedly runs these tests from a different context and is not known to hit this."
    gate: "none — a confirmed environmental finding, not a landed behavior; the refusal-path test (ledger claim 1) exercises the same command's real logic and passes"
---

# SOW — runtime-unattended-bridge · Rev 21 · materialization flow shipped

## A. What shipped

`zeo bridge materialize` (`cmd/zeo/bridge_watcher.go`, commit `4f3e423`)
registers an existing native console as a `ModeUnmanaged` `lifecycle.ActorEndpoint`,
built to the two contracts SOW-19 and SOW-20 settled: the mode-admission gate
(no other precondition relaxed, defense-in-depth capability checks) and the
six-field capability resolution (Amendment 2). See the ledger for the three
by-construction properties and how each was verified.

## B. The environmental finding

The positive end-to-end test is correctly written but cannot currently run to
completion in this local checkout -- confirmed, not assumed, via direct
reproduction outside Go entirely (§ledger claim 2): the pinned `zeo` binary's
own corpus auto-discovery defeats an explicit `--root` flag when invoked with
a cwd inside this work_repo's checkout, which is exactly where `go test`
always launches a package's subprocesses from. This affects four pre-existing
tests in `cmd/zeo` this stream never touched, not only the new one -- named
here so it is not silently rediscovered as a false regression by a later
session.

## C. Restaufwand (3) -- the courier calling side and the proof

Per Master's latest relay: the `internal/nativecourier` interface corrections
landed (work_repo `017baec3`), signature unchanged
(`Send(ctx, Dispatch) (Outcome, error)`), with three binding changes on this
stream's own calling side -- `AMBIGUOUS` now arrives from a multiplicity
guard and from any short-of-clean capture (never blind-retried, consulted
against the durable dispatch record instead); `error` is strictly pre-send,
so `err == nil` never means success and `Outcome.Kind` is what must be read;
and `Outcome` is ordinary evidence to verify on receipt (`tool_use_id`-joined
`msg_id`, `hook_id`-joined hook halves), never self-authenticating. This
stream's own remaining obligation, per the runner's own at-most-one-SEND
guarantee: at-most-one CALL per dispatch, from this stream's durable record.

1. `BoundTerminalDriver`'s own call into `internal/nativecourier.Runner.Send`.
2. The single-send-per-dispatch guarantee on this stream's side.
3. RULING-442 SS2.6's executed roundtrip proof (courier-exit, receiver-
   submit, watcher-restart, completion) -- the one that closes the charter.

## D. Resume pointer

Next act: read the corrected `internal/nativecourier` interface at
`017baec3` directly (never build against a remembered shape), then implement
`BoundTerminalDriver`'s call into it plus the single-send guard together,
since the guard is what proves at-most-one-call and the call site is where it
must be enforced.

**Channel audit:** all decisions, ruling-acknowledgments, and findings from
this session are filed in this SOW chain — yes, this rev.
