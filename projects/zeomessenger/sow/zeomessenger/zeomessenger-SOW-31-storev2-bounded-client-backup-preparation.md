---
created: "2026-10-19"
done_when: Focused race and BOTH full exact-head verify-publish/verify exit0; independent Council and receiving owner accept all synthetic boundedness, migration/idempotence/auth/cursor/restore refusal tests; separately authorized consumer copy rehearsal proves exact IDs and state preserved
genre: sow
lifecycle: DESIGN-MEMO
"n": 31
project: zeomessenger
requested_by: operator directive 2026-10-19 Architect msg-architect-msg-architect-storev2-issue-1521; Root msg-zeo-rt-rt715-storev2-revised-split-907282-20261019
restaufwand: 4
schema_rev: 17
sow: zeomessenger
sow_repo: matorclawson/org-zeroemployeeorg
status: DESIGN
updated: "2026-10-19"
work_repo: rodriveracom/zeomessenger
your_next: Freeze actual schema/operation/cursor/auth and nonrollback restore contracts with linked owner; implement first bounded synthetic source slice in exclusive reviewed branch; no live store access or install
---

# zeomessenger-SOW-31 — Actual linked StoreV2 assignment

sow: zeomessenger-SOW-31

Actual installed single-store allocator reserved 31 with reserved:true on2026-10-19, after issuer inventory through 30. Delegated issuer zeo-rt-ledger under715; direct Architect split instruction and Root corrected receiving907282aafc2960ab752e857517f47dfa6bdaa9c3. Linked assignment zeo-rt-SOW-736; SAME715 revision11 preserves full55764B revision10 before appending the explicit claim movement. No identity guessed, self-selection, installed ACTIVE assignment or source completion is asserted.

The complete corrected receiving draft below is preserved verbatim as the accepted scope input; its DRAFT/unassigned labels are historical provenance superseded only by this actual identity and link. All technical requirements, owner boundaries, meaningful tests and independent review remain binding. Actual source/base/venue contract is to be frozen, not fabricated from the draft. Every implementation commit and PR description must contain standalone sow: zeomessenger-SOW-31. Work_repo is exactly rodriveracom/zeomessenger; cross-repository contributions use the corresponding covered linked SOW and named receiving maintainer, never a second writer.

31 owns only Messenger source D7 and consumer/script/harness sides of D3/D6/D8, linked to736 Runtime APIs. Existing26 hosting and27 architecture history remain unfinished where applicable. Hetzner placement/cutover work here is preparation and copy rehearsal only; no production flip or unpaused R2-prime is granted.

No code, schema migration, live store read/write, deployment, new key/account/App, native gate or usable consumer acceptance is claimed at issuance. Doctor/lint only validate the documentary filing. Normal independent Council, receiving owner, trusted publication and separately authorized install/consumer acceptance remain.

## Complete exact corrected receiving draft

# DRAFT SOW-B (linked to SOW-A): Messenger client, backup and cutover preparation for store v2

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26 (hosting), zeomessenger-SOW-27 rev 2 (architecture v1, design note v0.10). **Owner: zeomessenger. work_repo: rodriveracom/zeomessenger.** Linked draft: SOW-A (work_repo rodriveracom/zeoruntime, owner zeo-rt). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911 (7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593), kept beside this draft.

## 1. Scope (Messenger repo only; no Runtime source here)
D7 bounded CLI, sync and watchers: `zmsg`, `zmsgd`, `zmsg-remote`, `zmsg-sync` on the bounded calls SOW-A's D2 provides; watchers stop scanning the whole store (replaces PR 54's rationing). D6 (consumer side) the nightly backup script (`zmsg-backup`) adapted to the database and the consumer-side restore drill. D3 (consumer side) the CLI acceptance harness: migration comparison run from the client side on a copy of the real store. D8 placement, cutover and reverse-copy rehearsal: PREPARATION ONLY (scripts, packets, rehearsal on copies); no live flip, no key, account or App, no production host change from this filing.
Out of scope: anything in the relay store (SOW-A), identity and binding (C23), the nodes file, DNS, tailnet policy, the actual Hetzner A/B/BUILD0/install/cutover inputs and their operator decisions (separate: BUILD0 v0.11, install packets, R2-prime paused).

## 2. Cross-dependencies, stated
D7 waits for SOW-A's D2 (bounded queries) and the agreed schema/operation/cursor/auth contract; the harness needs SOW-A's D3 migration API and a copy of the real store; the restore drill needs SOW-A's D6. SOW-B changes no Runtime source and does not own, write or control the store. A coherent change touching both repositories uses the standing coordinated contribution path under each actual single-repository linked SOW, named maintainer/exclusive paths and independent review. No third SOW or extra Architect permission is required merely because it spans two repos; uncovered scope, new identity/key/account/App or actual authority changes require their specific decision and coverage.

## 3. Acceptance (each a test written before the code)
1. Idle check from the client: `overview`, `sync`, `pending` return within the same bound for 10, 10,000 and 1,000,000 stored messages and read no body (SOW-A's counter asserts it; the harness asserts the client never falls back to a full listing).
2. Old ids from the client: `read`, `show`, `reply` (parent lookup) and `thread` work for an id from before the migration, on the copy.
3. Restore drill run from the client side: restore to a second location; `zmsg whoami` and a send/reply/ack round trip work; pre-restore cursors are refused with `reset_required`; a lost operation is `op_unknown_after_restore` and is never resent.
4. Watchers: with 21 mapped seats waiting, the wait-loop process group's CPU is measured before and after, separately from other load (the Architect's measure); a real message to one Claude seat and one Codex seat is noticed and answered.
5. Reverse-copy rehearsal on copies only: the old host set read-only before the new one accepts writes; a send in flight at the flip is confirmed once or reconciled; no duplicate.
6. Nothing in the filing changes a running service; every installed change goes through the signed build and its own review.

## 4. Order (Root's, with SOW-A)
Agreed contract -> bounded queries and fixtures (SOW-A) -> harness and migration rehearsal on a copy (both) -> exact-id compatibility from the client -> client cutover acceptance -> separately authorized install and production boundary.

## 5. Review, receiving owner, limits
Receiving owner: Architect (SOW, merge, deployment boundary). Maintainer of the Runtime side: zeo-rt. Independent review: council. Preserve: Ledger attribution receipt chain, `messagelog/` ownership, the C23 auth and restore prerequisites, immutable originals. Not claimed: nothing exists yet; no interface agreed with Root beyond Root's receiving partition (msg-zeo-rt-rt715-storev2-exact-two-repo-split-receiving-20261019).

## 6. Root interface acceptance constraints

Preserve distinct server-issued page versus sync cursors bound to verified seat/assignment generation, epoch, query/filter/scope and committed position. Client sync durably commits each event plus cursor atomically and includes ack/edit/action events; fetching cannot acknowledge or complete obligations. No fallback to full-history listings, caller-typed verified identity or a new cursor signer. Initial fixtures are synthetic; actual-store rehearsal uses an explicitly scoped immutable owner-provided supported export, not direct live/private session/corpus access. Operation results/conflicts/expiry and restore unknowns are typed and never auto-resent; no invented retention/credential/epoch mechanism. Restore/identity prerequisites are integrated with Runtime/Seats under the actual adopted contract. Focused/full exact-head required gates, retained failures, Council review, trusted publication and separately approved install/reconnect acceptance remain mandatory.

Original split author: zeomessenger; v2 coordinated receiving amendment: zeo-rt. Actual work_repo remains ONLY rodriveracom/zeomessenger; both original drafts and original unsplit7831B retained.
