sow: zeo-rt#359
# Interim zeocouncil SENSITIVE re-review: golive-6-1-v2.sh (sha256 19a227fdb1754109d577ff31cfd40fff60036e115feb958efd79e3aeab3e54f6) at 162f636d, and operator-paste-v2.sh (sha256 3cfd3a73e16d2267a6e5c10dd448f36f431dbd1a7c21d589149f114ef64bd4e7) at f733e884; evidence at d2b76c55

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (1 HIGH, 2 MEDIUM, 7 LOW)
**Reviewers:** two independent interim zeocouncil review sessions (one on the controller, one on the paste), subagents of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.**
- **Static review:** no script, test, gh, launchctl, sudo, perl or python was run. The only platform checks were stat, dscl read, man lockf and jq on a made-up string.
- **The development session confirmed the HIGH and the signal gap in the source.**
- Both blobs hash as claimed and are unchanged at d2b76c55. The template differs from the paste only in the two pins. SHA256SUMS is 5/5, and SHA256SUMS-rendered-v2 (9589a326) is 6/6.

**The v1 findings:**
- **Fixed:** H1 to H4, M1 to M5, M7, M8 and L1 to L6.
- **H1 is fixed in code, but its test still can't catch it.** The paste checks `%u:%Mp%Lp`=0:1777, and on matormini that reads 0:1777. But test-bootstrap.py l.25-29 still prints st_mode&0o7777 whatever the format, so a regression to %Lp would pass.
- **H3:** a kernel lock (fd 9 lockf -s -t 0) is taken before argument parsing. A second paste gets BUSY (exit 6) and is never routed to --undo. sudo closes fd 9 for the children, and the lock releases on a crash.
- **H4:** v1 is installed before the bootout, and a non-plan job is booted out even on drift.
- **M1:** ref and branch main, and the gate binds #120's veto_revision to the read-back blob (l.460, 481-487).
- **M2:** a register scan before activation and again in the gate (l.198-207, 491), bootout on the first sight of the merge, and a recount of merged plus already-handled.
- **M4:** the run plist is bootstrapped from root-private inputs, and the on-disk plist stays plan.
- **M6 is PARTLY fixed:** the root deadlines now use the bounded /usr/bin/perl watchdog with a process-group kill, but the gtimeout part stays open (MEDIUM 2).

**HIGH 1: the veto PUT can never be sent** (controller l.142-147; the lift uses the same helper).
- content_put writes `$rootdir/private/veto-put.json`. private/ is root:wheel 0700 (l.384), and the file is 0600 (umask 077, l.6).
- api() then runs `sudo -n -H -u rodadmin … gh api … --input "$rootdir/private/veto-put.json"`. rodadmin can't open it, so gh fails before sending anything.
- api_status becomes 000, the marker is absent, and the run fails at l.454 (veto-PUT-not-reconciled).
- lift_veto then finds the marker absent, nothing rejected and the sha still S0, so it reports unresolved. The result is UNDONE recovery=incomplete (exit 7), and every later paste or --undo repeats it. The lock and the zeocore freeze would stay forever.
- It fails closed (no veto, never live), but the run can't succeed.
- The fixture masks it, because its sudo mock runs as the same uid (test-controller.py l.93-97, 164).
- **Fix:** `--input -` with `< "$rootdir/private/veto-put.json"`, so root opens the file and gh inherits stdin. Add a fixture or native check where `sudo -u` really drops access.

**MEDIUM 1: the signal gap and a false "not-needed"** (agrees with the Architect's MEDIUM).
- finish() runs `trap - EXIT ERR` (l.252) before `trap '' INT TERM HUP QUIT` (l.253), and the l.312 handler doesn't ignore signals first. So a second signal there exits inside the EXIT trap with no recovery and no final line.
- The paste (l.76-78) prints "UNDONE recovery=not-needed" whenever no result line arrives, including a SIGKILL after the controller started.
- **Fix:** make `trap '' INT TERM HUP QUIT` the first statement of finish() and of the l.312 handler. Have the root program write a STARTED marker before running the controller, and once it's seen, print "recovery=unknown; paste again to recover".

**MEDIUM 2: gtimeout isn't pinned, and it runs as rodadmin with the operator's GitHub token in reach** (the Architect has this as LOW L-c; the council holds MEDIUM).
- The "operator-selected digest" is whatever /opt/homebrew/bin/gtimeout contains when rodbot's paste hashes it (paste l.20-26). /opt/homebrew is rodbot:admin 775. The controller only re-checks that same digest (l.398-403).
- The binary runs as rodadmin and, through snapshot-7a's DEADLINE (lib l.41, 66), wraps gh with rodadmin's GitHub token. It runs minutes after a sudo password was typed on the same tty.
- Agents run as rodbot, so this is an escalation path from the agent account to the operator's credentials.
- **Fix:** pin a reviewed coreutils digest as a constant, as GHHASH is pinned. Or install a root-owned `gtimeout` shim on the bounded perl watchdog in $rootdir/tools (only `--kill-after=5s 45s` is used), which also removes the brew step. The Architect's `sudo -K` at start helps the sudo half but not the token half.

**LOW:**
1. **An uncertain add that never landed stays pending forever** (l.155-160). When gh exits with no HTTP status line, record "not sent". An absent marker with sha == S0, after the bounded child is gone, means not applied, because the CAS sha forbids a later landing.
2. **Lock-cleanup failures are mislabelled** (l.289-294, 307), agreeing with the Architect's L-b: after PROVED or MERGED it prints UNDONE with exit 2, and l.307 prints not-needed while the lock dir remains. Keep PROVED or MERGED-LATE and exit 7.
3. **The test fixtures:** the stat mock ignores the format (H1), and the su mock runs /bin/bash -c, but rodadmin's UserShell is /bin/zsh (dscl), so the `%q`/$'…' text has never been parsed by `zsh -c`.
4. **Long silences:** up to about 15 minutes with no output (plan l.479, proof wait l.504-534). Log `waiting elapsed=Ns` every 30 seconds, and say in the paste that a second paste only reports BUSY.
5. **brew and gh read the script's stdin** (paste l.22, l.29), agreeing with the Architect's L-d. Add `</dev/null` and HOMEBREW_NO_AUTO_UPDATE=1. Also add `</dev/null` to the packet-loop children (controller l.428-435), which inherit SHA256SUMS.
6. **Exit codes are inconsistent:** a paste abort exits 2 with not-needed (l.6), the controller's not-needed exits 1 (l.306-308), and REVIEW-v2 says 2.
7. **The Architect's L-e, L-f and L-g:** SUDO_USER is injected by `env -i` (paste l.70), so check the real invoking uid. A crash between l.378 and 388 leaves a lock with no state. Every paste leaves /private/var/tmp/zeo-golive-verified.* behind.

**Disagreement with the Architect's L-a:**
- Requiring #121's refusal reason to be the operator veto would make the gate FAIL whenever #121 isn't clean. Decide refuses on mergeable_state before it reads the veto (merger.go about l.260-271), and #121 is `blocked` today.
- The veto proof is the #120 veto_revision binding, which v2 already has. Keep "every other receipt refused" as is.

**INFO:**
- The snapshot (l.464) has no deadline of its own.
- A single-argument `exec @ARGV` (l.85) goes through shell parsing on metacharacters; prefer `exec {$ARGV[0]} @ARGV`.
- The binary check (l.394) uses %Lp, which ignores setuid; use %Mp%Lp.
- An M2 residual rests on the procedural Core freeze: a new zeocore PR that turns ready, approved and clean after l.491 could merge in pass 2, and l.522 only detects it afterwards.
- The fd form of lockf is in this Mac's man page.
- bash 3.2 is clean.
- A re-paste after PROVED prints UNDONE (PR-not-open), exit 2. Document that the first PROVED is authoritative.
- After a complete UNDONE, a re-paste starts a fresh attempt. Confirm that's intended under the freeze.
- The Architect's "prove in the receipt" list is agreed: the binary 0188f8e0 built from the source read, config v1 live:false and v2c zeocore-only (this review couldn't read the staged config), the snapshot created_at versus the journal time, and the contents of snapshot-7a.sh.

**Nothing found** merges more than one PR by design, leaves the merger live after recovery, lifts the veto before plan is restored, or runs unverified code as root.
