# Org-chart receiver v1 and authenticated read view

sow: zeoapp-SOW-34 rev13 / actual Architect03:05 and superseding ans_12c04a06f0b8961f03:22. App owns receiver and merged view; Seats owns qualified v2 local collection, Runtime owns supervised workers, host/store/custody and deployment. This is the short security-design read explicitly requested by Architect; source and tests follow without an invented extra permission vote.

The two collectors send only their local chart every600 seconds. The receiver has a dedicated tailnet-only listener; it obtains the connection's actual TCP peer from the server socket and asks the local tailscaled WhoIs API over its Unix socket. It compares Node.StableID against exactly two Root-provisioned sender bindings (Mac mini, ENG-UK). Request JSON, Host, forwarded headers, DNS names and claimed IP/node IDs cannot authenticate. Unknown peers, loopback/public peers, denied/unavailable WhoIs and mismatched body host/node are refused. A public/Caddy proxy cannot supply a trusted identity header; loopback/proxy peer is rejected. Runtime must supply the actual installed LocalAPI version/socket permissions and prove the positive/denied path before activation. No sudo/helper, Tailscale policy/Serve/state mutation or privileged proxy is added.

This uses the actual [Tailscale identity boundary](https://tailscale.com/docs/concepts/tailscale-identity) and the [pinned reference WhoIs call](https://github.com/tailscale/tailscale/blob/v1.104.2/client/local/local.go). API compatibility with the installed daemon is an acceptance check, not inferred from documentation. No generic HTTP endpoint or forwarded header is used as an identity probe.

## Superseding authentication rule

Receiver v1 uses Tailscale node identity under Architect03:22. Connect device-grant introspection is not implemented and is explicitly deferred by that ruling. No actual grant is claimed: propose envelope producer.grant_ref=null for this v1 binding, with the remaining exact fields from Seats'494d1f6 HOST-LOCAL-RECEIVING-CONTRACT retained. Seats/Runtime must acknowledge this one material contract adjustment; no credential enters the JSON/store/logs. Future Connect verification is additive only after its implementation, assignment and qualification. Operator-facing data still requires actual ZEOconnect identity-only sessions and the explicit operator-principal allowlist; tailnet collector identity never becomes human permission.

## Envelope and durable generation

Accept only zeo.org-chart-host-envelope/v1, collection_scope HOST_LOCAL, exact producer host/node/source commit/source SHA and an installed Root-authorised epoch. Sequence is an integer persisted by the producer across restarts. Caller-selected higher epochs are refused; Root issues a new binding only through its recovery path. Validate exact UTF-8 chart_json bytes/length/SHA before parsing zeo.org-chart/v2 and its one-host scope. Source time equals payload generated_at_utc, stays exact, and never comes from ingress time. Proposed payload cap16MiB and bounded envelope/HTTP cap34MiB; oversized content refuses rather than truncates. No raw pane content or provider/private transcript is allowed.

Use one dedicated SQLite data store with FULL durability and a bounded owner-provisioned capacity, append-only immutable payload+receipt rows and per-host head. One transaction inserts the artifact/receipt and advances the head. Schema triggers reject update/delete of accepted artifacts. No store is auto-initialised after loss: startup requires explicit Root-provisioned state/bindings, and missing/corrupt state refuses until Root recovery. Retention/capacity/archive policy is Root-owned; no eviction/reset in this receiver. At capacity ingestion refuses, preserving prior accepted heads.

Per host: old epoch/sequence refuses; same CURRENT generation+same payload hash returns the original receipt without another append or fresh observation; same generation+different hash conflicts. A newer valid sequence advances once, with concurrent/restart/partial-write controls. An already accepted but now older generation refuses under the old-generation rule, leaving the current head untouched; this resolves the ordering/idempotence boundary explicitly for review. No cross-host sequence comparison is meaningful. Different Root-authorised source/epoch is an installed configuration change, never taken from an upload.

## Merged view

The App reads immutable per-host heads and exposes only allowlisted v2 display fields. Preserve per-host producer/generation/source hash/source cutoff/ingress time and missing-host gaps. Stale after600s, unavailable or future/inconsistent observations remain stale/unknown; refreshing does not renew them. A fresh Mac snapshot cannot mask missing/stale ENG data. Duplicate or unexpected host/seat binding is a mismatch, not two verified seats. Presence, declared owner, authenticated owner, wake route, notification/read and resumed work remain independent; source data cannot establish authentication or useful work. Raw observations, local paths, probe errors, arbitrary HTML and private data are never rendered.

The new read-only service composition (source1de7782) reuses existing Connect Sessions; identity-only, no actions/refresh, explicit actual operator-principal partitions. It does not depend on Messenger actions, Mantle/model/provider execution, private-copy review or macOS497 installer setup. Caddy/TLS/DNS and CD on merge are Runtime/Connect/operator deployment steps, not source qualification. UI initially serves ownership/reported observations; an authoritative needs-me queue remains a named separate data gap.

## Required evidence and dates

Source/control tests: real peer versus forged header/body; unknown/denied WhoIs; wrong host/node/source/epoch; UTF-8/hash/size/schema/host-scope bounds; old/conflicting/identical replay; concurrent append, transaction crash/rollback and receiver restart; missing state/full capacity; stale/missing host; private-field omission and false ownership/progress claims. ExistingApp whole gate plus browser/real host integration remain required before qualified PR/activation. Actual peer/store/epoch/source IDs are unassigned at this cutoff, so fixtures are not an installed producer or receiver receipt.

Target: App receiver source+controls05:30Z29Oct, Seats qualified v2 producer10:00, Root worker plus App receiver installed15:00, read-only view18:00. Those last dates require actual admitted qualification, node/epoch/source/store binding, human identity-only PR-B/registration and DNS/TLS/CD. The human-sign-in migration venue is still uncommitted; 18:00 is not yet a substantiated delivery promise. Root supplies exact DNS target/host/Caddy binding by06:00 for the operator's permitted ONE manual Cloudflare record. No seat runs cf or the Cloudflare API.

## Adopted deltas after the short read (29 October)

Actual Architect `msg-architect-architect_receiver_r1_r2_zeoapp` adopts Council
R1–R4. Source requires tailnet address plus Linux SO_BINDTODEVICE, refuses
unsupported/denied binding, and adds mocked option-order/failure controls.
Runtime still owes actual ingress-mode/rule proof and a real other-interface
negative test before activation. Maximum sequence advance is four from the
current head or initial Root minimum. This limits a single huge-jump lockout;
any process on an authorised host can still forge content or repeatedly advance
within the bound. No collector-process or work attestation is claimed.
Receiver authenticates before body read, has finite connections/deadlines, and
v2 freshness is now1200seconds (two producer intervals), superseding600 above.

Actual Architect `ans_94dd76967db75b0b` (03:55 ruling) authorises v0 as a separate
tailnet-only operator view. It shares the direct-peer WhoIs and interface rule,
but has an entirely separate explicit operator device StableID allowlist,
supplied by Architect and excluding both producer nodes. Authenticate every
route including HTML/assets, check the exact Host authority, refuse all writes,
queries and auth/action routes; recheck the device after chart I/O. No proxy,
cookie, body, header or producer identity confers operator permission. The
browser polls every30seconds and clears on refusal; a cached display lease is
at most60seconds. No public route/DNS is needed for v0. The v1 public Connect
identity-only composition remains unchanged and blocked on its actual setup.

Implementation interfaces and residuals are in
`app/ConversationWeb/ORGANISATION-SERVICE.md`; candidate modules are
`chart_receiver.py`, `chart_transport.py`, `chart_viewer.py` with mandatory
`test_chart_receiver.py` controls. This is source awaiting qualification and
review, not installed evidence, an adopted host binding or a live URL.

Council04:37 `msg-zeocouncil-zc-zeoapp-v0-viewer-read-20261029` reads f80 transport
and viewer in full and finds the bounded shape ADEQUATE with V1 should-fix.
Applied V1: both listeners authenticate at accept/handler setup before any HTTP
stream parsing; a ten-second total wall-clock shutdown bounds the whole
request, alongside inactivity limits. Added admission/refusal/timer and actual
socket-pair drip controls, not yet run. This supersedes any inference that the
original five-second per-recv timeout was a total deadline. Council did not read
receiver storage or tests; no such approval is transferred. Org filing remains
Ledger add-only carry, with council RECCHK on the carry PR, no separate index.
