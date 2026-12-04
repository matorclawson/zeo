# ZEOconnect security design, draft 1

**Bound to:** `rodriveracom/zeoconnect` head `c3824362873b279bef50478c7bdecfbb1c9f1dd2` (PR 14 branch; `main` is `e26034e` plus PR 14).
**Governing record:** rodriveracom/org-zeroemployeeorg issue 722. **Status:** DRAFT for the elders. Nothing here was deployed, provisioned or executed against a database or a provider. This document changes no code.

**Reading rule.** Every statement is tagged:

- **[CONTROL]** exists in code or migrations at this head, with a citation. "Exists" means written and unit-tested on SQLite with fakes. It does **not** mean qualified on PostgreSQL, deployed, or exercised against a provider.
- **[ABSENT]** looked for at this head and not found. Absences are findings.
- **[PROPOSAL]** mine, not built, not ruled on.
- **[DEFERRED]** cannot be established without a runtime-ready authorized venue.

Method: a full read-only inventory of the head with `path:line` citations, followed by my own spot-checks of the most consequential absences (no runtime grants on foundation tables; the deploy script never sets a profile or Broker URL; no `FORCE ROW LEVEL SECURITY`; no production construction of `CredentialVault`, `MemberBroker` or `SupabaseVaultKeyWrapper`). All four absences reproduced by grep.

---

## 0. The five findings that matter most

These are inventory results, not opinions. Each is detailed later.

| # | Finding | Why it matters |
|---|---|---|
| F1 | **The Broker has no production composition root.** `MemberBroker`, `CredentialVault`, `SupabaseVaultKeyWrapper`, `DeviceService`, `create_broker_database_engine` are constructed only under `tests/`. `app = create_app()` raises under the BROKER profile. | The design below describes a system whose central process has never been assembled. Every custody control is code-review evidence only. |
| F2 | **The role separation is written in migrations but wired to nothing.** Roles `zeoconnect_web` / `zeoconnect_broker` are `NOLOGIN`; no login role is created or granted them; no `SET ROLE` exists in `app/`; settings carry opaque URLs and "distinct" is a string inequality (`app/config.py:121`). The deploy script provisions **one** URL built from the project's primary database password and never sets `ZEOCONNECT_RUNTIME_PROFILE` or `ZEOCONNECT_BROKER_DATABASE_URL`. | As deployed today, the WEB process would connect as the project's default privileged user. WEB-cannot-touch-custody is a property of roles that no running process assumes. |
| F3 | **Sixteen tables have RLS enabled, no policy, and no grant to either runtime role**: `connections`, `enrollment_sessions`, `device_pairings`, `device_grants`, `browser_approvals`, `observation_artifacts`, and the ten `broker_*` journal tables. Their repositories bind no tenant setting; tenancy is a `WHERE` predicate only. | Under the intended roles the Broker could not read its own `connections` table. Under the actual deploy identity (F2) RLS does not apply at all. Either way tenant isolation on these tables rests on application predicates alone. |
| F4 | **No WEB→Broker channel exists**, and no production caller of `DeviceService.approve`, no approval route, no enrollment route. The only thing WEB and Broker share is the database. `role` on a membership is display-only; no permission model exists. | Option B (ruled) needs a channel, a permission, and a principal-building surface. None has a starting point in code. |
| F5 | **No operational security exists**: no logging configuration, no backup/restore/retention statement, no key-rotation path (`kms_key_version` is pinned by a CHECK constraint to one literal), no bulk revocation, no incident runbook, no admin-access policy. Declared settings `session_secret_ref`, `authorization_signing_ref`, `credential_admission_enabled` are read by nothing. | The kill switch an operator would reach for (`credential_admission_enabled`) does nothing. |

---

## 1. Exact-head inventory

### 1.1 Processes and hosting
- **[CONTROL]** Two profiles, `ZEOCONNECT_RUNTIME_PROFILE` ∈ {`web` (default), `broker`} (`app/config.py:18-31`). BROKER refuses human-identity configuration (`:52-56`). `assert_production_ready` requires pooler port 6543, refuses a Broker URL under WEB, requires one under BROKER, refuses any Broker URL or credential admission under PREVIEW (`:80-128`).
- **[CONTROL]** `create_broker_database_engine` raises under WEB (`app/database.py:22-34`). WEB given member services raises (`app/main.py:50-56`).
- **[CONTROL]** WEB mounts setup, identity and browser routers; BROKER mounts the member API (`app/main.py:80-117`).
- **[ABSENT]** A code-level prohibition on WEB constructing `CredentialVault`. Separation relies on database grants (see F2).
- **[CONTROL]** Hosting is Vercel Python Functions (`vercel.json`), region `lhr1`; database, Vault and Auth on one Supabase project, `eu-west-2`.
- **[ABSENT]** A second Vercel project or any deployment for the BROKER profile.

### 1.2 Database identities
- **[CONTROL]** Four `NOLOGIN NOINHERIT` roles: `zeoconnect_web`, `zeoconnect_broker`, `zeoconnect_migrator`, `zeoconnect_custody_owner`; the last two granted to `postgres` only (`20260906010000:3-23`).
- **[CONTROL]** `zeoconnect_web`: SELECT on memberships; S/I/U on the two browser-session tables; explicitly revoked from envelopes, private schema, custody functions, Vault, credential state, cleanup, Revolut enrollments.
- **[CONTROL]** `zeoconnect_broker`: envelopes, credential state, cleanup, Revolut enrollments, and EXECUTE on four `SECURITY DEFINER` functions with `search_path = ''` owned by `zeoconnect_custody_owner`. Revoked from memberships and browser tables, from `private` tables and from Vault tables.
- **[CONTROL]** Tenant-scoped policies keyed on `current_setting('zeoconnect.organization_id', true)`, bound per transaction with `set_config(..., true)`, on: `credential_envelopes`, `connection_credential_state`, `credential_cleanup`, `revolut_enrollments`. One extra SELECT-only policy lets the tenant-less OAuth callback find its row by exact state digest.
- **[ABSENT]** `FORCE ROW LEVEL SECURITY` anywhere. Table owners bypass every policy.
- **[ABSENT]** Tenant scoping on `newsletter_effect_results` and `newsletter_draft_observations`: their Broker policies are `using (true)`.
- **[ABSENT]** Policies and runtime grants on the sixteen foundation and journal tables (F3).
- **[DEFERRED]** Every policy, grant, function and compare-and-set above has never executed on PostgreSQL. `scripts/verify_custody_roles.py` predates `zeoconnect_revoke_dek_outcome` and every later table.

### 1.3 Custody
- **[CONTROL]** AES-256-GCM, fresh 32-byte DEK and 12-byte nonce per `put`. AAD is canonical JSON of `{connection_id, credential_kind, custody_schema, organization_id, provider, version}`; the same bytes are the GCM AAD, the binding the SQL functions check, and the digest stored and re-checked before dispatch (`app/custody/envelope.py:314-398, 532-551`).
- **[CONTROL]** The DEK is stored as a Supabase Vault secret by `private.zeoconnect_store_dek`; **the envelope's "wrapped DEK" is the 16 bytes of the returned reference UUID, not ciphertext** (`app/custody/supabase.py:26-43`). Unwrap requires an unrevoked reference and every binding field to match; revoke deletes the Vault secret and tombstones the reference.
- **[CONTROL]** Plaintext is reachable only inside `CredentialVault.dispatch(..., provider_call)`; DEK and plaintext `bytearray`s are zeroed in `finally`; all custody exceptions are replaced with fixed strings `from None`.
- **[CONTROL]** `private.custody_access_events` records `store/unwrap/revoke` with reference, tenant, binding digest and time.
- **[ABSENT]** Actor, device or request identity on access events; any reader or exporter of them.
- **[ABSENT]** An application-held KEK. The key that protects DEKs is Supabase Vault's own, inside the same database and the same project as the ciphertext.
- **[ABSENT]** Re-wrap or rotation: `kms_key_version` is pinned by CHECK to `'supabase-vault-dek-v1'`.
- **[CONTROL, residual]** Immutable `bytes` copies of the DEK and plaintext are created and cannot be zeroed (`envelope.py:325,329,383,389`). Python gives no guarantee here; stated, not fixable in-language.
- **[CONTROL, residual]** `put` is two transactions (DEK reference, then envelope): a DEK-only orphan is possible. Atomic `put` is ruled in as a separate change. `put()`→obligation window documented in `revolut_credentials.py:56-60`.
- **[CONTROL, unused]** `CloudKmsKeyWrapper` (Google Cloud KMS with AAD) exists and is constructed nowhere.

### 1.4 Browser identity (WEB)
- **[CONTROL]** Supabase Auth of one configured project; access tokens are verified by a server-side `GET /user` round-trip with issuer/audience/subject checks, no redirects, bounded size and time.
- **[ABSENT]** Local signature verification (JWKS). Every authenticated request depends on Auth availability; stated in the code's own docstring.
- **[CONTROL]** PKCE S256 Google sign-in, `__Host-` cookies (`Secure; HttpOnly; SameSite=Lax`), server state digest-only, 24 h ceiling, exchange and refresh durably claimed before the HTTP call, failure → `uncertain`, strict CSRF (`Origin`, `Sec-Fetch-Site`, exact field set, constant-time token), strict CSP. Gate `ZEOCONNECT_IDENTITY_GOOGLE_ENABLED` defaults off.
- **[CONTROL, note]** The Supabase access **and refresh** tokens are held in browser cookies.
- **[CONTROL]** Membership looked up by verified issuer+subject, never by email; WEB is SELECT-only on it.
- **[ABSENT]** Any way to provision a membership other than SQL as the migration identity. Any permission model; `role` ("owner"/"member") is display-only.

### 1.5 Device and Broker authorization
- **[CONTROL]** Device pairing is an OAuth-device-flow shape: **unauthenticated** `POST /v1/device/authorizations`; approval binds the pairing to a tenant and account; tokens are opaque, stored as digests, 15 min / 30 d, rotated on refresh.
- **[ABSENT]** Any production caller of `DeviceService.approve`. Proof-of-possession on device tokens (they are bearer).
- **[CONTROL]** `MemberBroker.invoke`: tenant and account come only from the grant; operation must be in the composed revision map; `ConnectionRecord.permits` requires ACTIVE, operation exposed, resource granted; schema validation; kernel surface frozen on first use (any later change to handle, operations, resources or scopes refuses); effects need a one-time browser approval bound to the request digest.
- **[CONTROL, note]** The HMAC `EffectAuthorization` is issued and verified by the same object in the same process. It is an internal consistency check, not a boundary.
- **[ABSENT]** Where the HMAC key comes from in production (`authorization_signing_ref` is unread). The approval route the Broker's `approval_url` points at.
- **[CONTROL]** Availability reports `IMPLEMENTATION: blocked/UNSUPPORTED "hosted-admission-unqualified"` for everything. This is the one global "not admitted" statement that is actually enforced in a response.

### 1.6 Revolut specifically
- **[CONTROL]** Per-connection client key in custody (frozen `secret_ref`), rotating tokens behind `connection_credential_state` with `idle/claimed/sent/unknown`, unknown stays blocked, cleanup obligations, revocation tombstone, per-version rejection evidence, enrollment bound to environment and callback address, expiry vs activation decided by the connection's compare-and-set (PR 14).
- **[ABSENT]** Routes, a dispatcher, reachability. **No request to Revolut has ever been made.**
- **[CONTROL, residual]** Local revoke does not remove the certificate registered at Revolut; only the member can.

### 1.7 Logging, backups, deploy, incident response
- **[CONTROL]** One log filter: `uvicorn.access` paths for the auth callback lose their query. No other logger call exists in `app/`. API errors are fixed strings; validation errors do not echo input.
- **[ABSENT]** Logging configuration; platform-side (Vercel, Supabase, pooler) log policy; any statement about whether bound SQL parameters (**which include the base64 DEK on `store_dek`**) can appear in database logs such as `log_statement`, `pg_stat_statements` or `auto_explain`.
- **[ABSENT]** Backups, PITR, restore procedure, retention, tenant or account erasure, purge of expired artifacts and sessions. Scheduled jobs of any kind.
- **[CONTROL]** Deploy is one human running `make deploy` from a clean `main` equal to `origin/main`, identity-checked against a hard-coded GitHub and Vercel login, with a Supabase **personal access token**; migrations run as `postgres`; database password generated in memory and pushed to Vercel as a sensitive variable.
- **[ABSENT]** CI-enforced checks (workflow is manual-dispatch only), a second operator, MFA or access policy for Supabase/Vercel dashboards, break-glass, rotation of any secret, bulk revocation, a breach runbook.

---

## 2. Credential dataflow (Revolut, as designed; hops marked by what exists)

| Hop | What crosses | Exists? | Exposure |
|---|---|---|---|
| Browser → WEB | session cookies; client id (not secret); account choices | browser auth **[CONTROL]**; enrollment pages **[ABSENT]** | Never a provider secret. Revolut's redirect carries `code` + `state` through the browser's address bar and history |
| Revolut → callback | `code` (single-use, short-lived), `state` | service method **[CONTROL]**; route **[ABSENT]** | `code` is useless without the client key (the assertion is signed). The callback's host: see §5 P3 |
| WEB → Broker | principal + step arguments | **[ABSENT]** (F4) | Must never carry a secret in either direction |
| Broker memory | client private key (inside `dispatch`), authorization code, access and refresh tokens, DEK | **[CONTROL]** | Seconds per operation; unzeroable `bytes` copies until GC |
| Broker → Revolut | signed assertion, code or refresh token; later the access token | gateway **[CONTROL]**, never run | TLS to a fixed host |
| Broker → database | ciphertext envelope; **plaintext DEK as a bound parameter to `store_dek`**; binding | **[CONTROL]** | The DEK transits the pooler and Postgres in clear inside TLS. Statement logging would capture it **[ABSENT: no statement on this]** |
| Database at rest | envelopes; Vault secrets (DEKs, encrypted by Vault's key); token digests; access events | **[CONTROL]** | Ciphertext and its key material share one database, one project, one backup |
| Backups | everything above | **[ABSENT]** | A restored backup restores revoked DEK references' *rows* but the Vault secret was deleted, so revocation survives restore **only for backups taken after the revoke**. A backup taken before contains both envelope and DEK. No retention bound exists, so "deleted" has no upper bound in time |
| Logs | paths, status codes | one filter **[CONTROL]** | Platform logs unexamined |
| Broker → device | normalized results, artifacts | **[CONTROL]** for other providers | Never a token (brokered operations ruling) |

---

## 3. Threat and compromise matrix

"Today" means this head deployed by the existing script. "Designed" means the roles actually assumed by separate processes.

| Compromise | Today | Designed | What limits it |
|---|---|---|---|
| WEB process (RCE, dependency) | **Total.** Its database URL is the project's primary user: reads envelopes and `vault.decrypted_secrets` directly | Browser sessions and memberships of all tenants (membership policy is per-identity, but the process chooses the setting); no custody | F2 is the whole difference |
| WEB database credential leaked | **Total**, as above | As above, no custody | — |
| Broker process | — (never assembled) | All tenants' credentials, by design: it chooses `zeoconnect.organization_id` itself. RLS here guards against bugs, not against a hostile Broker | Narrow interface, no browser-facing surface, egress allowlist **[PROPOSAL]** |
| Broker database credential | — | Same as Broker process: can call `unwrap_dek` with any binding it can read from envelopes | Access events record every unwrap; nobody reads them **[ABSENT]** |
| SQL injection in a Broker repository | — | Cross-tenant on the sixteen unpoliced tables; tenant-bounded on the four policed ones **unless** the injection can call `set_config` | SQLAlchemy bound parameters throughout; no `FORCE RLS` |
| Supabase project admin / dashboard / PAT | **Total**, including Vault | **Total.** No control in this design holds against the platform administrator, because KEK and ciphertext share an administrative domain | Only independently managed key custody changes this (§6) |
| Backup or snapshot theft | Total for the backup's moment | Same | Same |
| Operator laptop (`.env.deploy`, PAT, Vercel session) | Total; single hard-coded operator, no second party | Same | — |
| Vercel account | Reads the sensitive env (database URL) → total | WEB-scoped if the Broker lives elsewhere | Separate hosting account for the Broker **[PROPOSAL]** |
| Device token stolen | That member's exposed **read** operations on their granted resources for ≤15 min, or 30 d with the refresh token; effects still need browser approval | Same | Bearer only; no proof of possession |
| Browser session stolen | Today: account page only. **Under Option B: can start and manage enrollments** | — | Re-verification for connection management **[PROPOSAL]** |
| Malicious member of tenant A | Predicate-only isolation on `connections` | Same until F3 is closed | `_load_connection` checks tenant and account |
| Unauthenticated internet | `POST /v1/device/authorizations` unbounded row creation; callback state guessing (256-bit, digest-stored, single-use, environment- and address-bound) | Same | No rate limits **[ABSENT]** |
| Revolut-side: leaked client key | Attacker still needs a refresh token or a fresh consent | — | Key never leaves `dispatch` |
| Revolut-side: leaked refresh token | Useless without the client key (assertion required) | — | This pairing is the strongest property in the Revolut design; both live in the same custody, so it protects against partial leaks only |
| Log reader | Paths only from the app; platform and database logs unknown | Same | §1.7 |

---

## 4. Deployment and administrative identities

| Identity | Holds | Today |
|---|---|---|
| Deploy operator (one person) | GitHub, Vercel, Supabase PAT; runs migrations as `postgres` | **[CONTROL]** identity-asserted, single, no second party |
| `postgres` / migration identity | everything, member of `custody_owner` and `migrator` | **[CONTROL]**; also the **runtime** identity today (F2) |
| `zeoconnect_custody_owner` | owns `private`, reads Vault | `NOLOGIN`, reachable only via the definer functions |
| WEB login, Broker login | — | **[ABSENT]** |
| Supabase dashboard users, Vercel team | everything | **[ABSENT]** any inventory or policy |
| Membership provisioner | who belongs to which organization | SQL by the operator; **[ABSENT]** any audited path |

**[PROPOSAL] D1.** Two `LOGIN NOINHERIT` roles, each `GRANT`ed exactly one runtime role, passwords generated at deploy, each known to exactly one hosting project. The app issues `SET ROLE` on connect **or** the login role *is* the member with `INHERIT`; either way a startup self-check (`select current_user, rolsuper, rolbypassrls` and a probe that a forbidden table is refused) must fail the process closed. Replace the URL string-inequality check with that probe.
**[PROPOSAL] D2.** The Broker is a separate hosting project with its own account boundary and an egress allowlist of provider hosts.
**[PROPOSAL] D3.** `FORCE ROW LEVEL SECURITY` on every tenant table; policies and grants for the sixteen unpoliced tables; tenant-scope the two `using (true)` newsletter policies; tenant binding in every repository.
**[DEFERRED]** D1–D3 are unprovable without PostgreSQL.

---

## 5. Operation authorization

Current, per surface:
- **Device → Broker [CONTROL]:** grant-derived tenant and account, `permits`, frozen kernel surface, approval for effects. Adequate for reads as designed.
- **Browser → WEB [CONTROL]:** authentication only. **[ABSENT]:** authorization of anything.
- **Callback [CONTROL]:** the state authorizes exactly one step of exactly one enrollment in exactly one environment at exactly one address.

**Option B, as ruled, mapped to what must be built (all [PROPOSAL]; none exists):**

- **P1. Permission.** A server-side `connections:manage` permission derived from the verified membership. Minimum viable rule: `role == "owner"`, evaluated in WEB from the membership row, never from a request. Device pairing confers nothing here (ruled). This needs the membership `role` to stop being display-only, and an audited way to provision it.
- **P2. WEB→Broker interface.** Narrow, enrollment-only (`begin`, `resume`, `submit_client_id`, `activate`, `revoke`), authenticated service-to-service. Proposal: a short-lived (≤60 s) signed assertion minted by WEB per call, containing `{organization_id, account_id, permission, step, connection_id, body digest, nonce, exp}`, verified by the Broker, nonce single-use in the Broker's own table. **Asymmetric** signing (WEB holds the private key, Broker only the public key) so that a Broker compromise cannot mint WEB assertions, and the key is not a database secret either side can read. The `EnrollmentPrincipal` is constructed **only** from a verified assertion; no request-body field reaches it (ruled).
  *Honest limit:* a compromised WEB can assert any tenant. P2 bounds a WEB compromise to *the enrollment interface* (it can begin enrollments and revoke connections for any tenant; it cannot read a credential or invoke a provider read). That is the most Option B can give, and it should be stated when it is ruled.
- **P3. Callback host.** Revolut checks the assertion's issuer against the registered redirect host, so the callback lands on one fixed host. Proposal: it lands on **WEB**, which forwards `code` + `state` to the Broker over P2 as an unauthenticated-principal step that carries *no* identity, only the state. The `code` then transits WEB. It is single-use, short-lived and worthless without the client key, which WEB cannot reach. The alternative (callback directly on the Broker) gives the Broker a browser-facing surface, which the profile split exists to avoid. **Decision needed from the elders.**
- **P4. Step-up.** Re-verify the browser session against Auth immediately before `begin`, `activate` and `revoke` (the account page already does this per visit).
- **P5. Rate limits** on device authorization, sign-in start, callback and enrollment begin.

---

## 6. Key custody: current design compared with independently managed keys

Design comparison only. Nothing is proposed for provisioning.

| | Current: Supabase Vault holds DEKs | Independently managed KEK (`CloudKmsKeyWrapper` exists, unused) |
|---|---|---|
| Who can decrypt at rest | Anyone with project admin, the database superuser, or a backup | Needs **both** the database (ciphertext + wrapped DEK) **and** KMS decrypt permission |
| Backup theft | Discloses credentials | Discloses ciphertext only |
| Revocation | Delete the Vault secret; a prior backup still has it | Per-DEK revoke is not native: needs envelope deletion, or per-tenant KEKs so a KEK can be disabled; disabling a KEK version is immediate and survives database restore |
| Rotation | None possible (CHECK-pinned) | KEK versions rotate natively; re-wrap touches 16–256 bytes per envelope, not the credential |
| Audit | `custody_access_events`, in the same database an attacker would control | Cloud audit log, outside the database's administrative domain |
| New trust and failure | none | A second provider, a workload identity for the Broker, a network dependency on every unwrap, a second thing to lose access to |
| Atomic `put` | Possible in one transaction (both halves are SQL) | Impossible by construction: wrap is a remote call. Ordering plus the obligations table is the only tool |
| DEK in transit | Plaintext DEK as a SQL parameter | DEK never leaves the Broker unwrapped |

**Assessment.** The current scheme's real property is *role separation inside one database*: a WEB-role SQL injection cannot reach credentials. It gives **no** protection against the platform administrator, a superuser credential, or a backup, and F2 means it currently gives none against WEB either. Independent key custody is the only item in this document that changes the three "Total" rows of §3 that D1–D3 do not touch. It conflicts with the ruled atomic `put`: **the two should be decided together**, because atomic `put` is only available in the design that keeps keys in the database.

---

## 7. Lifecycle gaps (consolidated; all previously disclosed on issue 722 unless marked NEW)

1. DEK-only orphan: `put` is two transactions. Atomic `put` ruled in, separate change.
2. `put()` → obligation window: an envelope nothing references.
3. `_teardown` is several transactions.
4. Stranded `exchanging` enrollment after a crash mid-callback.
5. Pending-check in `discard_unactivated` is not serialized.
6. Crash between expiry's enrollment claim and its connection compare-and-set leaves an `abandoned` enrollment with a `PENDING` connection holding a key that `expire` no longer selects (packet r9, question 3).
7. Local revoke leaves the certificate registered at Revolut.
8. `custody_dek_refs` tombstones and access events are kept forever: intended as evidence, but there is no retention statement. **NEW**
9. Expired observation artifacts are refused, never deleted; browser sessions and flows are never deleted. **NEW**
10. Two direct `_discard` paths bypass the obligation drain; "every deletion" wording correction still owed.

---

## 8. Incident response

**[ABSENT] entirely.** What an operator can do today, honestly:

| Event | Available now | Missing |
|---|---|---|
| One connection compromised | per-connection `revoke` (local); member removes the certificate at Revolut | a route to call it |
| One device stolen | per-device revoke | — |
| Broker or database compromised | nothing short of taking the deployment down | bulk revoke per tenant/provider/global; a working admission kill switch; rotation of the database password, PAT, signing keys; a list of affected tenants (access events have no reader); member notification; provider-side: every member must delete their certificate, and **we cannot do it for them** |
| Vault key compromised | nothing | re-wrap path |

**[PROPOSAL]** in priority order: make `credential_admission_enabled` real and checked at dispatch; bulk revoke built on the existing per-connection `revoke` + `reconcile`; an access-event reader; a written rotation procedure for each secret in §4; a member-facing instruction for removing a Revolut certificate, since that step can never be automated.

---

## 9. Evidence ledger

| Claim | Evidence today | Status |
|---|---|---|
| Custody logic, refresh lifecycle, cleanup, enrollment | 306 unit tests on SQLite with fakes, deterministic re-entry for races; independent code review through R8 | code-review acceptance |
| Secrets absent from rows, reprs, error bodies | canary tests (named in the inventory) | unit level only |
| Secrets absent from logs | one access-log test | platform logs unexamined |
| Roles, grants, RLS, definer functions, row locks, compare-and-set rowcounts, advisory locks | none | **DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE** |
| Provider behavior (refresh invalidation, non-expiring refresh tokens, issuer check) | Revolut documentation only | no request ever made; issue 724 open |
| Deployment | WEB profile deploy script exists | Broker never deployed; roles never assumed |
| Restore, rotation, incident | none | absent |

---

## 10. Decisions this draft asks of the elders

1. **F2/F3 before any route.** I recommend that no enrollment or provider route be merged until D1 and D3 are written, and that admission stay blocked until they are qualified on PostgreSQL. Agree?
2. **Callback host** (P3): WEB-forwards, or Broker-direct?
3. **WEB→Broker assertion** (P2): asymmetric per-call assertion as proposed, or another mechanism? And is its honest limit (a WEB compromise can begin and revoke for any tenant) acceptable?
4. **Permission rule** (P1): is `role == "owner"` the rule, and who provisions memberships?
5. **Key custody and atomic `put` decided together** (§6): keep Vault and take atomic `put`, or move the KEK out and accept a non-atomic `put` governed by obligations?
6. Order of work. My proposal: PR 14 → D1/D3 migrations and the fail-closed role probe (code only, qualification deferred) → P1/P2 → enrollment routes → Revolut read dispatcher → zeocore hosted binding → dreamhuggers.

**No credentials and no customer data appear in this document.**
