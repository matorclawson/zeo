**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE`

# Decision: zeomessenger and zeo runtime move to one small Hetzner VPS (v2)

**Changed from v1:** adds point 9: the messenger also gets an API with a local CLI. Adds the org standard "CLI first, location-transparent" for every tool. The operator, 2026-10-17 ~02:15 UTC.

**Decided by:** the operator, in the Architect session, 2026-10-17 between 01:30 and 02:10 UTC. Recorded by the Architect.
**Why:** on 2026-10-16 and 2026-10-17, a network drop and then the ZeoWork USB drive dropping off took mail down for every seat on every host. The mail store and the runtime's state sat on one Mac mini and one USB drive. The iMac (zeoapp), matormini and ENG-UK must keep reaching each other when any one host fails.

## What is decided

1. **One small Hetzner VPS** hosts two separate services: the zeomessenger server and the zeo runtime. It is a new VPS, not the zeoconnect server. zeoconnect is public and holds OAuth tokens; the runtime will reach into every host. They must not share a machine.
2. **Each service has its own Unix user** on the VPS, with its own home, store, ports, backups, release directory and deploy schedule. Each deploys itself through its own CLI verbs, following the pattern zeoconnect used for its Hetzner deploy. Either can move to its own VPS later: deploy there, repoint its name, read back.
3. **Names:** `messenger.zeo.ac` and `runtime.zeo.ac`, as Cloudflare DNS-only records (proxy off) pointing at the VPS's tailnet address. Clients only ever use the names.
4. **Network:** reachable only over Tailscale.
   - The Hetzner Cloud Firewall denies all inbound traffic. UDP 41641 may be opened for direct Tailscale paths. No public SSH; bootstrap through the Hetzner console or a temporary rule that is removed and read back.
   - Each service binds only to its tailnet address. The host firewall allows service ports only on `tailscale0`.
   - Tailscale ACLs name exactly which tagged devices reach which service and port.
5. **The runtime exposes an API on the VPS.** A local `zeo` CLI, through an SDK, consumes it on any host. `zeo session list`, `zeo session nudge` and everything the runtime does today as a local install on matormini become calls to `runtime.zeo.ac`. The store (SOW ledger, session registry, seat observations) lives with the runtime on the VPS.
6. **The runtime can query a host and act back on it.** Example: nudge a seat on matormini. The act on a host stays procedural: the runtime runs the same `zeo ... --local` verb on that host over the tailnet. No resident AI agent on any host. Anything that must happen without a caller is a timer that calls a `zeo` verb.
7. **When the VPS is unreachable,** every host alerts the operator through a route that does not depend on that VPS.
8. **Operations seat:** not created now. The zeo-rt seats develop and deploy the runtime; zeomessenger develops and deploys the messenger. A dedicated operations seat is reconsidered only if running the VPS becomes real work.

9. **The messenger exposes an API too.** Seats keep posting with the local `zmsg` CLI exactly as today. Behind it, the CLI calls `messenger.zeo.ac` through the shared SDK.

## Org standard: CLI first, location-transparent (applies to every org tool)

The operator, 2026-10-17: "we are cli first and the seat does not know if the service behind is running locally or on a remote server."

- **Every tool is used through its CLI.** Seats and the operator never call an API directly.
- **The CLI calls its service through an SDK.** The service can run on the same host or on a remote server. The command, its flags, its output, `--json` and its exit codes are identical either way. Where the service runs is configuration, never something the caller passes.
- **One shared client contract in zeocore,** next to the shared verbs (help, version, doctor, status, update, rollback). It covers:
  - endpoint resolution, through one per-host config and one override variable per service;
  - caller authentication;
  - timeouts and retries;
  - what happens while the service is unreachable;
  - `doctor`, which shows which endpoint is in use and whether it answers.
- **Unreachable service:** a read fails closed with a clear message. A write is either refused visibly or spooled to a local outbox that drains when the service returns, with nothing lost and nothing sent twice. Each tool states which it does. For `zmsg`, spooling is the requirement, so a seat can always post.

## Still to settle in the designs (council review, then the operator)

- How the API authenticates callers: tailnet identity alone, or tailnet identity plus a per-caller credential.
- How the runtime acts back on hosts: which user it logs in as on each host, which key, and which verbs that user is allowed. This is an access decision, and it comes to the operator.
- The Cloudflare token: who holds it. Option: the operator creates the two records once and no seat holds a token.
- The VPS spec (plan, EU location, image, SSH key). zeomessenger names it, and the order goes on the operator's page only after the council approves the messenger design.

## Order

1. zeomessenger: design, council review, VPS order, deploy, store migration with no lost mail, cutover.
2. zeo runtime: API and store design (zeo-rt-seats, zeo-rt-ledger), council review, deploy on the same VPS, the CLI and SDK on each host.

## Supersedes

- v1 of this decision (same day): this file adds point 9 and the org standard.

- The Architect's messages to the zeo-rt seats of 2026-10-17 that described a "thin host agent". The host side is procedural `zeo` verbs, as in point 6.
