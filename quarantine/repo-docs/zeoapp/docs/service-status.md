# Services in Running

Services shows endpoint observations separately from Cockpit's review/CI
snapshots. It uses the existing typography, semantic colours and page chrome;
status labels are information, Refresh is a button. The page does not create a
second organization hierarchy or an always-visible search bar.

The Architect's disposition `ans_1a07d84b187db207` assigns catalogue ownership
to ZeoApp. `catalogue/services-v1.json` (`catalogue/v1`) is the reviewed bundled
list; producer seats change their own entries through a fork-to-gold source PR.
Its consumer seat is the deployment consumer named by the producer, not an App
principal. Five surfaces are seeded; three have null read adapters until owner
contracts exist. Only declared, implemented adapters are read. A missing/invalid
catalogue causes an explicit unavailable state and zero probes. New arbitrary
URLs cannot inherit the existing health adapter. This is not a device discovery,
enrollment or authority catalogue.

ProfRod owner `msg-profrod-profrod-status-catalogue-owner-facts-20261012-v1`
registers product `profrod-site`, producer/owner `profrod`, deployment consumer
`profrod-ops` and canonical product URL `https://www.profrod.ai/`. Contrary to the
earlier seed proposal, the owner confirms no adopted public health/version JSON
endpoint or public schema. These fields remain null; the private loopback
health route is not polled, and a homepage 200 is never a release/health receipt.

Rasa owner `msg-rasa-rasa-community-status-catalogue-20261012` confirms product
`rasa-community`, producer/owner `rasa`, consumer `rasa-ops`, and no public
machine-readable health/version URL. Endpoint/schema/adapter remain null. Its
proposed status shape is not adopted as a serving contract.

First supported reads: `GET https://connect.zeo.ac/healthz` and
`GET https://broker.connect.zeo.ac/healthz`, as supplied by ZEOconnect owner
`ans_e0c5a3a7ccedbc7e` on 2026-10-12. The Broker URL needs tailnet reachability,
but these two health routes need no credential. Both observed responses were
`{"status":"ok","database":"supabase"}`. Owner correction
`ans_002b347e277cea49` confirms this route runs `select 1` on its own database
connection and refuses with 503 if that fails. The database name is a backend
label; an OK body reports a shallow database round trip, not schema, custody,
provider health or actor liveness. A 200
without the typed body is not a green status. No release/version pin is inferred
from the health body.

Two bounded serial reads run only while the page's window is visible, the App
and scene are active, and online, every
30 seconds, or on explicit Refresh. Each GET has a five-second deadline and
16 KiB body bound; existing transport refuses redirects/auth challenges. Cookie
and credential stores are disabled. Offline and example/practice sessions make
no new requests, late offline replies are discarded, and observations older
than 60 seconds (or ahead of the local clock) show Out of date. Only the latest
two observations stay in memory. No database/run copy, retry loop, disk cache,
private socket, grant enrollment or provider/control API is added.
The existing containing window's occlusion/minimisation and application-activity
notifications suspend polling; the observer creates no window. Manual Refresh
is cancelled on suspension or disappearance as well as the automatic task.

The first page does **not** discover every app: the owner has not supplied that
catalogue. Pomar workload status and provider connection status are visibly
unavailable until their supported read contracts and any required App identity
exist. Runtime owner `ans_3a53b51de55f082b` confirms the local actor-chart export
is not a common remote health door. Keep manager reachability, environment state,
workload health, actor progress and freshness distinct when adding those sources.

Native decoder/transport fixtures run with `make service-health-test`, included
in `make verify`. GUI and connected App acceptance require separate receipts.
