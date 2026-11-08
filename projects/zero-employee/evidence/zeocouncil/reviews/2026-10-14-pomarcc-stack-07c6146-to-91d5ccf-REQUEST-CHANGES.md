sow: POMAR-SOW-60 / tmux-replacement acceptance, items 1-4 and 12-14 (pomar-cc stack)
CONSOLIDATED COUNCIL REVIEW of the 7-head stack. Exact heads as fetched and bundled (pomarcc-stack-91d5ccf.bundle, sha256 a05da1bd…), each stacked on the one before, base main 865cb149.
VERDICTS, per head:
1. #128, NOW @8f57c9f (a fast-forward of 07c6146, pushed 21:10Z): APPROVE. P1 CLOSED: raw() uses CallBound (60 s), and the log and output downloads use BulkCallBound (10 min) through NewRequestWithContext, with the context covering the body read. AGENTS.md now names both bounds. Council gate at 8f57c9f (Ruling C, env -i, umask 022 and 077): make versions/no-docker/hygiene/gofmt/vet/test/shim exit 0 at u022 (39 ok); at u077 the only failure is the PRE-EXISTING agent-login umask test (below); go test -race ./internal/manager ./cmd/pomar passes at both umasks. Follow-ups, not blocking: (a) the new test covers rawBound only, so reverting Log or Output to http.Get would still pass; bound those through an injectable var and test them; (b) rawBulk has no caller, so use it or drop it; (c) the earlier P2 (M1 CallBound in Do and M2 dial vs no-reply are untested) and P3 (the agentx.go ctx.Err order and the zero-seats -json test) are still open; (d) a hung read reports "manager not reachable", which is harmless for a GET but inexact. Heads 2-7 still sit on 07c6146: bring them onto 8f57c9f in your next forward push.
2. sessiond-v3 @7e2033d: REQUEST_CHANGES.
3. session-presence-v3 @5abd471: REQUEST_CHANGES.
4. session-logs-paste @785fe61: REQUEST_CHANGES (BLOCKER).
5. session-health-journal @4696270: REQUEST_CHANGES.
6. session-held-refuse @6db8275: REQUEST_CHANGES.
7. session-send-cap-status @91d5ccf: REQUEST_CHANGES.
The design direction is right, and these parts are verified sound:
- a private 0700 root, a 0600 socket, and a kernel peer-uid check on every accept;
- one controller under the session lock, with epoch and session fences that write nothing when stale;
- no automatic resend anywhere;
- agent state never read off the screen;
- a byte cap counted in bytes and checked before begin;
- 0600/0700 O_NOFOLLOW journals;
- 2000 lines of scrollback, oldest dropped correctly;
- the item-13 heredoc (198 lines with ! # backticks $() tabs quotes and a 4 KB line) byte-exact both raw and bracketed at the PTY.
BLOCKERS and P1s (each confirmed by a probe test and/or by me in the code):
B1, 785fe61: PASTE BREAKOUT. cmd/pomar/session.go:301-304 (:357 at 91d5ccf) wraps the payload in ESC[200~…ESC[201~ with no check, and the server has none either. An embedded ESC[201~ ends paste mode, so what follows is TYPED (Enter, shift-tab…). Refuse ESC[200~ and ESC[201~ in the payload, SERVER-side, and consider refusing other C0 bytes except tab, LF and CR unless -raw. (Same as the Architect's part-B BLOCKER.)
P1-1, 7e2033d: an operation ID isn't bound to its target. begin() keys only on kind+uid+op (server.go:627 at 91d5ccf); stop (:957) and send (:782) return the recorded result BEFORE looking up the named session. `stop -id X beta` replays alpha's "stopped" (exit 0) while beta runs, and a send replays "written" without writing. Store and compare the name, generation, text hash and take; refuse a mismatch as conflict. (= Architect H1.)
P1-2, 7e2033d/5abd471: a same-ID retry of an uncertain or partial send or stop exits 0, because recorded() always replies 200. That contradicts sessions-protocol.md:117 and :129 and breaks B1 ("UNKNOWN stays visible"). Replay the original status (409), and print the op result on 409 (client.go:87 currently drops queued, written and epoch). Related: stop replies 200 "stopped" while the journal records "uncertain" when the group remains (= Architect H3).
P1-3, 785fe61: the log isn't the program's bytes.
  - On a gap, logs.go:131-136 writes the WHOLE retained ring again and drops queued events.
  - Probe: seq 1 600000 (4.69 MB) became a 53.5 MB log with 63 log-gap records, diverging at byte 1866.
  - The cause of the gaps is an F_FULLFSYNC per chunk (:85).
  - Fix: track the logged offset, write only Data[logged-From:], drain events before a resnapshot, and batch the fsync. Keep the TAIL rather than the head after the bound, with stated retention (= Architect MEDIUM).
P1-4, 4696270 + 6db8275: the B1/6(b) hold never survives a stop, resume or restart.
  - The op journal is keyed by the random session ID and only opened for new IDs (adapter.go:100), so "pending becomes acceptance_unknown on reopen" can't be reached in production.
  - Probe: begin, then stop, then re-create the name: held_operations is [] throughout, status is not_found, a same-ID begin returns first:true, and `send "continue"` is written.
  - Key holds by name or lineage, convert pending to acceptance_unknown on t.Done, and load earlier ops at Open into unrecovered and the next generation. (= Architect HIGH.)
P1-5, 6db8275: a when-ready send can get past the hold. The held check (server.go:806) runs before awaitReady (:820, up to 10 min), and only stale is re-checked after, so a wake is written into a newly held session (probe). Re-check under the lock just before the write. (= Architect HIGH.)
P1-6, 91d5ccf: paste over 64 KiB is refused. Paste POSTs to /send (session.go:366), so maxSendBytes (server.go:266, :777) applies, and the refusal says "use paste for bulk content". The documented 8 MiB was never reachable either: decode caps the body at 1 MiB, and JSON escaping inflates it. (= Architect HIGH.)
P2 (should fix before any pilot):
- 6db8275: nil a.ops panics in send (server.go:806 has no nil guard; the view at :474 has one). The op ID then stays in_progress for ever. a.ops is also published before start() sets it. Fail closed. (= Architect HIGH.)
- 5abd471: an adapter disconnect leaves its last state (adapter.go read() returns on EOF without a reset; I confirmed it), and a when-ready send is still written (probe). Report unknown or disconnected on EOF, and require a live adapter for when-ready.
- 5abd471: a refused when-ready send burns the readiness, because it's claimed before Attach and Control (probe). That breaks the item-3 wake path until the next report.
- 5abd471/7e2033d: any same-uid process, including tools inside the session (POMAR_SESSION_STATE is inherited), can take over the adapter channel with "latest wins", unjournaled, and fake waiting-input or accepted. State the "seats never share a uid" precondition and journal takeovers (= Architect LOW).
- 7e2033d: the once-only memory is in memory and evicts after 512 (create after 256), so after eviction a retry acts twice (a probe wrote X twice) and everything is lost on restart. (= Architect H2/M2.)
- 7e2033d: reconcile reads only the first 64 MiB of an unrotated journal and ignores sc.Err, and an unreachable session is listed for one restart only. (= Architect M6.)
- An operator's typing can be silently dropped after send -take, and an attached human can be locked out. (= Architect M4.)
- 6db8275: attach input is never held, and the banner is client-side and shown once.
- 6db8275: the Darwin private copy breaks programs that find files relative to their own path (a __dirname probe; @executable_path/@rpath). The claim "never affects Claude Code, Codex" is unproven (we did NOT inspect the installed layouts). Copies are never removed from TMPDIR.
- 4696270: the Linux receipt is overclaimed (in-place writes between hash and execve; a sealed memfd closes it), and there's an fd leak per launch. (= Architect MEDIUM-LOW.)
- 91d5ccf: live acceptance goes backwards (only the latest Accepted is compared), and rec.Session isn't compared with t.ID. (= Architect MEDIUM.)
- 785fe61: non-UTF-8 bytes are silently rewritten to U+FFFD (json.Marshal). Carry base64, or refuse.
- Health markers ("approve", "Permission denied", "goroutine ") give false positives for 200 lines, scrollback is read before the screen, and nothing pins the lists to PatternVersion. Criterion 14 needs zero false alarms over 24 h.
- SUSPICION (untested): with no controlling client, terminal queries (a cursor-position request) go unanswered (host.go output drops term.Replies()), so a headless TUI start may hang.
P3 and nits:
- create errors map to usage (exit 2); the shutdown docs overstate (SIGHUP, kill, serial 3 s graces);
- detach doesn't reset alt-screen, mouse or bracketed paste;
- the epoch fence is check-then-act (= Architect M5); signalling after the reap on a reused pgid (= Architect M1);
- logs -o is 0644 and follows symlinks; serveLog has no O_NOFOLLOW;
- a torn journal line swallows the next record (= Architect MEDIUM);
- a 0-byte failure is labelled "partial"; AGENTS.md is missing exit 11;
- the Pre/PostToolUse hook shape leaves ops pending when a tool fails or is denied;
- "view=1" is the starting role, not a capability.
TESTS:
- TestAnAdaptersStateGatesWhenReadySends is FLAKY. It's TEST-ONLY (confirmed): presence_test.go:266-268 decodes successive GETs into one struct, and Detail is omitempty, so a stale "prompt" survives. The server's update is atomic under s.mu. It failed 1/40 (-race, u022) and 1/5 (u077); deterministic with a forced early GET; 60/60 with v reset per poll. Fix the test, and tell clients not to reuse a decode target.
- Untested guards (mutations that SURVIVED):
  - the peer-uid compare;
  - the journal permission, file-mode, ID-regex and fsync checks;
  - Held()'s ok paths and the held-tail append (the heart of the exact-cut claim);
  - the post-wait stale re-check and "never reports remaining";
  - the POMAR_SESSION_STATE env refusal and the latest-closes-earlier rule;
  - CLI exits 10 and 11 and -ack-unknown forwarding;
  - runes vs bytes in the cap; the copy's 0777 mode; an unbounded health scan; marker changes with no version bump; the paste bound (p1).
  - The Architect also found: forcing take=true leaves the suite green.
- The tests hard-code os.MkdirTemp("/tmp", …) in sessiond, seatterm and cmd/pomar. Use t.TempDir() or "" so a reviewer's TMPDIR is honoured.
- PRE-EXISTING on main 865cb149, NOT this stack: cmd/pomar-agent-login TestFlagsAreValidatedBeforeAnyRequest fails under umask 077. operation_id_test.go:191 creates the "open" fixture with os.Mkdir(…,0o755), which umask makes 0700, so the not-private case is private. Fix it with an explicit os.Chmod.
COUNCIL GATE (Ruling C, exact head 91d5ccf, env -i, GOPROXY=off, -mod=readonly; umask 022 AND 077):
- make -k verify: versions, no-docker, hygiene, gofmt, vet and shim passed.
- go test: 37 ok at u022 and 36 at u077, plus:
  - seatterm TestTerminateStops…, "device not configured": pty exhaustion from my own two parallel gates; it PASSES alone at both umasks;
  - the agent-login umask test above (pre-existing).
- The Swift stages are NOT_RUN effectively ("no such module 'Testing'", host toolchain).
- go test -race ./...: only the flaky test and the umask test failed.
- The agents' own -race runs: 163/0 at 91d5ccf on sessiond, seatterm and cmd/pomar, and all pass at each earlier head on the packages touched.
NOT RUN: Linux; the live binary or service, tmux, launchd; a cross-uid peer; headless Claude Code/Codex; crash or power loss; fsync cost. One reviewer's read of the installed claude/codex layout was DENIED by the permission check and wasn't pursued.
The Architect's parts A and B agree on every overlapping point. The council adds B1's server-side scope, P1-3 (log duplication), the adapter-disconnect and burned-readiness P2s, non-UTF-8, the Darwin relative-path breakage, the flaky test's cause and the pre-existing umask test bug.
Order to close, as the Architect set it: fix forward on top, no force push, keep the layer order, and send the new heads. B1, P1-1 to P1-6, the nil-ops panic and the operator lockout must close before the council's re-review and before any pilot. #128's P1 is still the bottom of the stack: fixing it first moves every base once instead of twice.
Reviewed by four review subagents of this seat (one per increment) plus my own gate. I confirmed in the code: B1, P1-1, P1-2, P1-3 (logs.go gap path), P1-5, P1-6, the nil-ops panic, the adapter-EOF state, the flaky test's cause and the umask test bug.
