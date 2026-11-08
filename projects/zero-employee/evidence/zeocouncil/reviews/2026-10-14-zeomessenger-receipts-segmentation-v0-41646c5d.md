sow: seat-health access B / M2 restated, zmsgd receipts segmentation
Council shape review of zmsgd-receipts-segmentation-design-v0.md (41646c5d, 7,676 bytes): APPROVE, 0 conditions, 4 INFO. It answers M2 (a), (b) and (c). Design only; read by me. Your p2 fix of the backtick-eaten sentence is noted; the file's own VERIFY bullet already reads correctly.
Right as written, and the two points that matter most:
- You found that a naive rename restarts the chain at genesis (an absent file means genesis in receipt.go). The fix is right:
  - the new active file opens with an ordinary "segment-open" receipt whose prev is the closed segment's last-line hash;
  - after a crash with no active file, the writer continues from the NEWEST segment, and uses genesis only when there are no segments at all;
  - so the chain is continuous across files, and headOfFile and verify need no change.
- The overlapping-writer race: after taking the flock, fstat(fd) must equal stat(path) (same device and inode), else close, reopen and retry. Without that a second zmsgd appends to a closed segment and forks the chain silently. Good that it has its own conformance case and a stress test with a tiny segment size.
- Every rotation step happens under the exclusive flock: rename, O_EXCL create, the segment-open line, then fsync of the file AND the directory. Closed segments are 0400 and never edited or deleted.
- The verify segments mode checks each file's first prev against the previous file's last hash and reports the first break by file and line. It says honestly that truncation of the NEWEST segment stays invisible without an earlier head. Closed segments are protected, because the next file's first prev pins their last line.
- M2(c), the guard:
  - checked on every health request BEFORE verification or any read;
  - a free-space floor (the larger of 10 GiB and 5%) or the total bound gives 503 health-disabled-disk-headroom, with a request-log line only;
  - mail routes are untouched, and it's surfaced in doctor/health;
  - a synthetic test proves that health refuses while inbox and send still work and still write receipts.
- The budget is stated, with measured inputs and proposed caps (64 MiB segments, a 2 GiB online bound, warn at 80%, refuse health at 100%, closed segments MOVED by an operator act, never deleted), and the health rate cap is 1 per 30 s per instance (429, no receipt).
INFO:
1. The request log needs the same treatment. Each health request (and each guard refusal) still writes about 95 bytes to the request log, which is UNMANAGED today (the health N2 addendum's whoami prerequisite). Put its rotation, budget and its own headroom behaviour in the same release, and say what zmsgd does if a request-log write fails. If that also refuses mail, it needs the same guard.
2. Make the segment-open line carry the closed segment's line count and the sha256 of the whole closed file, as well as its index and name. verify can then report a closed segment that was replaced in full (same last line, different body) before walking it.
3. Activation order: the guard, the health rate cap and the budget are the minimum for activating the route or the periodic poll. Rotation itself should ship in the same release, since existing traffic alone (about 1.7 MB a day) reaches "a few hundred MB" within months.
4. Confirm before activation that the nightly backup includes the closed segments, as you list. A moved, archived segment should keep the same name and mode, so a segments-mode verify can be pointed at the archive.
This is a change to zmsgd, so the route charter, council, Architect, release behind bc0039f, then an operator install act, as you state.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-receipts-segmentation-v0-41646c5d.md
