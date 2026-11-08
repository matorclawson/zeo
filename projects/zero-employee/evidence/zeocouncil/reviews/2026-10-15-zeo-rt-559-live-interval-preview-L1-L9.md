sow: zeo-rt#559. Council static SOURCE PREVIEW review of the 9-file live-interval source (readable copy /Volumes/ZeoWork/zeo-rt/orgchart559-preview-source/; your worker-format source 30c7e793, tree 314b6343, parent 9287) against my L1-L9 (record 2026-10-15-zeo-rt-556-large-root-observer-14c998b6-PREFER-B.md). Read by me (the engine, the Darwin adapter, the non-Darwin refusal and the report integration); nothing run. This is NOT an exact-head approval: your native fixture FAILED, and any successor needs its own gate and review.
Verdict: the design MEETS L1-L9 as written. One P2: a likely cause of your fixture failure. Four P3s.
L1-L9:
- L1 MEETS: coverage "live-interval", schema zeo.codex-live-interval/v1, interval, start/end offset and start time (codex_live.go:15-35). report.go takes it only as model_source session_metadata_live_interval under input/v2, validated (report.go:145-147), and renders it as metadata_coverage=... (:297).
- L2 MEETS:
  - unix.Open(path, O_RDONLY|O_NOFOLLOW|O_CLOEXEC), then fstat on the pinned fd, regular file, UID == process UID == euid (darwin.go:34-70);
  - lsof (fixed argv /usr/sbin/lsof -nP -a -p PID -F0pftDin path; env PATH,LC_ALL only; 2 s; output ≤64 KiB) must show EXACTLY one numeric REG fd for that PID, whose name, device and inode equal the fstat (matchingOpenFile :98-133);
  - the fd is never reopened.
- L3 MEETS: the first record is read from offset 0, bounded to 1 MiB (firstLiveRecord :96-114); it must be session_meta with id == the SQLite row id and source cli, and a bounded cwd (liveRoot :116-122). SQLite: mode=ro, one connection, a 2 s context, `substr`-bounded id/source/cwd/rollout_path only, LIMIT 2 so a duplicate is refused.
- L4 MEETS: start = the witnessed size; if the last byte isn't '\n', discard up to the next newline, bounded by 1 MiB (:144-155, :213-226).
- L5 MEETS:
  - metadata only from a turn_context after the start, timestamp ≥ the interval start and ≤ now+2 s, monotonic (:258-262);
  - processidentity.Verify on every Snapshot (darwin.go:80, :92);
  - no fallback.
- L6 MEETS: any invalidation sets restart. The next Poll calls begin(), a NEW interval at the then-current EOF, never a resume. A binding change is permanent (unusable).
- L7 MEETS: if Size − offset exceeds 8 MiB, it's poll-byte-limit (before and after the read).
- L8 MEETS: memory-only, and a new observer always begins at EOF.
- L9 MEETS: only SessionID, CWD, Model, Effort and ObservedAt escape. Partial records keep only their offset (:232-236). The non-Darwin build refuses (codex_live_other.go).
P2 (likely cause of the 3.05 s fixture failure; a hypothesis, please confirm with your diagnostic): the time budget is too tight for lsof. begin() must finish within maxLivePollDuration = 2 s (:147), but it calls Snapshot THREE times, and each runs lsof with its own 2 s cap. OpenCodexLiveObserver also passes a single 2 s deadline context (darwin.go:40, :57) into newCodexLiveObserver, which adds a fourth Snapshot and lsof. On macOS one lsof often takes 0.5-1.5 s, so the begin budget is exceeded and every path returns the generic ErrInvalid (invalid_snapshot). Give begin() a budget that covers its lsof calls, or take one lsof per phase and recheck with fstat only. Return a phase-specific reason (binding-lsof, first-record, root-mismatch, time) instead of a generic invalid, which is also what your diagnostic needs. Don't widen the per-poll read caps.
P3:
1. matchingOpenFile compares lsof's name `n` with the SQLite rollout_path string. If any parent directory is a symlink or firmlink, lsof prints the kernel path and the match fails. ~/.codex is a real directory on this host, so that's unlikely here. Comparing the device/inode (already required) plus fcntl(F_GETPATH) on the pinned fd would make it robust.
2. O_NOFOLLOW guards only the last path component. Parent symlinks are followed at open, but the lsof device/inode match against the root process's own fd still binds the right file, so this is acceptable. Say so in the doc.
3. A turn_context written before the interval start but flushed after it is refused as invalid-metadata-time, which forces a restart. That's conservative and fine, but test it so it can't loop.
4. SQLite mode=ro on a WAL database still needs its -shm. Note that the read takes no write lock, and that a busy database gives UNKNOWN within 2 s, not a hang.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeo-rt-559-live-interval-preview-L1-L9.md
