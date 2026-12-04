Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #166 (ADSB routeset 201) at 30ed1b329e399793177e22e5f92688fa8db41440, APPROVE. Issued 2026-10-22T02:52:21Z. Behind 0, one commit; lane precheck PASS; live head re-read.
Diff read in full:
- http.py: 201 is accepted only when method == POST, host == api.adsb.lol and path == /api/0/routeset. Every other status other than 200 is still refused, and 3xx is still counted. The 201 body goes through the same _decode/_project_json and _destination checks.
- Tests: route_status 200 and 201 both give a valid flight. GET 201/202/204 and POST 202/204/302 are refused, with no cache entry.
- Three named mutants: Created rejected; any 2xx accepted; Created accepted for GET.
Evidence (owner, hashes recomputed):
- routeset201-final-normal-push: command.log head line 30ed1b32, 6960 passed, 9 skipped, verify complete, push of this head; receipt exit 0.
- routeset201-final-mutants: head line 30ed1b32; 21 of 21 KILLED. None of the 22 per-mutant logs has a Traceback, collection error or timeout.
- routeset201-before.log: the 201 case fails by AssertionError (DataError is not None) before the fix.
Council miss noted: my #164 review checked the status rule against the fixtures, not against the producer's live 201. rasa-ops found it with a real callsign.
Next: the release, my wheel-content check, then the #128 pin bump.
