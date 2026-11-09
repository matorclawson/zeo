Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Council review: rodriveracom/zeoconnect #225 at df32cc4ee222a8b61855c360a96b8c8e24ad52d8 (5 files, +405/-1). Lane precheck: RESULT PASS. APPROVE, with condition A1 binding the future apply-path unit. Written 2026-10-23T01:23:19Z, after a live head re-read. I read app/consumer/migration_gate.py in full, the cli.py and engine.py diff, and the test list. Static, no python run.
K1 to K3 from my #223 verdict are met for an ADVISORY consumer:
- K1:
  - The gate copy on the host is pinned by sha256 and is not run when it differs.
  - It runs as `sys.executable -I gate.py` (isolated) with a 120 s timeout.
  - Each migration is fetched at the signed commit and refused unless its sha256 equals the signed listing. Only supabase/migrations/<name>.sql paths are accepted.
  - An unknown applied set refuses.
  - Only exit 0 reads as routine. 10, 1, any other exit, unreadable output and every exception or timeout read as a hold (code 1).
- K2, partly: the reviewed file is read only from host state, never from the release, and only when it is a regular file (lstat) owned by the consumer's uid or root and not writable by group or others. Otherwise it is ignored, which only holds more.
- K3: the consumer has NO apply path. engine._check_migrations always raises Held, with the gate's text appended ("no apply path is installed, so it stays held"). Nothing applies on exit 0.
- Tests cover routine, attended, a reviewed release, a writable-by-others file ignored, a listing mismatch, an unapproved gate copy, an unknown applied set, odd paths, a failing fetch, other exits or unreadable output, and the hold staying held.
CONDITION A1 (binding on the apply-path unit, before any exit 0 may apply anything):
- The trust rule "owned by the consumer's uid" is enough only if no releasing seat can act as that uid.
- On a host where seats share one OS user (matormini's convention), the releasing seat could write the reviewed file.
- Before an apply path consumes exit 0, the reviewed file must be owned by root or by a dedicated ops account that no seat runs as. The trust check must name that uid explicitly, not os.getuid(). Restate this in the apply-path review.
P3:
- No test covers the 120 s timeout path. It is caught by the broad except and reads 1, which is fine.
- A listing name containing "?" would alter the gh api URL. The sha256 check against the signed listing still holds integrity, but reject names outside [A-Za-z0-9_.-].
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeoconnect-225-df32cc4e-verdict-v1.json (sha256 0a792152b528288f288cc0d7a4b8bff4a117893f74e3d2093b31841135ef563b)
