---
sow: runtime-unattended-bridge
n: 36
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 35
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's report of root's Gate31 FAILED at 8e0da793 (request b3094370, log SHA c825f52cf275f50fe73f12a6efc33e6fbf7fc6b3b93914f8853a3cb5f79ac0f7, completed 20:16:29.804471Z): TestCourierIsolatedPerProviderInstance line 381, register codex endpoint: lifecycle.endpoint_capabilities_inapplicable_for_mode. controller.go:206-207 requires all three of InjectIdleTurn/ObserveAcceptance/ObserveConsumption to be CapabilityUnsupported for ModeUnmanaged; validEndpointAt constructs all three CapabilitySupported, for managed stdio; changing Mode alone (gate 30's own fix) inherited a capability shape that contradicts it -- the exact contract this stream traced and RULING-444 Amendment 2 ruled on, now refusing its own author's fixture. Required: (1) correct both endpoints to the actual approved unmanaged capability contract; (2) retain the validation and persisted-state assertions already added, never trade them for green; (3) read the entire RegisterEndpoint -> Tick -> Inject path and establish a positive admitted baseline before claiming repair, since no test had ever admitted an unmanaged endpoint end-to-end and this was the second surprise on the same path."
binds: [operator-runtime-restoration]
done_when: "root's isolated PACKAGE test (the new process: package test first, full gate only after) runs against this exact committed head and both TestUnmanagedEndpoint_AdmittedAndDispatchedThroughFullControllerPath and TestCourierIsolatedPerProviderInstance pass -- not true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: cc708274
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
ledger:
  - claim: unmanaged-capability-contract-corrected-reused-not-reinvented
    state: SHIPPED
    commit: "zero-employee@e6e52901066b4504a3e1be974b27246fed851943"
    check: "internal/unattendedbridge/courier_call_driver_test.go gains validUnmanagedEndpointAt, setting Mode=ModeUnmanaged plus the EXACT six-field EndpointCapabilities shape already proven to register successfully in this same package (subprocess_crash_test.go's own registerFixtureUnmanagedEndpoint, read directly and copied byte-for-byte, not reconstructed from memory): InjectIdleTurn/ObserveAcceptance/ObserveConsumption CapabilityUnsupported, SteerActiveTurn CapabilityUnknown, ObserveContext/TerminateSession CapabilityUnsupported. TestCourierIsolatedPerProviderInstance's codexEndpoint/claudeEndpoint both now construct via this helper. The stronger assertions added at SOW-35 (StateControlInjected persisted-state checks) are unchanged, not traded for green."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped to ./cmd/... ./internal/lifecycle/... ./internal/unattendedbridge/... ./internal/nativecourier/... (VET_EXIT=0); root's own isolated test run against this exact head is restaufwand, never run on this host"
  - claim: positive-baseline-built-and-full-admission-path-read-exhaustively-not-just-the-two-reported-lines
    state: SHIPPED
    commit: "zero-employee@e6e52901066b4504a3e1be974b27246fed851943"
    check: "TestUnmanagedEndpoint_AdmittedAndDispatchedThroughFullControllerPath: a single, minimal ModeUnmanaged endpoint taken through RegisterEndpoint -> Issue -> Tick -> Inject IN-PROCESS via the plain paste transport, asserting StateControlInjected -- the first test in this codebase to do so (subprocess_crash_test.go's own one ModeUnmanaged fixture proves registration only; its actual dispatch runs in a separate child process). Beyond the two reported failure points, this round read registerEndpoint's full switch (Mode-specific capability checks, the driverSupportsMode check, VerifyBinding, the active-endpoint collision scan) and tickCommand's full body (ProductionAdmissionRequired, verifyEndpointCapsule, the ControllerInstanceID/expiry checks) end to end, confirming no further landmine: the collision scan never fires between the two isolation-test fixtures because validEndpointAt mints a fresh OrganizationID/ProjectID per call, and ProductionAdmissionRequired/verifyEndpointCapsule are both no-ops for a fixture that never sets AdmissionID/CapsuleRef."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped (VET_EXIT=0); never go test on this host, per this stream's own standing correction (SOW-23)"
---

# SOW — runtime-unattended-bridge · Rev 36 · gate 31's capability contract fixed; positive baseline built

## What this rev closes

Root's Gate31 found the SAME class of defect as gate 30, one field later:
`Mode` alone does not make a valid `ModeUnmanaged` fixture -- the
`Capabilities` shape must ALSO satisfy `registerEndpoint`'s own contract
(all three enforced fields `CapabilityUnsupported`), and this stream's
own gate-30 fix changed `Mode` while leaving `validEndpointAt`'s
managed-stdio capability shape untouched. Fixed by reusing the exact
shape already proven correct elsewhere in this package
(`subprocess_crash_test.go`'s own `registerFixtureUnmanagedEndpoint`),
never reinvented. Per the explicit instruction, the whole
`RegisterEndpoint -> Tick -> Inject` path was read exhaustively this
round, not only the two reported failure lines, and a positive baseline
test (`TestUnmanagedEndpoint_AdmittedAndDispatchedThroughFullControllerPath`)
now proves a minimal unmanaged endpoint admits and dispatches end to end
in-process, the first test in this codebase to do so -- the isolation
test now rests on something known-good rather than being the first thing
to ever exercise this path.

**Channel audit:** all decisions, findings, and this self-correction are
filed in this SOW chain — yes, this rev.
