# SOW-02 follow-up: runtime-owned GitHub access and executor clock admission

Operator direction, 2026-09-19. Design/acceptance backlog, not an implementation
or activation prerequisite added to PR133. Preserve SOW-01 and its R8 scope.

## One runtime bridge, including the standalone Codex actor

Reuse the existing guarded git/gh grammars, socket, seat profiles, delivery
authority and Keychain custody. Enrol the currently standalone actor through
that admission path; it requests GitHub operations over the socket and never
receives credentials in its environment, files, logs or tool replies. Inspect
the actual installed route and its grants before claiming it supports a given
operation. Do not create a second generic shell or credential proxy.

The runtime chooses a repository-scoped App installation credential for supported
operations. Where user identity is required, use a runtime-held seat credential
only under an independently admitted seat grant. Proposed identity mapping from
the Operator: matorclawson authoring, Principal publication, Sparring strategy
review, Steward approval. These are proposed duties, not new credentials or
live seat assignments. Verify actual numeric subjects, repository permissions,
App API support and reviewer independence before admission. App capability and
repo scope must be checked per operation; a preceding successful identity lookup
does not attest the credential actually used for the effect.

Acceptance: fixed operation grammar; actor-to-seat checks; exact repository/head
and branch bindings; draft and author/reviewer restrictions; least-privilege App
permissions; tokens retained only by runtime; durable effect IDs and reconciliation
after lost replies; no silent replay of comments, pushes, PR creation or reviews;
no fallback to agent OAuth when runtime/Keychain is unavailable. Qualify negative
cases for wrong actor/repository/head, expired admission, author self-approval,
rotated identity, unavailable Keychain and ambiguous effects. Consolidation with
CI dispatch remains part of the same runtime authority, not worker credentials.

## Current authentication falsification

One requested read from this agent process: gh auth status lists matorclawson but
exits 1 reporting an invalid credential; gh auth token also exits 1 with no stdout.
Token stdout was never printed or saved. This is consistent with a Keychain
retrieval/session problem, but the exact denial was not established by those exit
codes. Operator terminal access succeeds. No more login attempts or credential
copies. Keep the export/execution relay for SOW-01. Evidence:
clock-recovery-v2/agent-auth-falsification.json.

## Clock sanity belongs in executor admission

The observed Lima SyncTime setter is now correlated with all 63 retained backward
steps. The Operator removed only guest-agent CAP_SYS_TIME; the complete following
900-second trace observed 560461 samples and zero realtime/monotonic regressions.
NTP remained active; reported offset moved from +266.510ms to -6.583ms and frequency
from +500.000ppm to +76.909ppm. Frequency is the reported discipline correction,
not by itself a calibrated measurement of oscillator error.

Define a bounded pre-admission clock observation and its freshness/uncertainty
policy, pin executor identity and active time-setter configuration, and retain
clock evidence with the run. Decide how ongoing regressions invalidate temporal
evidence during execution and how the controller handles that result. Sampling
cannot prove absence of every step; monotonic stability alone does not prove UTC
accuracy. Keep the separate durable controller timestamp/causality finding in
SOW-02-clock-ordering-finding.md. No production guard changes here.
