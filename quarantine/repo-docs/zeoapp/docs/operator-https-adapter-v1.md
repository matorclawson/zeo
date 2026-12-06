# HTTPS client adapter v1

`OperatorHTTPSGateway` carries the existing version-1 request/reply through
`POST /v1/operator/request`, against RT main
`4ff4e3b6de189af986058ac753c2ae8b2c41509d`. It is a prepared transport adapter;
the installed App still uses its existing local/SSH enrollment. Pairing UI,
issuer verification/mapping, listener, certificates and live acceptance remain
owner integration work. No connection file, credential or outgoing queue is migrated.

Pairing must supply `OperatorHTTPSAuthority` with the independently verified
runtime epoch, Operator, runtime device and organisation. The endpoint is a
location, never that authority. Planned private locations are
`https://runtime-dev.zeo.ac/v1/operator/request` and
`https://runtime.zeo.ac/v1/operator/request`. There is no default operational
endpoint, discovery, DNS change or development-to-operational fallback.

The existing credential owner supplies a current opaque access grant through
an in-memory callback bound to that authority. The adapter does not decode it
as a JWT, rotate it, acquire provider credentials or persist it. Its session
disables cookie, credential and response stores; TLS uses system certificate
validation with TLS 1.2 minimum. Redirects and HTTP authentication fallback
are refused. Both input and streamed output are bounded, with a 42-second
transport deadline. Errors never include tokens, URLs, headers or raw network
diagnostics.

Every private call first verifies `hello` against all four paired identities
and an enrolled scope in the same organisation. An explicit request scope
cannot address another organisation. The callback must observe the current
issuer grant; RT independently rechecks issuer mapping, enrollment revision,
expiry, revocation, capabilities and organisational scope at admission.

Transport preparation does not move a saved request. When pairing composition
attaches this adapter, it must keep the original operation, exact body and
destination and require the saved runtime authority, independently of hostnames.
It must not rebind a development queue to an operational enrollment. Reply
correlation remains per channel. The prepared SSH operation stays untouched.

There is no application retry. Timeout, cancellation or a lost reply gives no
evidence that a runtime operation was cancelled or refused. In particular,
`operator.audit_unavailable` after dispatch requires inspection/reconciliation
of the original operation. A new operation ID is never the retry policy.
Closing an App/HTTP channel does not terminate the runtime or recipient.

`make https-protocol-test` uses a native `URLProtocol` fixture without sockets,
an issuer or a provider. It checks authority/destination/correlation, refusal,
redirect, reply bounds, offline policy, cancellation and unchanged payload and
operation ID. `make load-integrity-test` separately exercises the existing
notes-model entry point with corrupted tiny/sparse fixtures and asserts its
helper is never launched. Neither is a live TLS, network-access, organizational
admission or human workflow verdict.
