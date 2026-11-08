# DRAFT SOW-B (linked to SOW-A): Messenger client, backup and cutover preparation for store v2

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26 (hosting), zeomessenger-SOW-27 rev 2 (architecture v1, design note v0.10). **Owner: zeomessenger. work_repo: rodriveracom/zeomessenger.** Linked draft: SOW-A (work_repo rodriveracom/zeoruntime, owner zeo-rt). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911 (7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593), kept beside this draft.

## 1. Scope (Messenger repo only; no Runtime source here)
D7 bounded CLI, sync and watchers: `zmsg`, `zmsgd`, `zmsg-remote`, `zmsg-sync` on the bounded calls SOW-A's D2 provides; watchers stop scanning the whole store (replaces PR 54's rationing). D6 (consumer side) the nightly backup script (`zmsg-backup`) adapted to the database and the consumer-side restore drill. D3 (consumer side) the CLI acceptance harness: migration comparison run from the client side on a copy of the real store. D8 placement, cutover and reverse-copy rehearsal: PREPARATION ONLY (scripts, packets, rehearsal on copies); no live flip, no key, account or App, no production host change from this filing.
Out of scope: anything in the relay store (SOW-A), identity and binding (C23), the nodes file, DNS, tailnet policy, the actual Hetzner A/B/BUILD0/install/cutover inputs and their operator decisions (separate: BUILD0 v0.11, install packets, R2-prime paused).

## 2. Cross-dependencies, stated
D7 waits for SOW-A's D2 (bounded queries) and the agreed schema/operation/cursor/auth contract; the harness needs SOW-A's D3 migration API and a copy of the real store; the restore drill needs SOW-A's D6. SOW-B changes no Runtime source and does not own, write or control the store. Any change that would touch both repositories is a third item for the Architect.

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
