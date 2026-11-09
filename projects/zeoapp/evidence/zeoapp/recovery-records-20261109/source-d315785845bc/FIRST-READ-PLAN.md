# PROPOSED ZeoApp first authenticated read — no execution grant

## Goal and actual state

The operator wants to begin managing the organization in ZeoApp. The first
bounded milestone is one real authenticated connection/capability read from
the supported Broker path. It is not a provider write, live deployment or
proof that the Broker exposes organizational work management.

Already observed: health200typedOK for WEB/Broker and a no-bearer
protocol1 GET /v1/connections returning401 with the response protocol1 header.
Owner ops reports both live0.1.0a1+3c9,0.2 staged/held, no recorded admitted App
device. Existing allowlist contents were not read; absence is not proved.

## Concrete receiving and App work before any operator approval request

1. Architect selects the current paired-device pilot or the held0.2 application
   route, and the approved actual operator-App device/account and credential
   custody. Do not borrow sharedrodbot, a build-account identity or another
   device. This is not permission to migrate accounts.
2. Agree the native-App integration with the credential owner. Core is asked
   for an existing release-pinned pairing/credential-holder interface. Reuse
   an opaque in-memory grant provider if supported; do not add a new vault or
   put device/access/refresh tokens in arguments, logs, records or SQLite.
3. Prepare and review the actual App pairing flow and its negative/expiry/
   cancellation tests before asking the human to approve anything. The current
   App connection composition is local/SSH; its prepared Runtime HTTPS adapter
   is not a Broker pairing UI, credential holder or installed door.
4. For the current device route, a human signs into WEB and approves the named
   App at /device. Ops then requires the explicit Architect/operator admission
   ruling, its filed/council-reviewed allowlist script and a deployment/restart
   window. Ops has not been asked to inspect root env or prepare/apply/restart.
   No existing deployment hold is lifted. No studio service is touched.
5. Resolve any required Runtime product-door/principal boundary explicitly.
   Installed zeo0.13.0 exposes no such CLI and Runtime supplies no current App
   principal/adoption receipt. The published1.4 policy/source shape cannot be
   inferred as installed enforcement: Connect says the three refusals are
   only in the recording double at3c9. A source gap is not an admission grant.
6. Only after an admitted binding, send one NEW GET /v1/connections, header
   ZEOconnect-Protocol-Version1, via the agreed path. No redirects, ambient
   cookies/credential lookup or invented route; bounded typed JSON,1MiB limit,
   verify response protocol1/no-store semantics per the pinned contract.
   Grant tenant/account derive server-side; never make a caller-supplied org
   name into authority. Do not claim org identity from a list that omits it.
7. Record the nonsecret serving/device/admission/response receipt: exact host/
   account binding, release, operation, time and approved metadata only.
   No authorization/token material or provider content goes into evidence.

## Product behavior

Keep public service reachability, authenticated provider connections,
Architect availability and authorized org actions visibly distinct. A public
health200 must never enable management buttons. Keep the familiar organization
→ project → stream context and gate each action on the server's actual supported
capabilities/current admission. One global connected flag cannot substitute
for those facts.

Begin with the server's connection IDs, providers, external identity, status,
operations and resource metadata, with freshness. No arbitrary URLs or
unadvertised provider operation. Keep one bounded binding-scoped in-memory
snapshot; suspend/discard late reads on Offline, account/device/generation
change and revocation. Leave existing local SQLite org-document cache in
place; there is no need for Redis or per-run database copies for this small
read. Credentials never enter that cache.

Org management then needs the actual Runtime/Architect receiving contract;
Connect explicitly knows no admitted one today. A connection list does not
create project/stream/todo/approval authority or a durable action route.

## Tests, studio and release

Source-only preparation is on matormini/ZeoWork. Candidate Swift/CLI/native
tests remain on ENG-UK/zeobuild under existing admission/two workers after its
live-studio resource boundary is confirmed. Current attendance is required for
any later real App UI. No studio process/service/window/config/account/native
host operation has run. Production signing/install/release/deploy/allowlisting
remain their own governed steps. The current milestone is BLOCKED on actual
admission plus an owner-approved App custody/composition path, not completed
by fixtures, a recording double, source approval or reachability.
