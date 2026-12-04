Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeofetch-SOW-01 rev8

zeofetch PR #14 at EXACT head 9b3d0dc396382aad13098dc06a60af1426e38bd8 (tree 385b0d03, base 42ec584e). Live re-read 11:02Z: OPEN, not draft. lane-precheck: RESULT PASS. Verdict: APPROVE, with one condition on the collector slice. This was a static review by a Council agent. No P0 or P1.
IDENTITY:
- All 11 SHA256SUMS entries are OK.
- The 6 changed files were enumerated with git.
- The packet snapshots equal the head blobs. delta.patch equals git diff base..head, and gate-delta.patch equals the tools/ part of it.
- The base tree 4abcdd6c equals the tree of 981b6f2f (the reviewed PR13).
- The head-bound make-verify.log has head 9b3d0dc at its start and end, a clean tree, 173 tests OK, an unchanged baseline, 113 unique 'KILLED by assertion' lines, and exit 0. Council read this log; it did not re-run it.
SOUND (by reading):
- Lock: flock(LOCK_EX|LOCK_NB) is taken before any read, wait or network call. It is held through connection.close(), and the fd is closed in an outer finally. If the process dies, the kernel releases the lock, so no lock is left stale forever.
- Wait: an unconditional monotonic sleep(3 s). It applies to the first grant, after a restart and after an idle period. Two connections are at least 3 s apart in real time, whatever the wall clock does. The forward-jump repair is confirmed in the diff.
- Journal: mkstemp, then fsync, os.replace and a directory fsync.
- Clock: a backward clock is held before, during and after the call. Corrupt or NaN state holds without resetting.
- HTTP:
  - The host is the literal export.arxiv.org, and the URL is constant text plus two validated ints with a control-character guard, so no CRLF injection is possible.
  - HTTPSConnection uses the default verified context. There is no urllib, so proxy environment variables are never read.
  - http.client follows no redirects, and any status other than 200 raises.
  - Only identity encoding is accepted.
  - Content-Length is checked against the cap before the read, and read(MAX+1) catches an oversize body or a mismatch.
  - There is a 30 s socket timeout. Errors are fixed codes with no upstream text.
- Retry-After is max(300, ...): never zero or negative, with digits bounded.
- Gate: only module http.client is allowed, and only in broker_http.py and arxiv_http.py.
- Mutation runner: a kill counts only with rc 1, plus FAIL and AssertionError, with no ERROR and no network violation. A timeout fails the gate. Each mutant runs in a disposable copy after an unchanged baseline.
CONDITION pacing-root-is-machine-wide (post_deploy, before any live collector):
- DEFAULT_ROOT is Path.home()/.local/state/... (arxiv_pacing.py:22), so the lock is per-HOME, not shared by the machine.
- Two callers with different HOME values each get their own lock and journal, so their connections can overlap with no 3 s gap. Examples: a launchd service and a seat, or an agent with an isolated HOME, which is Council's own standard practice.
- Fix one of three ways: use a fixed absolute machine path; require a validated root and record it in the receipt; or state the same-HOME limit next to the cross-machine sole-writer condition.
P3 (fix in the collector slice):
- (1) There is no overall fetch deadline, because timeout=30 applies to each socket operation. A server sending one byte every 29 s holds the lock indefinitely, and getaddrinfo has no timeout. This fails safe (other callers get single-flight-busy).
- (2) TLS relies on the process-global default HTTPS context. Pass context=ssl.create_default_context() explicitly. Also, ssl is not in the gate's NETWORK_MODULES; that gap predates this PR.
- (3) The charset= parameter and Transfer-Encoding are not checked. The Atom parser enforces UTF-8, so this fails safe.
- (4) In the post-call finally (arxiv_pacing.py:139-144), a PaceHeld or an OSError can replace an in-flight FetchRefused or a successful Response. Pacer filesystem errors, and a RecursionError from deep JSON, surface raw rather than typed. A 5xx with a bad Retry-After loses its retryable class.
- (5) No test covers the URL target guard (:65), the post-wait wall check (:133), the post-call rollback (:142), or the invalid wall clock and invalid monotonic clock (:44, :126). Several tested guards have no mutant: the Content-Length cap, the incomplete-body check, 5xx classification, the holds, the fsyncs, and the host, timeout and encoding literals.
- (6) Retry-After has no upper bound, so cap it before the journal stores it. macOS fsync is not F_FULLFSYNC, which is acceptable here. The existing root's permissions are not checked.
NOT RUN: python3, the tests, make and the mutants. The PASS is taken from the author's head-bound log after Council checked its bindings. No real arXiv request was made.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-14-9b3d0dc3-verdict-v1.json sha256 e8915c09d22611d7d1e8cc1f0a4d7d9bee012fc78d3214b1fe6cccb1e0e5bc65. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-14-9b3d0dc3-conditions-v1.json sha256 3293aae2377a7bcb881c10090163c8acd47fa4da1f7cbd70f02a268c1e520979.
