# Runtime release attestation: first source slice

sow: zeo-rt-SOW-715

`internal/releaseattestation` adapts the closed proof, fixed policy and
unavailable collector from Pomar SOW90 source
`a772cf94f8eec128406a892928d0dfc2f165960c`. The received 12-file archive is
20,188 bytes, SHA256
`28bcc5afb4394138280036f35284674f86e16bf002444e5de7c6554ada8c6171`.
The three `internal/nativeattestation` Go files and their tests form the
adaptation baseline. Canonical encoding, public-key fingerprinting and native
signature verification come from its `internal/result` files. This PR does not
copy the private-key loader, arbitrary signing method, VM entitlement checker
or filesystem publisher. There is no dependency on a Pomar module or new tool.

The candidate Runtime schemas are `zeoruntime.native-artifact/v1` and
`zeoruntime.native-policy/v1`. Native signatures cover the artifact schema,
NUL and exact canonical document bytes. Historical Pomar, closure, raw-result
and reader-verdict signatures are incompatible. These schemas require shared
review and consumer adoption before use; this source enables neither.

The expected policy includes a merge-receipt hash and a sealed publication
input: London eligibility day, its exact UTC midnight cutoff and clock-policy
hash. The proof must match those independently supplied expectations. Date
shape and London DST cutoff validation are independent of the verifier's
current day. A valid signature or syntactically valid receipt hash does not
authenticate a merge receipt, demonstrate that a build consumed the controlled
day, establish key revocation or admit an execution. Those facts require the
later authenticated intake and protected observer.

The public collector always refuses with `ErrHeld` and `ErrUnavailable`;
its observer port is package-private and has no installed implementation.
Tests use only temporary synthetic keys and a same-package fake observer.
Complete original/lifecycle, Wait, streams, artifacts, cleanup, durable freeze,
cancellation and replay checks are retained. Missing or revoked observations
never produce collected proof. No key is generated or loaded by production
code, and no CLI, signing endpoint, callback registration or service is added.

The historical fixed recipe still allows only absolute make,
`--no-print-directory hetzner-ci`, Darwin/arm64, two fixed inputs and the
portable `release.json.gz` artifact. It is not yet the complete current ProfRod
recipe. In particular this PR does not attest the later derived tar or expose
a final target release-incarnation ID. The actual controlled-date recipe
adapter, package-to-tar custody and signed incarnation must be reconciled
before collection can be connected. Nothing may reinterpret this success
wire as failure/UNKNOWN recovery, live readiness or installed policy.

Later slices must implement the approved SOW's authenticated zeomerger receipt
intake, original-to-final incarnation, protected native observer, Runtime
service key custody, operator pause/revocation, fixed target generation fence,
exact-incarnation health/readback/rollback and crash recovery. They require
their own review, exact-head ENG qualification and explicit adoption. The
current attended operator release remains separate.

Qualification runs only on ENG-UK: the full documented `make verify` and
`make verify-publish` on the exact committed head, including the ported refusal
controls plus changed receipt/day/clock, legacy-domain and London DST tests.
No fixture proves production authority, real target compatibility or signing
service readiness.
