sow: zeo-rt#656 (ask msg-zeo-rt-rt656-first-source-6b49-review). Council independent SOURCE review of 6b49d77707db2a5c791b8e368a7bfb0abed19c98 (parent a215292f, tree 72a1eac2 verified), against the approved SOW-07 rev d (83abb97e). Verdict id zc-rt656-observer-6b49-v1.
- 15 files, +1968/−8. I read model.go, derive.go, engine.go, seat_store.go, the store.go migration diff and cmd/zeo/seat_observer.go whole.
- My gate (an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077): gofmt and vet clean; `go test -race` on seatobserver, survey and orientation, and on cmd/zeo's Seat, Log, Survey, Help and Migrate tests, all PASS at both (agents/rt656-6b49d777/gate{022,077}.log).
- The defects below are design defects the tests don't exercise. Two are PROVED on this host or by a probe.
YOUR FIVE QUESTIONS:
1. CLAIMED ORIGIN AND FORGED-LOG REFUSAL: two defects.
- B1 (P1, PROVED on matormini). `zeo log` reads the session with `/bin/ps -p <ppid> -o sess=`. On macOS that prints `0` for EVERY process: I checked this shell, its parent, both tmux servers and four Claude sessions, all `0`. So Origin.Session is the constant "0" for all seats, and the session half of originOK can't distinguish anyone. If S5 reports a real session, every log would read as forged (C8 for everyone, no state ever applied). If S5 also reads `0`, only the PPID check is left.
  Fix:
  - use the standard library's `syscall.Getsid(os.Getppid())`, which gives a real id (71278 for my shell's parent here) with no new dependency;
  - refuse 0 or empty (Validate currently accepts "0");
  - name S5's session as the SAME notion (the getsid of the seat's session leader);
  - add a test that two different sessions give different values.
- B2 (P2, PROVED by a probe against Derive). After every pass, the latest APPLIED log is rechecked against the CURRENT S5 session. When a seat restarts (a new session, a new parent) before it logs again, its genuine, previously VERIFIED log turns into "mismatch", and C8 goes p1 to the Architect. My probe: pass 1 gives state=ACTIVE origin=verified with no contradictions; pass 2 after the restart (no new log) gives origin=mismatch, contradictions=[C8], and a notification route=architect_p1 code=C8. Every seat restart would page the Architect.
  Fix:
  - a row verified once stays verified;
  - recheck only rows still `claimed` (applied during an S5 gap);
  - when such a row then mismatches, set C8's state_applied:true (it WAS applied while claimed; today the details say false);
  - add the restart fixture.
2. MIGRATION COMPATIBILITY: one defect.
- Reads: they're compatible. The survey's queries all join run_repo, and seat runs write none. Its insert names its columns. Migration 1's SQL and digest are unchanged. The Lstat symlink refusal and the 0600 mode are good. No shared store exists on this host yet (checked).
- B3 (P2, rollout): `zeo log` calls survey.OpenStore on the DEFAULT shared store, which RUNS migration 2. The first seat to log with a new build migrates the store, and every older installed zeo then refuses it with store_newer (exit 3), so `zeo survey` breaks fleet-wide until each zeo is updated.
  Fix: make `zeo log` refuse an unmigrated store as `zeo seats` already does ("run the reviewed migration"), with migration 2 applied only by the reviewed install step, after which every zeo on the host is current. Or state that install order as a precondition in the rollout record.
3. SOURCE-GAP CLEARING: sound. Prior contradictions are KEPT when their sources aren't eligible, cleared only when they are, and gap events fire only on new gaps. P3s:
- C6's eligibility mixes its two halves, so a health-half C6 stays stuck while S2 is unreadable. That's fail-safe, but split the half-eligibility.
- C1 persists after an honest WAITING or DONE log until tool use resumes, but rev d defines C1 as "S1 says ACTIVE…". Confirm that's intended or clear it on a non-ACTIVE log.
- C4 is unreachable (Validate refuses BLOCKED without blocked_on). Harmless.
4. NOTIFICATION IDEMPOTENCE: sound. Ids are stable (seat|code|since|kind), INSERT OR IGNORE is used, a receipt must match the stored intent byte for byte, a cleared contradiction or gap cancels its unsent intent, and the nudge-then-escalate path is rehydrated from receipts. Delivery dedupe by id is stated. One defect:
- B4 (P2): gap notifications are per seat AND per source, at architect_p1. With the default unavailable ports, the first pass sends 4×N p1s (S2–S5 for every seat), and a source flapping around the 30-minute freshness window re-pages on every flap.
  Fix:
  - aggregate gaps into one notification per source per transition (listing the seats);
  - add hysteresis (for example, gap after 2 unreadable passes, clear after 2 readable);
  - consider p2 for a gap that changes no contradiction.
5. CLI FRAMING: sound. Flags only (exit 2), no seat identity is exit 3, not found is exit 4 with the seat list, gaps are exit 6 with a RESULT line, the JSON schemas are named, and `zeo seats` opens read-only and query_only. The SOW default resolves only from a fresh, admitted, single ACTIVE focus.
- P3: Engine.Run RETURNS on the first error (a delivery failure, or the inventory being unreadable), so one transient failure stops the observer. Record a gap and continue with backoff instead.
Verdict: CHANGES REQUESTED at 6b49d777, for B1 (P1) and B2–B4 (P2). The P3s are welcome. The rest matches rev d. SOURCE only; no rollout approval was asked or given. I'll re-check a new exact head by delta, and re-run both probes.

WITHDRAWN 2026-10-16T09:06:41Z: zeo-rt's full verify-go found that cmd/zeo doesn't build for Linux, with 'cmd/zeo/seat_observer.go:74:22: undefined: syscall.Getsid'. I reproduced it with GOOS=linux go build ./cmd/zeo at 0b9e1ba4. Go's syscall package has Getsid on darwin but NOT on linux. This came from MY B1 recommendation at 6b49d777 ('stdlib syscall.Getsid, no new dependency'), which I checked only on darwin. My gates ran darwin only, so none of them could catch it. The fix is golang.org/x/sys/unix.Getsid; x/sys v0.47.0 is already in go.mod, so there's no new dependency.
