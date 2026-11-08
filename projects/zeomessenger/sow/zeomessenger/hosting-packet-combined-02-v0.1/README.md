# Combined -02 action v0.2 (DRAFT for the council's single review): H1, BUILD0, optional Runtime block, Messenger SHADOW, end of the hold

**sow:** ZEOMESSENGER-SOW-26 (hosting) / zeomessenger-SOW-31 (store-v2 shadow) / ZEO-RT-SOW-707 / zeo-rt-SOW-715. Implements section 3 to 9 of `RUNBOOK-combined-02-v0.1-DRAFT.md` as ONE operator paste with ONE final RESULT line (the Architect's 17:11Z order). **Nothing here has been run on -02.** H1 stays the OPERATOR'S decision: the paste takes `a` or `b` as its first argument and refuses anything else, so there are two pinned run lines and he pastes the one he chooses.

## The two lines (generated per reviewed commit; the ones in this packet are CANDIDATES, see "Pins")
- `a`: reboot -02 onto the installed kernel, then the rest. `b`: the same plus a hold on unattended-upgrades (timers and service stopped) for the whole run, ended at the end.
- Executes as the operator in his own terminal on the Mac mini with the existing Mac-mini key (BUILD0_KEY) and the pinned host key: the same route and identity H1 and the first reset used. Nothing new is introduced; no agent forwarding.

## What it does, in order; it stops at the first failure and says which stage
1. **Snapshot, then pins** (council, #56 early review): every file it will run (the BUILD0 v0.11 driver, the two BUILD0 confs, the shadow binary, unit and installer, and Root's optional Runtime block) is COPIED into a private directory (mode 700) first; the copies are hashed against their pins BEFORE anything touches the host; only the copies are used afterwards. The operator line does the same for `combined-02.sh` and its conf. A mismatch means no ssh at all; a file swapped on disk after the check is not what runs (tested).
2. **Host check**: the host answers to `zeo-internal-production-02`.
3. **H1**: (b only) mask and stop ONLY `apt-daily.timer` and `apt-daily-upgrade.timer` (unattended-upgrades.service and the apt-daily services are left alone: the BUILD0 reset compares running services with the baseline), after checking the dpkg/apt locks and live apt/dpkg processes are idle; prove both masked and inactive; then reboot, wait (bounded) for a NEW boot id, and require the running kernel to equal the newest installed `linux-image` and no `/var/run/reboot-required`.
4. **BUILD0 reset** (the v0.11 driver `reset`) if `/root/build0/baseline` exists; skipped (and said so) if it does not. Must end `RESULT: PASS BUILD0 is wiped`.
5. **BUILD0 run** (the v0.11 driver `all`, the single invocation council C1 requires). Must end `RESULT: PASS BUILD0`.
6. **Runtime block** (optional; Root's script, pinned): run only if the conf names it; must end `RESULT: PASS`. If absent, the final line says `runtime-NOT-INCLUDED` (it does not claim Runtime).
7. **Messenger shadow**: copy the pinned binary, unit and installer to `/root/zmsg-shadow`, re-hash them ON the host against the pins, run `install-shadow.sh` (own user `zmsgdel`, unix socket only, tokens never printed, health and a synthetic roundtrip). Must end `RESULT: PASS install-shadow`.
8. **End of the hold** (b only): restart the timers and prove they are active; if they are not, FAIL loudly and say to resume them by hand.
The final line is `RESULT: PASS combined-02: <stages passed>; the Messenger service is a SHADOW...` or `RESULT: FAIL combined-02: <reason> (stage <name>, exit <n>); stages passed: <list>`.

## What it does NOT do
Remove the Mac-mini key from root (runbook section 8, a K1 session), the host hardening steps (V, 3p, 3a, 3d, P, R: the host packet, reviewed separately), Runtime stage 3 itself (Root's block, optional here), any cut-over of mail, any change to the Mac mini store, anything on any host but -02.

## Pins: how the final lines are made
`tools/gen-combined.sh COMMIT OUTDIR` builds the shadow service reproducibly (CGO off, linux/arm64, -trimpath, commit stamped) at the exact reviewed COMMIT in a clean detached worktree, copies that commit's unit and installer, writes `combined-02.conf` and the two run lines with every sha. The candidate output for `0a0c399` (a fork branch head, NOT reviewed and NOT merged) is in `/Volumes/ZeoWork/zeomessenger/tmp/combined-candidate-0a0c399/`; its pins exist to test the generator, not to run. The FINAL lines are generated after the council names the reviewed ref. The v0.11 BUILD0 confs and run lines exist (`/Volumes/ZeoWork/zeomessenger/build0-02/build0-v11-*.conf`, `RUNLINE-v11-reset.txt`, `RUNLINE-v11-all.txt`) and their shas feed the conf.

## Evidence
`tests/combined-test.sh` (v0.2): 38 passed, 0 failed, against a ssh stub (no host) AND the REAL output of build0-drive.sh d9579a8b (tests/fixtures/real-driver-*.out, last line `RESULT: PASS build0-drive <verb> finished`). v0.1 also covered: happy path in both modes, one final RESULT line, the reboot happens once, a changed pinned file is refused before any ssh, another host name refused before the reboot, a host that never returns fails (no hang), a wrong kernel after the reboot fails, a failed reset or build stops everything before the shadow, no baseline skips the reset, the optional Runtime block (pass and fail), a damaged binary refused before the installer, a failed installer fails the whole run, mode b: still-active timers fail BEFORE the reboot and a hold that cannot be ended is a FAIL. The installer has its own 15-case test (`tests/deliveryd-install-v1.sh` on the store branch), the service 5 cases, the BUILD0 v0.11 packet 124 + 47.

## Council's early #56 points that concern this action (ans of 17:41Z)
1. Snapshot before hashing: done (above). 2. Pins at the approved ref, toolchain recorded: `tools/gen-combined.sh` prints `go version` and builds at the exact commit. 3. Runbook section 6 puts the shadow at D-C after a proven backup/restore, and this action installs it inside the H1 line: that needs an ARCHITECT DECISION (the Architect's 17:11Z order puts the shadow in today's deliverable; this README follows that order and says so; if the decision is D-C, the shadow stage comes out of this line with one edit).

## Limits (stated, not hidden)
Never run on Ubuntu 26.04 or on -02; the stub is my emulation of the remote commands, so a command that behaves differently on the host (for example `systemctl is-active` output when a unit does not exist) is a risk the first run would show; the reboot is issued through ssh and the wait is bounded at about 5 minutes; Hetzner may need longer on a cold boot, in which case the line FAILS at stage "H1 reboot" and a re-run will find the host up with `reset-not-needed` or `reset-pass` as appropriate (the stages are re-runnable in that order, stated not tested on the host). The Messenger service code is new and unreviewed; the shadow takes no real mail.

## v0.2 changes after the council CHANGES verdict (740b656e)
- Acceptance is written from the driver's REAL output (fixtures), not from lines I assumed; a PASS without the driver's final line is refused.
- known_hosts is pinned (PIN_KNOWN_HOSTS) and snapshotted with the other files; the census gate (EXPECT_ROOT_FPS) requires root's authorized keys to be exactly the approved set.
- Old logs are copied off first with shas; the run refuses if `/root/build0/run.started` exists; H1 is skipped if already satisfied.
- Variant b's hold is persistent (masked units), re-checked after the reboot, and ended on EVERY exit; if it cannot be ended the final line says so in words.
- A NOTE in a BUILD0 PASS gives `RESULT: HOLD` (exit 3) for the Architect; nothing after it runs.
- Driver output is shown indented (`    | `) so only ONE unindented RESULT line exists.

## After a stop
There is no automatic re-run. Read the stage in the last line. FAIL before the reboot: nothing changed on the host except a hold (ended on exit). FAIL after BUILD0 started: do not rerun the line; use the driver verbs `status`/`reset` per the v0.11 README. HOLD: send the NOTE text to the Architect. If "HOLD NOT ENDED CLEANLY": `systemctl unmask apt-daily.timer apt-daily-upgrade.timer && systemctl start apt-daily.timer apt-daily-upgrade.timer` through a K1 session. Console fallback if the host does not return from the reboot.

## v0.2.1 (after the council's 25c96614 review)
- P0 fixed: the guard is a LIVE build process (`pgrep -f 'build0-[b]uild.sh'`), not the `run.started` marker (it stays on -02 from the first run); a test has the marker present and no process.
- P1 fixed: mode b masks only the two timers; busy test is the dpkg/apt locks and live apt/dpkg processes.
- The run line is brace-grouped; the generator refuses unless the driver, known_hosts and both confs hash to d9579a8b, 81c6388f, cf5cbe63, bf82e56e.
- Notes: the expected reset NOTE (7.0.0-38 drift) stops the line as HOLD by design; after the Architect accepts it, a re-run finds no baseline and goes on to 'all'. A NOTE on 'all' means a re-run repeats 'all'.
- Still open (named, not done): Runtime stop; readbacks compared with reviewed sets; the D-C decision for the shadow stage; operator page; more tamper tests.
