# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#124 at 9832cf6319acd7d589ae93b4fda50d4ae3204a38 (delta over 50054896)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 6 info) · **SENSITIVE** (the PR's Makefile and test
script; this delta changes only zbs.mjs and its test)
**Request:** ans_231286c6a60ca5cd (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run. The live head was checked unmerged before
sending.

- The bundle r2 (877b75da…) and GitHub agree on 9832cf63. The delta diff is eb083e4d…, which matches. Package files,
  the Makefile and AGENTS.md are unchanged.
- **The MEDIUM is fixed.** Every request carries `AbortSignal.timeout(min(10s, until−now))`, and the same signal
  covers the body read in undici. Before the deadline the exit is 6, and at or after it the exit is 5 with the job as
  last seen. Tested against an accept-and-never-answer server: 6 and 5, both within 2s.
- **L2 and L5 are fixed.** The COMMANDS table holds run, flags, keys, args and exits, and dispatch reads it. Every test
  run asserts that its exit is one the command declares.
- **L3 is fixed.** Unknown flags and keys, extra arguments, a bare `--timeout`, a bad `--json=` or booleans, a level
  outside −6..6, a bad trim or end, and a bad BROADCAST_PORT all exit 2, each tested. The timeout is validated before
  queueing.
- **L4 is fixed.** `new URL().hostname` must be exactly one of {127.0.0.1, localhost, [::1]}, which rejects
  `127.0.0.1.evil.com` and `localhost.evil`. `--allow-remote` is tested.
- **The INFOs are fixed:** Ctrl-C is documented, the 403 wording matches live.ts, and exits are aligned with
  zeocouncil's, with 6 for unavailable and no 7 left anywhere.

## Findings
1. **LOW:** the timer can fire about 1ms before the `Date.now()` deadline, so a deadline that falls during a hung
   request could exit 6 instead of 5, and the 0.2s test could flake. Treat a TimeoutError whose `ms` was capped by
   `until` as timed_out.
2. **INFO:**
   - The body-read timeout is untested: use a server that sends headers, then stalls.
   - The help test dropped its `deepEqual` against catalogue().
   - A single 10s poll stall ends a long wait with 6, by design.
   - `[::1]` passes zbs, but the controller doesn't serve it, so it fails cleanly.
   - `Number()` accepts `0x10` or `" "` for trim, end and level.
   - The POSTs also time out at 10s, so a slow controller exits 6 even though the work went through.
