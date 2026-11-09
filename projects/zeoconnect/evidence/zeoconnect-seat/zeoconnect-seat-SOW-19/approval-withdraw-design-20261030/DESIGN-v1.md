**Created:** 2026-10-30 · **Status:** DESIGN v1, application-side withdraw of a pending approval request (the Architect, msg approval_withdraw_feature_0548 and ans_317f4238ffb41d73: design note due 12:00Z 30 Oct; code after a PR slot frees, 289 first); NOT BUILT; static reading of gold main, nothing run

sow: zeoconnect-seat-SOW-19. Page grouping of superseded pending requests is a separate WEB change (zeoconnect-ui, PR by 18:00Z, no migration; the Architect's key: connection + operation + target object id equal, never grouped without a target id). This note covers only the withdraw.

## 1. What exists today (read from upstream/main)

- ApprovalStatus is pending, approved, consumed, refused (app/broker/member.py). The table public.browser_approvals keeps status as plain text beside a document JSON that repeats it, unique on (organization, connection, operation, idempotency_key).
- WEB's decision role may update only (status, document) and only a row that is 'pending', to 'approved' or 'refused' (policy browser_approvals_web_definer_decide, tightened for contact batches in 20261026100000). The Broker's tenant role has select, insert and update on the table (20260921210000).
- A lapsed unused approval is replaced by a new one (tests/test_approval_window.py); nothing retires a still-open one.

## 2. The design

- **Status:** a new terminal value 'withdrawn' (document.status the same, plus withdrawn_at). Terminal: no transition out of it.
- **Call (names provisional):** a member-API call by approval id, from the device that created the approval and under the same device grant and organization. Not a WEB call and not available to a person's browser (the person has refuse). It reads the row and updates it in ONE statement conditional on status = 'pending' and not expired. Answers: withdrawn (also on an exact repeat, idempotent), or not_pending with the CURRENT status (approved, consumed, refused, withdrawn, expired). A device cannot withdraw another device's approval.
- **Operator's list:** the pending query already selects status = 'pending', so a withdrawn row leaves the list at once; I have NOT read the pending SQL (_PENDING) to confirm and the venue must show it.
- **A later click is a no-op:** WEB's decision update is conditional on 'pending', so it changes zero rows; the page answers 'withdrawn' (the exact words are zeoconnect-ui's).
- **Race with the decision:** both are conditional updates of the same row; exactly one wins. If the operator approved first, withdraw answers not_pending(approved) and the approved request stays usable until it is consumed or expires. Open point for the Architect: whether an approved but not yet consumed approval may also be withdrawn (I propose NOT in v1: an approval is the person's decision).
- **Replay and the idempotency key:** the key is unique per (organization, connection, operation, key), so a withdrawn row cannot be re-created under the same key. A device that invokes again under that key is refused with the fixed words 'approval withdrawn' (not turned into a new approval). A new request needs a new key; that is how the newsroom's replays should stop.
- **Scope of v1:** effect approvals only. Batch approvals (loops.contacts.*) have their own batch state and stay as they are; a template bundle approval is an effect approval and is included.
- **Audit:** a record of who withdrew, when and the approval id in the same place the Broker records other approval events (to be confirmed by reading that store; not read yet). No content.

## 3. Migration, honestly

The status column has no CHECK on its values in the table definition, and the Broker role can already update, so a migration may not be needed. That is a reading, not a finding: the decision function of 20261017010000 (owner-only decision), the pending SQL and any view or function that lists or counts statuses must be read on the venue before I say none. If any of them needs a change, it is a migration with the venue receipt and `scripts/check_migration_receipts.py`. Either way PostgreSQL behaviour (the race above) is proved only on the venue.

## 4. Tests required (none written)

Withdraw a pending approval (leaves the list, status withdrawn, audit row); withdraw twice (idempotent); withdraw after approve, after refuse, after consume, after expiry (not_pending with the status); withdraw by another device or organization (refused); a decision click after withdraw (no change); same-key invoke after withdraw (refused, no new approval); withdraw versus decision on many threads (venue: exactly one wins); batch approvals untouched.

## 5. Gates and dates

Contract text change in contract/, the code, tests and the changelog fragment; an ENG-UK gate; the council's read; the one-open-PR slot. The Architect's order: 289 finishes first and the withdraw code follows when a slot frees. No code date is given here.
