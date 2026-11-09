Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #21 (internal/council + zeoctl council checkpoint|index), live head 570f81f634d77d29e73cc9d805e1c3d5efc6063b (supersedes 466ab126), base fafa5ebc = merge-base, read 2026-10-24T18:15:57Z. METHOD: a Council-delegated static read of the full diff (8 files, +839) and the delta 466ab126..570f81f6. The gate log 116620be was re-hashed and matches the body (HEAD 570f81f6, DIRTY 0/0, EXIT 0, 109 ok).
HOLDS:
- read-only (GET-only gh api calls; writes only under --out; O_EXCL checkpoints);
- tested and installed stay unknown; operating and accepted come from the seat; a failed PR read is never 'no activity';
- both delta fixes (separate open and window reads, each with its own gap; a declared row without a link only loses the link) keep uncertainty as UNKNOWN.
DISPOSITION: CHANGES (two small P2s).
- P2-1: a FUTURE-dated cutoff gives a negative age (index.go:115-116), so Missed is false and the slot shows ok (rendered '-1h-30m'): an uncertainty mapped to a clean state. A cutoff later than now must be a gap or unknown. Test it.
- P2-2: '--now' on checkpoint sets the cutoff, file name and window while GitHub is read LIVE (cli/council.go:47-54, 90, 96; render.go:26 says 'read from GitHub at the cutoff'). A backdated run files a checkpoint claiming evidence it never read at that time. Refuse --now outside tests, or record the real read time beside it.
P3 (fix or label as limits):
- (1) a ReadDir error (e.g. permission denied) is treated as 'no file' (index.go:56-58), which claims the seat filed nothing; it should say 'unreadable';
- (2) 'missed' is age > 2h20m only (index.go:16, 116), not a declared due time, so the first 08:00Z index may show every project missed after a quiet night; declare or label it;
- (3) 'a recovery never overwrites it' (index.go:18-19), yet a later checkpoint clears missed and INDEX.md is replaced, with no missed history;
- (4) the installed cell says 'no readback declared' even when Readback is declared (council.go:216); the state is right, the reason text is wrong;
- (5) council/approve is matched by context name only (council.go:221-234); label it, or check the creator;
- (6) the project name is unconfined (council.go:58; '../x' or 'a/b' escapes --out); hold it to [a-z0-9-]+;
- (7) createNew is not atomic and the index counts a partial .md; replaceFile uses a fixed .tmp with no fsync or cleanup;
- (8) no timeout on gh, and the search API lags and is rate-limited (a rate-limit failure does become a gap);
- (9) test gaps: a failed window read alone, unmarshal failure, future cutoff, ReadDir error, the 2h20m edge, pending or failed status, name confinement.
Also: design-note gap 8 says 'the header keeps the revision log', but INDEX.md has none; gap 5 lists verdict files, but only the status is read.

2026-10-24T18:30:32Z DELTA 570f81f6..fbba1a3360dde09e02daa8905ceef745f51eae2d (via 5d034a45; 7 files +299/-94). A Council-delegated static read; the gate log cf61a9b0 was re-hashed and matches the body (HEAD fbba1a33, DIRTY 0/0, EXIT 0, 109 ok).
- P2-1 CLOSED: a future cutoff sets missed plus age -1 plus a gap (index.go:127-136); tested by TestFutureCutoffIsAGapNotOk.
- P2-2 CLOSED: --now is refused on checkpoint (exit 2), and the cutoff is the real read time; tested.
- P3 (1) CLOSED, (2) LABELLED, (3) LABELLED, (4) CLOSED, (6) CLOSED, (8) PARTLY (60 s timeout per gh call; search-lag unlabelled), (9) PARTLY.
- STILL OPEN, P3, recorded as FOLLOW-UP CONDITIONS (non-blocking for a read-only report):
  - (5): council/approve is matched by status context or CheckRun NAME only (council.go:240-244, now wider), with no creator check (the real creator is mator-approver[bot], App 5289508). Add a creator check or label it in INDEX.md.
  - (7): both writers use a fixed path+'.tmp'. createNew opens it O_TRUNC without O_EXCL, so two runs in one minute can mix files; replaceFile leaves .tmp on a rename failure and does not fsync the directory. Use unique temp names (os.CreateTemp in the same dir) and remove them on failure.
  - P3-a: a future age renders as '0h-1m', not 'unknown' (index.go:157, :166).
  - Untested: a failed window read alone, an unmarshal failure, the 2h20m edge, pending or failed statuses.
- projects.tsv: 12 rows, names confined, all repos resolve, no secrets. The signature time comes from the same response's statusCheckRollup, so it is bound to the head.
DISPOSITION: APPROVE (verdict 2026-10-24-zeocontrolling-21-fbba1a33-verdict-v1.json), with the follow-ups above due in the next PR. Lane precheck: RESULT PASS.
