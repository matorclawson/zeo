# Operator sitting: browser delegation activation for ZeoApp, SITTING v1 rev-c (IDENTITY-ONLY release; council P3s carried into the prepared ops line)

sow: zeoconnect-seat-SOW-19. Concerns zeoconnect-seat-SOW-18. 2026-10-26, state read at 22:11Z. Author: zeoconnect-maintainer seat (worker). Add-only revision of `SITTING.md` (org commit 8594c0d2, sha256 7655ed2f811d865d75d0d556e9663d7ab44d50e18d51af7f50fb8a21c64cdf98) and `SITTING-REV-B.md` (org commit 6a1c26ab3, sha256 697ee0b7f838c62148137c26b057307b33530eb370e1f99498f65088b0520f5e). Neither is edited. Where this file differs, this file wins for the IDENTITY-ONLY release; everything it does not name stands as written in REV-B (which wins over SITTING.md). Nothing here was run, built or tested: read-only drafting. No key, credential, token or digest of one appears in this file.

Sources. Every `path:line` is zeoconnect gold main `upstream/main` at `38e3193b038a2424b22ceab67ac4649a9b367d8b` (merge of #278, 2026-10-26T22:02:17Z), read with `git show upstream/main:<path>`. Line numbers in `browser.py` differ from REV-B (read at `60b32f27`); the lines below are the current ones. Council records read in full, in `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/`: `2026-10-26-zeoconnect-delegation-sitting-rev-b-697ee0b7-ADEQUATE.md` (record sha256 018481a657f4..., N1, B8a-B8f answers), `2026-10-26-zeoconnect-identity-only-design-v1-acb540af-CONDITIONS.md` (record sha256 98cdbcc6f459..., ASK answers, D-1 to D-5), the verdict files for #277 (`...-277-0c26c05f-verdict-v1.json`, approve, `findings: []`, issued 21:49:24Z) and #278 (`...-278-53b6826f-verdict-v1.json`, approve, `findings: []`, issued 22:00:30Z). The design note is `identity-only-delegation-design-v1-20261026/DESIGN.md` (sha256 acb540af...). zeoapp's mail `ans_a794c684f8ea0aca` (21:08:42Z) was read with `zmsg read`.

`gap: <owner>` = no command, route or record exists. `ASK: <question>` = a value or ruling no record fixes. Short names: CONTRACT = `contract/browser-delegation-v1.md`; KEYGEN = `app/delegation/keygen.py`.

Two facts differ from the brief and are stated first. (1) `gh pr view 278 --repo rodriveracom/zeoconnect` says MERGED at 2026-10-26T22:02:18Z (merge commit `38e3193b`), not "merge pending"; #277 is MERGED at 21:51:33Z (merge commit `fc7d3ba5`). (2) The council records numbered 382 and 383 are not in the reviews directory as files, and both verdict JSONs carry `findings: []`. The three #278 P3s in the brief are therefore carried exactly as given (section 2.2, items P3-a, P3-b, P3-c). Any further P3 in the council's own text of records 382/383 could not be read by this worker: ASK-A below. Five further hazards found by reading KEYGEN and the loader are carried as seat-derived items (S-1 to S-5), labelled as the seat's, not the council's.

---

## 1. PAGE-READY BLOCK: identity-only activation of ZeoApp (corrected, minimal)

**Label.** Not urgent, and NOT before every item in the checklist below reads DONE. About 10 minutes of the operator's time in the Connect browser, plus ONE prepared apply line for the database migration, which is sent through the Architect.

**What.** Let ZeoApp's own sign-in learn WHO a person is, and nothing else. Identity only: no actions, no refresh credential, a grant of at most 600 seconds (`app/delegation/__init__.py:25`; `app/delegation/models.py:121-125`; CONTRACT:205-228). It cannot read, send or change anything through ZEOconnect. The operator (1) has the database migration applied, one prepared line; (2) as an owner of ZeoApp's organisation registers ZeoApp's own application with the "Identity only: no actions" choice and activates it. The signing key is made on the production host inside the WEB service's own account and never leaves it (section 2). No Messenger credential, no Broker control and no tailnet policy edit is involved.

**Why him.** Only an active OWNER of the organisation that owns the ZeoApp application, signed in to Connect, can register or activate (CONTRACT:96-110 and the owner pages, `app/web/browser.py:3215-3270`, `3478-3510`). The typed-name confirmations are his own act; a seat cannot be that person. The migration apply is the holder of the migration identity (ASK Q16) because the migration states "NOT APPLIED BY THE PR. Applied attended, by the holder of the migration identity" (header of `20261027140000_delegation_identity_only.sql` on branch `zeoconnect/delegation-identity-migration-20261026`, commit `65f2b12`; not on gold main).

**Where.** (a) The migration: one prepared line, in the form of the precedent `projects/zeoconnect/scripts/zeoconnect-ops/migration-apply7/` (council record `2026-10-25-zeoconnect-ops-251-apply-and-clear-migration-apply7-CHANGES.md`); the line for PR-B does not exist yet: gap: zeoconnect-ops, through the Architect. (b) A browser signed in to `https://connect.zeo.ac` as an owner, with ZeoApp's organisation chosen in the header (ASK Q1). Pages: `/applications` (`browser.py:2820`) and `/applications/{id}/delegation` (`browser.py:3215`).

**Exact steps** (seats and ops have done everything else by then)
1. **Apply the migration.** Paste the one prepared line the Architect sends (gap: zeoconnect-ops). It reads back its own result. Nothing else is run by hand.
2. **Open the page.** `/applications`, open ZeoApp's NEW application record (its own `app_` id; ASK Z1), press Open delegation. If the record does not exist, create it with the Name field (`browser.py:2854`, field `name`). It is a separate record from Messenger's (CONTRACT:210-213).
3. **Check the page, no click.** Signing key *Configured*, with key id `<kid a seat sent you>`; Client address through the proxy *Confirmed* (`app/web/templates/delegation_registration.html:35,37`). Before you register, Messenger's check credential may read *Not configured*; for an identity-only registration it reads *Not needed (Identity only: no actions)* (:36). That line is expected and does not block. If either of the first two reads "Not configured", stop: it belongs to ops.
4. **Enter the values** a seat mailed you and press Preview: callbacks, audience (ASK Z2), and tick ONLY the box "Identity only: no actions (tick this instead of the classes above)" (:56). Leave every class box and member-write unticked: an identity-only registration with member-write is refused (`registration.py:193`; DESIGN section 2.1). The preview must read "Identity only: no actions" and the sentence "...receives no refresh credential" (`registration_web.py:205-213`). It registers nothing.
5. **Register.** If the page shows the no-expiry sentence `I understand this application does not expire.` tick it (`registration_web.py:147`; template :72,121; ASK Q12), type the application's name, press Register. The outcome says `Registered. It does not serve anything yet`.
6. **Activate.** Press Activate: tick the no-expiry sentence again if shown, type the name. The outcome says `Activated for this exact revision`.
7. **Send back** the ids in section 4 (the page and `/applications/{id}/delegation.json` show them; no secret is on either).

**Done when.** The readback `/applications/{id}/delegation.json` (`browser.py:3251`; shape `registration_web.py:222-262`) shows `registration.state` `active`, `serving` true, `activated_revision` equal to `revision`, `registration.classes` `[]`, and `conditions.signing_key_configured` and `conditions.client_address_confirmed` true. A seat fetches `https://connect.zeo.ac/.well-known/zeoconnect-delegation-keys.json` (`app/delegation/web.py:207-211`) and sees the key id, public key, `not_before` and `not_after`. ZeoApp's conformance run (D-3, section 1.2) reports green for a sign-in on staging.

**Undo.** Press Suspend on the same page (type the name; allowed in any state; effective from the next request; revokes nothing; `browser.py:3496`, CONTRACT:107-110). Full stop of issuing: ops runs the undo of line L6 (section 2). Migration: no down-migration; it is inert once no identity row is used (DESIGN section 5).

**What the operator does NOT do:** generate, see, paste or send any key or credential; edit any host file; restart any service; enable the Broker's check; touch the tailnet policy; anything for Messenger. His part is the apply line and the browser click-through, nothing else.

### 1.1 Precondition checklist (paging happens only when every row is DONE)

State read at 22:11Z on 2026-10-26. DONE/OPEN with the PR or record that proves it.

| # | Precondition | State | Proof / what is missing |
|---|---|---|---|
| C-1 | PR-A: identity-only code, contract v1 rev 2, fixtures (#277) merged | DONE | `gh pr view 277`: MERGED 21:51:33Z, merge commit `fc7d3ba5`, head `0c26c05f`; council verdict approve, record `...-277-0c26c05f-verdict-v1.json` |
| C-2 | PR 1: the key script `zeoconnect-delegation-key` (#278) merged | DONE | `gh pr view 278`: MERGED 22:02:18Z, merge commit `38e3193b`, head `53b6826f`; verdict approve, `findings: []`. Entry point `pyproject.toml:53`, module KEYGEN |
| C-3 | A release carrying #277 and #278 is live on the host (so `/srv/zeoconnect/current/.venv/bin/zeoconnect-delegation-key` exists) | OPEN | Not read: ASK Q7 (ops readback of the `ZEOconnect-Release: <version>+<commit>` header, AGENTS.md "Which release is live"; the commit must contain `38e3193b`) |
| C-4 | PR-B: migration `20261027140000_delegation_identity_only.sql` has a PR | OPEN | Branch `zeoconnect/delegation-identity-migration-20261026` at `65f2b12` on the fork; `gh pr list --head matorclawson:zeoconnect/delegation-identity-migration-20261026 --state all` returns no PR. Not on gold main |
| C-5 | PR-B has its venue receipt (council D-1: PR-B does not merge without it) | OPEN | No receipt under `supabase/receipts/` for it. Blocker V1: `supabase_vault` missing on ENG-UK (DESIGN section 5, ASK-16) |
| C-6 | PR-B merged AND the migration applied in production, read back | OPEN | Depends on C-4, C-5, R2 and the apply line (gap: zeoconnect-ops) |
| R2 | The operator's yes for new migrations | OPEN | R2 pending the operator's answer via the Architect. The Architect puts it as one plain choice: a second database change adding the audited add and revoke commands for the services allowed to check sign-ins (needed for his real ZeoApp sign-in, i.e. the actions release), with PR-B `20261027140000` and PR 2 `20261027150000` sharing ONE venue session once the vault add-on is installed (the vault line is on his page, third try) |
| R3 | Date and wording of the operator's C5 ruling | OPEN | ASK R3. Note for the wording: the identity-only release turns on NO control (the Broker check stays off, section 2.1); if the Architect still wants the ruling named on the page, the page says so in those words |
| C-7 | The ops line L1-L7 (section 2) is prepared by zeoconnect-ops and reviewed by the council | OPEN | gap: zeoconnect-ops (the line itself); this file is the content to prepare from |
| C-8 | Identity-only readiness is signing key + key id + client address only; no Messenger credential, no B8 | DONE | Council ASK-4 accepted (record 98cdbcc6); code `registration_web.py:63-72`, `registration.py:934-949`, template :36 |
| C-9 | Council design conditions D-1 to D-5 on PR-A | DONE except D-1 | D-2 to D-5 met in the approved #277; D-1 is C-5 above |
| C-10 | Sitting plan REV-B reviewed | DONE | record `...delegation-sitting-rev-b-697ee0b7-ADEQUATE.md` (sha256 018481a6...). Its B8 widening N1 binds an ACTIONS release only (section 5) |
| C-11 | zeoapp's registration values for the IDENTITY-ONLY release: its own NEW application record (`app_` id) and its own audience | OPEN | ASK Z1, Z2. The mail gives callbacks, name, audience `https://app.zeo.ac`, expiry and backend origins for an actions release with `[conversation.read]`; the identity-only release uses an EMPTY class set and zeoapp must name its own new record |
| C-12 | ZeoApp's identity exchange parser and verifier pass the conformance run (D-3, ASK-12) | OPEN | App side. gap: zeoapp. Rule: accept an identity exchange ONLY when `principal.classes == []` and the `refresh_credential` key is ABSENT; refuse any token with classes as identity input; keep no session beyond the delegation's `exp` (CONTRACT:216-228) |
| C-13 | Parameters: Q1 (owning organisation), Q12 (expiry), Q14 (validity), Q15 (Caddy form), Q16 (who applies the migration) | OPEN | Section 5 |

Merge path (Architect correction, 22:10Z): the operator does NOT merge. The council approves, the Architect signs and zeomerger merges (as for #271 to #278). The operator only applies migrations attended and clicks the owner steps; any older "the operator merges by hand" wording (the AGENTS.md sentence is stale on this point) does not apply to this sitting.

Paging rule (Architect, with the council): C-3 to C-7, C-11, C-12 and R2, R3 all DONE. The 27 Oct 18:00Z demo does not wait for any of them: fixtures plus real read-only data on tailnet staging, no delegation activated (REV-B section 2 and N2).

### 1.2 What zeoapp must give, for the registration (all public strings; none a secret)

| Value | From zeoapp's mail (21:08Z) | Identity-only status |
|---|---|---|
| Callbacks | `https://app.zeo.ac/auth/callback` and `https://eng-uk-0006.tail29b7b0.ts.net/auth/callback` | Both pass the grammar (`registration.py:67-91`: https, two or more lowercase LDH labels, no port, no query, last label `net` not numeric). Registered byte for byte. REV-B section 6 said staging first, the mail selects both: ASK R5 |
| Name | ZeoApp | Used as the typed confirmation. ASK Z1: the NEW record's name |
| Audience | `https://app.zeo.ac` | Pattern `[A-Za-z0-9._:/-]{1,200}` (CONTRACT:96-99). Must be ZeoApp's OWN audience, never the one Messenger expects (council ASK-8, R-5): ASK Z2 |
| Classes | `[conversation.read]` | NOT for this release. Identity only registers an EMPTY set through the checkbox. The actions release is a different application record (section 5) |
| Member-write | none | Not available with an empty set (`registration.py:193`) |
| Application expiry | proposed 2026-11-30T23:59:59Z | The registration page has no expiry field. The setters in code are connection grants and renew (`app/identity/web_applications.py:88,402-416`); how a finite expiry is set on a new application with no connections: ASK Q12. The default path is the no-expiry sentence ticked twice (template :72,121) |
| Backend origins | `https://app.zeo.ac`, `https://eng-uk-0006.tail29b7b0.ts.net` | Not a registration value. The App backend calls `POST https://connect.zeo.ac/delegate/exchange` (`web.py:141`), public, no cookies; egress is zeoapp's (ASK Q6) |
| Issuer | zeoapp asks to confirm | Fixed constant `https://connect.zeo.ac` (`app/delegation/__init__.py:13`) |

---

## 2. The one prepared ops line for the identity-only release (L1 to L7)

Requirement unchanged from REV-B section 5 (council P2-4, adequate as a plan): ONE prepared, reviewed line, each step with an edit, a readback and an undo, stop at the first failed readback and undo in reverse. The line itself is gap: zeoconnect-ops. The content below is what it is prepared from. Council instruction (Architect, 22:02Z): each of the 278 P3s is carried into L1-L7 or named why not, before the line is paged; section 2.2 does that, one row each.

Commands marked "ops's form" are plain coreutils or systemd, not repo commands; the repo defines only what each row cites. Never print `web.env`: it holds the WEB database URL (`deploy/hetzner/zeoconnect-web.service:13-15`); every readback below counts or tests, never prints, that file.

### 2.1 What is struck from REV-B's L1-L7 for identity-only, and why

* **Struck: REV-B L4** (`ZEOCONNECT_DELEGATION_CHECK_ENABLED=true` in `broker.env`, restart `zeoconnect-broker`, the C5 control). Not needed. Verified in code, not assumed: the Broker's check is composed only `if settings.delegation_check_enabled` (`app/delegation/compose.py:66-71`); the flag is a Broker-profile setting only (`app/config.py:133,198-200`); the WEB registration service is given `ready_identity=identity_readiness(status)` (`compose.py:105-113`), which needs the signing key, key id and client-address statement and never calls `check_configured` (`registration_web.py:63-72`); the service picks it from the kind of the revision being activated, at the act (`registration.py:934-949`); the page shows the Messenger line as *Not needed* (template :36); CONTRACT:82-86 states "the check route is not needed for an identity-only application". WEB reads nothing else from the Broker for identity.
* **Struck: REV-B L6** (tailnet policy grant for Messenger's host to the Broker on 443, `deploy/hetzner/tailscale-policy.hujson:12-18`). Messenger takes no part in an identity-only sign-in. The only network paths are the person's browser to `connect.zeo.ac` and to ZeoApp's origin, and ZeoApp's backend to `connect.zeo.ac` (public).
* **Struck: REV-B L3's `NOT_BEFORE/NOT_AFTER` as typed values.** They are now taken from the key script's own output (L2, L3), never typed.
* **Kept, renumbered:** directory (L1), key (L2), WEB lines (L3), Caddy client address (L4), the READY statement (L5), one WEB restart with readbacks (L6), order and stop rule (L7). REV-B map: L1=L1, L2=L2, L3 splits into L3+L5+L6, L5=L4, L7=L7.
* **Nothing is live until L6**: the lines in L3 and L5 take effect only at the restart, so a stop at L1 to L5 leaves production unchanged.

### 2.2 The rows

All run as root on the production host by zeoconnect-ops unless stated. Host paths: `/etc/zeoconnect` is root 0711 (`deploy/hetzner/bootstrap.sh:27`); `web.env` is 0400 owned by `zeoconnect-web` (`bootstrap.sh:31-33`); runtime users are no-shell system users (`bootstrap.sh:22-24`).

| # | Edit (exact) | Readback (expected) | Undo |
|---|---|---|---|
| **L1** Key directory (REV-B B1a) | `install -d -m 0700 -o zeoconnect-web -g zeoconnect-web /etc/zeoconnect/delegation` (KEYGEN:5; the pattern of `bootstrap.sh:26-28`). Made by root; KEYGEN cannot make it and refuses a directory that is not 0700, not a directory, a symlink, or owned by another user (KEYGEN:60-85) | ops's form: `stat -c '%a %U:%G %n' /etc/zeoconnect /etc/zeoconnect/delegation` shows `711 root:root /etc/zeoconnect` and `700 zeoconnect-web:zeoconnect-web /etc/zeoconnect/delegation` | `rmdir /etc/zeoconnect/delegation` (only while empty) |
| **L2** Key (REV-B B1b) | Two commands, each by the FULL path (P3-b): `runuser -u zeoconnect-web -- /srv/zeoconnect/current/.venv/bin/zeoconnect-delegation-key generate --valid-days <Q14>` then `runuser -u zeoconnect-web -- /srv/zeoconnect/current/.venv/bin/zeoconnect-delegation-key check --kid <the kid generate printed>`. `<Q14>` is written out, never left to the default (P3-c; proposal 365, which equals the default at KEYGEN:216, accepted range 1 to 3650 at KEYGEN:113; ASK Q14). `--kid` on `generate` is optional; if omitted the kid is `deleg-<UTC yyyymmdd>-<first 8 hex of the public-key sha256>` (KEYGEN:92-94). The script refuses to run as root (KEYGEN:63-64) and never overwrites (KEYGEN:142-145). Exit 0 done, 1 refused, 2 bad arguments (KEYGEN:21-22) | `generate` prints exactly: `kid:`, `public_key:`, `public_key_sha256:`, then the four `web.env` lines (KEYGEN:172-181). `check` prints `kid:` and `public_key_sha256:` that must equal `generate`'s (KEYGEN:193-207). ops's form: `stat -c '%a %U %s %F' /etc/zeoconnect/delegation/signing.key` shows `600 zeoconnect-web 44 regular file` (32-byte seed as 43 base64url characters plus a newline, KEYGEN:134; the loader's rules are `app/delegation/keys.py:28-55`). Nobody has read the seed | Needs L3-L6 undone first if they were done (S-3). Then delete the file: `rm /etc/zeoconnect/delegation/signing.key`. A repeat `generate` is refused while the file exists |
| **L3** The four WEB lines (REV-B B3) | Root appends the four lines EXACTLY as `generate` printed them (KEYGEN:177-180): `ZEOCONNECT_DELEGATION_SIGNING_KEY_FILE=/etc/zeoconnect/delegation/signing.key`, `ZEOCONNECT_DELEGATION_KEY_ID=<kid>`, `ZEOCONNECT_DELEGATION_KEY_NOT_BEFORE=<epoch>`, `ZEOCONNECT_DELEGATION_KEY_NOT_AFTER=<epoch>`. Names: `app/config.py:123-128` with the `ZEOCONNECT_` prefix at :41. All four are required together or WEB refuses to start; `NOT_AFTER` must be later than `NOT_BEFORE`; WEB profile only (`config.py:160-174`). How root edits the 0400 file: gap: zeoconnect-ops (KEYGEN writes no environment, KEYGEN:15-16). NO line for `ZEOCONNECT_DELEGATION_CHECK_ENABLED` (section 2.1) | ops's form: `grep -c '^ZEOCONNECT_DELEGATION_' /etc/zeoconnect/web.env` prints `4` (count only, never the file); the key-path line names `/etc/zeoconnect/delegation/signing.key` (REV-B Q13, answered) | Remove the four lines, then restart (L6 undo) |
| **L4** Caddy client address (REV-B L5, D1) | In `connect.zeo.ac` (`deploy/hetzner/Caddyfile:14-25`), turn `reverse_proxy 127.0.0.1:8100` (:24) into a block that carries `header_up X-Forwarded-For {client_ip}` (or `CF-Connecting-IP` behind the authenticated origin pulls already required at :16-21); `trusted_proxies` for Cloudflare is already at :6. CONTRACT:187-193 is the rule. Which form: ASK Q15. The file is a release template installed by the host (`bootstrap.sh:38`); apply form: gap: zeoconnect-ops. Reload note, seat-derived (S-4): the global block sets `admin off` (Caddyfile:3), so a `caddy reload` has no admin endpoint to use; ops decides reload versus restart in rehearsal, and the BROKER's site (`broker.connect.zeo.ac`, :34) is in the same Caddy, so a restart briefly drops the Broker's tailnet listener too | "One request through the live proxy proves it" (CONTRACT:192-193). The observation method does not exist: gap: zeoconnect seat (PR 3, ASK Q18). Until it exists ops records its own observation and the page says so | Restore the previous `Caddyfile` on the host and apply it the same way |
| **L5** The statement (REV-B D3) | Only after L4's proof: root appends `ZEOCONNECT_DELEGATION_CLIENT_ADDRESS_READY=true` (`config.py:129-132`; WEB only, default off, `config.py:175-179`). It is a statement by ops, not a probe | `grep -c '^ZEOCONNECT_DELEGATION_' /etc/zeoconnect/web.env` prints `5`; after L6 the readback has `conditions.client_address_confirmed` true (`registration_web.py:261`) | Remove the line, restart; a NEW activation is then refused (`not_ready`), an active registration keeps serving: suspend it too if the statement was false |
| **L6** One restart and the readbacks (REV-B B4) | `systemctl restart zeoconnect-web` (the same command the consumer itself runs after a switch, `app/consumer/actuator.py:475-477`; a host edit needs its own restart, the consumer touches no `web.env`, :10-11). One restart covers L3 and L5 | (a) WEB healthy; the `ZEOconnect-Release` header is the release read at C-3. (b) `GET https://connect.zeo.ac/.well-known/zeoconnect-delegation-keys.json` answers 200 with `keys[0]` `kid`, `alg` `EdDSA`, `public_key`, `not_before`, `not_after` (`web.py:207-211`, `keys.py:73-87`). (c) **not_after printed** (P3-c, REV-B P2-2): ops's form, `date -u -d "@<not_after>" +%Y-%m-%dT%H:%M:%SZ` and `echo $(( (<not_after> - $(date -u +%s)) / 86400 ))` days left, beside the B6a date (section 3). (d) The SHA-256 of the 32 decoded `public_key` bytes equals `public_key_sha256` from L2 (KEYGEN:89 is the definition; the command is ops's: gap: zeoconnect-ops). A missing or wrong key file stops WEB from starting (`compose.py:42`; S-3) | Remove the five lines, `systemctl restart zeoconnect-web` (the key document and `/delegate` routes are then not mounted, `compose.py:37-38`, `factory.py:221-227`), and only then delete the key file (L2 undo) |
| **L7** Order, stop rule, final summary (REV-B L7) | Order: L1, L2, L3, L4 (edit and proof), L5, L6. Stop at the first failed readback; run that row's undo and those of earlier rows, in reverse. Ran by: ops as root. Reviewed by: the council, before paste. No value read is a credential; the Broker's allowlists, provider pins and controls are untouched (AGENTS.md Never) | Final summary, public values only: release header, kid, public-key sha256, `not_before`, `not_after` (UTC and days left), `client_address_confirmed`, health of `zeoconnect-web` and (unchanged) `zeoconnect-broker`; no secret in any output | Undo in reverse: L6, L5, L4, L3, L2, L1 |

### 2.3 The 278 P3s, each carried or named

| P3 | Where carried | What the line says |
|---|---|---|
| **P3-a** Zeroing is best effort | L2, and here | The script zeroes its own `bytearray` copies of the seed and of the key line in a `finally` (KEYGEN:97-102,116-118,163-167). Beyond the `cryptography` key object it does NOT wipe the immutable copies it makes: `bytes(seed)` (KEYGEN:128) and `bytes(line)` (KEYGEN:150), nor intermediates such as the `base64.urlsafe_b64encode` result (KEYGEN:134) and the `cryptography` object itself. The wipe is hygiene, labelled **best effort** in the line's header; the custody argument rests on the dedicated account, the 0700 directory, the 0600 file and a process that exits at once, not on the wipe. Optional hardening for ops to accept or refuse in rehearsal (not a repo command): disable core dumps in the session that runs L2. ASK-B |
| **P3-b** Full path | L2 | `runuser` does not put the release's virtualenv on PATH, so both `generate` and `check` are called as `/srv/zeoconnect/current/.venv/bin/zeoconnect-delegation-key` (the path pattern of the unit's own `ExecStart`, `zeoconnect-web.service:20`; entry point `pyproject.toml:53`). Bare `zeoconnect-delegation-key` appears nowhere in the line, including the undo and rotation text |
| **P3-c** Explicit `--valid-days`, rotation dated before NOT_AFTER | L2, L6(c), section 3 | `--valid-days <Q14>` is always written out (default 365 at KEYGEN:216; range KEYGEN:113). The readback prints `not_after` in UTC and the days left (L6c). The B6a rotation date is fixed in the same answer as Q14, by the formula in section 3 |
| (no further council P3 readable) | | ASK-A: records 382/383 are not in the reviews directory; the verdict JSONs have no findings. If their text names more P3s, they are added in a REV-D before the line is paged |

Seat-derived items, labelled as the seat's own reading of KEYGEN and the loader, each carried into a row:

* **S-1** (L2) `generate` prints the public key and its SHA-256 and the four lines; none is a secret, but the console that ran it is still not a record of the seed. The hash is quoted to others only in a later message than the one that ran the command (standing rule).
* **S-2** (L2) Re-running `generate` after the file exists is refused and changes nothing (KEYGEN:142-145). A deliberate redo needs the undo first, and the kid ZeoApp pinned (section 4) becomes stale.
* **S-3** (L2, L6) Order of undo matters: with the four lines present and the key file missing, `load_signer` fails (`keys.py:33-35`) and WEB does not start (`compose.py:42`). Remove the lines and restart BEFORE deleting the file.
* **S-4** (L4) `admin off` and the shared Caddy (above).
* **S-5** (L3, L5) `web.env` contains the database URL; the line reads it only by count (section 2 head).

---

## 3. B6a: the dated rotation (REV-B P2-2, with the actual formula)

There is ONE key: the source loads one and publishes one (`compose.py:58-63`), and signing is refused outside its window (`service.py:455-459`: `now < not_before` or `now >= not_after` raises `Unavailable`), so sign-in stops at `not_after` unless the key is replaced first. An identity-only sign-in has no refresh, so every sign-in after `not_after` fails; delegations already issued last at most 600 seconds. A rotation without overlap is an outage of at most the token life, accepted for the pilot (REV-B P2-2; overlap publication is PR 5, not scheduled).

**The formula.** `NOT_AFTER` is the epoch printed by L2 and written by L3 (KEYGEN:180: `moment + valid_days * 86400`). The rotation date is

    ROTATE_BY = NOT_AFTER - 7 * 86400        (UTC; at least 7 days before NOT_AFTER)

ops's form to print it: `date -u -d "@$((NOT_AFTER - 7*86400))" +%Y-%m-%d`. With `--valid-days 365` the rotation date is the generation date plus 358 days (example only: a key generated on 2026-10-28 has `NOT_AFTER` on 2027-10-28 and `ROTATE_BY` 2027-10-21). The 7-day margin is a seat proposal, not a council figure (ASK Q14). `<Q14>` and the date are answered together; where the date is recorded and who is reminded is ASK Q17.

**Entry:** "Rotate the delegation signing key by `<ROTATE_BY>`; owner zeoconnect-ops with the seat; ZeoApp pins the NEW kid and public-key hash BEFORE WEB issues with it (FC section 3)." The rotation line is a later ops line, not part of this paging, and is not written here: `generate` refuses an existing `signing.key` (KEYGEN:142-145) and takes `--directory` (KEYGEN:212), so a rotation needs a second root-made 0700 directory or the old file removed; the choice and the pin hand-over are gap: zeoconnect-ops with the seat. The overlap case is a code change: gap: zeoconnect seat (PR 5).

---

## 4. Data to collect (ids and hashes only; never a key, credential, session or token)

* The `application_id` (`app_...`) of ZeoApp's identity-only record and the organisation id; the registration `revision` and `values_digest` (64 hex) per act, the request ids and outcome words (`registered`, `activated`).
* The `ZEOconnect-Release` string observed after C-3, and again after L6.
* From L2: the key id, the SHA-256 of the 32 public-key bytes (as `public_key_sha256`), the `not_before` and `not_after` epoch values with their UTC dates, the `ROTATE_BY` date, and the `--valid-days` value used.
* The SHA-256 of the fetched `/.well-known/zeoconnect-delegation-keys.json` body.
* The readback `delegation.json` as a file with its SHA-256 (key-free by contract: public kid and booleans, `registration_web.py:222-262`).
* The migration: the commit and file sha256 of `20261027140000_delegation_identity_only.sql` as merged, the venue receipt's path and sha256, the apply line's result line and the recovery-point path (ids only), the time applied.
* Ops: the units restarted and the time; the Caddy line used (text); the L4 observation (text); the `grep -c` counts.
* The two callback URLs exactly as registered (not secret).
* ZeoApp: the commit and result of its D-3 conformance run; the kid and public-key hash it pinned.

---

## 5. What is still ASK, what is gap, and what would change for an ACTIONS release

### 5.1 ASK (every one)

* **ASK-A** The text of council records 382 and 383: any P3 beyond P3-a, P3-b, P3-c (not readable as files; verdicts have `findings: []`).
* **ASK-B** Core dumps: does ops disable them in the L2 session (optional hardening for P3-a)?
* **R2** pending the operator's answer via the Architect (one plain choice, see C-table row R2): the operator's yes for new migrations (PR-B `20261027140000`, and PR 2's add/revoke-check-caller migration `20261027150000`, which numbers after it and shares one venue session with PR-B; council ASK-15).
* **R3** Date and wording of the operator's C5 ruling, to be named on the page (this release turns on no control; see C-13 and R3 row).
* **R5** Register both callbacks at once, as zeoapp's mail selects, or staging first as REV-B section 6 settled (Q4)?
* **Q1** Which organisation owns ZeoApp, and which signed-in owner acts?
* **Z1** ZeoApp's NEW application record: name and, if it already exists, the `app_` id (council ASK-8: never Messenger's).
* **Z2** ZeoApp's own audience for the identity-only record; is `https://app.zeo.ac` ZeoApp-only and not what Messenger registers (council R-5)?
* **Q6** The App backend origin's egress to `https://connect.zeo.ac/delegate/exchange` (zeoapp, ops).
* **Q7** Ops readback: is the live release the one containing `38e3193b`; are the migrations `20261020050000`, `20261020120000`, `20261020130000` applied?
* **Q12** Expiry: how a finite application expiry (zeoapp proposes 2026-11-30T23:59:59Z) is set on an application with no connections, or the no-expiry sentence ticked at Register and at Activate.
* **Q14** Validity window (`--valid-days`, proposal 365) and the rotation date (`ROTATE_BY`, 7-day margin proposed).
* **Q15** Caddy form: `{client_ip}` or `CF-Connecting-IP`; and its apply/reload form given `admin off`.
* **Q16** Who holds the migration identity for the apply, and when.
* **Q17** Where the rotation date is recorded and who is reminded.
* **Q18** The shape of the client-address probe (PR 3).
* **V1 / ASK-16** The venue and date for PR-B's receipt (`supabase_vault` on ENG-UK).
* **ASK-12 / D-3** ZeoApp keeps no session beyond the delegation's `exp` and passes its conformance run.
* Still open from SITTING.md and not blocking this release: Q2, Q3, Q5, Q8 to Q11, Q13 (answered by REV-B).

### 5.2 gap

* gap: zeoconnect-ops: the one prepared line L1-L7 (C-7); the migration apply line for PR-B; how root edits `web.env`; the Caddy apply form; the public-key hash comparison command.
* gap: zeoconnect seat: PR-B's PR and receipt (C-4, C-5); PR 3 (client-address probe); the rotation line (with ops); PR 5 (overlap).
* gap: zeoapp: its new record, parser and verifier (D-3), its pin of the kid, the dedicated store for its own session rules.
* No gap for Messenger in this release.

### 5.3 What changes for an actions release (a later revision; nothing here activates it)

* Readiness needs ALL three conditions (signing key + key id, Messenger's check credential, client address) AND B8 as widened by council N1 (`readiness()`, `registration_web.py:46-60`; record 98cdbcc6 ASK-4; REV-B section 3 and N1): the verifying and acting Messenger service, its check credential and its data store, and the App backend process and its refresh store, each under a dedicated non-login account.
* A SEPARATE application record from the identity-only one: one application has exactly one registration (CONTRACT:210-213), and an actions-registered application cannot ask for identity only. zeoapp's `[conversation.read]` values in its mail belong to that record.
* Messenger's check credential made in its own account (SITTING C1, C2); the caller added by PR 2's `scripts/zeoconnect_admin.py delegation add-check-caller` and revoked by its revoke verb with its own new migration and receipt (not on gold main; `scripts/zeoconnect_admin.py` has no delegation command today); the rotation order of REV-B P2-1.
* The two struck lines return: `ZEOCONNECT_DELEGATION_CHECK_ENABLED=true` in `broker.env` with a `zeoconnect-broker` restart (`config.py:133,198-200`; `actuator.py:493-514` is the consumer's own, after a switch only), which IS a control and needs R3 named on the page; and the tailnet grant for Messenger's host (`tailscale-policy.hujson:12-18`, tag owners `autogroup:admin`, :4-11; ASK Q8).
* The refresh credential exists and is a 30-day bearer held by the App backend (`models.py:119`), which is why B8 binds.
* The 27 Oct 18:00Z demo is unaffected either way.

---

## 6. Supersession in one place

| Item | Source | In this file |
|---|---|---|
| PAGE-READY BLOCK | SITTING.md (actions, three conditions) | replaced by section 1 (identity-only) |
| B8 as a hard gate on every live activation | REV-B C-2 | lifted for identity-only only (council ASK-4); stands for actions |
| Messenger check credential, C1-C7 | SITTING.md, REV-B | not part of this release |
| Ops line L1-L7 | REV-B section 5 | re-derived in section 2; L4 (Broker control) and L6 (tailnet) struck |
| Rotation B6a | REV-B P2-2 | dated by formula in section 3 |
| Everything else (registration grammar, Suspend, undo semantics, owner steps A1-A8) | SITTING.md and REV-B | stands as written; browser.py lines now 2820 (applications), 3215 (delegation page), 3251 (readback), 3478-3510 (acts) |
