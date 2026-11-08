sow: zeoconnect SOW 02 (multi-org); multi-connections design rev a, M1
# Interim zeocouncil review: zeoconnect #122 (M1, several accounts per service) at d5aa77df195caaa3f0358a807c87eafed9b6e29f, stacked on #121 at 16245e6a: APPROVE, CONDITIONAL on MEDIUM-1 (fix it in the rebase, or the Architect accepts the full limit in writing). 4 LOW, test gaps.
A static review from the zeocouncil development seat. A review subagent did the first pass, and I re-verified its MEDIUM and the key facts myself. No Python was run.

Evidence:
- The bundle ffb0be75… matches SHA256SUMS-122. The live PR is open at d5aa77df.
- 16245e6a..d5aa77df is TWO commits, not three: fa2bbf95 (the code, 15 files) and d5aa77df (the two receipts only).
- Migrations: 20261013200000_pins_per_account.sql 5792ce83…, 20261013210000_connection_events.sql 423dd418….
- verify-122.log 4a6891fc… shows 1648 passed and 217 skipped (the PostgreSQL tests skipped there; the log doesn't name its commit).
- The venue is /Volumes/ZeoWork/zeoconnect/builds/venue-m1/venue-result-run1.json, 5bde78c1…: source fa2bbf95 (the same migration and test bytes as the head), 43/43 applied, custody exit 0, 216 PostgreSQL tests passed.

MEDIUM-1, the audit's "who" is wider than declared (connection_events.sql:86-89):
- The trigger takes zeoconnect.change_actor, else session_user.
- In app/, only memberships.py:172 and names/registry.py:153 set CHANGE_ACTOR. Neither the intake activation nor any connection path does.
- broker_begin_move has p_actor (pins_per_account.sql:34, stored at :205) but never sets change_actor.
- So in M1 every connection event names a database role, not only WEB revoke and label as declared. That includes the owner-confirmed intake connect and both move steps, and no intake_id or move_id is recorded to join back to the person.
- "Who connected the second HubSpot account?" gets the answer zeoconnect_broker. That is the audit my Q3 merged into M1.
- Fix: `set_config('zeoconnect.change_actor', <person>, true)` in the intake activation transaction (the confirming owner) and inside begin/complete/abort move (from p_actor), plus a test for each. Alternatively, the Architect accepts in writing that M1's audit records only the database role until M2.

LOW:
2. The actor is self-asserted. Any role that can update connections can set the GUC to any name. database_user (forced from session_user, :62-76) is the fact, and actor is a claim. Say so in the README or AGENTS.md, and add a test. A control character in actor fails the CHECK and aborts the caller's change. That fails closed and is a nuisance only.
3. jsonb_array_length (:130-133) raises if granted_scopes is JSON null or an object, which blocks updates to that row. Only hand SQL can produce that, and it fails closed. Use jsonb_typeof guards.
4. processor.py:584-586: under an env pin, the refusal lists the DB-pinned names rather than the configured account. That's misleading copy.
5. connections.html:49/:55: Reconnect and "Connect another" are the same link, /connections/new/{provider}, so Reconnect isn't tied to its card's account. Confirm-first still holds, so this is UX only.
6. Missing tests: a confirmed row for another account under an env pin (processor.py:409); events written by move begin/complete/abort; actor forgery through the GUC; concurrent intakes for two accounts (the lock is unchanged per (org, provider), so the risk is low).

What checked out:
- Only begin and complete moves are replaced; abort is unchanged and already per account. Both restate security definer and search_path = '' with the same signatures, so the owner and ACL carry over. Only the pin logic changed:
  - begin: the source must hold the moved account's pin if it holds any, target_pinned_elsewhere is removed, and the conflict key has three columns;
  - complete: an exists check on the account's pin.
- A target with a live connection for the same account is still refused, and I found no path around the pin. The env pin stays exclusive (moves.py:325, processor.py:409).
- The pin PK change is a superset, so it is safe on existing rows. The pin lock is still held across check plus insert. Confirm-first holds for every new account.
- connection_events has forced RLS, all access revoked from public, anon, authenticated, service_role, web and broker (only the migrator can select), UPDATE, DELETE and TRUNCATE refused by triggers, search_path pinned, and no label text, key or reference in the detail.
- Inserts rely on postgres having BYPASSRLS in production, as the receipt's read-only check states. I couldn't verify whether the venue's runs exercised that as a non-superuser.
- WEB: autoescaped titles, and "Connect another" is enforced owner-only on the server (browser.py:1013 returns 403 not_owner).

Merge conditions:
- #122's GitHub base is main, and it contains #121's commits, including the "(simulating …)" merges. It must not merge before #121.
- After #121's rebase, #122 is rebased onto it and gets a fast exact verdict. Old approvals don't transfer.
