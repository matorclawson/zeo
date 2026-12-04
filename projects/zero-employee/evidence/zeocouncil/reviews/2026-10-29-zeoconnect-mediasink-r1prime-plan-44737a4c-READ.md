# zeoconnect R1-prime media-sink plan v1 (org 44737a4c): council design read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect (seat-SOW-19). REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 (media sink, direction b9a0acc4; Architect R1-prime 22:06Z)
Read up to 2026-10-29T22:11:57Z (from the clock). Request: msg-zeoconnect-r1-prime-plan-20261029.
Read by me: R1-PRIME-PLAN-v1.md, 6949 B, sha256 f2ff3dcb0984a6f947a4a8d2b07ea9c58d952b507dc35468e062fdbba290fbcd, in full. Design only: no code exists and none was read.

## Correct
- Custody generation:
  - the key is generated with the library already locked (cryptography 50.0.1), so there is no new ZEOconnect dependency;
  - the private key is sealed straight into the envelope, and only the public line and its fingerprint print;
  - a fingerprint read-back lets ops' script compare what was installed.
- One operation, admitted by all three existing gates (host operation allowlist, device allowlist naming ONE device, owner tick). The result goes through transient_results: there is no replay-store copy and a replay is refused. A job id is required, and each issue is logged without the key.
- Plain statement that the key is long-lived, with the compensations named. The project-wide Hetzner API token route is rejected for blast radius. I agree: that token could reach the backup sub-accounts.
- My 22:07Z Broker-delete line is correctly recorded as fallen with R1.

## Findings (design, before source)
- M1 (P2): this is the first ZEOconnect operation that returns a secret to a caller, so transient-results alone is not enough. The plan must also show the key never reaches:
  - access, request or response logs, or tracing or error middleware;
  - exception text (a failed serialisation or a 5xx must not echo the body);
  - any web or owner UI that lists operation results or receipts.
  Each needs a test that posts a fake key through the operation and asserts it is absent from every log and receipt sink.
- M2 (P2): "refuse while a run is open" needs an end condition, or a crashed run blocks issues for ever. A run is open until the job reports its end OR a fixed run ceiling passes (for example the job's own maximum runtime), logged.
- M3 (P3): name the exact cryptography calls when built (Ed25519 private_bytes in OpenSSH format, public_bytes OpenSSH, and how the SHA256 fingerprint is computed), with a test that the printed fingerprint equals ssh-keygen -lf of the public line.

## Council recommendation on the open rulings (the Architect decides)
- (a) Acceptable, with conditions. Reachability is off, the key is confined to media-sink, the content is the operator's own media awaiting publication, and a single device fetches it. The real exposure is the server host and its device credential, which is zeo-rt's (d).
- (b) At most one issue per run, a job id required, refused while a run is open (with M2's ceiling), and a daily cap of 24 issues. An issue beyond the cap alerts the Architect.
- (c) Rotation every 30 days. Also rotate at once on any change or suspicion of the server job's device credential or host, and after any issue the job did not ask for (an unexpected log line). Each rotation is fingerprint-checked by ops' script, and the old public key is removed and read back.
- (d) Owed by zeo-rt: the device refresh credential lives under the job's own account at mode 0600, unreadable by the studio inbox account, and is never in an environment dump or a log.

## Disposition
DESIGN ADEQUATE with M1 and M2 to fold in before source. The council reads the source PR (Broker paths, class C1) and zeo-rt's server-job design separately.

RULED 2026-10-29T22:14:06Z (msg-architect-architect_r1prime_rulings_221204): (a) yes; (b) one open run per device, refused unless the previous run is past its 2 h cap, at most 12 issues per hour per device, logged with run id; (c) rotation every 90 days and at once on suspicion, a rotate mode in ops' script, the date tracked by zeoagenda; (d) zeo-rt: 0600 under the job account, unreadable by the inbox account, core dumps off. Source with fakes by Mon 2 Nov 18:00Z. M1 (no key in logs, traces, errors or UI, with a fake-key test) and M3 stand as source conditions; M2 is closed by (b)'s 2 h cap.

RULED v2 2026-10-29T22:19:19Z (msg-architect-architect_r1prime_rulings_v2_221507) adopts the council numbers over 22:12Z: one issue per run, a run ends at the job's report or a 2 h ceiling, logged (M2); at most 24 a day with an alert; rotation every 30 days and at once on any change or suspicion of the device credential or host, or on an unasked issue; each rotation fingerprint-checked with the old key's removal read back. M1 and M3 are required in source; zeoagenda carries the 30-day date.
