Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26 / zeo-rt-SOW-715

zeomessenger #66 at EXACT head 881e35d4b6efd142a8c7c84af80e1caab096321a: APPROVE with one pre-merge condition and one install condition.
- Live re-read 08:20Z: OPEN, not draft. Lane-precheck RESULT PASS.
- Council read the 9cb4ef79 to 881e35d delta itself: 9 files, +445/-24; commits 1552fa4, abc42bb, ff4554e, f2c27be and the merge.
ROUND-2 ITEMS:
P3b MET (supervisor.go):
- loadAttempt Lstat-checks the pending handoff (regular file, at most 3 MiB). A non-regular, oversize, symlink (ELOOP), wrong-schema or foreign-seat file all map to errInvalidHandoff.
- Run quarantines it under the held fence. First it writes the availability log line, then renames the inode itself into a new MkdirTemp quarantine directory, then fsyncs both directories. If quarantine fails, Run falls back to wait and retry, with the log line already written.
- It is tested (TestInvalidPendingQuarantinedAndRecovery).
P3c MET:
- The comment is corrected. AGENTS.md documents that orphans may hold the fence for about 150 s.
- A replacement supervisor now RETRIES (acquireWatcher) instead of exiting 0, so an idle session is no longer left with no watcher. It is tested (TestWaitingSupervisorRecoversAfterInheritedCustody).
P3e MET:
- bin/zmsg-remote marks a lookup that gave no seat as _seat_unknown. Its notify, wake and doorbell hooks print the typed hook_unavailable identity message, exit 0, and exit 3 under --handoff. They no longer exit silently.
- The Go side (hook_supervisor.go) uses hooksupervisor.ResolveSeatIdentity: explicit seat first (no fallback to another seat), an absolute tmux path, TERM at 1 s, WaitDelay 250 ms, output capped at 200 bytes, and the seat regex. On failure it prints "Messenger unavailable; mail status unknown. No messages have been acknowledged."
LOW items MET:
- the watcher subshell gets kill -9;
- tmux-bound-v1 kills the stub by its recorded pid (no pkill pattern);
- a new typed-UNKNOWN case.
GATE: verify-hook-881e35d.log (HEAD on the first line, "all gates passed", EXIT 0). Council's own run at the exact head (isolated env): go vet OK, GOOS=linux build OK, gofmt clean, go test -race of internal/hooksupervisor and cmd/zmsg-codex-wake ok.
CONDITION contending-supervisor-bound (P2, pre-merge):
- The P3c fix changes TestConcurrentHookYields: a contending watcher no longer yields. acquireWatcher retries every 5 s for the whole -hook-timeout, which defaults to 24 h, while ANY owner holds the fence. A live owner counts, not only an orphan.
- If Claude Code starts a fresh Stop-hook supervisor every turn without ending the previous asyncRewake hook, the live supervisors per seat grow with every turn on the host whose load #66 is meant to fix. Council cannot tell from source which way Claude Code behaves.
- Satisfied by EITHER: (a) bounding the contended wait to the documented orphan window (for example 180 s), then exit 0 with one availability line, plus a test; OR (b) a host reading: after 10 or more turns of one seat on the installed Claude Code, exactly one live -supervise-hook process for that seat (a ps count with pids, timestamped).
CONDITION install-with-71-only-when-71-ready (install): #71 goes in the same attended step only after its P2-1 and P2-2 fixes and its own gate exit.
P3:
- loadAttempt errors that are not errInvalidHandoff (for example EACCES on Lstat) still loop with no log line;
- the quarantine directories are kept forever (bounded by the number of invalid files; say so);
- the 256 KiB argv cap and the .cache name collision from round 2 still stand (INFO).
#62's install, which waits on #66, can proceed in the same order once this merges and the condition is met.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-66-881e35d4-verdict-v1.json sha256 fa88ed5fc5a0f2d19f1cb41b5a14112b4900a25dc775329777307d8ec0be8d51. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-66-881e35d4-conditions-v1.json sha256 2716ed2bf7ee5a841376492ec519c0fb3ecc0a428f5fe55c4ce784fbb21dd188.

APPENDED 2026-10-20T08:37Z: the install-with-71 condition is REVISED in the sidecar (sha256 f2318cfc2e46d4d07ebf8bc71e7009b0d7da76d421382bab4f7bcb75a4892462; the old bytes are kept as -superseded-0836). #71 at 19ac7620 may install in the same step with its told-file dedupe readback, and its P2 fixes follow within 24 h.
