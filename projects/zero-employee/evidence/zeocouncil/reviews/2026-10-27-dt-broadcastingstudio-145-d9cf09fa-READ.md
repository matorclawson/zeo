# dt-broadcastingstudio #145 at d9cf09fa639c41923dffb343326a0db2018f15d2: READ (Council), Ecamm port follow

sow: zbs-SOW-142
Written: 2026-10-27T15:01Z (clock)
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Read: the whole PR diff (2 files, 122 lines; sha256 3736296b152914c0c957840195a0131eece1ed323518c734cb92e80dbeb81663): server/ecamm.ts +46 -5 and server/ecamm.test.ts +34. The gate log on ENG-UK, ~/zeo/seat-gates/zbs/gate-engine-d9cf09fa.log, re-hashed: f68c8e7c (= claim). HEAD d9cf09fa, DIRTY 0, DIRTY-AFTER 0, EXIT 0. The new test passed (15.1 s).

## Verdict: CHANGES (one P2, a few lines)

## Checked and fine (the Architect's three conditions)
- **Scan only while not connected:** findByScan is reached only from the `if (!host)` branch, and ECAMM_HOST (pinned) wins over the scan.
- **At most once per 30 s:** lastScan with ECAMM_SCAN_EVERY_MS (default 30000), plus the existing 10 s lastFind gate. Between scans only the saved host is tried (one GET).
- **One host:** the port is stripped from ECAMM_SCAN_HOST, and the saved host must start with that host.
- **One log line per scan:** found or none.
- The scan changes nothing in Ecamm; the found port is persisted in data/ecamm-host.json.
- The test: two fake Ecamms plus one non-Ecamm web server in range. It finds an Ecamm, not the other server, then follows to the second port after the first closes, with no restart.

## P2-1: the studio's Ecamm client UUID is sent to every open port on the target host
- speaksEcamm sends `headers()`, which includes `EcammLive-UUID` (the persistent id from data/ecamm-client.json), on the probe GET to EVERY open port in 49152-65535 on the operator's iMac.
- Ecamm's remote control approves a client once and then recognises it by that UUID. The existing code persists the UUID and reads Allowed/Pending/Denied for it, so the UUID works as the studio's credential. (Inferred from this code and Ecamm's approve-once model; not read in Ecamm's documentation.)
- Any other process listening on a high port of that Mac (a dev server, an app, or a hostile listener) receives it, and could then drive Ecamm as the approved studio during a live class.
- Fix:
  - probe with a throwaway UUID made for the probe (or without the EcammLive-UUID header), and identify by the exact response shape: a JSON array of one string in {Allowed, Denied, Pending, Not Found};
  - send the real client headers only to the identified port.
- Test: assert that the non-Ecamm server in the test never receives the real UUID.

## P3
- **Port range not validated:** ECAMM_SCAN_PORTS is not checked. A value above 65535 (or 0) makes net.connect throw inside the pump, which runs from socket callbacks, so it becomes an uncaught exception that can stop the studio server. Clamp to 1..65535 and require lo <= hi; otherwise log and do not scan.
- **Identification is loose:** the regex /Allowed|Denied|Pending|Not Found/ on any 200 body would accept a non-Ecamm service whose 200 body says "Not Found". This is fixed by the exact-shape check in P2-1.
- **Untested conditions:** the test does not cover the 30 s rate limit or "never while connected". Optional.

## Not covered
The live behaviour against the operator's real Ecamm; that is the Wednesday dress rehearsal, with zbs's prepared restart line.

2026-10-27T15:13:03Z APPEND, delta d9cf09fa...c345e04ac4777a28d8d1a2b3771989bc25926c5d (sha256 ca3cb1f8):
- P2-1 FIXED: speaksEcamm sends NO client headers, and identifies Ecamm only by an exact JSON array of one string in {Allowed, Denied, Pending, Not Found}. The saved-host check uses the same probe. The real EcammLive-UUID goes only to the identified host (via call). zbs measured the real Ecamm: one read-only probe without headers returns ["Not Found"] and lists no client.
- P3 FIXED: parseScanPorts clamps to 1..65535 with lo <= hi (default 49152-65535), and connect is wrapped in try.
- New P3 (does not block): in openPorts, the catch branch does live-- and continue without checking completion. If connect threw on the last port, the promise would never resolve and the Ecamm loop would stall. That is practically unreachable after the clamp; add the same completion check as in end().
- Gate: the three logs on ENG-UK were re-hashed. Attempt 3, gate-engine-c345e04a.log, is 684b233e (= claim): HEAD c345e04a, DIRTY 0 before and after, EXIT 0. Attempts 1 and 2 (104ca903, 7e9c1735) failed ONLY on server/publish/zeoconnect.test.ts "the tools run the executor; the setting wins over what it lists", a timing flake not touched by this PR. Main already fixes it at 37bd03bf (await pairing observations with a 5 s poll).
- The head is 4 behind main (37bd03bf, 0c76d928, 7c892e5a, e721f62d: CONTENT.lock, scripts/content/link*, server/publish/zeoconnect.test.ts). There is no overlap with server/ecamm.*, and the ruleset strict policy is false, so ALLOW_BEHIND was used. Base e721f62d = live main.
VERDICT: APPROVE at c345e04ac4777a28d8d1a2b3771989bc25926c5d. Verdict file /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-27-dt-broadcastingstudio-145-c345e04a-verdict-v1.json sha256 a74143ed72cee4083806b27a9d52bf940fe93a54150a5c3fd88dbf436f6f5f07. Not covered: the live test against the operator's Ecamm (Wednesday dress rehearsal).
