# Operator sitting: browser delegation activation for ZeoApp, SITTING v1 rev-b (council conditions applied)

sow: zeoconnect-seat-SOW-19. Concerns zeoconnect-seat-SOW-18. 2026-10-26. Author: zeoconnect-maintainer seat (worker). Add-only correction to `SITTING.md` (org commit 8594c0d2, sha256 7655ed2f811d865d75d0d556e9663d7ab44d50e18d51af7f50fb8a21c64cdf98). `SITTING.md` is not edited; where this file and `SITTING.md` differ, this file wins for the steps it names, and every other step of `SITTING.md` stands as written. Nothing here was run: read-only drafting.

Applies the council verdict `2026-10-26-zeoconnect-delegation-activation-sitting-v1-7655ed2f-CONDITIONS.md` (record sha256 prefix a146e21c): ADEQUATE WITH CONDITIONS; no live activation of a person's authority before C-2.

Sources: zeoconnect `upstream/main` at `60b32f275a1e9bc2fc065cc273d4abf6027e1284` (every `path:line` is that commit; `git show upstream/main:<path>`); the council record above; the design docs named in `SITTING.md` (FC = FIXTURE-CONTRACT-v1). `gap: <owner>` = no command or route exists. `ASK:` = a value or ruling not fixed by any record. No key, credential or digest of one appears in this file.

---

## 0. Plain statement

**This sitting is NOT to be paged to the operator for a live activation until B8 holds** (council C-2; section 3 below). "Live activation" means any registration plus activation in Connect production that lets ZeoApp carry a person's authority. Until B8 the 27 Oct 18:00Z demo runs on fixtures (section 2), which needs no registration, no key, no credential and no operator time in Connect.

The only exception is the one the council names: the operator's explicit, written acceptance that any seat can then act as him through ZeoApp. That reverses his 2026-10-20 ruling "a shared UID is for fixtures only" (`contract/browser-delegation-v1.md:175-178`). Nothing in this file asks for it; the Architect decides whether to ask (ASK R1).

Before the sitting is paged at all (C-3): the revoke verb ships in the same PR as add-check-caller (P2-1; section 4, PR 2), and the one prepared ops line exists and is reviewed (P2-4; section 5), and the page names the operator's C5 ruling explicitly.

---

## 1. Findings and the corrected steps

Each item: the finding, the `SITTING.md` steps it replaces, the corrected text, done-when, undo.

### P1-1 and C-1: B1/B2 could not run (replaces B1, B2, Q13; touches B3, B4)

Finding. `/etc/zeoconnect` is created root-owned mode 0711 (`deploy/hetzner/bootstrap.sh:27`). The runtime users are no-shell system users (`bootstrap.sh:22-24`). A script run as `zeoconnect-web` therefore gets EACCES creating a file directly in `/etc/zeoconnect`. The loader (`app/delegation/keys.py:28-55`) opens with `O_NOFOLLOW`, requires a regular file, `st_uid == geteuid()` (:40), no group or other bits (:42), at most 128 bytes (:44), a 32-byte unpadded base64url seed (:50-53). WEB runs as `zeoconnect-web` (`deploy/hetzner/zeoconnect-web.service:10-11`) under `ProtectSystem=strict` (:26), which does not affect reading.

**Corrected B1 (replaces B1 and B2 of SITTING.md; Q13 is answered: `/etc/zeoconnect/delegation/signing.key`)**

| # | What | Who | Line | Done when | Undo |
|---|---|---|---|---|---|
| B1a | Make the directory | Ops (root). Part of the one prepared ops line, section 5 | `install -d -m 0700 -o zeoconnect-web -g zeoconnect-web /etc/zeoconnect/delegation` (the council's exact command; the pattern is the `install -d` of `bootstrap.sh:26-28`) | `stat` shows `/etc/zeoconnect/delegation` mode 0700, owner and group `zeoconnect-web`; `/etc/zeoconnect` still 0711 | `rmdir /etc/zeoconnect/delegation` (empty) |
| B1b | Generate the key as the WEB account | Ops runs; the script is the seat's PR 1 (gap: zeoconnect seat). Run as `zeoconnect-web` with the pattern already used in the repo (`runuser -u zeoconnect-broker -- ... check`, `deploy/hetzner/README.md:259`; here the user is `zeoconnect-web`). The exact command line is fixed by PR 1, not invented here | The script, as `zeoconnect-web`: sets `umask 077`; opens `/etc/zeoconnect/delegation/signing.key` with `O_CREAT\|O_EXCL\|O_WRONLY\|O_NOFOLLOW`, mode 0600 (refuses to overwrite); writes the 32-byte seed as unpadded base64url plus at most a newline; `fsync`s the file (and, as a seat choice to be reviewed, the directory); prints ONLY the key id, the public key (base64url) and the SHA-256 of the 32 public-key bytes. The seed goes to no stdout, log, chat, ticket or repo | The script printed kid, public key and its SHA-256 and nothing else; `stat` shows regular file, owner `zeoconnect-web`, mode 0600, size at most 128; nobody has read the seed | Delete the file (Ops, root or `zeoconnect-web`); remove the four `web.env` lines if B3 was done |

The council judges custody ADEQUATE once this holds: a dedicated non-login account, generated inside it, only the public half leaves, root (ops) the only other reader.

**Corrected B3.** The `web.env` key-path line reads `ZEOCONNECT_DELEGATION_SIGNING_KEY_FILE=/etc/zeoconnect/delegation/signing.key`. The other three lines and the rule that all four are required together are unchanged (`app/config.py:123-128,160-175`).

### P2-3: replaces the B1 sentence "refuses to run on a terminal that logs"

That behaviour cannot be checked by a program. It is struck. The concrete behaviour is the list in B1b (exclusive create, no symlink, umask 077, 0600, fsync, public values only). The council reviews PR 1 as its own PR.

### P1-2 and C-2: B8 becomes a hard gate (replaces B8 and the last sentence of section 4 "pilot" of SITTING.md)

Finding. Messenger's daemon (zmsgd, pid 7840, listening on 100.123.206.49:7743) runs as the shared `rodbot` user on the Mac mini; "generated inside Messenger's own account" (C1) would put the check credential where every seat can read it, the defect refused for feed key g1 (record 4a21cda8). The App backend on ENG-UK would keep 30-day bearer refresh credentials under ENG-UK's shared `rodbot` (DESIGN-v2-delta decision 1, as cited by the council).

Corrected rule. **No live activation carrying a person's authority until B8 holds.** C1 and C2 of SITTING.md ("generate inside Messenger's own account") are valid only once Messenger's account is the dedicated one defined in section 3. Until then the demo is fixtures-only (section 2). B8 is no longer "pilot label"; it is the gate on steps A3, A4 (live), B3 through B5, C4 and C5 for any real person.

Done-when for the gate: section 3. Undo: n/a (a gate).

### C-3 / P2-1: revoke verb in the same PR as add-check-caller (replaces C4 and C7)

Finding. `caller_id` is the primary key and the digest is unique (`supabase/migrations/20261020050000_browser_delegation.sql:110-115`); the only writer is `public.delegation_add_check_caller` (:724-731), executable by `zeoconnect_migrator` only (:803-806); no function sets `status = 'revoked'`. Without a revoke a rotation leaves the old credential active; the only compromise response is C5's undo, which disables the whole check route.

**Corrected C4 and C7 (one PR, section 4 PR 2)**

| # | What | Who | Line | Done when | Undo |
|---|---|---|---|---|---|
| C4 | Add the caller | Holder of the migration identity (ASK Q16) | `scripts/zeoconnect_admin.py delegation add-check-caller` with the caller id and the 64-hex digest, audited with actor and reason, run with `ZEOCONNECT_ADMIN_DATABASE_URL` from his own environment (`scripts/zeoconnect_admin.py:4-8,47-51`). The command does not exist: gap: zeoconnect seat (PR 2). Its flag names are fixed by PR 2, not here | `public.delegation_check_configured()` true (`delegation_check_configured` is read by the registration page; boolean only) | C7 |
| C7 | Revoke the caller | Same holder | `scripts/zeoconnect_admin.py delegation revoke-check-caller` (name to be fixed in PR 2), audited. Needs a new SQL function that sets `status = 'revoked'`, so PR 2 carries a new migration (never an edit of an applied one) with a venue receipt in `supabase/receipts/` (AGENTS.md). ASK R2: the operator's yes for a new migration, as the seat's standing rule requires | After the call the old token answers 401 while the new caller's token answers 200; a second revoke of the same caller is a refusal or no-op, stated by PR 2's tests | Re-adding the same `caller_id` is refused by the primary key; recovery is a new caller id and digest via C1, C2, C4 |

Rotation order (replaces the C7 sentence): Messenger makes a new credential and digest in its dedicated account; the operator adds the new caller (C4); Messenger switches to it; the old caller is revoked (C7); a bad token answers 401.

### P2-4: one prepared ops line (replaces the separate host edits B2, B3, B4, C5, D1, D3 and 0.2 of SITTING.md)

Finding. These are not ad-hoc commands. They go as ONE prepared ops line with a readback and an undo for each step, reviewed by the council before it is pasted. C5 turns on a control (AGENTS.md Never: "turn on a control ... without the operator's ruling"), so the Architect's page must say explicitly that the operator ruled it. The checklist for zeoconnect-ops is section 5. The line itself is gap: zeoconnect-ops.

Condition on the page: the page names "C5 ruled by the operator on <date>" or it does not go. The date and the ruling are ASK R3 (the Architect holds it); this file does not assert that a ruling exists.

### P2-2: Q14 and rotation before not_after (replaces Q14, adds step B6a, amends B4 and B6)

Finding. One key only: the source loads one key and publishes one (`app/delegation/compose.py:38-59` returns `(key,)`); signing is refused outside the window (`app/delegation/service.py:423-424`: `now < not_before` or `now >= not_after`), so issuance stops silently at `not_after`. A rotation without overlap is an outage of at most 900 s, accepted for the pilot by the council.

Corrected:

* **Q14 is answered together with a date.** The validity window is set as `not_before` and `not_after` (`ZEOCONNECT_DELEGATION_KEY_NOT_BEFORE`/`..._NOT_AFTER`, `app/config.py:127-128`). `SITTING.md` proposed 90 days from the demo. The values are ASK Q14 (Architect), and the rotation date below is fixed in the same answer.
* **B6a, a dated rotation step.** Entry: "rotate the delegation key on <date, at least 7 days before not_after>; owner: zeoconnect-ops with the seat; Messenger pins the new kid BEFORE it issues (FC §3)". The 7-day margin is a seat proposal, not a council figure (ASK Q14). Where the date is recorded (a calendar entry, the org tracker) is ASK Q17.
* **B4 and A7 readback** must show `not_after` (the well-known document carries `not_before` and `not_after`, per SITTING.md B4 citing `web.py:208-212`; the readback `delegation.json` shows the public kid). The one ops line's readback prints `not_after` in UTC beside the number of days left, so that the stop is not silent. Whether the registration page should also show it is a possible UI change: not scheduled (see PR 5 "does not").
* Overlap publication stays a later item (PR 5) and is not required for the pilot.

---

## 2. The fixtures demo for 27 Oct 18:00Z

Council advice (C-2), pending the Architect's decision: run the demo on FIXTURES.

**What can be shown, with no live key, registration or credential**

| Item | Where | What it shows |
|---|---|---|
| Wire fixtures | `contract/fixtures/browser-delegation-1/`: `exchange.json`, `delegation.json`, `keys.json`, `check.json` | `exchange.json`: a handoff exchange answer (delegation, grant id, refresh credential, principal, classes) with a fixed clock (`expires_at` 2027-01-15, so it is replayed under a fixed clock, not now). `delegation.json`: the signed token, issuer constant `https://connect.zeo.ac`. `keys.json`: the published key document, kid `delegation-test-1`, a TEST key. `check.json`: the Broker's check cases with credential `messenger-check-credential-fixture` (a fixture string, not a credential), audience `messenger.tailnet.invalid`, organisation `rasahq`, subject and app ids fixed |
| Registration wire fixtures | `contract/fixtures/delegation-registration-1/` (`readback-not-registered.json`, `readback-registered.json`, `readback-active.json`, `readback-suspended.json`, `outcomes.json`, `original-outcome.json`) and `.../app/` (`owner-preview.json`, `key-free-readback.json`, `activation-stale-registration.json`, `changed-request-conflict.json`, `original-outcome-recovery.json`) | The owner preview, the key-free readback in each state, the refusals. App-owned files are what zeoapp's staging App renders against |
| zeoapp's staging App | zeoapp's side (ENG-UK staging) | Runs against the fixtures: the sign-in screens, the callback, the exchange answer and the readback states, with nothing sent to production Connect. Whether the staging App is wired to the fixture files or to `zeoconnect-double` is ASK F1 (zeoapp) |
| Messenger | Messenger's side | Runs its verifier and check client against the same files: the token rules in `app/delegation/token.py` (reference verifier), pinned test key `delegation-test-1`, the check cases in `check.json` including the negative ones (foreign subject, and the other named cases). "Both sides run the same files" (`contract/browser-delegation-v1.md:5`) |
| Seat narration | A seat | Walks the page text the operator will later see (preview, typed-name confirmation, conditions) from the fixtures. No operator time in Connect |

**Explicitly NOT live in the fixtures demo**

* No signing key is generated on the production host; no `web.env` or `broker.env` line is edited; no restart.
* No application is registered or activated in production; the production registration page stays as is.
* No check credential exists and no caller row is added; `/v1/delegation/check` is not enabled on the production Broker; no tailnet policy edit.
* No real person's authority, session or refresh credential is involved. Nothing the demo shows can act as the operator.
* The fixture key `delegation-test-1` and the fixture credential are published test material and must never be configured as a real key or credential.
* Redirect URIs, audience and classes in the fixtures are `.invalid` placeholders; the real ones come byte for byte from zeoapp's mail at the later sitting.

**What the demo can claim:** the contract and both implementations agree on the wire. It cannot claim that production is activated.

---

## 3. B8 in operational terms

The council's record says: "the App backend's refresh store and Messenger's check credential are each held by a dedicated non-login OS account, never rodbot." It does not define the rest. This section states what that implies; every part not in the council's words is marked ASK.

B8 holds when ALL of the following are true and read back:

| # | What must exist | Council's words / mine | Who creates it | How it is read back |
|---|---|---|---|---|
| B8.1 | A dedicated non-login OS account on the Mac mini that runs Messenger's check client (the process that holds Messenger's check credential) and its store | Council: "held by a dedicated non-login OS account, never rodbot". Non-login = no password and a no-login shell (the repo's pattern for runtime users is `useradd --system --no-create-home --home-dir /nonexistent --shell /usr/sbin/nologin`, `bootstrap.sh:22-24`; macOS account creation is different: ASK B8a) | Messenger's host owner; ASK B8b who. Not this seat | `ls -l` of the store shows owner = that account, mode 0600 (store directory 0700); `id` shows it is not `rodbot`; the process (zmsgd or its check component) runs as it (`ps -o user`). Read back by the creator and attested to zeoconnect-ops. ASK B8c: which readback record, which reader |
| B8.2 | A dedicated non-login OS account on ENG-UK that runs the App backend and holds its refresh store (30-day bearer refresh credentials) | Council: same sentence | zeoapp / ENG-UK's host owner; ASK B8b | Same four readbacks on ENG-UK. ASK B8d: how a seat other than rodbot proves it cannot read the store (a failed read as another seat user is the natural proof; the council does not name one) |
| B8.3 | Messenger's check credential generated inside the account in B8.1, never transiting chat, mail or repo; only its 64-hex SHA-256 and a caller id leave | Council P1-2 plus SITTING C1, C2 | Messenger (gap: zeomessenger tooling) | The digest in the mail matches the Broker's `check_credential_configured` after C4; the store file's owner and mode as in B8.1 |
| B8.4 | The two accounts cannot be reached by other seats through the shared UID (no sudo rule, no group, no readable home) | Implied by "never rodbot"; not stated by the council | Owners in B8.1 and B8.2 | ASK B8e: the council's exact test |
| B8.5 | zeoconnect-ops and the council have both seen B8.1 and B8.2 read back, and the Architect has recorded "B8 holds" | Implied by C-2 ("until B8 holds") | Architect | A record in the org tree. ASK B8f: who records it |

Signing-key custody on the Hetzner host is a separate matter and is ADEQUATE under B1a/B1b (`zeoconnect-web` account, root the only other reader). The Connect side needs nothing more for B8.

Until B8.1 to B8.5 hold: fixtures only.

---

## 4. Seat build work implied, in order, as separate small PRs

None is implemented here. Each goes to the council as its own PR (DESIGN-v2-delta: key and credential custody "each with its own Council review when built", as `SITTING.md` section 5 cites). Each gets a changelog fragment and passes `make verify`. All branch from `origin/main` and are pushed to the fork (AGENTS.md); the operator merges.

**PR 1: delegation key-generation script (with the P1-1 fix)**
* Scope: a script (location and entry-point name: PR 1 decides; `pyproject.toml:41-51` lists the existing `[project.scripts]`, none is delegation) that does exactly B1b: exclusive, no-symlink, umask 077, mode 0600, `fsync`, refuses to overwrite, prints only kid, public key and SHA-256 of the public bytes; the default path is `/etc/zeoconnect/delegation/signing.key`; kid validated against `^[A-Za-z0-9._-]{1,64}$` (`app/config.py:124-126`).
* Test approach: temp directory in the unit suite; assert mode 0600, exclusive create (a second run refuses and leaves the file intact), a symlink at the path is refused, the file loads with `load_signer` (`keys.py:28-55`), stdout and stderr never contain the seed, only the three public values, non-zero exit when the directory is missing or not writable (the EACCES case of P1-1), umask unaffected by the caller's. No production path is touched.
* Does NOT: create `/etc/zeoconnect/delegation` (root's B1a), edit `web.env`, restart anything, run on the host, rotate, support two keys, print or log the seed, or read an existing key.

**PR 2: `zeoconnect_admin.py delegation add-check-caller` and revoke (same PR, P2-1)**
* Scope: an audited `delegation` area in `scripts/zeoconnect_admin.py` (which now has `controls`, `memberships`, `organizations`, `names`, lines 57-86) with add-check-caller (calls `public.delegation_add_check_caller`) and revoke-check-caller; a new migration with a function that sets `status = 'revoked'` and is executable by `zeoconnect_migrator` only, plus its venue receipt (`make venue-qualify`, `supabase/receipts/`); the audit record in the same transaction, as the module's contract says (`scripts/zeoconnect_admin.py:1-4`). The existing add function inserts without an audit row; whether the audit row is written by the new CLI path or by the SQL is a PR 2 decision. Database access stays through `app/tenancy.py` rules (AGENTS.md); an admin script already sits outside it and PR 2 must show `tests/test_runtime_identity.py` still passes.
* Test approach: SQLite suite for argument checks, digest and caller-id pattern checks (`...050000...sql:111-112`), audit rows and refusals; the SQL itself is proved on the venue only, with the receipt (AGENTS.md). Cases: add, duplicate caller refused, duplicate digest refused, revoke active, revoke twice, revoke unknown, then `check.py` lookup refuses the revoked caller (`app/delegation/check.py:59-69`).
* Does NOT: generate, print, log or accept a credential (digest only), change an applied migration, enable the Broker route (C5, ops), run against production, or add rotation overlap.
* Needs: the operator's yes for the new migration (ASK R2).

**PR 3: client-address probe (D2)**
* Scope: gap named in `SITTING.md` D2: a way to observe that the proxy passes the real client address (the limiter key is not observable today; `contract/browser-delegation-v1.md:162-168` asks for "one request through the live proxy"). Design is open: ASK Q18 (is it a new route, a log line ops reads, or a boolean on the owner readback?). The shape is not invented here.
* Test approach: after the design is agreed. At minimum: a unit test that the observed address equals the right-most trusted `X-Forwarded-For` entry rule used by the limiter.
* Does NOT: set `ZEOCONNECT_DELEGATION_CLIENT_ADDRESS_READY` (a statement, ops' host edit, `app/config.py:129-132`), change the Caddyfile, or expose any address of a person.
* Not needed for the fixtures demo.

**PR 5: rotation overlap publication (B6)**
* Scope: the source loads and publishes ONE key (`compose.py:38-59`). Support a second published key during overlap (FC §3: "both are published while the old one is within not_after") and show `not_after` on the owner readback (P2-2). Contract text and fixtures change with it, so zeoapp and Messenger agree first.
* Test approach: fixtures with two keys; the verifier takes a pinned set only (`contract/browser-delegation-v1.md:55`); signing uses the new key only; the old key stays verifiable until its `not_after`.
* Does NOT: generate keys (PR 1), edit host files, or change the pilot's accepted outage (a rotation without overlap stays acceptable until this lands).

Order: PR 1 and PR 2 first and in parallel (both gate the sitting, C-1 and P2-1); PR 3 and PR 5 after, none blocking the fixtures demo.

---

## 5. The one prepared ops line (P2-4): checklist for zeoconnect-ops to prepare

Requirement. ONE prepared line (a reviewed script or command sequence, as ops chooses; its form is gap: zeoconnect-ops) covering every host edit and restart below plus the tailnet policy edit, with a readback and an undo for each step, reviewed by the council BEFORE it is pasted. Ad-hoc commands are not acceptable. It is not prepared until PR 1 and PR 2 are merged and released (the key script must exist) and B8 holds for any live use. The page that carries it names the C5 ruling (ASK R3).

For each row ops writes: the exact command, the readback command with the expected output, the undo command. Nothing below is a command; they are the contents.

| # | Item | Edit | Restart | Readback (expected) | Undo |
|---|---|---|---|---|---|
| L1 | Signing-key directory (B1a) | root: create `/etc/zeoconnect/delegation`, 0700, owner and group `zeoconnect-web` | none | `stat` shows mode, owner, group; `/etc/zeoconnect` still 0711 | remove the empty directory |
| L2 | Key generation (B1b) | run PR 1's script as `zeoconnect-web` | none | script output: kid, public key, SHA-256 of public bytes only; `stat` of `signing.key`: regular file, `zeoconnect-web`, 0600, at most 128 bytes | delete the file |
| L3 | WEB environment (B3, D3) | root edits `/etc/zeoconnect/web.env` (0400, `zeoconnect-web`, `bootstrap.sh:31-33`): the four delegation lines with key path `/etc/zeoconnect/delegation/signing.key`, kid, `NOT_BEFORE`, `NOT_AFTER` (`app/config.py:123-128`); and, only after the D1 proof, `ZEOCONNECT_DELEGATION_CLIENT_ADDRESS_READY=true` (:132) | restart `zeoconnect-web` (the consumer restarts WEB only on a release switch: `app/consumer/actuator.py:485-490`; a host edit needs its own restart; no repo command: gap: zeoconnect-ops) | WEB is healthy; `GET /.well-known/zeoconnect-delegation-keys.json` returns 200 with the kid, public key, `not_before`, `not_after`; the printed `not_after` in UTC and days left (P2-2); the owner readback shows the kid and `signing_key_configured` | remove the lines, restart WEB (route disappears; exchange and handoff not mounted, `compose.py:33-34` per SITTING.md) |
| L4 | Broker environment (C5, a control) | root edits `/etc/zeoconnect/broker.env`: `ZEOCONNECT_DELEGATION_CHECK_ENABLED=true`; optional rate lines (`config.py:133-135`). **Operator-ruled control; the page names the ruling (R3)** | restart `zeoconnect-broker` (a host edit; the consumer's `try-restart` is only after a release switch, `actuator.py:493-514`) | Broker health; `POST /v1/delegation/check` with a bad token answers 401 (route mounted); 404 means not enabled; WEB is NOT restarted by this step | remove the line, restart the Broker; all checks fail and Messenger holds |
| L5 | Caddy client address (D1) | `header_up X-Forwarded-For {client_ip}` (or `CF-Connecting-IP` behind authenticated origin pulls) inside the `connect.zeo.ac` site (`deploy/hetzner/Caddyfile:14-24`; `trusted_proxies` already at :6). ASK Q15: which form | reload Caddy | one request through the live proxy proves it (`contract/browser-delegation-v1.md:166-168`); the observation method is PR 3's (gap: zeoconnect seat) | revert the Caddyfile, reload |
| L6 | Tailnet policy (0.2) | the operator (tailnet admin; tagOwners are `autogroup:admin`, `deploy/hetzner/tailscale-policy.hujson:6-10`) edits the policy so Messenger's host may reach `tag:zeoconnect-broker` on `tcp:443` (grant at :14-18 today covers only `tag:zeoconnect-client` and `tag:zeo-runtime`). ASK Q8: whether the host is already tagged | none | Messenger's host fetches the Broker health URL over the tailnet | remove the grant |
| L7 | Order and stop rule | L1, L2, L3 (key lines), WEB restart, L5 + proof, L3 (ready line), L4, L6; stop at the first failed readback and run that row's undo and those of earlier rows as listed | n/a | final readback summary: release header `ZEOconnect-Release`, kid, public-key SHA-256, `not_before`/`not_after`, `check_credential_configured`, `client_address_confirmed`, health of both units; no secret in any output | undo in reverse order |

Also to be recorded in the line's review: who runs it (ops as root), who reviews it (council), that no value read is a credential, and that the Broker's allowlists and provider pins are untouched (AGENTS.md Never).

---

## 6. Agreed by council, unchanged

* Staging first; `https://app.zeo.ac/<path>` as revision 2, outside a demo (A8). Q4 is answered: staging first.
* Redirect URIs are registered byte for byte from zeoapp's mail, including trailing slash and path (`SITTING.md` section 2 grammar, `app/delegation/registration.py:67-78,83-91`).
* Done-when, undo and per-step owners as written in `SITTING.md`, apart from the rows above. Suspend (A5) is effective at once for refresh and check (council "Confirmed").

---

## 7. New and changed ASKs and gaps

Answered by the council: Q4 (staging first), Q13 (`/etc/zeoconnect/delegation/signing.key`).

ASK R1: does the Architect ask the operator for a written acceptance of a live activation before B8 (council: not advised)? Default in this file: no.
ASK R2: the operator's yes for PR 2's new migration (revoke function).
ASK R3: the operator's ruling date and wording for C5 (turn on the check control), to be named on the page.
ASK Q14: validity window and the rotation date (B6a; 7-day margin proposed).
ASK Q17: where the rotation date is recorded and who is reminded.
ASK Q18: the shape of the client-address probe (PR 3).
ASK F1: whether the staging App and Messenger run on the files or on `zeoconnect-double` for the demo.
ASK B8a to B8f: account creation form on macOS and ENG-UK; who creates each account; the readback record and reader; the test that other seats cannot read the store; the shared-UID exclusion test; who records "B8 holds".
Still open from SITTING.md: Q1, Q2, Q3, Q5 to Q12, Q15, Q16 (they apply to the later live sitting; none blocks the fixtures demo).

gap: zeoconnect seat: PR 1 (key script), PR 2 (add-check-caller and revoke, new migration), PR 3 (probe), PR 5 (rotation overlap).
gap: zeoconnect-ops: the one prepared line and the form of the host-edit restarts.
gap: zeomessenger: credential and digest tooling in its dedicated account (C1, C2), pin config (B5).
gap: zeoapp: the dedicated account for the App backend store; the staging callback and egress.
