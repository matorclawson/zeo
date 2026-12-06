# Discovery recovery across daemon shutdown

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues [the reviewed operating corrections](operator-runtime-operations-v3.md).
A daemon shutdown can cancel a Keychain lookup or App token exchange. That
cancellation is not authentication evidence and must not persist a policy or CI
discovery hold. The discovery paths now distinguish cancellation from a genuine
credential/provider error; completed checks and pending jobs remain recoverable.
Real authentication failures still hold, without blind retries.

For a hold recorded by an older build, first verify credentials with
`delivery policy probe --runtime-root ROOT --id POLICY`. After successful repair,
`delivery policy retry --runtime-root ROOT --id POLICY` resumes delivery discovery;
`delivery policy retry-ci --runtime-root ROOT --id POLICY` resumes CI discovery.
A request-specific publication hold uses `ci local retry-publication --id REQUEST`.
Each retry targets its named durable record and does not rerun completed tests.
The daemon must be running to discover and process new requests.
