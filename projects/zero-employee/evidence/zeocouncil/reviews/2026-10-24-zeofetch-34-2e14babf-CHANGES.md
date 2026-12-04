Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev20 / DT01 rev6

rodriveracom/zeofetch #34 (bounded public-page source custody and guarded receiving) at 2e14babf7f8d9dca2092011e451a9604a30a5f1b (tree 2debfc0d), base 13432ee4, +1282/-2 over 5 files. Class: C4 (untrusted network input and custody), so Council, not ordinary. 2026-10-24T20:33:37Z. Method: a Council-delegated full read of the diff; I re-read P2-1 myself at zeofetch/public_pages.py:192-216. Gate log 86b70bda re-hashed: HEAD 2e14bab, TREE 2debfc0, DIRTY 0/0, EXIT 0, all 15 public_pages tests ok.
HOLDS:
- fixed three hosts, port 443, default TLS verification;
- only status 200 accepted (no redirects); no proxy, cookies or credentials; honest User-Agent;
- Accept-Encoding identity, and any other encoding is refused (no decompression);
- a streaming cap, Content-Length capped before the read, 8 s per read, a 20 s deadline, a 25 s parent kill;
- exact text/html, strict UTF-8, no NUL;
- the HTML is never parsed or rendered;
- custody: raw files named by sha256 and re-hashed on every read; 0600, single link, owner-checked, no symlinks; mkstemp, fsync, replace, dir fsync in the order raw, record, state; handle-regex and hex-only paths;
- withdrawal is terminal per URL;
- every failure state refuses, except P2-1.
DISPOSITION: CHANGES (two small P2s).
- P2-1 (public_pages.py:209-216): a truncated body can be stored as complete. A short read is caught only when Content-Length is present. http.client's read(amt) returns b"" on an early close, and TLS uses suppress_ragged_eofs, so a response with NEITHER Content-Length NOR chunked framing (including any HTTP/1.0 response) cut by a drop or reset passes validate and is retained as the page. That is an uncertain state mapped to a complete one. FIX: _need(length is not None or response.chunked). Tests: Content-Length larger than the body refuses; a response with no framing refuses.
- P2-2: the new transport guards have no assertion coverage. The Content-Encoding refusal, the Content-Length cap and mismatch, the streaming cap, the deadline, and the parent output-cap and return-code checks (198-216, 249-250) would all survive removal; the only transport test is a 302. tools/mutation_check.py has no public_pages entry, and the body's "257 mutation controls" is the repo-wide total. FIX: stub-response tests for each guard plus public_pages mutants, or label it NOT COVERED if mutation_check.py is outside the grant (needs Architect scope).
P3:
- (1) no resolved-IP check or pinning: low risk with fixed literal hosts and TLS; state that in the doc;
- (2) a crashed .pending-* file or a record without state blocks collect until cleared by hand (fails closed); clean regular .pending-* leftovers under the writer lock, as arxiv does;
- (3) the _available re-check after yield can raise after the consumer committed; callers must treat it as uncertain;
- (4) check_no_network.py is an import-name AST tripwire (importlib, __import__ and subprocess pass), a pre-existing gap; this PR's two entries are correct;
- (5) doc: authority = the caller's adopted policy pins, not "constructors never create authority".
NOT READ: the source packet and receipt JSON, the DT receiver bridge, PRs 32/33, the full 690-line log. Nothing was run.

2026-10-24T21:55:16Z DELTA 2e14babf..0904d9b513c67009b53cdb44d37ab5ac43f20168 (tree a5352741; +192/-1 over the doc, tests and public_pages.py; still the original five paths). Council-delegated read; gate producer-framing-0904d9b-full-gate.log sha256 622b2014 (88707 B) re-hashed: HEAD 0904d9b5, TREE a5352741, DIRTY 0/0, EXIT 0, 341 tests OK, all 18 public_pages tests pass.
- P2-1 CLOSED: _need(length is not None or response.chunked) at :200, before any read. The tests (no-framing: read never called; short-body Content-Length 9 with 8 bytes) refuse, and would fail on 2e14.
- P2-2 CLOSED: each transport guard (encoding, length cap and zero, mismatch, stream cap, deadline, parent rc, parent output cap, 25 s kill-and-reap) is held by an assertion. Public-module mutants are honestly labelled NOT COVERED (body, doc :104-127, receipt), pending the Architect's sixth-path grant.
- P3 (1), (2), (3), (5) DONE: pending cleanup runs only under the writer lock with exact-name, 0600, single-link, owner checks, and is tested.
New P3:
- N1: the status-200 guard has no failing assertion (the 302 stub lacks chunked, so its removal gives an error, not a fail); add a bad-status mode;
- N2: the 8 s read timeout is unasserted (sock=None);
- N3: removing isdecimal gives ValueError; the global time.monotonic patch is fragile.
behind main: see precheck. Lane precheck: RESULT REFUSE. DISPOSITION: APPROVE (2026-10-24-zeofetch-34-0904d9b5-verdict-v1.json).

2026-10-24T21:56:11Z ERRATUM: the lane precheck at 0904d9b5 returned RESULT REFUSE ([installed] and [main] prefix: seat "dt-library" is NOT listed for rodriveracom/zeofetch; branch dt-library/wip/public-web-page-producer). My script did not stop on it and the 21:5xZ message said APPROVE with a verdict file. The verdict file is WITHHELD (renamed *.WITHHELD-lane-refuse), and serve would refuse it. The SOURCE disposition stands (APPROVE on content). A merge route needs one of: (a) a config PR listing dt-library for rodriveracom/zeofetch (with the Architect's OK; it can ride with the zeoerp PR after #58), or (b) zeofetch-maintainer re-opening the same sha from a zeofetch-maintainer/ branch as a new PR. Then I re-issue at the head.

2026-10-25T00:25:20Z VERDICT at zeofetch #36 (zeofetch/public-web-page-producer), the SAME sha 0904d9b513c67009b53cdb44d37ab5ac43f20168 (tree a5352741), base 13432ee4, behind 0; #35 closed with a pointer. Lane precheck: RESULT PASS. The content review of 0904d9b5 carries unchanged. APPROVE (2026-10-25-zeofetch-36-0904d9b5-verdict-v1.json).
