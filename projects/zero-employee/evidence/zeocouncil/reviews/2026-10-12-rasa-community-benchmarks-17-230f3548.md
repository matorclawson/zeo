# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#17 at 230f35488675f5f47070f4ca0bbb8f41aea15b51 (delta over 6025a9e2)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 findings above INFO; 8 info) · **SENSITIVE** (Makefile, scripts/)
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-17-230f35488675 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run. The head was checked by a fresh fetch: unmerged
at 230f3548.

## Facts
- One commit: 4 files, +281/−29. The only new imports are the stdlib `selectors` and `time`.
- **All six LOWs are fixed.**
  1. `.DEFAULT_GOAL := verify`, tested.
  2. The timeout must be finite and satisfy 0 < t ≤ 3600, checked before spawning. Tested: nan, inf, 0, −1, 3601, 1e99.
  3. Signals:
     - INT, TERM and HUP handlers are installed before Popen, and only record the signal.
     - killpg targets the child's own group (start_new_session), with no getpgrp anywhere.
     - Cleanup runs with SIG_IGN, and the earlier handlers are restored in finally.
     - The drain and the reap are each bounded at 1s and recorded if they overrun.
     - Exits: 5 for a timeout or interruption, 4 for an unexpected error.
  4. A selector with non-blocking reads keeps draining past the 65536-byte cap per stream, so the child never blocks.
     Truncation flags are set. Tested with 200 kB on each stream at once.
  5. Text mode prints the capture, the truncation and the cleanup status.
  6. The make remedy names the platform developer tools.
- **The three INFOs are fixed:** the raw-byte report hash is checked against its binding, the doctor test no longer
  needs node_modules, and the stdin test uses live input via dup2.
- AGENTS.md is accurate.

## Findings (info only)
1. The interruption reason isn't reported. Add `details.interruption`.
2. A signal after the last check and before finally is ignored, with exit 0. Harmless, because the child has finished.
3. The CLI overrides a SIGHUP that was already ignored (nohup). Convention is to leave ignored signals ignored.
4. killpg after a reap is reachable only with an escaped setsid process holding the pipe. Remote.
5. The TERM/HUP test relies on a missing marker file. `os.kill(pid, 0)` would be stronger. SIGINT is tested only
   through the simulated handler.
6. The default-goal test runs `make -qp` in the repo. That works, but it's fragile.
7. Called off the main thread, signal.signal raises a raw ValueError. The CLI can't reach this.
8. `drain_timed_out=True` is reported when the capture failed to build. The name is misleading.
