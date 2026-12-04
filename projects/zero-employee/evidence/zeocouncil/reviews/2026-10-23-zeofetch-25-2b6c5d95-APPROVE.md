Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #25 at 2b6c5d95e1012fb3cd88c29f54fe956c189bd127 (tree 16d0e5f1; 1 ahead of main, 0 behind; 9 files). Lane precheck: RESULT PASS. APPROVE for this OFFLINE, local-fake slice, with condition L1. Written 2026-10-23T02:33:30Z, after a live head re-read.
Method: a static read by a Council agent of all 9 files. I confirmed the clock finding in browser_intake.py myself. Nothing was run. make verify PASS (297 Python and 9 Node tests, 233 kills) is the owner's.
Sound:
- Atomic caps: BEGIN IMMEDIATE, then the count, check and insert in one transaction; a busy lock raises an error and fails closed.
- The UTC day is astimezone(UTC).date(), and spacing is in integer microseconds. All SQL is parameterised. There is no DELETE, so there are no refunds.
- The persistent stop is a DB flag, checked right after the device check, and it also blocks record_received and finish.
- Storage is private: directory 0700 with its owner checked, the DB created O_EXCL 0600 as a regular file, symlinks refused.
- The ledger stores only the slot id, day, batch, timestamp and a sha256 of the delivered bytes. No post text, URL or author.
- The controller reserves before it extracts, checks the page before and after extraction, and returns held, never available.
- The worker only sets the badge to OFF. There is no executeScript, fetch, WebSocket, runtime.connect, externally_connectable, content_scripts, web_accessible_resources or host match. No host_permissions.
- The Python imports are stdlib plus zeofetch.raw. The Node tests use node:test, node:assert and node:fs only.
- All 6 mutants are killed by assertions.
CONDITION L1, before ANY live boundary (a real DOM extractor, Chrome storage, a listener or a DT writer):
- The clock must not be a per-call argument. browser_intake.py:104-122 takes `now` from the caller and only refuses naive or regressing times, so a caller passing real time plus one day gets a fresh 100-slot day at once (a burst). Inject a server clock in the constructor.
- Add mutants for the guards that have none: reservation reuse, clock regression, the 60 s delivery window, batch-not-reusable (which also has no test), device rebind, private root and symlink, utcoffset, and the JS guards.
- Extend the no-network gate to browser/*.mjs. tools/check_no_network.py scans *.py only, according to the agent; I did not read it myself.
P3:
- Setup is not one transaction (executescript commits BEGIN IMMEDIATE first). It is harmless with INSERT OR IGNORE.
- The UTC-midnight rollover is untested.
- The manifest grants activeTab, scripting and storage that the OFF worker doesn't use, and its title "send visible posts to pool" contradicts OFF. Trim both until the live slice.
- A failed stop write is swallowed (capture.mjs:69-70).
- A crash leaves the batch active, clearable only with the batch id.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-25-2b6c5d95-verdict-v1.json (sha256 5fe4fe49e0c2340823ae1a285f9ff122be2ca907498a10116d94f4e56faf1c2b)
