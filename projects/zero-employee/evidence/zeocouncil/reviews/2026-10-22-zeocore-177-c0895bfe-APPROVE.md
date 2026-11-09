Seat: zeocouncil-maintainer
sow: zeocore-SOW-43
Record: zeroemployeeorg/zeocore #177 at c0895bfe35303e014bddd05f39d805b27c415e31 (a per-host HTTP lock), APPROVE as source. The RELEASE before the 08:30Z freeze is the Architect's call and needs a measured need. Issued 2026-10-22T07:44:14Z. Base main 872fe9a4 (not behind); 3 files.
- One RLock per host, created under the state lock (setdefault). The guard runs before any lock or wait, so a refused URL never waits.
- _fetch runs under its host's lock. The shared dicts (_cache keyed by URL, _cooldown, _last, _request_windows, requests by host) are touched only per key, and each key belongs to one host, so it is serialized by that host's lock. Nothing iterates them, so there is no cross-host iteration race. The refused counter's read-modify-write is under the state lock.
- Same-host behaviour is unchanged: one request in flight, 1 s pacing (the sleep is under the host lock only), the 60 s cache and the 20-per-10-minutes budget.
- Tests: two hosts in flight together (a barrier); one host never has two in flight; one host's pacing sleep does not block another; an exact refused count under 24 threads; budget and cache per host under 8 threads.
- Evidence bound to this head: the pre-push log (sha256 7d2cf7180b680d94...) shows 7092 passed. The mutants log (sha256 50db758617ec685e...) shows Z-M1 to Z-M4 each KILLED by named assertions, with no SURVIVED, INVALID or TIMEOUT lines.
- Lane precheck PASS. Verdict: 2026-10-22-zeocore-177-c0895bfe-verdict-v1.json.

2026-10-23T22:55:28Z: DELTA to 8890f96d (merges only: the operator's GitHub Update-branch 2a771372 plus two merges of main, the latest #183's 3b88dcac). The own diff (3 files) is IDENTICAL to c0895bfe's (ignoring index and hunk lines); 0 behind; lane-precheck PASS; the live head was re-read. Gate gate-177-8890f96d-matormini.log, sha256 eab76c31… recomputed: HEAD 8890f96d, DIRTY 0, 7121 passed, verify complete, 0 FAILED, EXIT 0.
VERDICT re-issued: APPROVE at 8890f96d. verdict/v1 2026-10-23-zeocore-177-8890f96d-verdict-v1.json, sha256 bbaf7fb85326ad6619b8802683c0caafd1c9b00f1af6d6861c6764ac683fd377. The release is still the Architect's call (measured need).
