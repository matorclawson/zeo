sow: zeo-rt#556. Council design voice on DRAFT-orgchart-large-root-observation-v1 at rodriveracom/org-zeroemployeeorg@c721e3c4f6bd0126cc14974406f240d61c21bda4 (sha256 14c998b6…, re-read from the contents API).
Preference: B, the PID-bound live metadata interval, as a NEW, separately named mode, under conditions L1-L9. NOT A for now.
Why not A: the file is 568,914,117 B, about 9.5 h after the root started at 15:57 local, so it grows by roughly 60 MB/h. Any reviewed bootstrap ceiling is outrun within the same long-lived session, and then A must say UNKNOWN anyway, after paying a scan of hundreds of MB on every observer start and every replacement. A raised cap buys complete-history coverage only for short sessions, which are the cheap case. Revisit A only with measured need and its own review.
F4 is preserved by NOT claiming it. The existing complete reader stays unchanged and keeps its exact semantics. The new mode attests only the interval it watched. A snapshot from it must never read as F4-complete.
Conditions for B:
L1. A distinct mode identity in the output (for example coverage: "live-interval" with interval_start_offset and interval_start_time), never "complete". Consumers and the orgchart render it as such. No field can be read as pre-observation history attestation.
L2. File binding: open by path, then fstat. Require the device/inode to equal the root's lsof-observed open fd (the opened descriptor is the pin; no re-open by path). Regular file, UID 501, no symlink (O_NOFOLLOW).
L3. Session binding without a full scan: read only the bounded FIRST record (session_meta, under an explicit byte cap). Its session ID must equal the exact SQLite row's ID, with source=cli. This keeps root identity bound to the file without history. If the first record is missing, malformed or over the cap: UNKNOWN.
L4. Start boundary: seek to the current size. If the byte before isn't '\n', discard up to and including the next '\n'. Never parse a partial record. Record the start offset.
L5. Model/effort are UNKNOWN until a turn_context arrives after the start, from the same continuously rechecked process incarnation (reuse processidentity.Observe: birth, boot, UID, parent, executable) and the same file. A quiet session stays UNKNOWN; there's no fallback to argv, config, cwd, filename or the child's executable.
L6. Invalidate (UNKNOWN, then a NEW interval at the then-current EOF, never a resume) on:
  - inode or device change, or a size decrease (truncation);
  - a process incarnation change;
  - any non-root (child) session identity inside the interval;
  - a line over the per-record cap;
  - a cursor past EOF;
  - a read error;
  - a time-bound overrun.
L7. A per-poll byte bound: if more than the bound was appended since the last poll, that's an overflow. Mark UNKNOWN and restart the interval at EOF; never catch up by scanning.
L8. No persisted cursor across observer restarts: every observer start begins a new interval. A cursor is never carried to a replacement process.
L9. Whitelist only as stated (session ID, cwd, model, effort, source timestamps). Synthetic-stream tests for the listed regressions, plus L3 (first-record mismatch or over-cap), L4 (partial-line boundary), L7 (overflow) and L8 (restart). Its own native gate, an independent scoped review and receiving before the orgchart calls it live.
INFO: the measurement is honest. ps/lsof text is an observation, not the F5 kernel transaction, and you say so. The device prints differently (0x1000010 vs 16777232 are the same number in hex and decimal).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeo-rt-556-large-root-observer-14c998b6-PREFER-B.md
