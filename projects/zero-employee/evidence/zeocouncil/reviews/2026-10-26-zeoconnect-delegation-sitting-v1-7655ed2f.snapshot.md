# Operator sitting: browser delegation activation for ZeoApp, SITTING v1

sow: zeoconnect-seat-SOW-19. Concerns zeoconnect-seat-SOW-18 (browser delegation, hold lifted by the Architect 26 Oct 20:57Z). 2026-10-26. Author: zeoconnect-maintainer seat (worker). Add-only. For council review; due 27 Oct 12:00Z. Nothing here was run: read-only drafting.

Sources read: `upstream/main` of the zeoconnect repo at commit `60b32f275a1e9bc2fc065cc273d4abf6027e1284` (every `path:line` below is that commit; `git show upstream/main:<path>`), the design docs `/Volumes/ZeoWork/zeoconnect/design/delegation-seat18-20261020/` (DESIGN-v1, DESIGN-v2-delta, FIXTURE-CONTRACT-v1), the earlier GitHub RUNBOOK v3 (format). No earlier SOW-18 operator-steps record exists in the org tree (grep found none). `gap: <owner>` = the repo defines no command or route for the step. `ASK:` = a value or ruling not fixed. No key, credential or digest of one appears in this file.

Short names: CONTRACT = `contract/browser-delegation-v1.md`; FC = FIXTURE-CONTRACT-v1.

---

## PAGE-READY BLOCK: "Ready when seats and ops have done their part" (not urgent; time-boxed to the 27 Oct 18:00Z demo)

**Label:** Not urgent. About 10 minutes of your time, in the Connect browser only, once ops and Messenger report ready. Plus, if you hold the database migration identity, ONE prepared line (step C4), which does not exist yet (gap).

**What.** Switch on browser delegation for the ZeoApp application: (1) you, as an owner of the organisation that owns the ZeoApp application, register its exact callbacks, audience and classes in Connect and then activate that registration; (2) the delegation signing key is generated on the production host inside the WEB service's own account and never leaves it; (3) Messenger's check credential is generated inside Messenger's account and Connect keeps only its SHA-256. You see no key and no credential at any point.

**Why him.** Only an active OWNER of the application's organisation, signed in to Connect, can register or activate (CONTRACT:70-75; `supabase/migrations/20261020120000_delegation_registration.sql:141-172`, role `owner` and the application's own organisation and account). Nobody else holds a registration verb, and a seat cannot be that person. The typed-name confirmations are his act. If he also holds the migration identity (`ZEOCONNECT_ADMIN_DATABASE_URL`, `scripts/zeoconnect_admin.py:4-6,47-51`), only that identity may add Messenger's check caller (`supabase/migrations/20261020050000_browser_delegation.sql:805-808`).

**Where.** A browser signed in to `https://connect.zeo.ac` as the owner, with the organisation chosen in the header to be the one that owns ZeoApp (ASK Q1). Pages: `/applications`, `/applications/{id}/delegation` (`app/web/browser.py:2817,3207`).

**Exact steps** (seats and ops have done everything else by then)
1. **Click path, once.** Open `/applications`, open ZeoApp (if no application named ZeoApp exists, create it with the Name field; ASK Q2). Press **Open delegation**.
2. **Check the page, no click.** Under conditions it must read: Signing key *Configured* with key id `<kid a seat sent you>`; Messenger's check credential *Configured*; Client address through the proxy *Confirmed*. If any reads "Not configured", stop: the step belongs to a seat or ops (`app/delegation/registration_web.py:46-60`, template `delegation_registration.html:35-37`).
3. **Enter the values** a seat sent you in the mail (the exact callbacks, the classes, the audience; see section 3 A) and press **Preview**. Read the preview: organisation, each callback with its host, classes, audience, member-write line, the application's expiry or "has no expiry". Registers nothing.
4. **Register.** Tick the sentence(s) shown (the no-expiry sentence `I understand this application does not expire.` if the page shows it; leave member-write unticked), type the application's name, press **Register** (`browser.py:3465`). The outcome page says `Registered. It does not serve anything yet`.
5. **Activate.** Press **Activate**: tick the no-expiry sentence again if shown, type the name (`browser.py:3474`). The outcome says `Activated for this exact revision`.
6. **Send back** the ids in section 6 (the page and the readback `/applications/{id}/delegation.json` show them; no secret is on either).

**Done when.** The readback shows `registration.state` `active`, `serving` true, `activated_revision` equal to `revision`, and `conditions` all true; a seat fetches `https://connect.zeo.ac/.well-known/zeoconnect-delegation-keys.json` and sees the key id and a public key; Messenger's fixture run reports `valid:true` for a delegation obtained through the demo (seats report).

**Undo.** Press **Suspend** on the same page (type the name; allowed in any state; stops serving from the next request and revokes nothing, `browser.py:3483`, CONTRACT:108-109). Full stop of issuing: ops removes the four signing lines from `web.env` and restarts WEB (the exchange and handoff are then not mounted at all). Check path: ops removes `ZEOCONNECT_DELEGATION_CHECK_ENABLED` from `broker.env` and restarts the Broker. Re-registration after suspend is a fresh preview.

**What the operator does NOT do:** generate, see, paste or send any key or credential; edit any host file; restart any service.

---

## 1. Fixed facts from the contract and the code (all file:line)

| Fact | Source |
|---|---|
| Status: built, NOT_ACTIVATED; no key, registration, callback, credential or dedicated service identity exists until the owner paths create them | CONTRACT:3-5; `app/delegation/__init__.py:1-9` |
| Endpoints: `GET /delegate`, `/delegate/confirm` (cookie session, CSRF, same-origin), `POST /delegate/exchange` (App backend only), `POST /v1/delegation/check` (Broker, tailnet, Messenger only), `GET /.well-known/zeoconnect-delegation-keys.json` (public) | CONTRACT:10-16 |
| WEB mounts the exchange and the key document only if `delegation_signing_key_file` is set; the handoff (`/delegate`, `/delegate/confirm`) only if that service exists; the registration page is ALWAYS composed | `app/delegation/compose.py:28-37`; `app/factory.py:221-233`; `app/web/browser.py:875-886`; CONTRACT:117-121 |
| The Broker mounts `/v1/delegation/check` only if `delegation_check_enabled` | `compose.py:62-70`; `factory.py:181-186` |
| The three activation conditions outside the database: signing key + key id configured, a check credential row active, the operator's client-address statement | CONTRACT:151-155; `registration_web.py:46-60`; `compose.py:96-107` |
| Activation is refused (`not_ready`) unless all three hold at the moment of the act | CONTRACT:104-107; `registration.py:957` |
| Owner values: 1 to 5 callbacks, 1 to 3 known classes, audience `[A-Za-z0-9._:/-]{1,200}`, member-write off by default | CONTRACT:80-88; `registration.py:41-45,184-186` |
| An application with no expiry needs an explicit acknowledgement to register AND to activate; the expiry is the application's connection-grant expiry (`grants_expire_at`), null until connections are given | CONTRACT:102-103; migration `20261020120000...sql:154-156`; `app/web/templates/applications.html:115` |
| Any change of values is a new revision that serves nothing until activated again; suspend is allowed in any state | CONTRACT:89-91,106-109 |
| Grant lifetime at most 30 days and never beyond the confirming session or the application's expiry; delegation `exp-iat` at most 900 s | `app/delegation/models.py:113`; CONTRACT:41,52-53; `__init__.py` `MAX_LIFETIME_SECONDS` |
| Issuer string is the constant `https://connect.zeo.ac` | `app/delegation/__init__.py` (`ISSUER`) |
| The audience is per registration (what Messenger expects), not a constant | CONTRACT:80-81; FC §2 |

---

## 2. Redirect URI forms accepted (added at the coordinator's request; staging on the tailnet)

Grammar, `app/delegation/registration.py:67-78,83-91` (held equal to the migration's expression by a test, comment at :70-71); CONTRACT:82-88.

| Accepted | Refused |
|---|---|
| `https` only; host of at least two lowercase LDH labels (`a-z0-9-`, label 1 to 63, no leading/trailing hyphen); a trailing path of segments `[A-Za-z0-9_~-][A-Za-z0-9._~-]*`; optional single trailing `/`; at most 300 characters; punycode IDN shown "both ways" in the preview (`host_display`, `registration.py:90-99`) | `http`; any explicit port (even `:443`); uppercase; underscore in the host; IP literals and any last label that is all digits or `0x`-hex (`100.x.y.z` is refused); single-label hosts (`localhost`, a bare machine name); trailing dot; userinfo, query, fragment, percent-encoding; dot segments, empty segments (`//`), encoded slashes |

Consequences for the two URIs the demo needs:

* **`https://<machine>.<tailnet>.ts.net/<path>` (tailnet HTTPS staging) is accepted** as a grammar matter: `ts.net` names are plain LDH labels, the last label `net` is not numeric, and no private-range or tailnet check exists in the registration or in the redirect path (no code refers to private ranges for callbacks). Matching at `GET /delegate` is byte-exact against the registered string (CONTRACT:20-21,88), so `/cb` and `/cb/` are different URIs and the staging URL must be registered exactly as zeoapp sends it.
* **Would block a staging URL (gap / ASK):** a `tailscale serve`/Funnel listener on a port other than 443 (explicit ports are refused; `:8443` cannot be registered): ASK Q5, staging must be served on 443. A staging name that is a raw tailnet IP or a MagicDNS short name (no dots) is refused. No code change is needed if the URL is `https://host.tailnet.ts.net/path` on 443. If zeoapp's staging URL differs, the registration is the only place it can be fixed, as a new revision.
* **The browser reaches two origins:** the person's browser must reach `connect.zeo.ac` (public) and the staging origin (tailnet-only). The Connect confirm page then sends the browser to the tailnet URL with `?code=...&state=...`; only a tailnet browser can follow it (as the Architect stated). The ENG-UK backend then calls `POST https://connect.zeo.ac/delegate/exchange` (public WEB, no cookies); its egress must allow that (ASK Q6, zeoapp/ops).
* **Sequencing: recommended = register staging only first, add `https://app.zeo.ac/<path>` later as revision 2.** Reasons: the demo target is 27 Oct 18:00Z and app.zeo.ac's DNS is not there yet; a callback that does not resolve is exactly the shape the exact-match rule is meant to avoid carrying around; one revision, one activation. Cost of the second step: revision 2 serves nothing until activated again (CONTRACT:89-91,106-108), so it is a second preview, register and activate (3 forms, about 5 minutes) and a short window in which the demo does not serve; do it outside a demonstration. Alternative: register both at once (one revision, one activation, no later window). Risk is low (the callback only receives a single-use 60-second code, bound by PKCE and by the state the App checked), but it puts a not-yet-resolving host in a signed list. ASK Q4: the Architect chooses; this draft assumes staging first. Either way, the sitting registers whatever zeoapp's mail names, byte for byte.

---

## 3. The ordered step table

Legend for Who: **Owner** = the operator as organisation owner in the Connect browser; **Ops** = zeoconnect-ops as root on the production host; **Seat** = a seat script or PR; **Msgr** = the Messenger seat. "Release" = reviewed code through the consumer; "host edit" = a file on the host the consumer never touches (`app/consumer/actuator.py:10-11`: "never touches ... broker.env or web.env"). The consumer restarts WEB only on a release switch, and an enabled Broker with it (`actuator.py:487-513`); a host edit therefore needs its own restart.

### Step 0: preconditions (no operator time)

| # | What | Who | Line / click | Done when | Undo |
|---|---|---|---|---|---|
| 0.1 | The delegation migrations (`20261020050000`, `20261020120000`, `20261020130000`) are applied in production and the live release contains #185, #191, #214, #215 | Ops reads back | ASK Q7: nothing in the repo says they are applied. Release id: `ZEOconnect-Release: <version>+<commit>` header on any WEB response (AGENTS.md "Which release is live"). Receipts: `supabase/receipts/20261020{050000,120000,130000}_*.sql.md` | The readback page `/applications/{id}/delegation` loads (404 "not found" for a non-owner is normal) and the owner role exists | Not applicable |
| 0.2 | Messenger's host may reach the Broker | Operator (tailnet admin) | `deploy/hetzner/tailscale-policy.hujson:12-18` grants only `tag:zeoconnect-client` and `tag:zeo-runtime` to `tag:zeoconnect-broker` on 443. ASK Q8: is Messenger's host in one of those tags? If not, the policy edit is the operator's (tagOwners are `autogroup:admin`, :6-10) | Messenger's host fetches the Broker health URL over the tailnet | Remove the grant |
| 0.3 | The ZeoApp application exists and is owned by the right organisation | Owner | `POST /applications` with field `name` (`browser.py:2851`); its id is `app_<uuid>` (`app/identity/web_applications.py:223-245`) | `/applications` lists it | Revoke at `/applications/{id}/revoke` (`browser.py:3081`) |

### A. Registration of ZeoApp (Owner, in WEB)

Values needed, none a secret. All are `ASK` until zeoapp's mail arrives (requested by mail): 

| Value | Needed form | Status |
|---|---|---|
| application_id | `app_` + uuid | ASK Q2 (existing or to be created) |
| organisation | the one that owns ZeoApp; the owner must be signed in and have it chosen in the header (`/applications` lists only the current organisation's applications, `browser.py:2817-2850`) | ASK Q1 |
| redirect URIs | exact, section 2 grammar; staging `https://<host>.ts.net/<path>` and later `https://app.zeo.ac/<path>`; max 5 | ASK Q3 (zeoapp to send both, byte exact, incl. trailing slash) |
| classes | subset of `conversation.read`, `conversation.write`, `attention.write` (1 to 3) | ASK Q9 (zeoapp/Messenger; FC §1 maps Messenger actions to these) |
| audience | what Messenger expects in `aud`, `[A-Za-z0-9._:/-]{1,200}`; FC §2 requires aud byte-equal to Messenger's registered audience | ASK Q10 (Messenger/zeoapp) |
| member-write | default off; on only with the ticked sentence `Members of this organisation may use conversation.write and attention.write through this application.` (`registration_web.py:128-131`). Council: DEFAULT-CLOSED; the operator decides through the Architect (DESIGN-v2-delta, decision 3) | ASK Q11 (pilot: the operator is the sole human, so closed works: he is an owner) |
| expiry acknowledgement | A new application has no connections and so no expiry (`grants_expire_at` null). Options: (a) give the application its connections first (90-day grants, `applications.html:115`), then the delegation ends with the application's expiry, or (b) tick `I understand this application does not expire.` at register AND at activate | ASK Q12 |
| backend origin | not a registration value; it is where the App's backend calls `/delegate/exchange` (no CORS; nothing to register). Needed by ops/egress, Q6 | ASK Q6 |
| issuer | not a value: constant `https://connect.zeo.ac` (`app/delegation/__init__.py`) | fixed |

| # | What | Who | Line / click | Done when | Undo |
|---|---|---|---|---|---|
| A1 | Open the page | Owner | `GET /applications/{id}/delegation` (`browser.py:3207`) | State and the three conditions are shown | none |
| A2 | Preview | Owner | form `POST /applications/{id}/delegation/preview` fields `audience`, repeated `redirect_uri` (max 5), repeated `class` (max 3), optional `member_write` (`browser.py:3262-3300`) | The preview shows the application, organisation, each callback host (punycode decoded beside it), classes, audience, member-write policy, the expiry line, previous registration; nothing stored | Close |
| A3 | Register | Owner | form `POST .../delegation/register`: request id, expected revision, inputs digest, values digest from the preview, `confirm` = the application's name typed, `ack_no_expiry` when shown, `ack_member_write` only if member-write was chosen (`browser.py:3329-3470`) | Outcome `registered` (or `updated`/`unchanged`). Refusals are a closed list (`registration.py:49-62`); `stale_preview` or any refusal means start from a fresh preview (CONTRACT:143-144) | Suspend (A5); a changed set is a new revision |
| A4 | Activate | Owner | form `POST .../delegation/activate`, request id, `confirm` = name, `ack_no_expiry` if shown (`browser.py:3474`). Refused with `not_ready` unless conditions B, C and D hold | Outcome `activated`; readback `serving: true` | Suspend |
| A5 | Suspend (undo) | Owner | `POST .../delegation/suspend`, typed name (`browser.py:3483`) | `suspended`; serves nothing from the next request | Re-register/activate to resume |
| A6 | Original-outcome lookup after an ambiguous page | Owner or seat with the owner's session | `GET .../delegation/requests/{request_id}` (`browser.py:3492`) | Shows the original action and revision | none |
| A7 | Key-free readback | Owner (a seat cannot read it without the owner's session) | `GET .../delegation.json`, `no-store` (`browser.py:3242`); wire fixtures `contract/fixtures/delegation-registration-1/` | `conditions` all true, `serving` true | none |
| A8 | Production callback added later | Owner | repeat A2 to A4 with both URIs (a new revision; the demo does not serve between A3 and A4 of the new revision) | readback `revision` 2, `serving` true | Suspend, or register the single URI again |

### B. The delegation signing key and its custody

Design basis: single-purpose Ed25519 key, "never on a seat-readable path", a production key "generated in place by an owner path" (DESIGN-v2-delta decision 4; `app/delegation/keys.py:1-6`). No tool in the repo generates one: `git grep` finds no key generation in `app/` or `scripts/`; `pyproject.toml` has no delegation script. So B1 is a **gap**.

| # | What | Who | Line / click | Done when | Undo |
|---|---|---|---|---|---|
| B1 | Generate the key in the WEB service account on the production host | Seat writes, Ops runs | gap: zeoconnect seat. Required behaviour, from the loader (`keys.py:28-55`): a regular file, owned by the user that runs WEB (`zeoconnect-web`, `deploy/hetzner/zeoconnect-web.service:10`), mode with no group/other bits (0600 or 0400), at most 128 bytes, holding the 32-byte seed as unpadded base64url with at most a trailing newline; opened with no symlink following. Ops runs the script as that user (the pattern is `runuser -u <user> --`, `deploy/hetzner/README.md` Google section, `check` paragraph). The script creates the file exclusively (refuses to overwrite), prints ONLY the public values: kid, public key (base64url), SHA-256 of the 32 public-key bytes, and refuses to run on a terminal that logs. The seed never goes to stdout, a log, chat, a ticket or the repo | The script prints kid, public key and its SHA-256; `stat` shows the owner and mode; nobody has read the seed | Delete the file (Ops) |
| B2 | Where the file lives | Ops | ASK Q13: proposed `/etc/zeoconnect/delegation-signing.key` (`/etc/zeoconnect` is 0711, `bootstrap.sh:27`, so the WEB user can reach it; the unit is `ProtectSystem=strict`, read access unaffected, `zeoconnect-web.service:26`) | File as in B1 | as B1 |
| B3 | Configure WEB (host edit of `/etc/zeoconnect/web.env`, 0400, owned by `zeoconnect-web`, `bootstrap.sh:32`; so root writes) | Ops | Add four lines (names from `app/config.py:119-128`, prefix `ZEOCONNECT_` at :41): `ZEOCONNECT_DELEGATION_SIGNING_KEY_FILE=<path of B2>`, `ZEOCONNECT_DELEGATION_KEY_ID=<kid, ^[A-Za-z0-9._-]{1,64}$>`, `ZEOCONNECT_DELEGATION_KEY_NOT_BEFORE=<epoch seconds>`, `ZEOCONNECT_DELEGATION_KEY_NOT_AFTER=<epoch seconds, later than not-before>`. All four are required together or WEB refuses to start (`config.py:160-175`); WEB profile only (`config.py:174-175`). ASK Q14: the validity window (proposal: 90 days from the demo) | `web.env` has the four lines; no secret in them | Remove the four lines |
| B4 | Restart WEB so it reads them | Ops | gap: no repo command for a host-edit restart (the consumer restarts only on a release switch). Ops' usual `systemctl restart zeoconnect-web` on the unit in `deploy/hetzner/zeoconnect-web.service` | `GET https://connect.zeo.ac/.well-known/zeoconnect-delegation-keys.json` answers 200 with the kid and `public_key`, `not_before`, `not_after` (`web.py:208-212`; document shape FC §3); the readback shows `signing_key_configured: true` and the kid | Undo B3, restart; the route disappears |
| B5 | Publish/pin | Seat to Msgr | A seat sends Messenger `{kid, SHA-256 of public key}` by mail (public values) and Messenger pins them from a root-owned config; the published document only confirms pinned bytes (FC §3). Quote the hash after reading it from the script's output, in a later message than the one that ran it | Messenger's fixture run verifies a real delegation against the pinned key | Messenger unpins |
| B6 | Rotation | Seat/Ops/Msgr | The new kid is pinned by Messenger BEFORE it issues (FC §3). **gap: zeoconnect seat**: the source loads ONE key and publishes ONE (`compose.py:41-59` returns `(key,)`), so the FC §3 overlap ("both are published while the old one is within not_after") is not implemented; a rotation today is: Messenger pins new kid, Ops switches B1 to B4 to the new file, delegations signed by the old key (at most 900 s) fail to verify at Messenger, the App refreshes | Published document shows the new kid | Switch back |
| B7 | Revocation of the key | Ops | Remove the four lines, restart WEB: the exchange and handoff are not mounted (`compose.py:33-34`); new delegations stop; existing ones die within 900 s. Quicker, per application: A5 Suspend (the check says `valid:false` at once) | Well-known route 404; Messenger holds | n/a |
| B8 | Dedicated OS identity for the App backend and Messenger (pilot label, section 4) | Ops, zeoapp, Msgr | Not a Connect action. Real pilot of a person's authority needs the dedicated OS user and 0600 stores (CONTRACT:175-178) | zeoapp/Msgr report | n/a |

Release vs host edit: B1 to B4 are host edits plus a restart; no release is needed because the code is in the release already (0.1).

### C. Messenger's single-purpose check credential

Mechanics fixed by the code: the Broker hashes the presented Bearer token (`<=512` chars) with SHA-256 of its UTF-8 bytes and looks it up (`app/delegation/check.py:59-69`); the table holds only `caller_id` (`^[a-z][a-z0-9_-]{0,63}$`) and `credential_digest` (64 hex) with status active/revoked (`supabase/migrations/20261020050000_browser_delegation.sql:110-115`). The only writer is `public.delegation_add_check_caller(p_caller text, p_digest text)` (`...050000...sql:724-731`), executable by the migration identity only (`:805-808`). Rate limits default 20/s, burst 50 (`config.py:134-135`).

| # | What | Who | Line / click | Done when | Undo |
|---|---|---|---|---|---|
| C1 | Generate the credential inside Messenger's own account | Msgr | gap: zeomessenger (Messenger's own tooling; Connect defines only "opaque, high entropy"; `check.py:60` allows a token of at most 512 characters). It is stored 0600 by Messenger's user (DESIGN-v2-delta decision 4). It never goes through chat, mail or a repo | Messenger holds it | Messenger deletes it |
| C2 | Compute the digest in the same account | Msgr | gap: zeomessenger (SHA-256 of the exact token bytes as UTF-8, lowercase hex, matching `check.py:62`). Messenger sends ONLY the 64-hex digest (not a secret) plus the proposed `caller_id` (e.g. `messenger`) | A 64-hex string and a caller id are in the mail | Discard |
| C3 | Pre-check | Seat | verify the digest is 64 lowercase hex and `caller_id` matches the pattern (`...050000...sql:111-112`) | text matches | n/a |
| C4 | Store the digest | Operator holding the migration identity (or whoever does) | **gap: zeoconnect seat.** The database function exists but no command calls it (`scripts/zeoconnect_admin.py` has `controls`, `memberships`, `organizations`, `names` areas and none for delegation, :57-60,160-240). The seat should add an audited `zeoconnect_admin.py delegation add-check-caller --caller <id> --digest <hex> --actor ... --reason ...` (and a revoke verb, see C7) by a normal PR, then the operator's ONE line is that command, with `ZEOCONNECT_ADMIN_DATABASE_URL` from his own environment. Do not run SQL by hand | Readback `check_credential_configured: true` (`public.delegation_check_configured()`, `...130000...sql:283-299`, a boolean only) | C7 |
| C5 | Enable the Broker's check | Ops (host edit) | Add `ZEOCONNECT_DELEGATION_CHECK_ENABLED=true` to `/etc/zeoconnect/broker.env` (Broker profile only, `config.py:198`; optional `..._CHECK_RATE_PER_SECOND`, `..._CHECK_BURST`, `config.py:134-135`). Restart `zeoconnect-broker` (gap: no repo command for a host-edit restart; the consumer's `try-restart` is only after a release switch, `actuator.py:497-513`). This is an operator-ruled control step: "Never ... turn on a control ... without the operator's ruling" (AGENTS.md Never); the ruling is this sitting's approval | `POST https://broker.connect.zeo.ac/v1/delegation/check` from Messenger with a bad token answers `401 {"error":"unauthorized"}` (route mounted, `check.py:61`); a 404 means not enabled | Remove the line, restart: all checks fail, Messenger holds (503/refusal, no offline window) |
| C6 | Messenger receives nothing | Msgr | There is nothing to hand over: Messenger already holds the credential it made. Connect never sees it. Only the digest crossed | n/a | n/a |
| C7 | Revocation / rotation of the credential | Seat/Operator | **gap: zeoconnect seat**: no function or command sets `status = 'revoked'` (`git grep` finds none; the table's only writer is add). Stop-gap undo: C5's removal makes the route disappear. Rotation = Messenger makes a new credential, a new caller id and digest via C1 to C4, then the old caller is retired by the missing revoke verb | Old token answers 401 | n/a |

### D. Configuration the client address needs (an activation condition)

The limiters key on the client address WEB sees; behind Cloudflare, Caddy and uvicorn the right-most untrusted `X-Forwarded-For` is the Cloudflare edge (CONTRACT:160-168). Even for tailnet staging, activation is refused until this statement is true.

| # | What | Who | Line / click | Done when | Undo |
|---|---|---|---|---|---|
| D1 | Caddy passes the real client | Ops (template in a release plus host install; "none of these is installed by this repository's code", `deploy/hetzner/README.md:3-5`) | Contract text: `header_up X-Forwarded-For {client_ip}` (or `CF-Connecting-IP` behind authenticated origin pulls) inside `reverse_proxy 127.0.0.1:8100` of the `connect.zeo.ac` site (`deploy/hetzner/Caddyfile:14-24`, already has `trusted_proxies` for Cloudflare at :6). The coordinator notes ops' read-only host-config line comes the morning of 27 Oct. ASK Q15: which form ops chooses | One request through the live proxy proves it (CONTRACT:166-168) | revert the Caddyfile, reload |
| D2 | The proof request | Ops + Seat | gap: zeoconnect seat. The repo names no probe and no route that echoes the client address; the limiter key is not observable | An agreed observation is recorded | n/a |
| D3 | The statement | Ops (host edit of `web.env`) | `ZEOCONNECT_DELEGATION_CLIENT_ADDRESS_READY=true` (WEB only, default off; `config.py:130-132,176-180`; CONTRACT:155), restart WEB (can be combined with B4) | Readback `client_address_confirmed: true` | Remove, restart; activation is then refused for NEW activations only (an active registration keeps serving; suspend it too if the claim was false) |

---

## 4. Pilot labels and known limits the contract states

* **Pilot label** (CONTRACT:175-178): "pilot: same-UID processes can obtain the human session; private deployment, the operator is the sole human". It stays until the App backend and Messenger run as their own OS users with 0600 stores. **A REAL pilot (a person's actual authority) needs that dedicated OS user; a shared UID is for fixtures only (the operator, 2026-10-20).** The 27 Oct 18:00Z demo is therefore a fixtures/non-production demonstration unless zeoapp and Messenger have those users.
* No client authentication at the exchange beyond PKCE or the refresh credential (a stolen refresh credential is a bearer); accepted for the pilot only (DESIGN-v2-delta decision 1). mTLS later.
* Supabase-only revocation (an admin signing the person out at Supabase alone) is not observed by Connect; bounded by the confirming Connect session's own expiry (DESIGN-v2-delta A1).
* Known limits (CONTRACT:180-184): a signed-out person loses the attempt and starts again from the App; the client address is stored as an unsalted SHA-256; a confirm writes grant and code in two steps (an orphan grant is harmless and expires); the limiters are per process.
* A member cannot delegate a write class unless the registration says so; the source ships it closed (CONTRACT:173-174; DESIGN-v2-delta decision 3).
* No rate limit on the owner pages beyond owner-only access and the request-id record (CONTRACT:141).
* A grant never outlives its application's registration expiry or the confirming session; a refresh after that is refused (CONTRACT:41).
* Verifier skew is 30 s (CONTRACT:55). Key rotation overlap publication is not implemented (B6).
* "Not decided here": the registered redirect URIs and audience, key custody, Messenger's check credential, the dedicated service identity, member write, the revocation model beyond this (CONTRACT:186-191). This sitting asks for those rulings (the ASK list).

---

## 5. Ordering, dependencies, minimum operator time

Order (a letter after = who is blocked):

1. 0.1, 0.2 (Ops, operator for tailnet policy), 0.3 (Owner; or any time earlier).
2. Seat PR(s) for the gaps: key-generation script (B1), `zeoconnect_admin.py delegation add-check-caller` and revoke (C4, C7), probe (D2). They are a normal release/PR; Council reviews them (DESIGN-v2-delta: key and credential custody "each with its own Council review when built"). Not the operator's time.
3. Msgr: C1, C2 (parallel to 2).
4. Ops: B1 to B4 (after the script exists), C5, D1, D3 (after Ops' read-only host-config line, morning 27 Oct, and the Caddy change).
5. Operator: C4 (one line, only if he holds the migration identity; otherwise whoever the Architect names). Seat sends Messenger the public pin (B5).
6. Owner: A1 to A4 (needs 1 to 5 true: conditions are all green on the page; the page does not let him activate otherwise).
7. zeoapp: its redirect URIs, its backend call to `/delegate/exchange`; Msgr: pinned key, check calls; a seat runs the demo.
8. Later: A8 (add `app.zeo.ac`) after the operator's DNS step.

Minimum operator time: about 10 minutes for A1 to A4 (three forms, two typed names), plus about 2 minutes for C4 if it falls to him. Nothing else is his; with registration both URIs at once the later A8 (about 5 minutes) is not needed. Time-box: Council review by 27 Oct 12:00Z leaves about six hours for steps 2 to 7 before 18:00Z; steps 2 and 4 are the critical path (script reviewed and run by Ops). If they slip, the demo can still run on fixtures without activation (the fixtures do not need a registration; `contract/fixtures/browser-delegation-1/`).

External dependencies: zeoapp (URIs, classes, backend origin, egress to connect.zeo.ac, dedicated user); Messenger (audience, credential, pin, tailnet reach); Ops (host edits, restarts, Caddy, migrations readback); the Architect (Q4, Q11, Q12).

---

## 6. What to send back (ids and hashes only; never a key, credential, session or token)

* The `application_id` (`app_...`) and the organisation id.
* The release string `ZEOconnect-Release` observed.
* The key id and the SHA-256 of the 32 public-key bytes (from B1's output), the `not_before`/`not_after` epoch values, and the SHA-256 of the fetched `/.well-known/zeoconnect-delegation-keys.json` body.
* The check `caller_id` and the 64-hex SHA-256 digest Messenger sent (not the credential), and the commit and SHA-256 of the C4 command's PR.
* Per registration act: the request ids, outcome words, `revision` and `values_digest` (64 hex); the readback `delegation.json` as a file with its SHA-256 (key-free by contract: it holds the public kid and booleans).
* Ops: the unit names restarted and the time; the Caddy line used (text); the proof observation (D2).
* The ts.net staging URL exactly as registered (not secret).

---

## 7. Every ASK and gap

ASK Q1: which organisation owns ZeoApp and which signed-in owner will act (the operator must be the logged-in owner, with that organisation chosen in the header; a non-owner gets the same "not found").
ASK Q2: does the ZeoApp application already exist in Connect (id), or is it created at the sitting?
ASK Q3: zeoapp's exact redirect URIs, byte for byte, incl. trailing slash and path: the tailnet staging https URL (443, `*.ts.net`) and `https://app.zeo.ac/<path>`.
ASK Q4: register staging first and add production later as revision 2 (this draft's default), or both at once?
ASK Q5: confirm staging is served on 443 (an explicit port cannot be registered).
ASK Q6: the App backend origin and its egress to `https://connect.zeo.ac/delegate/exchange` (staging backend on the tailnet needs public egress).
ASK Q7: are the three delegation migrations applied and the live release new enough (ops readback)?
ASK Q8: is Messenger's host tagged for the Broker on 443 (`tailscale-policy.hujson`)?
ASK Q9: classes (the subset of `conversation.read`, `conversation.write`, `attention.write`).
ASK Q10: the audience string Messenger registers.
ASK Q11: member-write: closed (default) or allowed (Architect/operator ruling).
ASK Q12: expiry: give the application connections first (a finite expiry) or tick the no-expiry acknowledgement (twice).
ASK Q13: the signing-key file path (proposed `/etc/zeoconnect/delegation-signing.key`, owner `zeoconnect-web`, 0600).
ASK Q14: key validity window `not_before`/`not_after`.
ASK Q15: Caddy form for the client address (`{client_ip}` or `CF-Connecting-IP`) and the host-config line timing.
ASK Q16: who holds the migration identity for C4 (operator, or a named custodian) and the caller id.

gap: zeoconnect seat: B1 key-generation script (nothing in the repo generates the key); B4/C5/D3 restart commands for host edits (no repo command; the consumer restarts only on a switch); B6 key rotation overlap publication (source publishes one key); C4 admin command for `delegation_add_check_caller` (function exists, no CLI); C7 revoke verb (no function sets `revoked`); D2 client-address proof probe.
gap: zeomessenger: C1 credential generation tooling and C2 digest, pin config for B5.
gap: ops: D1 Caddy change; B8 dedicated OS users with zeoapp/Messenger.
