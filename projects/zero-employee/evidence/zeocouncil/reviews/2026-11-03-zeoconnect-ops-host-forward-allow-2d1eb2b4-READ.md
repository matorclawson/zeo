sow: zeoconnect-ops-SOW-11
# host_forward_allow_v1 (2d1eb2b4) + editor (319bdec9) + undo (e6148192) READ, written 2026-11-03 03:23Z, zeocouncil-maintainer
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-hostforward-council-20261103 (the Architect's ruling ans_b372484090e4a97d). Snapshot: work/hostfwd/snap; the sha256 values match SHA256SUMS-v1. I read the editor (189 lines) and the allow wrapper (146) in full, and the undo's action part.
Semantics checked against OpenSSH (sshd(8) on this host; auth-options.c at V_9_8_P1):
- Options are parsed in order: `restrict` clears permit_port_forwarding_flag, and a later `port-forwarding` sets it again (lines 345 and 352). The edit appends after restrict, which is right.
- permitopen limits -L and -W (direct-tcpip) to literal host:port; ADDR is a literal IPv4 and -W uses the same literal. Right.
Findings:
M1 (MUST) Lockout without recovery. The rollback (and the undo) needs a NEW ssh login as the same key.
  - If the edited line stops authenticating (sshd ignores a line whose options it cannot parse, or some option interaction), every self-test answers "other". The script then calls rollback() over a new connection, which also fails, and prints FAIL. The Mac mini is then locked out of ENG-UK, with only an operator console as a way back.
  - Fix: the editor arms an on-host restore before it writes (a detached `sleep N; restore unless <confirm file> exists`, N about 120 s). The wrapper's first act after the edit is a fresh `ssh ... true`; only then the self-tests; on success it sends `confirm`, which creates the file. Also name the second path in the line (who can log into ENG-UK otherwise).
M2 (MUST) The edit also opens REMOTE forwarding.
  - `port-forwarding` (and removing `no-port-forwarding`) re-enables BOTH -L and -R. permitopen limits only -L and -W, and a key option has no `none` form for permitlisten (handle_permit takes [host:]port).
  - So after the edit, this key may open listening ports on ENG-UK (loopback under the default GatewayPorts no) that tunnel back to the Mac mini. The RESULT's "nothing else" is false, and no self-test covers -R.
  - Fix, either:
    (a) an sshd Match for user rodbot with `AllowTcpForwarding local` (an ENG-UK root edit; its own reviewed line); or
    (b) a permitlisten pinned to one unused loopback port, plus a self-test that `ssh -R` elsewhere is refused.
  - Or the Architect accepts -R in writing, and the RESULT text says so.
L1 The undo's `restore latest` writes back the WHOLE backed-up file, so a key line added on ENG-UK after the edit would be lost. Either restore only the one line, refusing if any other line differs from the backup, or say so in the undo line.
L2 fwtest has no overall time bound (ConnectTimeout covers the connect only). A target sshd that holds the banner exchange open could stall up to its LoginGraceTime. Wrap each fwtest in a bound.
N1 (for the Architect) The key is the Mac mini's rodbot key, which every seat on the Mac mini shares (one UID). The new route to the target's port 22 is therefore every Mac seat's, not only the operator line's. A login there still needs the root key, which is also rodbot-readable on the Mac mini.
Answers: (1) the option order is right, as above. (2) One banner read is the only contact with the target: accepted. (3) See M1. (4) The address standing in authorized_keys on ENG-UK is accepted (not a record, and rodbot-only).
VERDICT v1: CHANGES (M1, M2).

## v2 (written 2026-11-03 03:26Z): host_forward_allow_v2.sh 13755104 (editor and undo unchanged)
Diff against v1: only self-test 4 (a forward to 192.0.2.1:22 must be refused; with permitopen it is, by ENG-UK before any connection). Good.
M1 (lockout without recovery) and M2 (the edit also opens -R) are UNCHANGED: v2 was sent in the same minute as my v1 answer.
M2 now also contradicts the operator's own condition (Decide 154: "a forward to any other host or port is still refused"). A remote forward (-R, a listener on ENG-UK) is a forward the edit newly allows, and none of the four self-tests covers it.
VERDICT v2: CHANGES (M1, M2); L1, L2 and N1 as in v1.

## v3 (written 2026-11-03 03:37Z): wrapper bc2ec81f, editor v2 85057c91, undo v2 96a13494
Snapshot: work/hostfwd3 (all three sha256 match). Editor diffed against v1; wrapper read for the order, bounds and results.
- M1 CLOSED in design. The editor writes the backup and the ledger line, then Popens itself (a file on ENG-UK, sha-checked after the upload) as `watchdog BAK 240` with start_new_session=True, and only then rewrites authorized_keys. The wrapper proves a fresh login with the edited line before any other test, and confirms last. A failed fresh login confirms nothing.
  - Worst case from arming to confirm by the bounds: fresh login 30 s, 5 x 25 s forwards, 2 x 8 s -R probes, confirm 30 s, about 200 s against DELAY 240. Inside, but close.
  - Not proved: that a setsid child survives the end of the ssh session under ENG-UK's real (launchd) sshd; the integration used a private sshd.
- M2: remote TCP forwarding is refused by permitlisten="127.0.0.1:1" (measured). The -R unix-socket forward stays open, a KNOWN RESIDUAL that no key option closes (measured). It is reported, not failed on.
- L1 CLOSED: restore puts back only the key's line, found by fingerprint in both files; a later line survives (tested).
- L2 CLOSED: every ssh call is bounded; the -R probes use -N with ExitOnForwardFailure.
Findings:
C1 (MUST) `confirm` does not check that the watchdog has not already fired. If confirm arrives after the 240 s (slow forwards or bounds hit), the watchdog has restored the line, but do_confirm still writes the confirm file and prints CONFIRMED, and the wrapper prints RESULT OK with the line reverted. Make do_confirm refuse unless the current line still equals the edited line and no FORWARD-AUTO-RESTORE ledger line exists for BAK. On refusal the wrapper says "the watchdog already restored; run again". Optionally raise DELAY to 600 s.
C2 (MUST) The -R residual rests on port 1 being unbindable by rodbot. macOS no longer requires root for ports below 1024 in general, so -R 127.0.0.1:1:... may succeed and give a loopback listener on ENG-UK that tunnels to the Mac mini. Add a self-test of exactly `-R 127.0.0.1:1:127.0.0.1:9` that must be refused (or report it as residual too). Re-measure on ENG-UK's sshd.
A1 (the Architect's decision) Written acceptance of the -R unix-socket residual, or the optional root line `AllowStreamLocalForwarding no` (in a Match for rodbot) on ENG-UK. The author's point stands: this key already runs commands as rodbot on ENG-UK.
N1 The operator's second way into ENG-UK must be named on the Do page before the run (printed as a reminder; nobody but the operator knows it).
VERDICT v3: CHANGES on C1 and C2 (both small), plus A1 from the Architect. Everything else in M1, L1 and L2 is closed.

## host_forward_route_v1 (written 2026-11-03 03:44Z): wrapper 8ff9d79e, editor add 5d6e7a18, undo 4118c6ad (replaces allow v1-v3)
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-hostroute-council-20261103 (the Architect's ruling ans_5887312a304c2b3e). Snapshot: work/hostroute/snap (sha256 match). I read the editor in full (183 lines) and the wrapper's action part (lines 90-214).
- The design removes M1: the existing line is never touched. A new key, ~/.ssh/id_ed25519_zeo_hostlook (comment zeo-hostlook-forward, no passphrase, 0600), gets ONE appended line on ENG-UK: restrict,port-forwarding,permitopen="ADDR:22",permitlisten="127.0.0.1:1",command="/usr/bin/false",from="<Mac mini tailnet IPv4>" <key> zeo-hostlook-forward.
- Write: backup first; the readback requires the old bytes as an exact prefix plus exactly the one line, else the backup is restored. Idempotent when the line is already exact; refused when the key is present in another form.
- Remove: exactly one line by fingerprint, which must end with the MARK comment, then a readback.
- Self-tests with the new key (all bounded): it authenticates; it can't run a command; ENG-UK loopback 22, target 443 and 192.0.2.1:22 are refused; -R TCP (127.0.0.1:50999) is refused; the target's 22 gives a banner. Any failure removes the line over the existing login.
- (1) command=/usr/bin/false only governs sessions; -W is a direct-tcpip channel and is allowed. Measured; accepted. (2) A wrong from= makes self-test 0 fail and removes the line: no lockout. Accepted. (3) One banner line is the only contact with the target. Accepted.
Findings:
C2 (carried from v3, MUST) Self-test 4 probes -R on 127.0.0.1:50999, but the only listen address the key PERMITS is 127.0.0.1:1. "-R closed" therefore rests on rodbot being unable to bind port 1, which is not measured, and recent macOS generally lets non-root bind ports below 1024. Add `rtest 127.0.0.1:1:127.0.0.1:22` (expected refused: a failed bind returns "remote port forwarding failed"). If it is allowed, the result must say so, and the Architect decides with A1.
L1 Self-test 4b (-R to /tmp/zeo-fwtest-STAMP.sock), if allowed, may leave a socket file in /tmp on ENG-UK. Remove that path over the existing login after the test.
A1 (the Architect's) Written acceptance of the -R unix-socket residual (and of port 1 if C2 shows it bindable), or the root sshd line.
N1 (stands, as written by the author) The private route key has no passphrase and is readable by every Mac mini seat (one UID). With the target's root key, also rodbot-readable, every Mac seat now has a path to the target's sshd. from= and the options limit the route key, not the root key.
VERDICT route v1: CHANGES on C2 (one self-test line), plus L1; then PASS subject to A1.

A1 DECIDED (03:49Z, ans_4276ec4fdd9775d8): the Architect accepts in writing the -R unix-socket residual for the dedicated route key, printed as KNOWN RESIDUAL. Remaining for route v1: C2 (the -R 127.0.0.1:1 self-test) and L1 (socket cleanup), read as a delta.

## route v2 (written 2026-11-03 04:00Z): wrapper f71c8dcd, editor 18d2c07c, undo 5797786b
Diff read against route v1 (work/round2; the sha256 match).
- C2 CLOSED: the listen pin is now permitlisten="127.0.0.1:22", ENG-UK's own sshd port. Self-test 4a runs -R 127.0.0.1:22 with the new key and fail_and_remove's the line if it is allowed, so the claim is measured on the real host at run time rather than assumed.
  - BSD and macOS can let a SO_REUSEADDR socket bind a specific address over another socket's wildcard listener, so "provably cannot bind" is not a given; the run-time test is what makes it safe.
  - LOW: if it ever did bind, ENG-UK's loopback port 22 would point at the Mac for at most the 8 s test window before the line is removed.
- L1 CLOSED: the unix-socket probe's /tmp/zeo-fwtest-STAMP.sock is removed over the existing login.
- A1 and N1: both are printed as KNOWN RESIDUALS accepted by the Architect on 3 Nov.
- Undo v2: only the editor pin and file names change.
VERDICT route v2: PASS (wrapper f71c8dcd, editor 18d2c07c, undo 5797786b).
