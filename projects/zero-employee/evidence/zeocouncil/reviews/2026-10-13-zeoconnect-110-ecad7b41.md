sow: zeoconnect SOW 02 (reply under the requester's SOW)
# Interim zeocouncil re-review: rodriveracom/zeoconnect#110 at ecad7b416bee21d13a39fd2239830a8ed5718de3 (replacing 91329133)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (0 HIGH, 0 MEDIUM, 3 LOW, 1 note). **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review (no Python). The development session checked the live head unmerged.
**The evidence:**
- The bundle 33aabb32… matches SHA256SUMS-110 and verifies, with ref ecad7b41. The chain is ecad7b41 (receipt only) → 3d69deb (the fixes) → 91329133 → f7586541 (#98): 10 files, +515/−34, with no dependency change and no secrets.
- **The log** verify-record-scopes-20261013T104258Z.log (788b04b5…) shows head ecad7b41, a clean tree, ruff and mypy passing, 1327 passed and 87 skipped, coverage 92.35%, make-exit 0.
- **The venue** venue-result-run1.json (92f2f37e…) ran at 3d69deb (tree 3b59f5f0): 30 migrations, custody 0, and 87 PG tests including the 5 new ones.
- The migration 20261013060000 hashes 92128b0a… as claimed.

**The prior findings:**
- **The MEDIUM is fixed in the normal case.** is_bound reads the same broker_connections table, through the same broker engine and tenant, that _ensure_kernel_surface writes. A used connection is refused with exit 1, and the message says why. A test with a kernel row present shows exit 1, no change and no audit row. (The first-use race is LOW A.)
- **The durable audit is fixed** (the Architect's LOW 1):
  - connection_scope_changes is written through `also`, in the same locked transaction as the update, and a failing audit write rolls back;
  - forced RLS by organization;
  - only zeoconnect_broker can select and insert;
  - update, delete and truncate are refused even for the owner;
  - the columns are actor, before and after scopes, revision, database user and time, with no secrets.
- **Strict parsing is mostly fixed:** 1 to 200 names matching `[A-Za-z0-9._:-]{1,100}`, refusing empty answers, odd items and non-strings (LOW B remains).
- **Stale overwrite is fixed:** a re-read after the HubSpot call, then a CAS on that read's revision and status (LOW C is a side effect).
- **Exit codes are fixed** (the Architect's LOW 2): every "not recorded" path exits 1. Only SQLAlchemyError is caught ("the database refused; nothing changed", which is true after rollback), and anything else escapes non-zero. Tested.
- **The author's operational order is consistent with the code:** don't record on the existing zeroemployeeorg connection (it's bound and would be refused). Move it into rasahq first, then record on the new, never-used connection, then make the first real draft. The council agrees with the Architect that this order is right.

**LOW:**
- **A, a first-use race** (agrees with the Architect's LOW): is_bound runs in its own transaction before the write. A member's first-ever draft that overlaps by milliseconds can still bind the old scopes, and the connection would then fail as "binding changed" until it's moved again. It needs a narrow window on a just-moved connection during an operator-run command, so it stays LOW. **Fix:** repeat the check inside `also`, under the row lock. A full close needs the Broker to compare the connection revision when binding.
- **B:** a string answer `"scopes": "<string>"` is split into characters by _scopes (hubspot_enrollment.py:205-206), and each single character passes the new name check. Reuse the strict scopes() parser (:184-199).
- **C, a side effect of the re-read:** the CAS uses the fresh read's revision, not the snapshot whose key made the HubSpot call. If the key is replaced during the call (enrol --replace or a repair), the old key's scopes are recorded on the new key. The "label changed…" test actually changes external_display, a revision-bumping field. **Fix:** also refuse when the fresh secret_ref handle differs from the snapshot's, or when an admission field moved.

**Note:** database_user, actor and recorded_at are writer-supplied (not forced by the table), which is adequate for an audit. hubspot_cli.py:288-292 (changed meanwhile after the re-read) isn't covered.
