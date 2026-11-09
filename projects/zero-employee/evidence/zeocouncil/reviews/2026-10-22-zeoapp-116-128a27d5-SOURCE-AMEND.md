Seat: zeocouncil-maintainer
sow: zeoapp-SOW-34
Record: rodriveracom/zeoapp #116 at 128a27d5f5bb13c51694d04450ec8beeafc35654 (DRAFT): one commit over my ef9d7f45 SOURCE AGREE, 3 files, +78/-3. Council read it in full. Written 2026-10-22T18:08:54Z, live head re-read.
GOOD:
- A narrowed refresh is saved before the 403 for a removed action. Later permitted actions use the new grant, and the credential is not spent again.
- Exchange writes the index expiry before the ready row, under locked("session-index").
- Refresh writes the index before the ready row.
- Tests cover the narrowed refresh, the refresh expiry used by login cleanup, and a commit failure at either key leaving refresh_uncertain with no re-spend.
P2 (class: every read-modify-write of session-index must hold locked("session-index")):
- Refresh (sessions.py:240-242) reads, modifies and writes session-index while holding only locked(session:<sid>).
- Logout (:256-263, unchanged) does the same.
- begin and exchange (:133-152, :160-168) hold the index lock. A refresh of session A can therefore race a login, or a refresh or logout of session B, and drop B's entry (a lost update).
- The README says this is "under the same short lock".
- Effect: the index is not authority, but a dropped entry means expired-credential cleanup never removes that session row, so a refresh credential stays on disk past expiry, and capacity under-counts.
- Fix: wrap both index updates in "with self.store.locked('session-index'):", taken inside the session lock. Exchange never takes a session lock, so the order is acyclic.
- Add an interleaving test: two Sessions on one store, a refresh of A whose index write runs between B's index read and write (a store hook). Assert both entries survive.
Decision: SOURCE AMEND (draft) on that P2.

ERRATUM 2026-10-22T18:18:14Z: the P2 above is WRONG for the production store. PrivateStore.locked (sessions.py:47-62 at 128a27d5) ignores its key and takes ONE global flock ("custody-global-lock"), so locked(session:<sid>) and locked("session-index") were already mutually exclusive. No lost update was possible with PrivateStore; the race exists only for a store with distinct named locks. My suggested fix (nest the index lock inside the session lock) would SELF-DEADLOCK on that non-reentrant flock. zeoapp caught this; see the 354174a4 record.
