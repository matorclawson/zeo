# First resource phase authority slice

sow: zeo-rt-SOW-715; Architect source_go_1739; Council contract-v2 PASS.

`internal/phaseauthority` is an unwired verification component. The request
schema carries identifiers and digests only. Duplicate, aliased and unknown
fields are rejected through the existing `authorityjson` implementation and
closed canonical member-name checks, including signed nested scope fields.
The verifier uses a private live system clock at entry, after issuer lookup and
immediately before returning a verified binding; it rechecks both observation
windows, signed expiry and context, without resetting an original clock.
An independent Ed25519 approval binds the exact spec, budget, source, worker,
policy, usable dependency closure and limits. Signatures cover the original
bytes prefixed by `zeo.phase-approval/v1` and one NUL byte.

The installed composition supplies a pinned policy, a fresh protected issuer
producer and current source/stop/closure observations. None is loaded from the
request. There is no production provider, key loader, network endpoint, store,
reservation or actuator in this slice. Missing configuration refuses. Test
signers and provider fixtures exist only in `_test.go` files; no request field
can choose them. The opaque verified result is not wire-constructible and
grants no execution, settlement, merge, install or publication authority.

The current receipt scope is dispatch proof only. A successful Linux run does
not qualify Agenda's source gate. Current tip must match the approved source;
branch-history membership is insufficient. A request's submit key deduplicates
intent and does not approve it. Atomic claim, durable intent, pull, original E,
UNKNOWN notification/recovery and once settlement remain later owner work in
the existing Runtime store and worker adapter.

Actual Hetzner and worker-host protected custody, source-read credential,
worker image/profile, signed Controlling budget and installer are unbound.
The rodbot root-equivalent gap keeps activation off. No operating authority is
created by passing a fixture provider to these source tests. Production trust
composition and its independent review remain required.

This source is authored, not formatted, compiled, tested, qualified or installed.
Candidate tools require the admitted execution venue. Local commit hooks run
gofmt on staged Go; those hooks must not be bypassed to publish this draft.
