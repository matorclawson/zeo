---
sow: zeoconnect-seat
n: 2
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-10-08'
updated: '2026-10-08'
genre: sow
issue_first: true
requested_by: operator directive 2026-10-08 (deploy on Hetzner VPS behind Cloudflare, domain zeo.ac)
supersedes: zeoconnect-seat-SOW-01-recon-and-first-deliverable.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: e68fc98
reference_repo: rodriveracom/profrod-site@59ddd05a (read only)
done_when: The operator and the elders accept this design, its blockers have owners, and SOW 03 can implement the deploy templates in zeoconnect with no server or Cloudflare write.
restaufwand: 5  # steps left before go-live: elder acceptance, operator inputs (§6), SOW 03 templates, authorized migration venue + receipts, attended first release
ledger:
  - claim: profrod-site-hetzner-pattern-understood
    state: FINDING
    commit: profrod-site@59ddd05a
    gate: "none — read-only study of a sibling repository"
    check: "read docs/hetzner-operations-v1.md, docs/hetzner-pomar-migration-v1.md, docs/cloudflare-free-tier-v1.md, deploy/hetzner/*"
  - claim: runtime-dependencies-have-linux-arm64-wheels
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — lockfile inspection, not an install"
    check: "uv.lock: every compiled runtime package has a cp314/abi3 manylinux aarch64 wheel; only the dev tool ruff lacks one under that tag"
  - claim: broker-serves-the-device-api
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — source reading"
    check: "app/main.py composes /v1/device/*, /v1/connections and the relay only under RuntimeProfile.BROKER; browser, sign-in and setup only under WEB"
---

# zeoconnect seat — SOW 02: Hetzner and Cloudflare deployment design

**Stream:** `zeoconnect-seat` · **SOW:** this file, rev 1 · **DoD:** a design the operator
and the elders can accept. After that, SOW 03 implements the templates in zeoconnect.
Nothing in SOW 03 writes to a server or to Cloudflare.

This is preparation only. No server, DNS record, Cloudflare setting or credential was
created or read.

## 1. What profrod-site did (the pattern to reuse)

From profrod-site `59ddd05a`:
- `docs/hetzner-operations-v1.md`;
- `docs/hetzner-pomar-migration-v1.md`;
- `docs/cloudflare-free-tier-v1.md`;
- `deploy/hetzner/`.

**Management access:**
- **Hetzner:** the pinned official `hcloud` CLI (1.70.1) on matormini. The operator
  created a native context with a Read & Write API token. The token lives only in the
  CLI's own 0600 config, never in Git, chat, arguments or the VPS. Every write is
  preceded by a read; every change records the before and after state.
- **Cloudflare:** the official `cf` CLI (beta) with a named OAuth profile. Writes are
  reviewed with `--dry-run` and read back afterwards.

**Server:**
- one CAX11 (ARM64, 2 vCPU, 4 GB) in Nuremberg, running Ubuntu;
- labels `project`, `app`, `environment` and `managed-by`;
- daily backups (+20%), no extra Volume.

**Firewall:**
- 80/443 open;
- 22 only from the management hosts' public addresses;
- the application ports stay private.

**Release model:**
- The release is built and fully verified off the server.
- The VPS never installs dependencies or builds anything.
- A verified, hash-inventoried archive is uploaded over pinned SSH.
- A root-owned fixed actuator (`activate-v1.py`), reachable only through one `sudo`
  rule for a dedicated deploy user, unpacks it into an immutable
  `/srv/<app>/releases/<sha>` directory. It then tests the candidate on a spare
  loopback port, switches the `current` symlink, health-checks, and rolls back on
  failure.

**Runtime and secrets:**
- One non-root runtime user with a nologin shell.
- systemd hardening: `ProtectSystem=strict`, `NoNewPrivileges` and memory caps.
- Secrets sit only in a root-owned 0600 `/etc/<app>/runtime.env`, which the operator
  enters on the VPS through hidden input.

**TLS and caching:**
- Caddy terminates origin TLS.
- Cloudflare Free sits in front with Full (strict) TLS and two origin-respecting cache
  rules (public content cached, private requests bypassed). Purges are done by hand at
  release time.

**Database and DNS:**
- The database stays on Supabase. Nothing database-related moved to the VPS.
- DNS was cut over only after HTTPS, credentials and acceptance checks passed, and the
  old origin was kept for rollback.

## 2. How zeoconnect differs

profrod-site is mostly static content whose job is caching. zeoconnect is the
**connective tissue**:
- it holds organisations' provider credentials in custody;
- it runs OAuth callbacks and approval pages;
- it serves a device API to paired machines;
- it brokers provider calls.

So:
- **nothing is cacheable**;
- **every byte is private**;
- **the attack surface is the product**.

## 3. Target shape

### Hostnames under `zeo.ac`

`connect.zeo.ac` is a good name, and per-app subdomains (`core.`, `runtime.`,
`broadcastingstudio.`) are a sound convention. zeoconnect's browser cookies are already
`__Host-` prefixed (`app/web/browser.py`). That makes them host-only, so a sibling
subdomain can neither read nor overwrite them. No cookie may ever be set with
`Domain=.zeo.ac`.

zeoconnect needs **two** public hostnames, because the runtime profiles split the routes
(`app/main.py`):

| Hostname | Profile | Serves |
|---|---|---|
| `connect.zeo.ac` | WEB | sign-in, `/auth/callback`, account, setup pages, `/v1/human/organizations`; later the enrollment start, callbacks and approval pages (#722 C53: WEB receives the callback) |
| `api.connect.zeo.ac` (name proposed) | BROKER | `/v1/device/*`, `/v1/connections`, `/v1/artifacts`, invocation, the YouTube relay |

**Revolut:** the JWT `iss` must equal the redirect domain (#722). `connect.zeo.ac` answers
the callback-hostname question that has been open since #722 C11; it replaces
`connect.zeroemployee.org`. The Google OAuth redirect URIs and the Supabase Auth site and
redirect URLs must be registered for the same host.

### Database stays on Supabase

Postgres, Vault and the Supavisor 6543 pooler stay on Supabase, exactly as profrod-site
did. Reasons:
- Custody depends on Supabase Vault (only the DEK is wrapped there).
- `Settings.assert_production_ready` requires the 6543 pooler.
- A self-hosted PostgreSQL would breach the standing limit and #722's "no new database
  venue".

**Gain:** a fixed Hetzner IPv4 gives the broker a **static egress address**. That lets
Supabase network restrictions, and any Revolut IP allowlist (asked in #722 C11, never
answered), name exactly one address. Vercel could not offer that.

### On the VPS

**Two runtime users, `zeoconnect-web` and `zeoconnect-broker`:**
- each has a nologin shell and its own systemd unit;
- each has its own root-owned 0600 `EnvironmentFile`.
- **The WEB file never contains the broker database URL.** This repeats the existing
  `Settings` refusals at the operating-system level.

**Processes:**
- uvicorn on loopback only, for example WEB on `127.0.0.1:8100` and BROKER on
  `127.0.0.1:8200`, plus a spare candidate port per profile for activation tests;
- systemd hardening copied from `profrod-site.service`;
- a `MemoryMax` per unit.

**Caddy:**
- serves both hostnames, using a **Cloudflare Origin CA** certificate (or ACME DNS-01);
- trusts Cloudflare's published ranges as proxies, so the real client address is taken
  from `CF-Connecting-IP`. uvicorn then trusts only `127.0.0.1` for forwarded headers.

**Release:**
- the same actuator design as profrod-site: an immutable `/srv/zeoconnect/releases/<sha>`;
- a candidate health check of `/healthz` on both profiles, with rollback.

**Building the artifact without building on the VPS:**
- Every compiled runtime dependency has a manylinux aarch64 wheel for CPython 3.14
  (`uv.lock`; checked).
- So the Mac can assemble a complete Linux ARM64 environment from the lockfile, for
  example `uv pip install --python-platform aarch64-manylinux_2_28 --python-version
  3.14 --only-binary :all:` into the release tree.
- It hash-inventories the result and ships it.
- The pinned CPython 3.14 for ARM64 is installed once, verified by digest, like
  profrod-site's Node.
- **No `uv sync` or `pip install` runs on the server.**

**Scheduled jobs:**
- None exist yet; nothing schedules `expire` (#722 open item).
- When they come, they are systemd timers on the BROKER unit's identity.
- They are never duplicated with another scheduler.

### Hetzner Cloud

**Server:**
- one CAX11, Ubuntu LTS, IPv4 and IPv6, daily backups;
- labels `project=zeroemployeeorg`, `app=zeoconnect`, `environment=production`,
  `managed-by=pomar`.

**Location:** put it next to the Supabase project's region. Vercel ran in `lhr1`, so the
Supabase project is probably in London or Frankfurt. That is to be confirmed: #722 still
asks whether `make deploy` ever created the project.

**Firewall:**
- 443, plus 80 for redirects only, **from Cloudflare's IP ranges only**, so the origin
  cannot be reached around the proxy;
- 22 only from the management hosts' public addresses;
- ICMP allowed;
- outbound open (Supabase, Revolut, Google, updates).

### Cloudflare (`zeo.ac` zone, Free)

These rules differ from profrod-site's.

**DNS:**
- `connect` and `api.connect` as proxied A and AAAA records pointing at the server's
  `::1` host address, not the `/64` network (profrod-site's lesson);
- keep any mail records.

**TLS:**
- Full (strict);
- Universal SSL;
- Always Use HTTPS;
- HSTS on the two hostnames;
- minimum TLS 1.2;
- **Authenticated Origin Pulls** (Free) with Caddy requiring the Cloudflare client
  certificate, so only Cloudflare can reach the origin.

**Cache: none.** One Cache Rule, Bypass cache, for both zeoconnect hostnames. The app
already sends `no-store` on refusals; it must send it on every response, which is a
SOW 03 item.

**No content transforms on these hosts:**
- Rocket Loader off;
- Email Obfuscation off;
- Automatic HTTPS Rewrites off;
- no HTML or JavaScript injection, including Zaraz and Web Analytics.

These alter OAuth and approval pages and break integrity.

Zone-wide settings are shared by every `*.zeo.ac` app, so set these per hostname with
**Configuration Rules**, not zone-wide.

**Bot and security:**
- **Bot Fight Mode off** on `api.connect`, because it challenges non-browser clients and
  would block paired devices.
- Security Level medium on `connect`.
- One Free rate-limiting rule on the sign-in, enrollment, device-authorization and token
  endpoints.
- WAF custom rules: only allow-lists for the known paths. Never a challenge on a
  callback path.

**Free-plan limits that bind zeoconnect:**
- **100 MB request body.** The YouTube relay's current 4.5 MB chunk limit, sized for
  Vercel, is fine and could rise, but must stay under 100 MB.
- **100 s proxy read timeout.** Vercel allowed 300 s (`vercel.json` `maxDuration`). Any
  provider call that can take longer must become asynchronous or be bounded below 100 s.
- **No WebSockets assumption.**

**Logs:** never log `Authorization`, cookies, query strings on callback paths, or
provider payloads. The existing callback log filter (`install_callback_log_filter`)
already covers the application side; Caddy access logs need the same redaction.

## 4. Is CAX11 enough?

**Yes, for capacity.**
- The VPS runs only two small Python processes and Caddy. Postgres stays on Supabase.
- Expect roughly 150–300 MB per uvicorn process. A worker or two per profile fits easily
  in 4 GB.
- The 20 TB of traffic covers even the YouTube relay if it is ever enabled, since chunks
  stream and are not held in memory.
- profrod-site measured about 350 MiB peak for a heavier server-rendered Node handler on
  the same size.
- ARM64 is fine: every runtime wheel exists for it.

**Measure before claiming it:** a short soak after deployment, recording peak resident
memory per unit.

**But:**
1. **Dedicate it to zeoconnect.** Do not co-host `core.`, `runtime.` or
   `broadcastingstudio.` on this server. It is the custody host: compromising any
   co-hosted app's process reaches the BROKER's database identity and the custody
   functions. Other apps can share the *zone*, never the *host*.
2. **Whether WEB and BROKER share one host is a question for the elders.** The design
   ruled distinct Web and Broker deployment identities (hosted-readiness SOW-15, PR 4).
   On Vercel these would have been separate projects. On one VPS, the separation is
   Unix users, separate environment files and systemd sandboxing, so root on the host
   still reaches both. Two CAX11s (about €12/mo) restore host-level separation.
   **Recommendation:** one host for the alpha, with the elders' explicit acceptance;
   two hosts before real member credentials are admitted.

## 5. Blockers that are not technical

1. **Deployment is frozen by design (#722).**
   - The receipt guard refuses all 17 migrations until each has a receipt from an
     **authorized non-production PostgreSQL venue**.
   - That venue has not been authorised; it is an operator decision.
   - The elders also said not to get around the freeze by writing a receipt.
   - A server can be prepared, but nothing that needs the schema can go live until this
     is lifted.
2. **Moving from Vercel to Hetzner changes an architecture the elders reviewed.** That
   covers the Web/Broker identity separation, the Supavisor assumption and preview
   isolation. This design should go to the elder for issue 722 before any server write.
3. **Credential admission stays barred** until the enrollment, entitlement and
   confirmation acceptance gates pass (README). Going live serves sign-in and health,
   not custody.
4. **No banking writes and no Revolut requests** remain in force. A live sandbox read
   (#724, #722) is a separate authorisation.
5. **This seat's standing limit is "no VM, container, PostgreSQL deployment or cloud
   resource".** The operator creates the server, the Hetzner project and the zone.
   This seat writes nothing to Hetzner or Cloudflare until the operator authorises
   writes for this deployment explicitly.

## 6. What the operator provides

- **Hetzner:**
  - a project for zeo;
  - `hcloud context create zeo-production` run by the operator (or via `! <command>` in
    this session), so the token never passes through chat;
  - the CAX11 and its location.
- **Cloudflare:** the `zeo.ac` zone added, and an attended `cf auth create zeo-operator`
  sign-in.
- **SSH:** the management hosts' public addresses (matormini, eng-uk) and the public key
  for a dedicated `zeoconnect-deploy` user.
- **Supabase:** confirmation of whether the zeoconnect Supabase project exists and its
  region (#722 question).

## 7. Next: SOW 03 (proposed)

Implement in zeoconnect, as a reviewed PR with no server or Cloudflare writes:
- `deploy/hetzner/`: two systemd units, the Caddyfile, the actuator and the bootstrap,
  adapted from profrod-site for Python and two profiles;
- the off-server Linux ARM64 artifact builder and its verifier;
- a `make hetzner-release` gate that replaces the Vercel scripts. The receipt guard stays
  first in `main()`.
- `no-store` on every response;
- a review of the `Settings` assumptions (loopback binding, proxy trust; the Supavisor
  6543 requirement kept);
- a Cloudflare runbook for `zeo.ac` with the exact Configuration, Cache and WAF rules
  above, written as `--dry-run`-reviewable commands;
- tests on SQLite and fixtures only.
