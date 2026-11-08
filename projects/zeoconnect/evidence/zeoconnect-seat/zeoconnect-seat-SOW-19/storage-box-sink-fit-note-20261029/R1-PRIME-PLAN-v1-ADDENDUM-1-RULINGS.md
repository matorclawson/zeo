**Created:** 2026-10-29 · **Status:** ADDENDUM 1 to R1-PRIME-PLAN-v1.md (cites it, changes none of it); DESIGN; NOT BUILT. Records the council's design read of the plan (commit 44737a4c, sha256 f2ff3dcb; record reviews/2026-10-29-zeoconnect-mediasink-r1prime-plan-44737a4c-READ.md) and the Architect's rulings of 22:12Z, replaced in part by 22:15Z. Precedence: the Architect's 22:15Z numbers over his 22:12Z numbers.

sow: zeoconnect-seat-SOW-19.

## Rulings now in force (Architect 22:15Z, adopting the council)

- (a) A long-lived key, issued only to the server job's one allowed device, with the compensations in the plan.
- (b) **One issue per run**, refused while a run is open. A run ends when the job reports its end OR a fixed **2-hour ceiling** passes; the end is logged. At most **24 issues a day** per device, with an alert beyond that. (This replaces the 22:12Z 'at most 12 per hour' and settles M2.)
- (c) **Rotation every 30 days**, and at once on any change or suspicion of the job's device credential or host, or on an issue the job did not ask for. Each rotation is fingerprint-checked and the old key's removal read back. (This replaces the 22:12Z 90 days. zeoagenda carries the 30-day date as a promise; ops' sub-account script has a rotate mode.)
- (d) The job's own device credential: mode 0600 under the job's dedicated account, unreadable by the studio inbox account, never in an env dump or a log, core dumps off (zeo-rt's).
- Source with fakes by Mon 2 Nov 18:00Z; the PR may wait for PR 282 or 289, the source may not.

## Required in source (council)

- **M1:** the key never reaches an access, request or response log, tracing or error middleware, exception text, or any UI that lists results or receipts. A test sends a fake key through the operation and asserts it is absent from every log and receipt sink.
- **M2:** the run end condition above, with a test that a crashed job does not block issues past the ceiling.
- **M3:** the exact cryptography calls are named in the source and in the PR, checked against the locked version; a test asserts the printed fingerprint equals the output of ssh-keygen -lf for the public line.

## Still open, not mine

- Timing: no public key exists before the key-generation command is built and deployed, so Friday's 19:00Z sitting and the dummy-file test cannot use it (my 22:12Z reply to the Architect; his call between a disposable test key and waiting).
- Run state storage: the 'close run' signal and the run record may need a table (a migration and the PG venue); I will report the day I know.
