# Per-application spending cap for paid model operations (ASK-4 option B): backend design v2, for council review
sow: zeoconnect-seat-SOW-19

DRAFT v2, 2026-10-27. Author: a drafting worker for the zeoconnect-maintainer seat. v2 merges `APP-CAP-DESIGN-v1.md` (same folder, unchanged) with the Architect's rulings and the council's reading of v1 (record 441e891f, relayed by the coordinator; I did not read the record itself). Read-only: no network, no tests, no build, no `.env`, no credential, no git add/commit/push. Nothing here is approved, built, applied or activated. **Every section, table, test, mutant, PR step and question below describes Option B only** (the cap is a ledger-domain, hash-chained fact). Option A is withdrawn (section 3.9, one paragraph).

**Binding sources.** (1) The operator's decision of about 01:36Z, recorded by the Architect at 01:48Z: `/Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-operator-zeoconnect-spend-per-app-2026-10-27.md` (read in v1). (2) The Architect's rulings on Q-1 and Q-13 (relayed in my brief; "read in full by the seat"; I did not read the Architect's text myself). (3) `RECEIVER-DESIGN-slice1.md` ("RD"), sections 3, 5, 8, 10, 12, 16-18.

**Labels.** CODE = read at `upstream/main` = `38e3193b038a2424b22ceab67ac4649a9b367d8b`, cited `file:line`. DESIGN = in a design document, nothing built. PROPOSAL = mine, for a ruling. UNKNOWN = not verified. RULING = the Architect's or the operator's binding text. COUNCIL = a council position the Architect has not yet ruled on (I design to it and mark it). Aliases: **M1** `supabase/migrations/20261016040000_model_ledger.sql`; **M2** `...20261016050000_model_ledger_part2.sql`; **M3** `...20261016060000_model_ledger_sweep_sees_every_organisation.sql`; **G** `...20261016090000_application_operations.sql`; **AP** `...20261013320000_applications.sql`; **AO** `app/identity/application_operations.py`; **OA** `app/operations/owner_allowable.py`; **API** `app/api/application.py`.

**What I did and did not verify (up front).**
- RECHECKED against 38e3193b in this pass: M1 lines 1-60, 100-195, 195-467 (tables, canonical, ledger_enter, verify, triggers); M2 lines 1-30, 56-225, 525-660 (ledger_lock, ledger_find, model_reserve, ledger_verify); G lines 296-325, 425-500 (change-log trigger, `web_set_application_operations` head). All other file:line cites are CARRIED from v1 and not re-read; where a v1 cite matters to a decision I say so.
- NOT read: `app/model_ops/memory_store.py` bodies, `tests/model_ops_contract.py`, `app/identity/web_applications.py`, the SQL of `web_definer_session_owns` and of `private.zeoconnect_application_actor()`, the rest of M2 (settle/hold/release/sweep/`ledger_release`, 225-525), any production state.
- The council record 441e891f and the Architect's ruling texts: relayed, not read. The UI seat's text (mail `ans_f907af76a5012003`, saved at `.../scratchpad/ui-per-app-cap-ui.txt`) WAS read; section 6 diffs against it.
- PostgreSQL behaviour of everything proposed (lock waits, FK key-share locks, definer ownership, grants, trigger behaviour) is UNKNOWN until an ENG-UK venue run. SQLite cannot prove any lock.

---

## 0. Rulings and positions, and who still rules

| Item | Text | Status |
|---|---|---|
| Q-1 | Paid model operations become a THIRD owner-allowable effect class (option B of the operator). Deny by default. A NEW application has cap 0. Allowing one is an owner act with TYPED CONFIRMATION (the council's checks 1-5). | RULING (Architect). Class name `model_spend`: RULING (Architect's binding list, relayed). |
| Q-13 | ONE new chain-entry kind, `application_cap_set`, authored by a WEB definer derived from the authenticated owner's session (never the Broker or any runtime role); append-only with who, when, old, new; the ONLY relaxation of rev-f N-1 (M1:12-16). The owner's save must NOT hold the organisation's ledger row: a cap change applies to NEW reservations only, so lock only the application's cap row; the reservation reads the cap in its own transaction. | RULING (Architect). **Tension with the chain-head lock: section 4. The Architect must confirm how section 4's option is read.** |
| Q-14 | The exact predicate for "send" in the owner-list pin. | RULING: goes to the council. COUNCIL position: pin the owner list as an EXACT expected set, Python = SQL (9.). |
| Q19 | Cap in the ledger per `(org, application_id, provider)` with per-day usage rows; checked in `model_reserve` in the same transaction; org caps still bind. | COUNCIL (earlier). Lock order and refusal word: see 3.3 and Q-12. |
| Q20 | `model_reserve` refuses when no cap row exists, with a killed mutant. | COUNCIL (earlier). |
| Q21 | No device sub-cap. | COUNCIL (earlier). |
| Q22 | Owner-set via the chain entry; no code default. The owner sets the first cap; the organisation's caps are the ceiling. | COUNCIL; mechanism now RULING via Q-13. |
| Q23 | Model operations only. | COUNCIL. |
| Expiry | `model_settle_expired_holds` holds a 24 h constant. | COUNCIL (earlier). |
| Council reading of v1 (441e891f) | REQUIRED: R1 `ledger_find` compares `application_id` (mutant e); R2 DROP the old `model_reserve` and `model_lookup` signatures (mutant h); R3 explicit `<= 0` tests (mutant c); R4 M-D asserts `model_executions` is empty and aborts otherwise. Q-13 acceptable if (a) only the app-cap kind, by ONE definer, executable by `zeoconnect_web` only, the Broker authors nothing; (b) actor from the session, source a fixed word; (c) the amount is refused above the org daily spend or calls for that provider (the SUM of application caps may exceed); (d) every check before the lock; lock last, append, commit; (e) canonical gains `application_id`, omitted when NULL, venue test that old hashes are byte-stable; (f) the verifier re-derives `model_app_caps` (mutant j). Q-A "standing items" = worst-case expiry settlement (24 h constant); no prompt or reply text anywhere (canary); the per-operation concurrency cap. Q-2 daily only. Q-3 agree with 5.5. Q-4 USD only; a non-USD price is not catalogued without a ruling. Q-7 model operations only. Q-8 admission-time grant read, the ledger cap authoritative. Q-9 alert on overshoot and on expiry settlement, NOT on an `application_cap` refusal. Q-12 two words, `application_cap_missing` and `application_cap`, checked after the org checks. Council reviews M-D and M-C as text before any venue run is accepted. | COUNCIL; the Architect has not ruled except where the rows above say RULING. |

### 0A. The council's five checks, by number (Option B)

| # | Check | Mechanism | Where |
|---|---|---|---|
| 1 | Default deny with a ZERO cap | New application: no `model_app_caps` row, which is cap 0. Three layers, any one refuses: (i) the coherent owner save refuses to allow a spend-class operation with a proposed cap of zero (before the lock); (ii) the Broker's admission requires a live non-zero cap, read from the ledger (5.3); (iii) `model_reserve` refuses on a missing row (`application_cap_missing`) and on `spend <= 0` or `calls <= 0` (`application_cap`) with explicit `<=` tests, because `0 + 0 > 0` is false, so a plain "over the cap" test admits a zero-cost reservation under a zero cap (3.3). There is no `cleared` state: clearing is a new entry with 0 and 0. | 3.3, 5.3, 8.1 |
| 2 | Cap enforced INSIDE the ledger reservation | Read and compared inside `private.model_reserve`, after the org ledger row is locked and the org checks pass, in the transaction that inserts the reservation (pattern M2:160-221). The admission check (API:795-830) is an early filter only. | 3.3 |
| 3 | Append-only change log (who, when, old, new; no text) | The chain entry `application_cap_set` IS the log: `actor` (session person), `at`, new `daily_*`, old `old_daily_*` (3.2). Append-only by `ledger_never_changes` (M1:434-442) and the hash chain. Allowance changes keep the existing trigger log (G:299-320, operation id and revision only). | 3.2, 7 |
| 4 | Council reviews the owner-allowable migration as text before apply | M-C is its own file, ordered after M-D; the council reads M-D and M-C as text before a venue run is accepted (COUNCIL). | 8.2 |
| 5 | "Standing items" | Defined by the council in its reading of v1 (COUNCIL, via the coordinator): worst-case expiry settlement (24 h constant); no prompt or reply text anywhere (canary); the per-operation concurrency cap. The first two are designed here (3.6, 8.1). **The third is not designed here and I do not know where it is enforced** (UNKNOWN; Q-A). | 3.6, 8.1, 9 |

---

## 1. What exists today: an owner allowance per application (CODE, carried from v1)

- `public.applications` (AP:34-50): `application_id` (`app_<uuid>`), `organization_id`, `account_id`, `name`, `grants_expire_at`, `revoked_at`; unique `(organization_id, application_id)`. An application belongs to one organisation, so an application cap can never cross organisations.
- `public.application_operation_grants` (G:121-137): key `(application_id, connection_id, operation_id)`; `state in ('allowed','revoked')`; `revision`; granted-by issuer/subject; `decided_at`. Per connection and operation; **no amount anywhere**.
- `public.application_changes` (AP:134-146): append-only log; allowance changes written by trigger in the same transaction with the session person (G:299-320; rechecked: records `operation_id` and `revision` only, `private.zeoconnect_application_actor()` at G:306).
- Ceiling list: SQL `public.owner_allowable_operations()` (G:91-114; last replaced by `20261027120000_owner_allowable_loops_contacts.sql:15-`) mirrored by Python `OWNER_ALLOWABLE` / `OWNER_ALLOWABLE_IDS` (OA:288-290), held equal by a PostgreSQL test and `tests/test_application_operations.py:145`. OA:7-26 says "A third class needs a new ruling": **the Q-1 ruling is that ruling**; the OA docstring and that test change with it.
- Setting an allowance: WEB only, `private.web_set_application_operations(application_id, connection_id, operation_ids[])` (G:433-555). Rechecked G:455-495: refuses without a bound session digest; derives issuer/subject/`authenticated_at` from `public.human_browser_sessions`; finds the application (not revoked); takes `pg_advisory_xact_lock(hashtext('zeoconnect.application-operations:' || application_id))` (G:490-492); answers `reauth` if sign-in is older than 15 minutes (G:493-495). Ownership is enforced by the grant table's policies (G:157-174, carried). Answers `saved | refused | reauth`.
- Grant table guard: the approver role may only insert `allowed` rows and move `allowed <-> revoked`; operations must be in `owner_allowable_operations()` (G:241-288, carried). WEB roles hold no privilege on the table (G:145-149).
- On a call: `invoke_operation` (API:780-835). An id in `OWNER_ALLOWABLE_IDS` is admitted only by `services.application_operations.allows(...)`, ignoring the env allowlist; an exception is 503; false is the 400 `operation is unavailable` (API:796-830). `SqlApplicationOperations.allows` (AO:65-94) is false if `device.application_id is None` (AO:68), then reads `private.application_operation_allowed` under `tenant()`; SQLite uses `_allowed_equivalent` (AO:97-177). Missing row = not allowed (AO:121-122).

## 2. What the ledger keys on today, why it cannot cap per application, and which locks it takes

### 2.1 Tables (CODE, M1)
- `model_ledger` (M1:41-57): one row per organisation; authority cap, `head_seq`, `head_hash`, `settled`, `reserved`. **It is also the lock row.**
- `model_caps` (M1:59-67): key `(organization_id, provider)`. `model_days` (M1:69-77): key `(org, provider, day)`: `calls`, `spend_micro_usd` only (no settled/held/reserved split). `model_executions` (M1:83-106): key `(org, idempotency_key)`; no application or device column.
- `model_ledger_entries` (M1:109-134): kinds `external_spend | release | set_caps | set_authority_cap` (CHECK at M1:112-113), each with a per-kind shape check (M1:126-133); hash-chained; `actor` and `source` free text 1-200 / 1-2000 (M1:119-120); FK to `model_ledger` (M1:110). Provider check `anthropic|openai|google` (M1:114, and three other tables; RD M-A widens it).
- Owner of all tables `zeoconnect_ledger_owner`, forced RLS keyed on `zeoconnect.ledger_organization_id` (M1:140-191). A trigger refuses any write unless `current_user = 'zeoconnect_ledger_owner'` (`ledger_owner_only`, M1:421-432). Caps follow entries by trigger (`ledger_caps_follow_entries`, M1:446-467).
- Entries are authored only by `private.ledger_enter` (M1:241-317), kinds `external_spend|set_caps|set_authority_cap` (M1:261), executable by `zeoconnect_ledger_admin` alone (rev-f N-1, M1:12-23).

### 2.2 Functions (CODE, M2)
`ledger_lock` (M2:76-91): `insert ... on conflict do nothing`, then `select ... for update` of the org's `model_ledger` row. `ledger_find` (M2:94-118) compares **digest and expect only** (M2:108). `model_reserve` (M2:135-222): lock (M2:160), find (162), `ledger_verify` must be `ok` (166), authority cap NULL -> `caps_missing` (169), no `model_caps` row -> `caps_missing` (172-176), then `overshoot | daily_calls | authority | daily_spend` (185-194), insert execution (202), update `model_ledger.reserved` (208), upsert `model_days` (211). `ledger_verify` (M2:531-646) rescans every entry in order, re-derives every hash (567-572), folds `set_caps` into `v_caps` (580-585), checks head (590), authority (593), settled/reserved (597-608), the `model_days` fold (609-627), and each cap against its entry (628-643). Lock order stated at M2:16-18: ledger row, cap row, day row. Unlisted functions (settle, hold, release_unbilled, sweep, `ledger_release`): carried from v1 (M2:255-520), not re-read.

### 2.3 Why the ledger cannot cap per application (CODE)
(a) The cap unit is `(org, provider)`; `model_reserve` has no application argument (M2:135-138). (b) `model_executions` carries no application: `ledger_find` would answer application B with application A's stored receipt when key and digest match (M2:108; key scope `(org, key)`, M1:102). (c) The day fold groups by `(provider, day)` only (M2:609-627). (d) Caps come only from the operator's chained entries, and rev-f N-1 forbids runtime roles authoring entries (M1:12-23).

### 2.4 Exactly what changes
1. `model_executions.application_id`; reserve and lookup gain an application argument; `ledger_find` compares it (else `key_reused`) (R1).
2. A per-application usage fold `model_app_days`, updated by reserve, settle, release, `ledger_release` and the expiry function.
3. A per-application cap fact: chain entry kind + projection `model_app_caps` (3.1, 3.2).
4. The verifier gains the application fold and the cap re-derivation (3.4).
5. `LedgerStore` (`app/model_ops/store.py:21-69`), `InMemoryLedgerStore`, `PostgresLedgerStore`, `tests/model_ops_contract.py` gain the argument (carried).
6. `create or replace` cannot change an argument list: the migration DROPS the old `model_lookup` and `model_reserve` signatures (R2), or the Broker role could still call the old ones, which skip the application check.

---

## 3. Option B: the cap as a chained ledger entry authored on the owner's behalf

Common (PROPOSAL, with COUNCIL positions marked): units are micro-USD integers as the ledger uses them (M1:63); currency USD only by construction (Q-4, COUNCIL). Period: the UTC `day` of the ledger (M1:97); **daily only** (Q-2, COUNCIL), so no lifetime columns and the expiry function needs no change to totals. Identity: the Broker takes the application from the device grant (`device.application_id`, AO:68); a model call with `application_id is None` is refused before the ledger. Effective cap = the minimum of the organisation's checks and the application's. No device sub-cap (Q21).

### 3.1 Tables and columns (all owned by `zeoconnect_ledger_owner`, forced RLS with the M1 policy shape)
1. `model_ledger_entries`: new nullable columns `application_id text`, `old_daily_calls bigint`, `old_daily_spend_micro_usd bigint`; new kind `application_cap_set` (the CHECK at M1:112-113 is dropped and re-added). Per-kind check (PROPOSAL): for `application_cap_set`, `provider`, `application_id`, `daily_calls`, `daily_spend_micro_usd` non-null; `amount_micro_usd` and `execution_key` null; `old_*` both null (first set) or both non-null. The `provider` check follows RD M-A. `source` carries a fixed word (COUNCIL (b)), proposed `owner_page`; `actor` is the session person (Q-13 text, format Q-15).
2. `model_app_caps (organization_id, application_id, provider, daily_calls, daily_spend_micro_usd, revision, source_entry_hash)`, primary key `(organization_id, application_id, provider)`, FK to `model_ledger`, `between 0 and 9007199254740991` on the numbers (the ledger's bound, M1:63-64). Written only by the entry function; a trigger like `ledger_caps_follow_entries` (M1:446-467) refuses a row that does not equal the entry named by `source_entry_hash`, and `ledger_owner_only` (M1:421) refuses any other role. `revision` increments by one per entry; it is the compare-and-set token.
3. `model_executions.application_id text` (nullable column; every non-`refused` row written by the new reserve carries it).
4. `model_app_days (organization_id, application_id, provider, day, calls, spend_micro_usd)`, primary key over those five: **usage only**, same shape as `model_days`.

### 3.2 The chain entry and its canonical form
- `private.ledger_entry_canonical` (M1:201-225) has no application field. The new version adds `application_id`, `old_daily_calls`, `old_daily_spend_micro_usd`, each **omitted when NULL** (the same rule the function already uses for every optional field, M1:210-224), keys in ASCII order (`application_id` sorts after `amount_micro_usd` and before `at`; `old_*` after `kind` and before `organization_id`). The old 11-argument function is dropped and `ledger_enter` (M1:283), `ledger_verify` (M2:567) and `ledger_release` (carried) are replaced to call the new one. **Every existing entry must hash identically** (COUNCIL (e)): a venue test that recomputes a fixture of old entries (one of each existing kind) and compares to stored hashes, and a mutant that removes the omit-when-NULL rule (8.3 n).
- Who, when, old, new: `actor` = the session person; `at` = the entry's timestamp (M1:257 style); new = `daily_calls`, `daily_spend_micro_usd`; old = `old_*` copied by the function from `model_app_caps` under the lock, and the verifier checks they equal the fold's previous value for that `(application, provider)`. No prompt, no name, no text other than the fixed `source` word.
- The existing `ledger_enter` (M1:241) stays operator-only and its kind list (M1:261) is NOT extended. A **new, separate** function `private.ledger_enter_application_cap(...)`, owned by `zeoconnect_ledger_owner` (so the owner-only triggers pass), is executable ONLY by the role that owns the single WEB-facing definer below, never by `zeoconnect_web`, `zeoconnect_broker` or `zeoconnect_ledger_admin`. It is the one place the application cap entry is authored. (PROPOSAL; UNKNOWN until the venue: whether `security definer` chaining across two owners and the `execute` grants behave as written.)
- The single WEB-facing definer (COUNCIL (a)): `private.web_set_application_spend(...)` (4.4/5.4), executable by `zeoconnect_web` only. It derives the person from the session exactly as G:455-495 does. The Broker authors nothing: no Broker-callable function writes an entry (test 8.1).
- This is the **only** relaxation of N-1: every other kind still needs `ledger_admin`; the M1 header comment (M1:12-23) is amended by a new migration comment, not edited (applied migrations are never edited).

### 3.3 Reserve-time check and lock order (inside `model_reserve`, same transaction)
New signature `model_reserve(p_key, p_application_id, p_provider, ...)`; old signature DROPPED (R2). Order:
1. `ledger_lock` (org row `FOR UPDATE`, M2:160 pattern).
2. `ledger_find`, now comparing `application_id` too -> `key_reused` on a different application (R1; M2:108 pattern).
3. `ledger_verify = ok` (M2:166 pattern; now includes the cap fold, 3.4).
4. The organisation checks exactly as today (M2:169-194): `caps_missing`, `overshoot`, `daily_calls`, `authority`, `daily_spend`.
5. **Application checks, after the org checks** (COUNCIL, Q-12): read the `model_app_caps` row for `(org, p_application_id, p_provider)` with a **plain read, no row lock** (4.2 explains why); read the `model_app_days` row. Refuse `application_cap_missing` if there is no row. Refuse `application_cap` if `cap.spend <= 0` or `cap.calls <= 0` (explicit, R3), or `app_day.spend > cap.spend` (already over, a settle charged more than it reserved), or `app_day.calls >= cap.calls`, or `app_day.spend + worst_case > cap.spend`. Refusals carry `application_calls_remaining` and `application_spend_remaining_micro_usd` computed `greatest(cap - used, 0)`.
6. Insert the execution (with `application_id`), update `model_ledger.reserved`, upsert `model_days` and `model_app_days`.
- This is compare-and-set in the council's sense: the comparison and the insert are one statement sequence under the held ledger row. **Difference from the council's stated lock order** ("org cap, app cap, day"): the app cap row is read, not locked, because locking it in reserve would invert the owner's lock order (4.2). If the council meant a row lock, 4.2 shows the owner must then take the ledger row first. Flagged; the Architect/council confirm.
- Replay: the lookup precedes the cap check (M2:162-165), so a recorded key returns its stored answer even after a cap was lowered or cleared; no new spend occurs. The record is bound to its application.
- Side finding (CODE, outside this scope, UNKNOWN impact): at M2:186-193 an org whose `daily_spend_micro_usd` is 0 but `daily_calls > 0` admits a reservation with `p_worst_case = 0`, because `0 + 0 > 0` is false. The same trap this design closes for the application cap exists in the organisation checks. Whether a zero worst case can occur depends on the unpriced-operation rule (RD 8); I do not change it.

### 3.4 Verifier
`ledger_verify` (M2:531) gains, inside the same entry loop: for `application_cap_set`, fold `v_app_caps[application_id || '|' || provider] = {calls, spend, hash, revision}` and check `old_*` equals the previous fold value (else `appcap_old:<seq>`). After the loop: every `model_app_caps` row equals its fold (`appcap:<application>|<provider>`), the count of rows equals the count of folded keys (`appcap_missing`), `revision` equals the number of entries for the key (COUNCIL (f); mutant j). And, from v1 (kept): `model_app_days` equals the fold of non-`refused` executions grouped by `(application_id, provider, day)` using the case expression of M2:612-618; per `(provider, day)` the sum of app rows equals the `model_days` row; no non-`refused` execution has a NULL `application_id`. Cost: `ledger_verify` runs on every reserve and scans every entry and execution (M2:557-627); each cap change adds one entry to that scan for the life of the organisation. UNKNOWN (never measured; pilot volume small).

### 3.5 Pre-existing rows (R4)
M-D begins with a fail-closed assertion: `raise exception` if **any** `model_executions` row exists (any state, COUNCIL R4; v1 asserted only non-`refused` rows). Whether any exists in production is UNKNOWN (nothing calls the functions, RD 0 item 7, 1; I read no database). The same migration may not backfill.

### 3.6 Hold, sweep, expiry
- `model_hold` and `model_sweep` move no money (carried M2:315-317, 382-384): no app change; a held call stays in its reservation day's app row (day fixed at reservation, M1:97).
- `model_settle`, `model_release_unbilled`, `ledger_release` read `application_id` from the execution row and apply the same delta to `model_app_days` as to `model_days` (settle `- reservation + estimate`; release `- reservation`). `ledger_release` keeps its argument list, so `create or replace` works.
- Expiry function (RD 5.3 / M-B), COUNCIL standing item: `model_settle_expired_holds` holds `interval '24 hours'` as a constant INSIDE the body; it takes no threshold, or refuses any argument below the constant. A held row at 23 h 59 min is not settled, at 24 h it settles at its reservation (`estimate = reservation`, so day spend is unchanged). Written after M-D so it is app-aware once. A change of the number is a new migration.
- Because the day is fixed at reservation, a held call from an earlier UTC day pins that earlier day. Display: "held" has a today part and `held_earlier`.

### 3.7 Recording double and tests
`InMemoryLedgerStore.reserve` and the protocol gain `application_id`; `InMemoryLedgerAdmin` gains `set_application_cap_entry` (the in-memory stand-in for the owner save, producing the same entry fields); the contract table runs every case against both stores. The model double (`app/model_double`, draft 11 hash-pinned) must get the new words `application_cap_missing`, `application_cap` only in the re-vendored draft 15, never by editing draft 11 (RD 10). Unread: the engine's budget code (UNKNOWN).

### 3.8 Venue and receipts
M-D and M-C each need an ENG-UK `make venue-qualify` run of all migrations in a fresh database and a new receipt filename (`supabase/receipts/`, `scripts/check_migration_receipts.py`; memory `venue-result-never-overwritten`). Provable only on PostgreSQL: lock waits (4), the entry-append concurrency, definer chaining across the two owners, `execute` grants, old-hash byte-stability. The council reads M-D and M-C as text first (COUNCIL).

### 3.9 Considered and withdrawn
Option A (the cap held in the grant domain, read cross-domain at reserve) and Option C (the cap on the allowance row) were considered in v1 and are withdrawn: they conflict with the council's Q19/Q22 (cap in the ledger, chain-recorded) and the Architect's Q-13. Their text is in v1 only and plays no part in this design.

### 3.10 Risks
1. The operator's chain becomes a mixed log of operator entries and owner entries; `actor` semantics for a person need a format ruling (Q-15).
2. The chain head is one lock per organisation; every owner cap change and every reservation share it (section 4).
3. Largest change to a council-approved, venue-receipted design (LEDGER-schema-design-v1 approve bbcc8f15, per M1:3). Benefit: cap provenance is chain-proved, one audit trail.
4. Two privilege domains meet in the owner save (grant roles and the ledger owner): a wrong `execute` grant is the likely venue failure.
5. Dropping the old `model_reserve`/`model_lookup` is irreversible except by a new migration; one explicit, reviewed line.
6. An organisation's chain grows with owner activity; `ledger_verify` rescans it every reserve (3.4).

---

## 4. The lock question: appending to the hash chain versus "do not hold the ledger row"

### 4.1 Exactly what appending takes today (CODE)
- `ledger_enter` (M1:241-317): `insert into model_ledger ... on conflict do nothing` (M1:276-277, "MUST stay first": waits for a transaction that updated the row), then `select * from model_ledger where organization_id = ... for update` (M1:278-279). It then computes `v_seq = head_seq + 1` and the hash from `head_hash` (M1:280-286), inserts the entry (287-292), updates the projection (293-311), and updates `head_seq`/`head_hash` (312-314). **The lock is the same row, same mode, that `model_reserve` takes** (`ledger_lock`, M2:87-88).
- Why it must be that row: the chain is linear per organisation and its head lives on that row; two appends computing `head_seq + 1` from a stale head would produce a fork or duplicate `seq` (the primary key `(organization_id, seq)`, M1:124, would reject one, but only after the other's work). The verifier's check `head` (M2:590) would find a lag.
- Duration: a row lock is held **until the transaction commits**. So the append's hold = from the `FOR UPDATE` to commit: one no-op insert, one select, one SHA-256, one entry insert, one projection upsert, one head update, plus whatever else the same transaction does after the lock, plus commit (WAL flush). It is not a human-length hold: the owner's thinking time is between the preview and the apply requests, never inside a transaction. The numbers are UNKNOWN until measured.
- Does it block `model_reserve`? **Yes**, for exactly that interval: every transition takes this row first (M2:16-18), so a reservation that arrives mid-append waits and then sees the new cap; and the append waits for any reservation in flight, each of which includes a full `ledger_verify` scan (M2:166, 557-627), duration UNKNOWN. Also: any transaction that merely UPDATEs `model_ledger` (reserve does, M2:208) holds the same lock, and the FK from the entry table (M1:110) takes a key-share lock on the row (UNKNOWN interplay).
- Therefore: **it is not possible to append to the existing chain without taking the organisation's ledger row.** The ruling's letter ("must NOT hold the organisation's ledger row") cannot be met by an append to that chain. What can be met is its purpose: no hold across the owner's checks, the CAS wait, the grant writes or any human delay, and a cap change that takes effect only for reservations that begin after it commits.

### 4.2 A lock-order hazard I found (and v1 missed)
The ruling says: lock the application's cap row, and let the reservation read the cap in its own transaction. Reserve takes ledger row first (M2:160), then reads the cap. If the owner takes `cap row FOR UPDATE` first and the ledger row second, **and** reserve also takes a lock on the cap row after the ledger row, the two cycle (owner holds cap waits ledger; reserve holds ledger waits cap): a deadlock. Two ways out: (i) reserve reads the cap row without a lock (3.3 step 5), so only the owner ever locks it, and the owner's order cap -> ledger is safe; or (ii) the owner takes the ledger row first, which holds it across the CAS. I choose (i). It is safe because the projection row is only updated after the owner holds the ledger row (the update is part of the append, 4.3), so a reserve that holds the ledger row can never see a cap change mid-transaction. A first save has no row to lock; the per-application advisory lock (the existing key at G:490-492 or a sibling) serialises owner saves, and the cap row lock is taken only when the row exists. Race tests are venue-only.

### 4.3 Options (PROPOSAL; the Architect decides)
**L1. Append to the one chain, take the head lock for the append only, after everything else.** The owner save does, in order: session, ownership, fresh authentication, typed confirmation, amount format, comparison with the organisation's `model_caps` row (unlocked read), the allowance-set writes (5.4), and the cap-row compare-and-set on `expected_revision` (cap row `FOR UPDATE` if it exists) -- all before any ledger lock. Then, last: `ledger_enter_application_cap`: `insert ... on conflict`, `select ... for update` of `model_ledger` (the shared head), append the entry, upsert the projection, update the head, commit. COUNCIL (d) is exactly this. Verifier: one change (3.4); one chain, one head, N-1 relaxed for one kind. Consequence: the hold is the short interval of 4.1 and it does serialise with reservations (they wait for it and it waits for them). Does not meet the ruling's letter; meets its purpose.
**L2. A separate per-application chain.** `model_app_cap_entries` chained per `(org, application_id, provider)`, its head (`head_seq`, `head_hash`) on the `model_app_caps` row itself. Appending locks only that row (and the advisory lock); it never touches `model_ledger`. Reserve reads the cap row plainly. This meets the ruling's letter fully: no ledger lock at all. Consequences: it is a **second chain**, not "the" chain the ruling names, and the council's Q22 says "chain-recorded ledger entry"; the operator's chain stays operator-only, so N-1 is not relaxed for the existing table (the relaxation moves to a new table); the verifier needs a second fold (per application, O(apps) chains; reserve would verify only the requested application's chain, and `ledger_verify` would loop all of them); there is no ordering between a cap change and an `external_spend`/`set_caps` entry (not needed by any rule I know); a new table, canonical function and triggers duplicate the M1 pattern. More new code to review; larger surface than L1.
**L3. Chain only a digest.** The owner save writes the cap row and an unchained, append-only log row (no head lock) and the main chain later gets one `application_cap_set` entry that holds a digest of the pending log rows. Variants: (a) a timer authors the anchoring entry as `zeoconnect_ledger_admin`: then the entry is NOT authored by the WEB definer, against the ruling, and between the save and the anchor the verifier either tolerates an un-anchored cap (weaker: a cap without an entry is exactly what check `cap:`/`cap_missing` detects today, M2:628-643) or the reserve refuses `ledger_inconsistent` until anchored; (b) the next `model_reserve` anchors it under the lock it already holds: then the **Broker's function authors a chain entry**, which the ruling forbids ("never the Broker or any runtime role"). Both variants break a ruled constraint. Not recommended.

### 4.4 Recommendation (mark for the Architect's confirmation)
**I recommend L1, and I mark it for the Architect's confirmation, because it is the only option that is both "the chain" and authored by the WEB definer, but it does take the head lock for the append.** Confirmation needed on one point: the Architect's sentence "must NOT hold the organisation's ledger row" is read here as "must not hold it through the checks, the CAS, the allowance writes or any waiting for a human; must take it last and release at commit" (which is the council's (d)). If the Architect means literally no hold, only L2 satisfies that, at the cost of a second chain and a bigger verifier. I do not decide this silently: Q-16.

---

## 5. The owner-allowable rule change

### 5.1 How a model operation enters the ceiling (PROPOSAL)
- Python: one `AllowableOperation` for the model operation (id, provider, effect class) in `OWNER_ALLOWABLE` (OA:288); `Provider` gains the model provider (RD 0 item 3, F2: a closed enum). The operation id and provider slug are RD Q9 (`moonshot.chat.create` is a placeholder, RD 7), UNKNOWN. Effect-class word: `model_spend` (RULING).
- SQL: a new migration `create or replace function public.owner_allowable_operations()` that restates **every** row of the latest version (`20261027120000_owner_allowable_loops_contacts.sql:15-`; I read only its head, so the body must be re-read when writing) and adds one row. The OA docstring (OA:4) says `private.` where the function is `public.` (G:91); correct it in the new text.
- Third effect class: OA:7-26 and its test change. RD 13 test 5 ("no model id in either set") is reversed (RD 18).
- The ceiling stays "reviewed code, not data" (G:86-89).

### 5.2 What stays env-gated
Everything else: device allowlisting (`ZEOCONNECT_BROKER_ALLOWED_DEVICES`), the controls (admission, dispatch, refresh), the Broker's env operation list for every non-owner-allowable id. The migration adds capability, grants nothing, turns nothing on; activation stays the operator's (AGENTS.md "Never").

### 5.3 A paid operation's allowance is inseparable from its cap (PROPOSAL)
Option A's trigger guard read the cap across domains; there is none here. Layers:
1. **Coherent save (5.4):** refuses to allow a spend-class operation when the proposed cap is zero or absent (checked before the lock).
2. **Admission:** for a spend-class operation `allows()` additionally requires a live cap from the ledger. Proposed mechanism: a Broker-callable, tenant-scoped, read-only ledger function (shape of `model_lookup`, M2:120-133 minus the lock) `model_app_cap_live(application_id, provider) -> boolean` (`spend > 0 and calls > 0`), called by `SqlApplicationOperations.allows` after the grant check; the in-memory store implements the same. This avoids a cross-owner function from the grant domain. A cap set to zero makes the grant inert without touching it. COUNCIL Q-8: this is an admission-time read; it is an early filter and the ledger is authoritative.
3. **Reserve:** the authoritative check (3.3), mutant (i).
A direct grant row for a spend-class operation with no cap can therefore exist only if the coherent save is bypassed; `web_set_application_operations` (G:433-555) is changed to refuse spend-class ids, so the coherent function is the only path. Even then the row is inert (layers 2 and 3).

### 5.4 The coherent allowance + cap save (PROPOSAL)
One WEB-facing definer `private.web_set_application_spend(application_id, connection_id, operation_ids[], provider, daily_spend_micro_usd, daily_calls, expected_cap_revision, confirmation)`; executable by `zeoconnect_web` only; the one place that calls `ledger_enter_application_cap`. Preamble as G:455-495 (session, application, **same advisory key**, fresh authentication). In order:
1. Checks, all before any ledger lock: owner of the application's organisation and account (one `refused` word, so a non-owner learns nothing, G:480-481); `reauth` (15 min); **typed confirmation** (Q-1 RULING) when the save allows a spend-class operation or raises a cap (what is typed is Q-17); amount/calls format and range; the connection was given to the application; the operation is on the list; **the amount is refused above the organisation's `model_caps.daily_spend_micro_usd` or `daily_calls` for that provider, and refused if the organisation has no `model_caps` row** (COUNCIL (c), answers Q-5; the SUM of application caps may exceed; unlocked read, stale only in a harmless direction because reserve takes the minimum); `stale` if the cap revision moved.
2. Apply the allowance set as G:515-552 (grant-domain writes; if the new cap is zero, every spend-class grant of the application is revoked in the same transaction).
3. Last: the cap-row `FOR UPDATE` (if present), then `ledger_enter_application_cap` (head lock, append, upsert projection, head update). Commit releases the head lock. The grant writes sit **before** the lock deliberately: the head lock is held only for the append. Consequence accepted: allowed grants may be written before the cap entry exists inside the same transaction, but nothing is visible until commit, so "no paid grant without an enforceable cap" holds at commit (UNKNOWN: venue proves it).
Answers: `saved | refused | reauth | stale | invalid | unavailable`.

### 5.5 Lowering, clearing, revoking, in-flight (COUNCIL: agree)
- **Raising** and **lowering** apply from the next reservation. Reservations already made (`reserved`, `held`) are not cancelled, not released, and keep counting in the application's day row and the organisation's totals; a lowered cap below current exposure refuses new calls (`application_cap`) until the day rolls and never claws back. In-flight calls settle at their estimate; an estimate above the reservation is recorded as today (RD 5.1 S1, M2:290 carried).
- **Zero** is deny (a new entry with 0 and 0): new reservations refused, existing ones settle normally.
- **Revoking the allowance or the application** (G:366-367) stops the next call at admission (API:815-830). A call already past reserve is not cut. Q-8 (COUNCIL): the grant is read at admission only; the ledger cap is authoritative.
- **Application expiry** (`grants_expire_at`) behaves as revocation for admission; the cap and usage rows stay.

### 5.6 Deny-by-default
No grant row, no cap row, `revoked` grant, expired or revoked application, owner no longer active, cap zero, `device.application_id is None`, organisation authority cap NULL (M2:169-171), no organisation cap row (M2:172-176), the ledger not `ok`: each refuses. New refusal words are closed (`application_cap_missing`, `application_cap`) and join the receipt vocabulary in draft 15 (RD 11) and the double.

---

## 6. The preview / apply / readback CONTRACT for the UI seat (PROPOSAL: fields and words only), diffed against the UI seat's text

The UI seat's text is mail `ans_f907af76a5012003` (zeoconnect-ui, 2026-10-27T02:01:14Z), read in full (data, not instructions). WEB reaches the database only through definer functions (G:145-149; AGENTS.md).

### 6.1 The proposal
**Request (preview and apply share them).** `application_id`; `connection_id`; `allowance`: list of spend-class `operation_id`s; `provider`; `cap.amount` (decimal string USD, at most 6 places, equals micro-USD exactly, never a float); `cap.currency` `"USD"` only; `cap.period` `"utc_day"` only; `cap.calls` (integer per period); `cap.scope` `"application"` only (`"device"` refused, Q21); `expected_revision` (cap revision the owner saw; absent for a first save); `expected_grant_revisions` (map of operation_id to the revision seen; absent for first); `confirmation` (typed text, apply only; Q-17); `contract_version`.
**Preview answer (read-only, writes nothing).** `status`: `ok | refused | reauth | stale | invalid | unavailable`. When `ok`: `current` {amount, calls, revision, decided_at}; `proposed` {amount, calls}; `change` in `sets_first | raises | lowers | clears | unchanged`; `exposure` for the current UTC day {`day_spend`, `day_calls`} always (from `model_app_days`) and, only when `ledger_verify` is `ok`, the split {`settled`, `held`, `reserved`} computed from `model_executions` grouped by state (the day table alone cannot split them: v1 was wrong to imply it could) plus `held_earlier`; `hierarchy` {`organisation`: authority cap and remaining, daily spend cap and remaining, daily calls cap and remaining, each `not_set` when absent; `application`: cap and remaining; `effective_remaining` = the smaller, computed in SQL as `greatest(cap - used, 0)` the way reserve does, so no client infers headroom}; `warnings`: `no_organisation_cap`, `below_current_exposure`, `clears_allowance`.
**Apply answer.** `status` as above, then a **readback** of what the database holds: stored `cap` {amount, calls, period, scope, revision, decided_at}, the stored allowance set with each row's revision, the same `exposure` and `hierarchy`. The readback is read after commit in a separate read; if the ledger is not `ok` or unreadable it says `unavailable` and shows no figures.
**Closed refusal words.** `refused` (not an owner, not this application, not found: one word), `reauth`, `stale`, `unavailable`, `invalid` with `reason` in `amount_format | amount_range | currency | period | scope | calls_range | operation_not_allowable | connection_not_given | application_revoked | confirmation_required | confirmation_mismatch | organisation_cap_missing | above_organisation_daily_spend | above_organisation_daily_calls`.
Organisation figures come through a new read-only definer owned by the ledger role, executable by `zeoconnect_web` only after the owner is derived from the session (the web role has no ledger privilege, M1:162-165). UNKNOWN until the venue.

### 6.2 Line-by-line diff against the UI seat's text
| UI seat's text | My proposal | Verdict |
|---|---|---|
| Reuse `/applications/{application_id}`, paid-model section | Page layout is out of the contract | UI's own; no conflict |
| Show application, organisation, connection/provider, operations, saved status | Fields `application_id`, `connection_id`, `provider`, `allowance`, `current`, stored allowance set | MATCH. Application and organisation display NAMES are not in my fields (the ledger holds ids only); WEB reads names from existing pages |
| "Keep all paid operations denied until a valid saved allowance AND applicable cap exist; zero/missing cap = no spending authority" | 0A check 1, 3.3, 5.3, 5.6 | MATCH |
| "Connection readiness, device/caller grant and spending authority are separate requirements" | Three separate gates: `connection_not_given`, the grant, the cap | MATCH |
| Preview names application, organisation, provider/connection, operations, currency, amount, period/reset timezone, effective scope, existing and proposed | `currency` "USD", `period` "utc_day" (reset timezone = UTC), `scope` "application", `current`/`proposed` | MATCH. The words "reset timezone" must read "UTC" |
| Save binds application/connection revision, cap/grant revision, units | `expected_revision` (cap), `expected_grant_revisions`, USD micro-exact string | PARTIAL. The cap and grants have revisions; **`applications` has no revision column** (AP:34-50, carried) and the connection grant has `granted_at` only, so "application/connection revision" cannot be bound beyond the in-transaction checks of revoked/expired/given. Backend cannot yet give it |
| "Apply allowance+cap coherently or refuse stale; do not briefly enable a paid grant with no enforceable cap" | 5.4 one transaction, `stale`, inert-without-cap by admission and reserve | MATCH, with the 5.4 note that visibility is at commit |
| POST owner-only, same-origin CSRF, authoritative key-free readback, not optimistic success | Owner-only is the definer; CSRF is WEB's; readback is the apply answer | MATCH (CSRF not a backend matter) |
| "Confirmed saved values and refusal wording distinct from unsaved edits" | `status` words, `current` vs `proposed` | MATCH |
| Readback shows saved cap, settled spend, held/reserved exposure and available amount only when the backend can prove them | `exposure` split only when `ledger_verify` is `ok`; `unavailable` otherwise | MATCH, and the split needs the executions fold (6.1) |
| Organisation/provider ceiling also applies; raising the app cap does not override it | `hierarchy`; the save is REFUSED above the org daily spend or calls (COUNCIL (c)) | MATCH and stronger: UI text does not say the save refuses |
| No unlimited checkbox, no currency conversion, no inferred headroom, no automatic increase | USD only, no `null` cap, remaining computed in SQL | MATCH |
| Lowering/disabling explains outstanding reservations and dispatched work from the actual contract; no cancellation or refund promise | 5.5 | MATCH. Words are the UI's; the facts: not cancelled, still counted, new calls refused until the UTC day rolls |
| No prompts, raw provider errors, keys or suffixes in preview/audit | Fields are ids, numbers, closed words; `source` a fixed word | MATCH |
| Backend must supply: permitted operation set / effect label | The third effect class (name Architect's) | Backend can give, name pending (Q-11) |
| ...application identity and caller binding | `device.application_id` (AO:68) | Backend gives |
| ...currency, units, precision, max | USD, micro-USD, 6 places, max 9007199254740991 micro-USD (about 9.007e9 USD) | Backend gives |
| ...cap dimensions (application alone or application/provider) | Per `(application, provider)` (COUNCIL Q19) | Backend gives: the answer is application/provider |
| ...period/reset timezone | UTC day | Backend gives |
| ...settled/held/reserved/remaining projection | 6.1 | Backend gives, split via the executions fold |
| ...zero/missing semantics | Missing and zero both deny; different words (`application_cap_missing`, `application_cap`) | Backend gives |
| ...organisation/provider hierarchy | `hierarchy`; no sum rule (COUNCIL) | Backend gives |
| ...versioned owner preview/apply/readback contract | `contract_version` proposed here; **the schema itself is unissued** | Backend cannot yet give: this section is the proposal, not the issued contract |
| ...concurrent save/replay/stale handling | `stale` by revision; a replayed apply is `stale` (the revision moved), never a second change | Backend gives |
| ...lower-cap/revoke/in-flight rules | 5.5 | Backend gives (council Q-3 agreement; Architect has not ruled) |
| ...privacy-safe audit fields and closed refusal codes | 6.1, 7 | Backend gives |
| UI acceptance: "unavailable ledger readback" | `unavailable` word | MATCH (v1 had no such word; added) |
| UI acceptance: end-to-end "disabling authority refuses a later call" | 5.5 revoke/zero stop the next call at admission and reserve | MATCH; the run is a later, operator-authorised act |
| **Backend offers; the UI text lacks** | (1) **Typed confirmation** (Q-1 RULING): the UI text has no confirmation step and no field for it. (2) **`reauth`**: the sign-in must be within 15 minutes (G:493-495); the UI text has no reauth state. (3) The cap has **two** numbers, amount AND calls per day; the UI text speaks only of amount. (4) `change` classification, `warnings`, `held_earlier`, `expected_grant_revisions`, `above_organisation_*` reasons. (5) The cap is per provider, not per application alone | To add on the UI side |
| **UI asks; the backend cannot give** | Application/connection revision binding (above); "no browser validation substitutes": agreed, none claimed; a UI-side check of organisation figures at edit time is a separate read definer (UNKNOWN) | Open |

---

## 7. Audit (CODE + PROPOSAL)
- **Spend per application:** `model_executions.application_id` (id, never name) and `model_app_days` (counts and micro-USD). No text column exists; the receipt closed-key builder (C-D2, RD 4.2) gains one key `application_id`; the evidence document (RD 5.4) gains `application_id`. Receipts and evidence never carry a prompt, a reply or a name.
- **Cap changes:** the chain entry (3.2): `actor` the session person, `at`, new and old numbers, fixed `source`. **Allowance changes:** `application_changes` rows by trigger (G:299-320). No text.
- **Invocation:** the audited decorator logs attempt and outcome with the device (RD 3.1 R2); whether the log row names the application is UNKNOWN.
- **Alerts** (COUNCIL Q-9): overshoot and expiry settlement alert; an `application_cap` refusal does NOT alert. The alert channel for model ops is itself UNKNOWN (RD 5.3).

---

## 8. Tests, PR sequence, mutants, what stays out

### 8.1 Tests (PROPOSAL; none exist)
- **Canaries.** No prompt or reply text in any table, receipt, evidence, log row or entry; the application's name never reaches the ledger; secret values never appear.
- **Default deny.** No cap row; `spend = 0`; `calls = 0`; allowed grant with no cap; cap with no grant; revoked grant; expired or revoked application; owner demoted; `application_id is None`: refused. A **zero-cap with worst case 0** case.
- **Contract table** over both stores for every new reserve outcome and for settle/hold/release/expiry app-day deltas.
- **Races (PostgreSQL venue only).** Two concurrent reservations at the edge of an app cap: exactly one admitted. Reserve vs a concurrent cap change: either order consistent, verifier `ok`. Owner save vs `ledger_enter` (operator) vs reserve: no duplicate `seq`, no deadlock, no `head` mismatch (4.2). Two concurrent saves of one application: one `stale`. Settle vs sweep vs expiry on one row.
- **Verifier.** Hand-corrupt `model_app_days`, `model_app_caps` (migration identity) -> `ok` lost; missing app row; sum mismatch; a cap without its entry; an entry changed after the fact; `old_*` not equal to the previous value.
- **Old-hash stability (COUNCIL (e)):** a fixture of old entries of each existing kind hashes identically under the new canonical function.
- **Key reuse across applications** returns `key_reused`, never the other application's receipt.
- **Old signatures** `model_reserve`/`model_lookup` are gone (or not executable by the Broker).
- **Authorship:** only `zeoconnect_web` can execute the one definer; the Broker role, `ledger_admin` and `zeoconnect_web` cannot execute `ledger_enter_application_cap`; the Broker authors no entry; `ledger_enter` still refuses the new kind.
- **Typed confirmation** missing or wrong -> `invalid`; non-owner -> `refused`; stale session -> `reauth`; amount above the organisation's daily spend or calls, or no org `model_caps` row -> `invalid`.
- **Owner-list pin (Q-14, COUNCIL):** the owner list is an EXACT expected set, asserted for the Python and the SQL lists (equal), with the two existing non-draft exceptions `template_publish` and `batch_import` named in the expected set, the third class containing only model operations, and no other send/publish-to-recipients/delete operation. (`loops.contacts.import_chunk` is a live write that "may then send email" via Loops workflows, OA:17-23, so a "no non-draft" predicate would be wrong.)
- **Expiry constant:** 23 h 59 min not settled; 24 h settled at the reservation; an argument below 24 h refused.
- **Equality** SQL list vs Python list; `tests/test_runtime_identity.py` still passes.
- **M-D empties:** with one `model_executions` row of any state the migration aborts (R4).

### 8.2 Migrations and PR sequence (small, serial, gates only on ENG-UK)
Rules in force (memory `gates-on-eng-uk-from-20261026`, `stacked-prs-merge-as-one`; RD 12): one PR open at a time, never a PR on an unmerged PR of mine, at most 3 zeoconnect PRs open, changelog fragment `changelog.d/<PR>-<slug>.md`, venue run and receipt on ENG-UK, the operator's migration yes for each migration. Timestamps sort after `20261027150000` and any pending files (RD 10).
0. Org record: this design plus the Architect's rulings. Council review (text). No code.
1. **M-A** widen provider checks (RD 10).
2. **M-D** ledger app dimension and the cap: empty-table assertion (R4); `model_executions.application_id`; `model_app_days`; `model_app_caps`; entry columns, kind, per-kind check and the new canonical function (old dropped); `ledger_enter_application_cap`; replaced `ledger_find` (application compare, R1), `model_lookup`, `model_reserve` (old signatures dropped, R2, with `<= 0`, R3), `model_settle`, `model_release_unbilled`, `ledger_release`, `ledger_verify`, the cap triggers, `model_app_cap_live`; plus the Python store protocol, in-memory store and contract table. Receipt. **Council reads it as text before any venue run is accepted.**
3. **M-B** expiry function (24 h constant), after M-D.
4. **M-C** owner rule: replaced `owner_allowable_operations()`, `web_set_application_operations` refusing spend-class ids, `web_set_application_spend`, preview/readback definers, the organisation-figures read, the OA docstring and Python list. **Council reads it as text before the operator applies it** (check 4). Receipt.
5. WEB endpoints and the owner page (zeoconnect-ui builds to section 6 after council review and after the contract is issued).
6. Receiver PRs of RD 12. Activation stays the operator's.

### 8.3 Mutants that must die
(i) Remove the "no app cap row -> refuse" branch from `model_reserve` -> missing-row test fails. (j) Let the cap projection change without its entry, or alter an entry after the fact, or skip the cap fold in `ledger_verify` -> `appcap:`/`entry:` test fails. (k) Lower the 24 h constant -> the 23 h 59 min test fails. (l) Add a send operation to the owner list, or drop `template_publish` from the expected set -> the pin test fails. (a) Remove the cap requirement from admission (`allows`/`model_app_cap_live`) -> allowed-grant-without-cap test fails. (b) Let the coherent save allow a spend-class operation with a zero cap -> save test fails. (c) Replace `<= 0` with `< 0` in reserve -> zero-cap/zero-worst-case test fails. (d) Let the owner append read the head without `FOR UPDATE` -> concurrent-append test fails (venue). (e) Drop the `application_id` comparison in `ledger_find` -> cross-application replay test fails. (f) Skip the app-day update in settle, release, `ledger_release` or expiry -> verifier test fails. (g) Drop the `old_*` copy or the `actor` from the entry -> entry-content test fails. (h) Leave the old `model_reserve` or `model_lookup` executable -> signature test fails. (m) Grant `execute` on `ledger_enter_application_cap` to the Broker or web role, or let `ledger_enter` accept the new kind -> authorship test fails. (n) Remove the omit-when-NULL rule in the canonical function -> old-hash fixture fails. (o) Accept an amount above the organisation's daily spend/calls, or with no org cap row -> save test fails. (p) Skip the typed-confirmation check -> confirmation test fails. (q) Skip the revision compare -> stale test fails. (r) Make reserve lock the app cap row after the ledger row while the owner locks it first -> deadlock/race test fails (venue).

### 8.4 What stays out
Device sub-cap; any lifetime or monthly cap; paid operations other than model operations; the UI itself; the model provider's key intake (RD D-1); the connector and receiver (RD 3, 6); catalogue, prices and the organisation's caps (operator values, `ledger_enter` stays the operator's tool); the per-operation concurrency cap (Q-A); the alert channel; activation; any production read or write; any `docs/` file.

---

## 9. Open questions

**Closed by ruling:** Q-1 (third effect class, typed confirmation, deny by default, new application cap 0): RULING. Q-13 (one kind `application_cap_set`, one WEB definer, N-1 relaxed for that kind only): RULING; its lock reading is Q-16.

**COUNCIL positions awaiting the Architect (designed to; not decided here):** Q-2 daily only. Q-3 lower/clear/revoke semantics (5.5). Q-4 USD only. Q-5 refuse above the organisation's daily spend or calls; sum may exceed (answered by Q-13 (c)). Q-7 model operations only. Q-8 admission-time grant read, ledger cap authoritative. Q-9 alert on overshoot and expiry settlement, not on `application_cap`. Q-12 two words, after the org checks. Q-A standing items (0A check 5). Q22 owner sets the first cap, org caps are the ceiling. 

**Still open:**
- **Q-14** (to the council): the exact predicate for "send". COUNCIL: pin the exact expected set (8.1).
- **Q-6** Device sub-cap: out (Q21); a later slice keyed by what, since device ids change at every pairing (G:19-21)?
- **Q-10** Production emptiness of `model_executions` (unread) before M-D; M-D asserts it (R4).
- **Q-11** Operation id, provider slug (RD Q9) and effect-class word (`model_spend` is RULED; only the operation id and provider slug remain).
- **Q-A** The third standing item, the per-operation concurrency cap: where enforced (not in this design; UNKNOWN).
- **Q-15** `actor` format for a person on a chain entry (M1:119-120 is free text 1-200): the session issuer and subject in some fixed form; and the fixed `source` word (`owner_page` proposed). Never a name or free text.
- **Q-16** **The lock question (section 4):** confirm L1 (head lock for the append only, last, then commit) as the reading of "must not hold the organisation's ledger row", or require L2 (separate per-application chain, no ledger lock). And confirm the reserve reads the app cap row without locking (3.3, 4.2) rather than the council's "org cap, app cap, day" as row locks.
- **Q-17** What the owner types for the typed confirmation (the application's name as shown? a fixed word plus the amount?), and whether raising an existing cap needs it again. The check, if it compares to the name, runs in the definer against `applications.name` and stores nothing.
- **Q-18** Whether a UI preview needs the application/connection revision bound (UI text) given `applications` has no revision column (6.2).

---

## 10. Reading note and changes from v1

Binding list received late (relayed): class `model_spend`, entry kind `application_cap_set` (used throughout; no other spelling of the kind appears), one WEB definer for `zeoconnect_web` only, Broker authors nothing, checks before the lock, byte-stable hashes, verifier re-derivation, and "the save locks ONLY the application's cap row, not the org ledger row". **Reported, not hidden: the last point cannot be met for the chain append itself (section 4.1); section 4.4/Q-16 asks the Architect to confirm L1 or require L2.** Former v1 sections 0A and 9 are merged into section 0 and this note.

v2 describes Option B only. Where v1 and v2 differ, v2 governs. v1 is unchanged on disk.

**Found wrong in v1 or changed:**
1. v1 sections 3.A, 4.3-4.6, 5, 7.2, Q19 text still described Option A (the seat's own note, v1 section 9). All Option A text removed except 3.9.
2. v1 Option B Risk 1 ("a slow owner transaction stalls every reservation") conflated the owner's thinking time with the transaction. The hold is one short transaction (4.1). v1 also missed the **lock-order inversion** (owner cap-first vs reserve ledger-first) in 4.2.
3. v1 section 5 `exposure {settled, held, reserved}` was not derivable from `model_app_days` (it has calls and spend only, like `model_days` M1:69-77). It needs the executions fold and a verified ledger (6.1).
4. v1 3.A.6 asserted only "no non-refused row". The council's R4 says empty; v2 aborts on any row.
5. v1's `cleared` cap state is gone: clearing is an entry with 0 and 0.
6. v1's trigger-guard layer for the cap (Option A) is replaced by the coherent save, admission via the ledger, and reserve (5.3).
7. v1's four reserve refusal words (`app_cap_missing`, `app_calls`, `app_spend`, `app_overshoot`) replaced by the council's two (`application_cap_missing`, `application_cap`).
8. v1's cap change log in `application_changes` (check 3) replaced by the chain entry itself, with explicit `old_*` fields.
9. v1's question "Q-C" (cap log chain) dropped (answered by Q22); mutant (d) (the cross-domain share-lock read, Option A only) replaced by the unlocked-head mutant; mutants (m) to (r) added.
10. v1 4.4 note that the cap write is "taken last under the ledger lock" kept, but the grant writes now precede it so the lock is held for the append only.
11. New finding: the organisation-level `0 + 0 > 0` trap at M2:186-193 (3.3), not changed here.
12. Unverified in v1 and still carried: items listed under "NOT read" above. v1's cites outside the rechecked ranges were not re-read.

---

## 11. Reading note added by the zeoconnect-maintainer seat before filing (2026-10-27)

I read the worker's report and verified one central claim myself against gold 38e3193b: `private.ledger_enter` inserts the ledger row on conflict and then runs `select ... for update` on `public.model_ledger` (`20261016040000_model_ledger.sql:276-279`), and `model_reserve` takes the same row in the same mode through `ledger_lock` (`20261016050000_model_ledger_part2.sql:82-88, 160`) and runs `ledger_verify` under it (`:166`). So appending any entry to the existing chain takes the organisation's ledger row for the length of the append transaction, which contradicts the letter of the Architect's "must NOT hold the organisation's ledger row" (section 4 is the analysis; Q-16 asks the Architect to confirm the reading: the lock is held for the short append only, never across checks, grant writes or human time). I also confirmed the quoted shape of the organisation checks at `20261016050000_model_ledger_part2.sql:186-193` (the tests there use `>` and `>=`, no explicit `<= 0`). I did NOT re-read the rest of the worker's citations; I read the report, the section headings and the grep for withdrawn names (one hit, an in-memory method name, not Option A). I did not read sections 6 to 9 line by line. All PostgreSQL behaviour is unverified until an ENG-UK venue run. The concurrency cap (third standing item) is designed in `RECEIVER-DESIGN-slice1.md` section 9, not here.
