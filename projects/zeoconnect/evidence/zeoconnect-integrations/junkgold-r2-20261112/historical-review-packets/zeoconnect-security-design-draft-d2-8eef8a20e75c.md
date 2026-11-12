# ZEOconnect security design, draft 2

**Bound to:** `rodriveracom/zeoconnect` head `8eef8a20e75c1a0723e8d801c08ee80d7eae5c92` (PR 14 branch). The inventory was taken at `c3824362`; the only source change since is the enrollment cleanup state in PR 14.
**Supersedes draft 1**, which the elders reviewed on 2026-09-21 19:58Z and did not ratify. Section 0a lists every correction they ordered and where it landed. Their six dispositions are recorded in section 10 as **RULED**; they are no longer questions.
**Governing record:** rodriveracom/org-zeroemployeeorg issue 722. **Status:** DRAFT for the elders. Nothing here was deployed, provisioned or executed against a database or a provider. This document changes no code.

**Reading rule.** Every statement is tagged:

- **[CONTROL]** exists in code or migrations at this head, with a citation. The tag says *written*, nothing more. Whether it is unit-tested, independently reviewed, deployed or operationally verified is a separate question answered per item in the evidence ledger (section 9), which now has one column for each.
- **[ABSENT]** looked for **in this repository** at this head and not found. It is a statement about the repository only. It does **not** establish that a platform lacks the property: no backup documentation here does not mean Supabase takes no backups; no MFA policy here does not mean dashboard accounts lack MFA. **I have not inspected any running deployment, dashboard or platform setting.**
- **[PROPOSAL]** mine, not built, not ruled on.
- **[DEFERRED]** cannot be established without a runtime-ready authorized venue.

Method: a full read-only inventory of the head with `path:line` citations, followed by my own spot-checks of the most consequential absences (no runtime grants on foundation tables; the deploy script never sets a profile or Broker URL; no `FORCE ROW LEVEL SECURITY`; no production construction of `CredentialVault`, `MemberBroker` or `SupabaseVaultKeyWrapper`). All four absences reproduced by grep.

---

## 0a. Corrections ordered by the elders, and where they landed

| Ordered | Landed |
|---|---|
| External KMS does not require a non-atomic record; "DEK never leaves the Broker unwrapped" is wrong | §6 rewritten; the false dichotomy and the claim are withdrawn; §10.5 |
| "Backup theft = total disclosure" not established; define restore quarantine | §2 backup row, §3 split into four scenarios, §8 restore quarantine |
| RLS is a layer, not protection from every privileged actor | §1.2 and §3 |
| Separate evidence columns; narrow labels; "deployment-script consequence, not live observation" | Reading rule, F2, §1.4, §1.7, §9 |
| Broker must establish identity and permission itself; full assertion contract; retry semantics; accurate residual; "step-up" only when it is one | §5 rewritten |
| Owner-only via named permission, explicit audited provisioning | §5 P1 |
| Separate admission, dispatch and refresh controls, enforced at the boundaries; emergency stop keeps revocation, cleanup and evidence | §8 |
| Durable recovery for the expiry cleanup gap | Done in PR 14 `8eef8a20` (packet r10); §7 item 6 |
| Design for Supavisor transaction pooling; do not rely on connection-time `SET ROLE` | §4 D1 |
| Keep the review-packet branch; archive before any deletion | §10.7 |

## 0. The five findings that matter most

These are inventory results, not opinions. Each is detailed later.

| # | Finding | Why it matters |
|---|---|---|
| F1 | **The Broker has no production composition root.** `MemberBroker`, `CredentialVault`, `SupabaseVaultKeyWrapper`, `DeviceService`, `create_broker_database_engine` are constructed only under `tests/`. `app = create_app()` raises under the BROKER profile. | The design below describes a system whose central process has never been assembled. Every custody control is code-review evidence only. |
| F2 | **The role separation is written in migrations but wired to nothing.** Roles `zeoconnect_web` / `zeoconnect_broker` are `NOLOGIN`; no login role is created or granted them; no `SET ROLE` exists in `app/`; settings carry opaque URLs and "distinct" is a string inequality (`app/config.py:121`). The deploy script provisions **one** URL built from the project's primary database password and never sets `ZEOCONNECT_RUNTIME_PROFILE` or `ZEOCONNECT_BROKER_DATABASE_URL`. | **Deployment-script consequence, not a live deployment observation:** a deployment produced by this script would run WEB under the project's primary database user. I have not inspected what is running. WEB-cannot-touch-custody is a property of roles that nothing in the repository causes a process to assume. |
| F3 | **Sixteen tables have RLS enabled, no policy, and no grant to either runtime role**: `connections`, `enrollment_sessions`, `device_pairings`, `device_grants`, `browser_approvals`, `observation_artifacts`, and the ten `broker_*` journal tables. Their repositories bind no tenant setting; tenancy is a `WHERE` predicate only. | RLS with no applicable policy **denies by default**, so under the intended restricted roles this is first a *functionality blocker*: the Broker could not read its own `connections` table. Under the identity the deploy script would produce (F2), a table owner or `BYPASSRLS` role is not subject to the policies at all. In both cases the tenant isolation that actually operates on these tables is application predicates. |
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
- **[ABSENT]** `FORCE ROW LEVEL SECURITY` anywhere, so table owners are not subject to the policies. **Limits of RLS, stated once:** `FORCE` subjects owners, never superusers or `BYPASSRLS` roles; and a process that may choose `zeoconnect.organization_id` can name any tenant within its role's grants. RLS here is an additional enforcement layer against *bugs and injection in a well-behaved process*. It is not a defence against a hostile Broker, a privileged role or the platform.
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
- **[CONTROL, dependency]** Tokens are validated by asking the trusted issuer, not by local signature verification. That is not a security defect. It is an **availability and trust dependency**: every authenticated request depends on Auth being reachable, and on Auth's answer.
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
- **[ABSENT]** Logging configuration in the repository; any statement of platform-side (Vercel, Supabase, pooler) log policy.
- **[OPEN QUESTION, not a finding of leakage]** `store_dek` receives the base64 DEK as a bound SQL parameter. Some PostgreSQL logging configurations can record parameter values (for example `log_statement` with parameter logging, or error-context logging of parameters); others, such as `pg_stat_statements`, normalize them away. **Whether any configuration in force would capture it is unexamined.** Under the ruled key-custody target (§6) the plaintext DEK stops being sent to the database at all, which removes the question.
- **[ABSENT in the repository]** Any statement about backups, PITR, restore procedure or retention. The platform's actual backup behaviour is **uninspected**. Also absent: tenant or account erasure, purge of expired artifacts and sessions, scheduled jobs of any kind.
- **[CONTROL]** Deploy is one human running `make deploy` from a clean `main` equal to `origin/main`, identity-checked against a hard-coded GitHub and Vercel login, with a Supabase **personal access token**; migrations run as `postgres`; database password generated in memory and pushed to Vercel as a sensitive variable.
- **[ABSENT in the repository]** CI-enforced checks (workflow is manual-dispatch only), a second operator, a written access policy for Supabase/Vercel dashboards, break-glass, rotation of any secret, bulk revocation, a breach runbook. Whether the dashboard accounts themselves use MFA is **uninspected**.
- **[CONTROL, narrowed]** `assert_production_ready` is called from `create_app` (`app/main.py:34`). That a checker exists and is called by the factory does not establish that a production startup passes through it with production settings; no deployment was observed.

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
| Backups | everything above | platform-managed, **uninspected** | Supabase documents that Vault secrets remain encrypted in backups, so an encrypted backup file alone is not shown to disclose credentials (see §3 for the four distinct scenarios). The established concern is different: **a restore can bring back an envelope and DEK that were revoked after the backup was taken.** See restore quarantine, §8 |
| Logs | paths, status codes | one filter **[CONTROL]** | Platform logs unexamined |
| Broker → device | normalized results, artifacts | **[CONTROL]** for other providers | Never a token (brokered operations ruling) |

---

## 3. Threat and compromise matrix

"Today" means this head deployed by the existing script. "Designed" means the roles actually assumed by separate processes.

| Compromise | Today | Designed | What limits it |
|---|---|---|---|
| WEB process (RCE, dependency) | **Script consequence (F2), not observed:** its database URL would be the project's primary user, which can reach envelopes and the decrypted Vault view | Browser sessions and memberships of all tenants (membership policy is per-identity, but the process chooses the setting); no custody | F2 is the whole difference |
| WEB database credential leaked | As above, same caveat | As above, no custody | — |
| Broker process | — (never assembled) | All tenants' credentials, by design: it chooses `zeoconnect.organization_id` itself, so it can impersonate any tenant within the Broker role's grants. RLS guards against bugs, not against a hostile Broker | Narrow interface, no browser-facing surface, egress allowlist **[PROPOSAL]** |
| Broker database credential | — | Same as Broker process: can call `unwrap_dek` with any binding it can read from envelopes | Access events record every unwrap; nobody reads them **[ABSENT]** |
| SQL injection in a Broker repository | — | Cross-tenant on the sixteen unpoliced tables; tenant-bounded on the four policed ones **unless** the injection can call `set_config` | SQLAlchemy bound parameters throughout; no `FORCE RLS` |
| Privileged project compromise (admin, dashboard, PAT, superuser) | Can read the decrypted Vault view, hence DEKs, hence credentials | Same. No control in the current design holds here, because the key authority and the ciphertext share one administrative domain | Independent key custody (§6, ruled target): database control alone no longer decrypts |
| Theft of an **encrypted backup file** alone | **Not established as disclosure.** Vault secrets are documented as remaining encrypted in backups; the attacker also needs the Vault decryption key | Same | Platform key management (uninspected) |
| Access to the **managed restore environment** | Equivalent to privileged project compromise for the backup's moment | Same | Independent key custody; restore quarantine (§8) |
| Access to the **Vault decryption key**, or an identity authorized to use it, or an **export of the decrypted view** | Discloses every DEK it covers | Same | Independent key custody |
| Restore of an old backup by a legitimate operator | Revives envelopes and DEKs revoked since; a shared KEK gives **no** per-connection cryptographic deletion either | Same | Restore quarantine (§8); provider-side revocation remains the only real kill for a token |
| Operator laptop (`.env.deploy`, PAT, Vercel session) | Equivalent to privileged project compromise: it holds the PAT and deploy sessions. Single hard-coded operator, no second party. Whether those accounts use MFA is uninspected | Same | — |
| Vercel account | Can use the runtime's database URL; under F2's script consequence that is the primary database user (Vercel marks the variable sensitive; whether it can be read back is uninspected) | WEB-scoped if the Broker lives elsewhere | Separate hosting account for the Broker **[PROPOSAL]** |
| Device token stolen | That member's exposed **read** operations on their granted resources for ≤15 min, or 30 d with the refresh token; effects still need browser approval | Same | Bearer only; no proof of possession |
| Browser session stolen | Today: account page only. **Under Option B: can start and manage that user's organizations' enrollments** | — | Recent-authentication requirement for connection management **[PROPOSAL, §5 P4]** |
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

**[PROPOSAL] D1, designed for Supavisor transaction pooling.** In transaction mode a server connection is shared between clients from one transaction to the next, so **no session state may be relied on**: a connection-time `SET ROLE` does not reliably persist and may leak to another client. Therefore:
- Two `LOGIN` roles, `zeoconnect_web_login` and `zeoconnect_broker_login`, each **holding its privileges by membership with inheritance** in exactly one runtime role, so the restricted identity *is* the authenticated identity and needs no `SET ROLE` at all. Neither is superuser, `BYPASSRLS`, table owner, or member of `custody_owner`/`migrator`. Each password is known to exactly one hosting project.
- All per-request state stays **transaction-local**: `set_config(..., true)` as today, in the same transaction as the statements it scopes. This is already the pattern; it becomes a rule, and every repository that touches a tenant table must follow it (six do not today).
- **Fail-closed composition check**, run in one transaction at startup *and* cheaply re-asserted per transaction in the Broker: `current_user` is the expected login; `rolsuper` and `rolbypassrls` are false; a table the profile must not reach is refused. A process that finds itself privileged refuses to serve. This replaces the URL string-inequality in `app/config.py:121`.
- Prepared statements stay disabled (`prepare_threshold=None` is already set) for the same pooling reason.
**[PROPOSAL] D2.** The Broker is a separate hosting project with its own account boundary and an egress allowlist of provider hosts.
**[PROPOSAL] D3.** `FORCE ROW LEVEL SECURITY` on every tenant table; policies and grants for the sixteen unpoliced tables; tenant-scope the two `using (true)` newsletter policies; tenant binding in every repository.
**[DEFERRED]** D1–D3 are unprovable without PostgreSQL.

---

## 5. Operation authorization

Current, per surface:
- **Device → Broker [CONTROL]:** grant-derived tenant and account, `permits`, frozen kernel surface, approval for effects. Adequate for reads as designed.
- **Browser → WEB [CONTROL]:** authentication only. **[ABSENT]:** authorization of anything.
- **Callback [CONTROL]:** the state authorizes exactly one step of exactly one enrollment in exactly one environment at exactly one address.

**Option B, as ruled. The authority boundary is corrected from draft 1:** a signature by WEB proves only that WEB sent a message. It does not prove the named user exists, belongs to the named organization, or authorized the action. **The Broker must establish identity and current permission itself.** All [PROPOSAL]; none exists.

- **P1. Permission and provisioning (RULED: owner-only for the initial alpha, as a named `connections:manage` permission).**
  - One mapping, in one place: `owner → {connections:manage}`. Code checks the permission name, never the role string.
  - **A trusted administrative command** creates or changes membership, run by the operator under the migration identity. It appends to a `membership_changes` table: actor, target issuer+subject, organization, previous role, new role, time, reason. No UI.
  - WEB stays SELECT-only on memberships; it cannot grant itself or anyone membership-management authority. The Broker gains **read-only** access to exactly what it needs (below), never write.
  - Defined behaviour: *transfer* = add new owner, then demote, as two audited changes; an organization is never left with zero owners by this command (refused); *removal* of a member takes effect on the Broker's next check because permission is read per call, never cached in a token; *recovery* of an organization whose only owner lost access is the same command, by the operator, audited.
- **P2. WEB→Broker request contract.** Every call carries two things.
  1. **A WEB service signature** (asymmetric; WEB holds the private key, the Broker only public keys by `kid`). Signed fields, all mandatory: `iss` (the WEB deployment), `aud` (the Broker deployment), `alg` (one pinned value, anything else refused, never read from the message to choose a verifier), `kid`, `iat`, `exp` (≤60 s), `nonce`, `operation`, `connection_id` (or the literal `new`), `request_digest` (SHA-256 of the canonical request body), `idempotency_key`. **It carries no permission claim and no trusted identity claim.**
  2. **The end user's own authorization material:** the Supabase access token WEB already holds for that browser session. The Broker validates it **itself** against the trusted issuer (the same `GET /user` round-trip WEB performs, with the same issuer, audience and subject checks), obtaining issuer+subject first-hand.
  - The Broker then reads **current** membership for that issuer+subject and the requested organization through a narrow path: a `SECURITY DEFINER` function `zeoconnect_member_permission(issuer, subject, organization_id) → (account_id, role, status)`, EXECUTE for the Broker only, returning one row, no table grant. It derives `connections:manage` from that row. **`EnrollmentPrincipal` is constructed only from these Broker-verified values.** Nothing from the request body or from WEB's signature reaches it.
  - **Retry semantics.** The nonce is single-use, and a replay is *not* simply refused: the Broker stores `(nonce, request_digest) → recorded outcome`. The same nonce with the same digest returns the recorded outcome without acting again; the same nonce with a different digest is refused. Independently, `begin` is keyed by `idempotency_key` per (organization, account): a retry under a fresh nonce after a lost HTTP response returns the **same** enrollment rather than creating another. Records expire after the assertion lifetime plus a margin; idempotency keys live as long as the enrollment.
  - **Residual threat, as the elders worded it and as this contract is meant to make true:** *a compromised WEB may act through sessions or authorization material available to it. It must not mint authority for arbitrary, unrelated tenants merely because it holds the WEB service-signing key.* Concretely: a compromised WEB can act for users whose live access tokens pass through it while it is compromised, within those users' current permissions. It cannot act for a user who is not signed in, nor for an organization none of its live sessions owns. What bounds it further: short access-token lifetime, and P4.
  - **Cost, stated:** the Broker gains a dependency on Auth availability for enrollment management, and the user's access token transits WEB→Broker (it already transits browser→WEB). It is not a provider credential.
- **P3. Callback host (RULED: WEB receives and forwards to the Broker).** The route is minimal: no third-party scripts, no analytics, no query logging (the existing access-log filter pattern extended to this path, and the platform-side log setting named as a deployment precondition). WEB forwards `code` + `state` under a P2 signature with `operation = enrollment.callback` and **no** user material, because the callback is unauthenticated by nature: the state authorizes exactly one step of one enrollment, in one environment, at one address, once (already enforced in the service).
- **P4. Recent authentication, not called step-up.** Draft 1 misnamed this. Re-verifying the same session against Auth proves the session is still valid; it is **not** step-up authentication. What is proposed is a *recency* requirement: `begin`, `activate` and `revoke` require that the session's authentication happened within N minutes (read first-hand by the Broker from the token it validates, **if** the issuer exposes an authentication time; which claim Supabase Auth provides for this is unconfirmed and must be checked before this is frozen), otherwise the user signs in again. Real step-up (a second factor) is out of scope for the alpha and is not claimed.
- **P5. Rate limits** on device authorization, sign-in start, callback and enrollment begin.

---

## 6. Key custody (RULED: independent KMS authority is the target for hosted customer credentials)

Draft 1 presented "Vault with atomic `put`" against "external KMS with unavoidable distributed cleanup". **That was a false dichotomy, and it is withdrawn**, together with the claim that under KMS "the DEK never leaves the Broker unwrapped".

**Corrected model (conventional envelope encryption):**
1. The Broker generates a DEK and encrypts the credential locally (as today).
2. The Broker asks KMS to **wrap** the DEK under an existing KEK, with the binding as additional authenticated data. The plaintext DEK **is** sent to KMS for wrapping and returned on unwrapping, over an authenticated encrypted connection. **The KEK never leaves KMS.** Wrapping returns ciphertext; it creates **no** separately persisted per-credential key object that would later need deleting.
3. The Broker stores ciphertext, wrapped DEK, KEK version, binding and registration metadata **in one PostgreSQL transaction, one row**.

Consequences:
- **`put` becomes atomic without any Supabase-specific work.** If the process stops before commit, nothing exists anywhere: no remote orphan. The DEK-only orphan (§7 item 1) disappears by construction, because the two-step shape came from Vault storing the DEK as its own object. **The ruled-in "atomic `put`" change should therefore be built on this model, not as a Vault-specific transaction**; I will not invest in the latter.
- What remains: a **lost commit response** still needs reconciliation (the caller does not know whether the row exists; enumeration by scope already answers that), and the **envelope-to-pointer lifecycle** keeps every existing protection (obligations, claims, `_is_in_use`).
- The existing `KeyWrapper` seam already has this shape: `CloudKmsKeyWrapper` (`app/custody/envelope.py:449-496`) wraps with AAD and is constructed nowhere. `wrapped_dek_b64` then holds real ciphertext instead of a reference UUID; the `kms_key_version` CHECK must admit KMS versions.

| | Current: Vault stores each DEK | Target: KMS wraps each DEK |
|---|---|---|
| Decrypt at rest requires | database privilege sufficient to read the decrypted Vault view | the database row **and** KMS decrypt permission on the KEK: two administrative domains |
| Plaintext DEK goes to | PostgreSQL, as a SQL parameter | KMS, over TLS, authenticated as the Broker's workload identity |
| Persisted remote object per credential | one Vault secret | none |
| `put` | two transactions | one |
| Revocation of one credential | delete the Vault secret: per-credential cryptographic deletion, *until a restore* | delete the row. **A shared KEK gives no per-connection cryptographic deletion**: whoever holds an old copy of the row and KMS access can still unwrap. Per-tenant KEKs would give per-tenant disable, at a cost; not proposed for the alpha |
| Rotation | impossible (CHECK-pinned) | KEK versions rotate natively; re-wrap touches only the wrapped DEK |
| Audit of key use | `custody_access_events`, inside the database an attacker would control | KMS audit log, outside it; the in-database events can stay as a second record |
| New dependencies | none | a KMS provider, a Broker workload identity, a network call per wrap/unwrap, a second thing to lose access to |

**Authorized by the disposition: design and code. Not authorized: provisioning.** No key ring, project or identity will be created.

---

## 7. Lifecycle gaps (consolidated; all previously disclosed on issue 722 unless marked NEW)

1. DEK-only orphan: `put` is two transactions. Disappears under the ruled custody target (§6); a lost commit response still needs reconciliation.
2. `put()` → obligation window: an envelope nothing references.
3. `_teardown` is several transactions.
4. Stranded `exchanging` enrollment after a crash mid-callback.
5. Pending-check in `discard_unactivated` is not serialized.
6. ~~Expiry filed an enrollment as `abandoned` before cleaning it up.~~ **Closed in code in PR 14 `8eef8a20`, awaiting independent review:** `cleanup_pending` is written before anything is destroyed, `abandoned` only at the end, sweeps select `cleanup_pending` whatever its age. **Still open and not claimed:** nothing schedules the sweep.
7. Local revoke leaves the certificate registered at Revolut.
8. `custody_dek_refs` tombstones and access events are kept forever: intended as evidence, but there is no retention statement. **NEW**
9. Expired observation artifacts are refused, never deleted; browser sessions and flows are never deleted. **NEW**
10. Two direct `_discard` paths bypass the obligation drain; "every deletion" wording correction still owed.

---

## 8. Operational controls and incident response

**[ABSENT in the repository] entirely.** `credential_admission_enabled` is declared and read by nothing.

### 8.1 Three separate controls (ordered by the elders; all [PROPOSAL])
One ambiguous flag must not do everything. Each control is a durable, audited setting (who, when, why), global and per provider, **enforced at the boundary where the act happens**, not at startup and not only in an availability response:

| Control | Question it answers | Enforced at |
|---|---|---|
| **Credential admission** | May a new credential be accepted? | `begin`, the callback's exchange, `credentials.install` |
| **Provider dispatch** | May a new external request start? | immediately before `CredentialVault.dispatch` in each dispatcher |
| **Refresh** | May a new token refresh start? | the refresh `claim`, before anything is marked `sent` |

- **An emergency stop leaves revocation, cleanup (`reconcile`, `expire`) and evidence inspection available.** Those paths consult none of the three controls.
- **A stop cannot recall a request already sent.** A refresh marked `sent` when the stop lands stays `sent`, and resolves to a recorded grant or to `unknown` exactly as today; the receipt preserves that the request left before the stop. The control is checked *before* `mark_sent`, never between send and record.
- Availability then *reports* these controls; it is not the enforcement.

### 8.2 Restore quarantine (ordered by the elders; [PROPOSAL])
A restored database may contain envelopes, DEK references, `idle` credential states and `active` connections that were revoked after the backup was taken. Therefore:
- The database carries a **restore epoch**; the running Broker is configured with the epoch it expects. On mismatch, or when the epoch is marked `quarantined`, **dispatch and refresh are refused for every connection**; revocation, cleanup and evidence stay available.
- Leaving quarantine is per connection: its revocation state is reconciled against a record held **outside** the restored database (at minimum an append-only revocation log exported off-database; the KMS audit log helps but does not list revocations), and its owner's current permission is re-established.
- A connection that cannot be reconciled stays blocked and needs re-enrollment. This is the same posture as `unknown`.
- Stated limit: with a shared KEK, quarantine is a *procedural* control. Only provider-side revocation actually kills a token.

### 8.3 What an operator can do today, and what is missing

| Event | Available now | Missing |
|---|---|---|
| One connection compromised | per-connection `revoke` (local); the member removes the certificate at Revolut | a route to call it |
| One device stolen | per-device revoke | — |
| Broker or database compromised | take the deployment down | 8.1; bulk revoke per tenant/provider built on `revoke` + `reconcile`; rotation procedure for each secret in §4; a reader for access events to list affected tenants; member notification; **provider-side, every member must delete their own certificate and we cannot do it for them** |
| Key authority compromised | nothing | KEK rotation and re-wrap (available only under §6) |

---

## 9. Evidence ledger

Five separate columns, as ordered. "Reviewed" means independently reviewed by the elders' reviewer at the named head, not by me.

| Item | Exists in code | Unit-tested (SQLite, fakes) | Independently reviewed | Deployed | Operationally verified |
|---|---|---|---|---|---|
| Custody envelope, dispatch, enumeration, idempotent revoke | yes | yes | yes, through PR 11 | no (no Broker composition) | no |
| Refresh lifecycle, cleanup obligations, suspension | yes | yes | yes, through PR 11 | no | no |
| Enrollment service at `fba70c0d` | yes | yes | yes: REQUEST CHANGES (R8-1, R8-2) | no | no |
| R8-1/R8-2 corrections, durable cleanup (PR 14 `8eef8a20`) | yes | yes (312 pass) | **no. My passing tests do not close R8**; packet r10 awaits review | no | no |
| Roles, grants, RLS policies, definer functions | yes (SQL text) | text-level assertions only | partly | migrations pushed by the deploy script if it was run: **not observed** | **no: never executed by me on PostgreSQL. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE** |
| Row locks, compare-and-set rowcounts under real concurrency | yes | simulated by re-entry | logic only | no | **DEFERRED** |
| `assert_production_ready` | yes, called by `create_app` | yes | no | not observed | no |
| WEB browser sign-in | yes | yes | not by this review line | not observed | no |
| Secrets absent from rows, reprs, error bodies | yes | canary tests | partly | — | no |
| Secrets absent from logs | one access-log filter | one test | no | platform logs **uninspected** | no |
| Provider behaviour (refresh invalidation, non-expiring refresh tokens, issuer check) | encoded from Revolut documentation | fakes | no | — | **no request to Revolut has ever been made** (issue 724) |
| Backups, restore, rotation, incident controls | no | — | — | platform behaviour **uninspected** | no |

---

## 10. Dispositions (RULED by the elders, 2026-09-21 19:58Z) and the work order

1. **F2/F3 before enrollment routes: yes, as an integration dependency.** Routes may be prepared independently; the composed route-bearing application must fail closed without the intended roles, policies and authorization.
2. **Callback host: WEB receives and forwards.** Minimal route, no third-party scripts, analytics or query logging.
3. **WEB→Broker: signed-request mechanism accepted; WEB as unrestricted authority for every tenant rejected.** §5 P2 is my revised proposal and is **not yet ruled**.
4. **Permission: owner-only for the initial alpha, as named `connections:manage`**, with an audited administrative command.
5. **Key custody: independent KMS authority is the target**, with the corrected persistence model (§6). Design and code only; no provisioning.
6. **Work order (theirs):** (1) independent review of PR 14; (2) runtime identities, grants/policies, transaction-scoped tenant binding, fail-closed composition checks, designed for Supavisor transaction pooling; (3) distinct admission/dispatch/refresh controls and audit context; (4) freeze key custody, persistence semantics and the WEB→Broker contract; (5) compose browser enrollment, then the Revolut read dispatcher and hosted client; (6) qualify only when the runtime-ready venue is authorized.
7. **Review-packet branch: kept, never merged.** Before any eventual deletion its evidence commits are preserved through durable private archival refs or a verified archive.

**Still asked of the elders:** ratify or correct §5 P2 (Broker-side validation of the user's token plus a definer function for current permission), §8.1 and §8.2, so that step 4 can freeze them.

No VM, Colima, PostgreSQL deployment or cloud resource is created by anything in this document.

**No credentials and no customer data appear in this document.**
