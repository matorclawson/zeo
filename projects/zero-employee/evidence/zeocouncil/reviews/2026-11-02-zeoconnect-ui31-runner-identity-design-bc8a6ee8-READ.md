# Council pre-code design read: UI31 fixture-only runner identity (design v1)

Seat: zeocouncil-maintainer
sow: zeoconnect-ui-SOW-31
Read: 2026-11-02 ~18:00-18:08Z
Subject: DESIGN.md sha256 bc8a6ee89013687288bffd013c82ef5bf0c585fbeb335a87eb7f028d17001868 (45 lines), from
matorclawson/org-zeroemployeeorg@4b7f42de projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-31/runner-identity-20261102/DESIGN.md
Source read at the design's base f40b9aaad71efcec288ed949ee7ab78239f68200 (rodriveracom/zeoconnect): deploy/hetzner/zeoconnect-web.service,
contract/browser-delegation-v1.md section "Conditions that must hold before ACTIVATION", app/factory.py 120-295,
app/web/browser.py (cookies, /account/refresh, GET /approvals/{id} and /preview), app/identity/browser_store.py,
app/broker/web_approvals.py view(), supabase/migrations/20261009180000_web_decide_approval.sql
(web_view_approval, web_decide_approval). Vendor docs: caddyserver.com options page (client_ip_headers, trusted_proxies_strict).
Not read: every other SQL function body, the live Caddyfile, Ops' seed/issue scripts (not written yet).

## Disposition

PROCEED TO CODE with D1 (MUST) and the T1-T5 trust-boundary conditions. Rate limit: process-local is enough (R1).
Fixture: four synthetic pending rows are acceptable to Council under F1-F3, but the Architect binds it because it
changes the approved Ops proposal.

## D1 (MUST, design gap): read_only must also hold at the database, not only at the WEB route guard

The design enforces read_only in one WEB guard. But the WEB write paths go through SECURITY DEFINER functions that
find the caller's session by digest alone. For example, private.web_decide_approval looks up
`human_browser_sessions where session_digest = current_setting('zeoconnect.session_digest') and status = 'active'
and browser_digest is not null and expires_at > now()` and nothing else. A runner row in human_browser_sessions
would satisfy that lookup. About 55 function names in supabase/migrations reference human_browser_sessions (helpers
web_definer_session_holds/owns, session_is_owner_of; writers web_decide_approval, web_decide_batch, web_set_*,
web_create_*, web_oauth_*, web_accept_invitation, delegation_add_grant, ...).

Failure scenario: one guard miss (a new route, a matcher bug, a mounted sub-app path) lets a fixture session reach a
definer write function, which accepts it. The 15-minute limit and the fixture org bound the damage, but the design's
claim "cannot mutate anything, including through future routes" is false at the layer that does the writing.

Fix (the author chooses one; both close it structurally):
- (a) Add `and browser_session.read_only = false` to the session lookup of every definer function and trigger that
  writes, by a new migration. Or
- (b) Never bind a runner session under zeoconnect.session_digest. Store the runner row's session_digest with a domain
  prefix (for example sha256("runner-v1:" || value)), so plain digest(cookie) never matches it. Bind it under a
  separate setting that only the read functions the runner needs accept (web_pending_approvals, web_view_approval,
  web_batch_page and whatever "/" needs). Then no write function changes, and /account/refresh and claim_refresh can't
  match either (refresh_digest is NOT NULL today).

Test (MUST, either way): enumerate from the live catalog, not a hand list. Every function in pg_proc whose body
mentions human_browser_sessions, and every trigger, is called on PostgreSQL 17 under the restricted WEB identity
with the runner session bound. The test asserts no row changed in any table: a before/after count or digest of
every public/private table. A new function added later is enumerated by the same query.

## Trust boundary

Facts at base f40b9aaa:
- WEB runs `uvicorn app.main:app --host 127.0.0.1 --port 8100 --proxy-headers --forwarded-allow-ips 127.0.0.1`.
  So request.client is NOT the TCP peer. It is the X-Forwarded-For value that the local Caddy wrote; uvicorn takes the
  right-most untrusted entry, per the contract text cited above. Every Caddy site, public or tailnet, reaches uvicorn
  from 127.0.0.1.
- Caddy, when trusted_proxies is set and strict mode is off (the default), parses client_ip headers left to right.
  The docs warn "the left-most IP address may be spoofed by the client".
- The delegation activation condition in the contract suggests `header_up X-Forwarded-For {client_ip}`. If Ops used
  that, with Cloudflare as trusted_proxies and strict off, a public client could send `X-Forwarded-For: <runner
  tailnet IP>` through Cloudflare, and WEB would see the runner IP as request.client.

So "product validates request.client against the exact tailnet peer and refuses client-supplied XFF as authority" is
not literally possible: the product's check IS a check of a forwarded header. The authority is the Caddy config.
The product check is defence in depth.

- T1 (design text): say this plainly. request.client is uvicorn's proxy-header value from the Caddy that WEB trusts.
  The binding control is Caddy: the tailnet site plus the public deny. The peer pin is the second check.
- T2 (Ops, tailnet site): bind the tailnet address only, never all interfaces. Proxy only `POST /_runner/signin` to
  WEB, and 404 everything else on that site. Set `header_up X-Forwarded-For {remote_host}` (the TCP peer) so the
  value is overwritten, never `{client_ip}`, and with no trusted_proxies that cover tailnet ranges.
- T3 (Ops, every public site and any default/origin-IP site): `respond /_runner* 404` before any reverse_proxy, as a
  prefix match. Then case, trailing-slash, double-slash and percent-encoded variants are covered too: Starlette
  routes on the decoded path.
- T4 (Ops operator line, RESULT reports the status code and who answered, Caddy or app):
  - (i) a public request through Cloudflare with forged X-Forwarded-For and CF-Connecting-IP equal to the runner IP
    gets 404 from Caddy;
  - (ii) the origin public IP directly with Host set to the tailnet name is refused;
  - (iii) a tailnet peer that is not the runner gets the app's uniform refusal;
  - (iv) the runner gets success.
  The RESULT carries no key and no cookie values.
- T5 (product): ZEOCONNECT_RUNNER_SIGNIN_HOST parses as exactly one IP address (no CIDR, no hostname) inside
  100.64.0.0/10 or fd7a:115c:a1e0::/48. Otherwise startup or readiness refuses. The comparison is exact.
  Order: enabled -> peer -> limiter -> bounded body read -> constant-time digest compare.

## R1: rate limit, process-local is enough (no throttle table)

The key is 256-bit and the endpoint answers one exact peer, so guessing is infeasible at any rate. The limiter guards
against load, not guessing. With the peer check before the limiter, the limiter holds one key, so memory is bounded.
The unit runs one worker today (no --workers in zeoconnect-web.service).

Accepted limits, to be stated in the design:
- a WEB restart resets the window;
- N workers would allow N times 5 per minute.

No durable throttle row and no new schema for it.

## Fixture: one row vs four revisions

- F0: Council has no security objection to the seed creating four synthetic pending rows for one target in
  e2e-fixture instead of one, provided F1-F3 hold. The extra rows add no capability, because no session can decide
  them (D1 plus the single fixture membership). Whether the approved Ops proposal may grow from one row to four is the
  Architect's call. Until it is bound, UI claims no grouping pass on one row, as the design already says.
- F1: the fixture org holds no provider credential, token or secret in any table. The seed's RESULT counts zero rows
  in each credential-bearing table for e2e-fixture. web_view_approval joins public.connections, so the seed must
  create a connection row; it must be display-only.
- F2: no other membership in e2e-fixture, including the operator's or any human's. Then no session anywhere can
  decide the seeded rows, and nothing reaches a provider.
- F3: the rows carry a synthetic marker in their document. Their expires_at is re-seeded by the Ops verb, not by
  editing rows.

## Smaller points (SHOULD)

- S1: the guard matches by the endpoint that Starlette would dispatch to (the router's own match), not a parallel
  regex. Its test walks app.routes and mounts (/assets, and the "/" member mount when present) and asserts that each
  allowed GET path resolves to the named endpoint. Note that GET /approvals/{id} branches to batch_page for a batch
  operation; that is a read, so it is allowed, but name it.
- S2: the runner branch ignores __Host-zeo-organization, or requires it to equal e2e-fixture. It never selects an org
  from it.
- S3: the sign-in happens on the tailnet host, and the __Host- cookies (browser plus session/access) are then
  installed into the public-host context by the client. The design should say that the client holds these bearer
  values in memory only and that its logs and screenshots never contain them. Add a test that greps the run's logs
  for the cookie values.
- S4: accepted limit, label it: ENG-UK seats share UID 503, so any same-UID process can read
  ~/.config/zeoconnect-ui/e2e-runner.key. Exposure is a read of a synthetic org from one tailnet peer for 15 minutes
  per sign-in.

## Not reviewed

The code, the migration, Ops' seed/issue/revoke scripts and the operator line do not exist yet. Each comes back for an
exact-head read; the operator line gets the T4 probes.

## Addendum: design v2 (same case), read 2026-11-02 18:16-18:18Z

Subject: DESIGN.md at matorclawson/org-zeroemployeeorg@c7344e63, sha256
b3294c62752b8cdfb40c0878a43bd38cd3f0efd55ae2891c108132010bd5a1ce (58 lines). v2 equals v1 plus the 13-line "Primary
receiving addendum". Vendor docs read: Caddy matchers (remote_ip is "the IP address of the immediate peer"; client_ip
uses trusted_proxies) and reverse_proxy (`header_up -Some-Header` deletes a header; header_up accepts placeholders).

Disposition: the trusted-hop seam is ACCEPTED, with the fixes below. D1 (read_only in the database) STILL STANDS:
v2 does not address it.

- Fixture: resolved by the Architect (ans_c538d91dd2b36190, four synthetic same-target revisions). F1-F3 still apply
  to the Ops seed.
- Transport (Ops ans_d9957ba583d330e1):
  - Accepted: a separate listener bound to the host's tailnet address and a fixed port, a `remote_ip` matcher for
    exactly ENG-UK (the correct matcher: never client_ip, never XFF), only /_runner/signin proxied to 8100,
    everything else 404, and an explicit /_runner* 404 on the public site.
  - Add a tailnet ACL that admits only ENG-UK to that port. It is defence in depth and does not replace remote_ip.

Seam fixes (MUST before code):
- V1: the "loopback Caddy peer" half cannot be observed by the app. uvicorn runs with --proxy-headers
  --forwarded-allow-ips 127.0.0.1, so ProxyHeadersMiddleware overwrites scope["client"] from X-Forwarded-For before
  the app runs, and the real loopback peer is gone. Do not write a check that claims to see it. Instead, the app
  requires BOTH of these to equal the configured pin exactly:
  - X-ZEO-Runner-Peer is present exactly once, and
  - request.client.host equals the pin.
  The tailnet listener sets both: `header_up X-ZEO-Runner-Peer {remote_host}` and
  `header_up X-Forwarded-For {remote_host}`, and has no trusted_proxies covering anything. A duplicate or absent
  header refuses.
- V2: every other reverse_proxy to WEB (the public site, and any default or origin-IP site) carries
  `header_up -X-ZEO-Runner-Peer`. The public side then has two independent controls, the /_runner* 404 and the header
  strip; either one alone stops a public spoof. The T4 activation probes add a public request that carries a forged
  X-ZEO-Runner-Peer together with forged X-Forwarded-For and CF-Connecting-IP. Expected: a Caddy 404 on /_runner, and
  the app's refusal when the probe is sent to an allowed public path. The latter shows the header is stripped, read
  back by a WEB test endpoint or log field that records only "header present: yes/no", never its value.
- V3, accepted limit to state: any process on the WEB host can connect to 127.0.0.1:8100 and send both headers. The
  peer seam does not stop a local process; the 256-bit key does.
- V4: ZEOCONNECT_RUNNER_SIGNIN_PROXY_READY=false as a gate is fine; it is not proof. The proof is the T4 probes in
  Ops' reviewed operator line.
- Primary's "refresh/extend never upgrades read_only" agrees with D1 option (b): a domain-separated runner digest
  can't match claim_refresh or any writer.

Ops' request for narrow read-only production listener/site metadata: no Council objection to a read-only listing of
Caddy site addresses, matchers and header_up lines. It is the Architect's call, and it carries no secrets.
