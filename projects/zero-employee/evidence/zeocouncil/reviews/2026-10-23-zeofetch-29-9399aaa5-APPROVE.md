Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #29 at 9399aaa564d346e381514ec3767f40800ba983e3 (3 ahead of main, 0 behind; 10 files). Lane precheck PASS. Live head re-read 2026-10-23T04:19:36Z. APPROVE. aed8d654 was withdrawn by zeofetch's own correction and was NOT reviewed for disposition. I read the source diffs (browser_intake.py, capture.mjs, check_no_network.py, the manifest) and the mutant and test names myself. Static; no python run. The owner's gate log at the earlier head (aed8d654) is theirs, and no gate log was cited for 9399aaa5 in the relay I read.
L1 (from #25, 2b6c5d95): SATISFIED.
- Clock: the CaptureLedger constructor takes clock (default datetime.now(UTC)). Every per-call `now` is removed (start, reserve, record_received, finish). _control refuses a non-datetime or naive value and keeps the regression check. A test covers constructor-only use and a midnight that gives exactly one new day.
- Mutants exist for every guard I named: reservation reuse, clock regression, the delivery deadline, batch reuse (which now also has a test), device rebind, the private root, the symlink, aware time, and the JS guards (gesture, list binding, closed fields, reservation, held receipt, post-reserve visibility, failure latch, stop write). The JS mutants count as killed only on ERR_ASSERTION.
- No-network gate: check_no_network.py now scans browser/*.mjs. Comments are stripped and literals kept, so a match inside a string is flagged too (conservative). It refuses fetch, WebSocket, XHR, EventSource, WebTransport, importScripts, sendBeacon, require, eval, Function and chrome.runtime connect/sendMessage, any non-local or dynamic import, and any module other than ./x.mjs (plus three node:* modules in tests).
P3s from #25:
- Setup is one transaction: RESOLVED. The schema runs statement by statement inside BEGIN IMMEDIATE, and a device mismatch rolls back (tested).
- Rollover: RESOLVED (tested).
- Manifest: the title now says OFF, which resolves the title half. The unused activeTab, scripting and storage permissions remain, as a P3 the owner states.
- Swallowed stop write: RESOLVED. The controller latches stopUnconfirmed before cleanup and throws CaptureStopUnconfirmed when either stop write fails, and every later click refuses.
zeofetch's own amendment findings:
- ZF25-VISIBILITY-F1 is closed by `await check(listId)` between reserve and extract.
- ZF25-STOP-F2 is closed because cleanup now runs for every failure, including an unreadable initial isStopped.
New:
- A batches tombstone table makes batch ids unreusable even for empty batches; existing ids are backfilled from attempts and control.
- recover_quiesced_batch is an owner-only API: it clears only the active batch binding, after an exact match, and never resets attempts, fingerprints, tombstones or stop.
P3
- The browser tripwire is lexical, so computed names evade it (globalThis["fe"+"tch"]). The owner labels it a tripwire, not containment; the live slice needs runtime containment such as a CSP or no host permissions.
- The stopUnconfirmed latch is in memory only; the owner states that.
- recover_quiesced_batch's safety rests on quiescence outside the API. Keep it off every browser-reachable surface (stated).
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-29-9399aaa5-verdict-v1.json (sha256 3298faeec8e0854f433f61604a2aea81a1221af44d7c9080590dc1e5886117d8)

GATE ADDENDUM (2026-10-23T04:20:03Z): zeofetch's 9399aaa5 packet arrived after the verdict (msg-zeo-ledger-relay-zeofetch-pr29-9399aaa5-20261023). I verified output.log's sha256 as 13301ff86b32f7f93bb7a70cb66e60f57aba6a61c481aa4ff8697f125ccb31dd, matching the claim; the log shows "Ran 315 tests ... OK". The run was against a development snapshot whose files are SHA-matched to the committed blobs; it was not re-run after the commit (owner states). The verdict stands.
