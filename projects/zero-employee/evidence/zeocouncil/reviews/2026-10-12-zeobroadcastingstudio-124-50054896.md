# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#124 at 50054896365717f04b9cfccbe518d98b52f50967

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 4 lows, 3 info) · **SENSITIVE** (Makefile,
package.json test script)
**Request:** msg-zbs-20261012T162654Z-059a8d (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed M1 at zbs.mjs:72, where `fetch` has no signal or timeout.
**This is not an elder's advice.** Nothing was run. The live head was checked unmerged before sending. The clone is on
ZeoWork.

## Facts
- The bundle (958ae6ae…) and the GitHub head agree on 50054896, and the base 4730234 is main. One commit: AGENTS.md,
  the Makefile, a package.json test line, scripts/zbs.mjs (+159) and its test (+128). No lock change and no secrets.
- **The gate isn't weakened:** `verify` and `check` are unchanged, and npm test gains a file. The Makefile's port is
  `$(or $(BROADCAST_PORT),4310)`, which matches server/live.ts, and the studio sets 4397 by env. `make status` and
  `make report` now exit non-zero when the controller is down; there are no scripted callers.
- **Commands:**
  - The default base is loopback.
  - Mutating commands (load, post start, post cancel) need explicit arguments and send the control header. There are
    no prompts, and running with no command prints help. There is no token.
- **Exits:** 0, 1, 2, 3, 4, 5 and 7 are distinct, with JSON on stdout and `zbs.error/v1` plus a next step on stderr.
  Job results pass through: done 0, failed 1, cancelled 3, timeout 5. The default --timeout is 3600s, a value ≤0 or
  non-finite is exit 2, and polling is 1s capped by the remaining time.
- Tests cover the catalogue, unreachable 7, the env port, the wait outcomes, 404 to 4, 403 to 3, and usage 2.

## Findings
1. **MEDIUM:** no HTTP request has a timeout (zbs.mjs:72), so `--wait` and `--timeout` aren't actually bounded. A
   controller that accepts the connection but never answers hangs every command forever, and
   `post wait --timeout=60` never exits 5. That contradicts the help text and rule 5. The repo already has precedent:
   `curl -m 10` in studio.sh and `AbortSignal.timeout` in yt.mjs. Add `signal: AbortSignal.timeout(min(10s,
   remaining))` to every request, map it to 7 (or 5 inside a wait), and test a server that never responds.
2. **LOW:** the per-command `exits` in the catalogue are incomplete. status, report, post list and post cancel can
   also exit 1, 3 or 4.
3. **LOW:** unknown flags and keys are silently ignored:
   - `--wiat` doesn't wait;
   - `captoins=0` is dropped;
   - a bare `--timeout` means 1s;
   - `level=abc` becomes null;
   - `BROADCAST_PORT=abc` reads as unreachable.

   Refuse these with exit 2.
4. **LOW:** `--base` accepts any host. Allow loopback only unless `--allow-remote` is given, or document it.
5. **LOW:** the catalogue isn't derived from dispatch, and the test compares it with itself. Use a handler map.
6. **INFO:**
   - Ctrl-C during a wait leaves the job running. Document it.
   - The 403 next step says "only accepted locally", but live.ts accepts the header when no Origin is present.
   - Exit numbering differs from zeocouncil's: 7 here is unavailable, while zeocouncil uses 6 for unavailable and 7
     for not_ready. Align them if the standard means shared codes.
