# Model-ops receiver: scoping note v0 (ZEOCONNECT seat, 2026-10-16). Design only; no code, nothing callable.

Governs: draft 11 (38fe80e0…, council-approved) and draft 12 (d1ef8c9e…, with the council), DESIGN-NOTE-rev-f.md. Assignment: the Architect's, 2026-10-16. No activation without the operator's go.

## 1. What exists on main (d2a889e)
- `app/model_double/*`: request validation, receipts, engine, script; a recording double (#135), stamps draft 11. Reusable: request.py and receipts.py (to be moved under draft 12 when it is approved).
- Ports the receiver composes, all owner-written, all existing: `app/tenancy.py` (`tenant()`/`scoped()`: the only database door), `app/custody` (the envelope open, with `require`), `app/fence.py` (expected-binding, checked at the pre-check and by custody before a provider call), `app/controls.py` (admission, dispatch, refresh controls; `effect_stops`), `app/broker/artifacts.py` (artifact store and sweep), `app/broker/execution_store.py` (occurrence and receipt records), `app/broker/member.py` (the invoke path and allowlists).
- Missing: a model ledger (per-organisation caps, reservations, settlements, external entries), a provider key intake for model providers, the route and operation ids, the provider call port. Nothing is allowlisted.

## 2. The owner split
Mine (owner-only): the ledger migration and its transactions, the reservation transaction, the idempotency/replay record, custody use for a model key, controls and fence composition, the artifact use, the route in member.py, allowlist wiring (empty), qualification and the venue receipt.
rasa-bench (pure, outside owner-only files): provider request/usage adapters, caller-supplied catalogue shapes. I review their source against draft 12 before I compose it. I accept no default model, rate, cap, budget, provider or key from them.

## 3. PR order (one ready row at a time, never stacked; each with `make verify`; a migration needs its venue receipt, venue from pomar, no Docker)
1. **Ledger migration**: the per-organisation ledger row, the idempotency record (kept for ever), reservations/settlements, append-only entries (`external_spend`, `release`, `set_caps`, `set_authority_cap`), RLS in the Broker's identity only, the new policies named in test_runtime_identity. Receipt from pomar's venue. Needs the operator's OK for migrations (my rule: report migrations need the user OK; the Architect's go suffices if he says so).
2. **Ledger transactions** (SQLAlchemy, via `tenant()`): reserve (serialised on the organisation row with `SELECT … FOR UPDATE`, SQLite `BEGIN IMMEDIATE`), settle, hold, replay, key reuse, release (admin tool only). Concurrent-race test and mutants on the cap check (council HIGH-1/2), missing cap row refuses (MEDIUM-8).
3. **Receiver core**: validate, bound formula, call the injected provider port, normalise through rasa-bench's adapters, typed receipt under the approved draft, `binding_mismatch` at the fence. Fake provider only. Catalogue and rates are injected; none by default.
4. **Completion artifact**: through `artifacts.py`, read-bound to the originating application, 15 minutes to fetch, swept later.
5. **Route composition**: operation ids in member.py behind the allowlists (empty), controls (admission, dispatch), the fence at the pre-check and in custody, 403 `stopped` first.
6. **Qualification**: the double adopts the approved draft and runs against the receiver's receipts; end-to-end with the fake provider; venue receipt. Closes the code. Activation is not in it.
Order may change with the council's findings; 3 waits for draft 12 approval and for rasa-bench's adapter review.

## 4. Open for rulings (none decided by me)
- How a model provider key enters custody (today only HubSpot and Kit are pasted in WEB, under provider pins). A model-provider intake is a separate owner design and PR, and a pin per provider is the operator's. Without it nothing can be called even after activation.
- Cap values, the daily spend and the 80% alert (council Q2: about $10 to $15 a day), the catalogue ids and rates source: the operator's, through the Architect.
- A dedicated provider workspace or project with its own limit (council MEDIUM-7).
- Whether a ledger migration may be added before the intake design is ruled.

## 5. Not doing
No key read or loaded, no allowlist or control change, no provider call, no production deploy, no edit to an applied migration, no document under docs/.
