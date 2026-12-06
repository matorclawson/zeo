# Named private runtime HTTPS composition

Council basis: [org #763, 6052072460](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6052072460). Development uses `runtime-dev.zeo.ac`; `runtime.zeo.ac` belongs to the designated operational authority. `connect.zeo.ac` names the existing ZeoConnect issuer. Machine names are administrative, not App service identities.

## Runtime integration

Protected startup may supply `Coordinator.OperatorHTTPS` with:

- `ServiceName`: exactly the development or operational runtime name.
- `Address`: the independently selected local Tailscale IP and explicit port. Wildcard, public, ordinary LAN and DNS listen addresses are refused; loopback is accepted for local qualification only. A hostname is never resolved to decide which interface to expose.
- `Certificate`: the owner's certificate provider in place. Each new TLS handshake requires the configured SNI name and an unexpired certificate valid for that name; session resumption is disabled so an older session cannot bypass these current checks. The provider can rotate certificates without restarting the runtime. This composition discovers no credential file, issues no certificate and copies no key.
- `HTTP`: the existing runtime/policy identity, bounded concurrency, current existing-issuer verification/runtime-owned mapping and required metadata audit callbacks. Missing dependencies refuse startup before opening runtime stores. `Coordinator.OperatorHTTPHandler` supplies dispatch through the existing normal backend and enrolment transaction.

`Run` listens only after acquiring its ordinary writer fence and recovering the runtime stores. A listener failure is a startup failure; an unexpected serving failure cancels the coordinator and enters normal fenced shutdown. The fixed API is direct TLS and HTTP/1.1 `POST /v1/operator/request`, with unchanged version-1 Request/Reply and operation correlation. No actor method can install this configuration. No new CLI activation or permanent service is provided until the actual existing-issuer and owner certificate configuration are bound.

Shutdown first fences all socket and HTTPS ingress, closes transport connections, and waits for actual handler return, including authentication and completion audit. At most 64 handlers enter the tracked wrapper; excess calls get a fixed busy response before invoking authentication/audit/backend callbacks. The existing per-handler concurrency limit also applies. A deadline or lost TCP connection does not free writer custody. `pending_http_handlers` names outstanding handlers in the conservative shutdown report; the existing reconciliation mechanism releases the daemon fence only after all mandatory owners drain. This is essential when a disconnected request still records an admitted operation's completion.

## Owner deployment prerequisites

Source qualification does not establish any of these live facts:

1. DNS-only records for runtime names target the actual host's Tailscale address; `connect.zeo.ac` targets its actual hosted issuer. Cloudflare's proxy is a different traffic path, not tailnet membership. Public DNS can reveal the names/addresses without granting access.
2. The actual tailnet policy explicitly permits the intended enrolled Operator devices and service port. Binding a tailnet-range IP does not prove the host is using Tailscale, the policy's least-privilege scope, or external unreachability.
3. Owner-managed ACME DNS-01 supplies a publicly trusted exact-name certificate and automated renewal. Custom `zeo.ac` names are not covered merely by Tailscale's built-in tailnet-name certificates. DNS credentials stay narrowly scoped and outside agent workspaces; this code neither obtains nor changes them.
4. Existing issuer verification observes current opaque-grant expiry/revocation and resolves explicit issuer device/account/organisation to RT device/Operator/revision mapping. Registration, token refresh, runtime enrolment and execution leases remain separate. The inspected ZeoConnect source has not yet supplied a runtime-facing verification/registration endpoint; no endpoint or competing issuer is invented here.
5. App's owner composes HTTPS through existing pairing/credential custody, verifies hello's actual runtime/Operator identity and preserves its original unsent operation, request and payload. A lost response is reconciled under that original identity, not retried as a second logical operation.

Record the deployed endpoint URL including its actual selected port, certificate name/validity, actual tailnet policy binding, issuer/mapping source and runtime/device revisions. Then observe three boundaries on the same deployed composition: an authorised App connects; a reachable unauthorised client is refused; access outside the permitted network path fails. In-memory loopback qualification proves source behaviour only, not those deployed network or human acceptance results. Do not put tokens, challenges, keys or message bodies in receipts.

The existing dedicated SSH-route message exchange continues alongside this work. The stopped expired rendezvous requires current owner authentication/incarnation/assignment/session facts when participants are ready. Its old helpers are not replayed, and HTTPS preparation does not replace its original operation or impose a new council gate.

References: [Go HTTP server closure and shutdown](https://pkg.go.dev/net/http#Server.Shutdown), [Tailscale address ranges](https://tailscale.com/docs/concepts/tailscale-ip-addresses), [ACME DNS-01](https://letsencrypt.org/docs/challenge-types/).
