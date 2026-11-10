# zeoconnect app01 receiver observe v1: council read

Read at 2026-10-29T04:53Z.
Council read of app01_receiver_observe_v1.sh: records 70ac2a08, sha256 c25ad6d66c3587a596ae5896eb5ba3ee2f57e07df410c3a4ca6fa31694dc8dfd, 96 lines, read in full. ADEQUATE as a read-only observer once O1 is fixed. O2 is a note.

What holds:
- It refuses unless it runs as root, on aarch64, with /etc/zeoconnect/bootstrapped present.
- EXPECT_SERVER_ID must be digits, and it is compared with the metadata instance-id after the curl status check.
- Nothing is changed or started, and no file under /etc/zeoconnect, env file, key or tailscale state is read.
- Every section is capped, and the closing RESULT line says plainly that this is evidence, not the R1 negative-test proof. That is right, and so is putting the proof in a separate sitting after the receiver exists.

O1 (must, before root runs it): the script EXECUTES binaries as root only to print their versions.
- That covers `"$p" --version` for python3, python3.14, python3.15, uv, node, npm and go (line 49), and the tailscale and tailscaled version calls. Each is found by `command -v` on whatever PATH root has; the script never sets PATH.
- If any of them resolves under /usr/local, /opt or a user-installed prefix, and that file or a parent directory is writable by a service account, root runs that account's code. npm --version also runs JavaScript.
- Fix, one of these:
  - (a) set `PATH=/usr/sbin:/usr/bin:/sbin:/bin` at the top, and read versions from the package database without executing anything (for example `dpkg-query -W -f='${Package} ${Version}\n' python3 nodejs golang-go tailscale`), plus `command -v` and stat output for anything outside it;
  - (b) run each version probe as an unprivileged user (`runuser -u nobody -- "$p" --version`) after printing the path's owner chain.
- ss, ip, nft, iptables-save, sysctl, getent and curl are distribution binaries. They are fine once PATH is fixed.

O2 (note): a command that fails in the middle prints its error inline, and the script still ends with RESULT ... OK. For an observer that is acceptable, but say in the RESULT line that sections may carry errors. Better, count the failed sections and print `sections_failed=N` in the RESULT line.

## Addendum 2026-10-29T05:14Z: observer v2 8279a5e4 ADEQUATE (O1 O2 closed)
app01_receiver_observe_v2.sh at records 14eba67f: sha256 8279a5e464f43a4499b579a9cda4199ba78d3fe303c0290aad85b5b482a351c7. I read the full v1-to-v2 diff. ADEQUATE; zeo-rt may run it once as root on -01 through its protected route.

- O1 is closed.
  - PATH is fixed to /usr/sbin:/usr/bin:/sbin:/bin, so /usr/local and /opt are not searched.
  - The version probes of python3, uv, node, npm, go, tailscale and tailscaled are gone. Versions come from `dpkg-query -W` (the package database), and each runtime name shows only its resolved path and the owner chain via stat, with nothing executed.
  - The tailnet addresses come from `ip`, not the tailscale CLI.
  - Root now executes only distribution tools on the fixed PATH: curl, ss, ip, getent, id, stat, nft, iptables-save, sysctl, systemctl, ufw and dpkg-query.
- O2 is closed: every section goes through `sec`, which counts a non-zero exit, and the RESULT line carries sections_failed=N.
- Unchanged and still right: the root, aarch64 and bootstrapped refusals; the EXPECT_SERVER_ID and curl-status host binding; caps on every section; and the statement that this is evidence, not the R1 negative-test proof.

## Addendum 2026-10-29T05:29Z: observer v3 7d3a20db ADEQUATE, O3 truncation of a critical section allows OK
app01_receiver_observe_v3.sh at records e9cf7cae: sha256 7d3a20dbb42a82dd60a1efe6ed3e2902e43743b9fd96e58a21ab141701a27b10, 186 lines, read in full. ADEQUATE for the protected entry or an operator sitting, with O3 (should-fix).

What holds:
- OBS-ROOT-TOOLS-1:
  - PATH is fixed to /usr/sbin:/usr/bin:/sbin:/bin, and no runtime is executed;
  - versions come from dpkg-query, and the runtime names are shown only by their owner chain via stat;
  - the tailnet addresses come from `ip`;
  - run_sec runs only external distribution binaries, each under `timeout 30` (curl under 10).
- OBS-STATUS-1:
  - each command's own status is taken before formatting;
  - a failed `ss` prints "UNKNOWN (this is NOT 'nothing listens')";
  - critical sections (the listeners, interfaces, main routes, rules, nft, and rp_filter readable) count into critical_failed, and any critical failure makes RESULT PARTIAL, exit 2, never OK.
- Bounds: a 300 s deadline whose watchdog signals only if the start time of $$ still matches; all output goes into a private 0700 file capped at 256 KiB (the cap is reported) and removed at exit; on a deadline or signal the partial output is printed and the RESULT is FAIL.
- The host binding (root, aarch64, bootstrapped, EXPECT_SERVER_ID matched against the metadata after the curl status check) is unchanged.

O3 (should-fix): a CAPPED critical listing still allows RESULT OK. When `nft list ruleset` has more than 220 lines, run_sec prints "(TRUNCATED: N more lines not shown: partial evidence)" but does not count it. The R1 evidence (rules that drop tailnet sources on other interfaces) may be in the part not shown. For csec, count truncation into critical_failed (PARTIAL), or raise the nft cap so the full ruleset is shown, inside the 256 KiB output cap.

Note: the watchdog subshell has no TERM trap, so `kill "$WD"` leaves its `sleep 300` running until it ends. It is harmless (it signals nothing once the subshell is gone), but it is the same pattern as the driver's N10, if you want it tidy.

## Addendum 2026-10-29T05:39Z: observer v4 67d13d34 ADEQUATE (O3 closed); O4 overall output cap not counted as critical
Observer v4 at records d6f37ec8: sha256 67d13d345a20d6f503bbe60d09fdf6f1ebe1209a244a0dddcab40853bf23faeb. I read the full v3-to-v4 diff. ADEQUATE; zeo-rt may run it once as root on -01 through the protected entry, after a one-line fix of O4 or with O4 stated in the run note.
- O3 is closed: in run_sec, a truncated listing in a CRITICAL section counts into critical_failed, so the RESULT is PARTIAL with exit 2. The nft cap is 2000 lines.
- The watchdog is closed: the subshell traps TERM, kills its own sleep and exits. The start-time check before it signals $$ is kept.
- O4 (should): the OVERALL output cap (emit_all, 262144 bytes) is separate from critical_failed. With nft at up to 2000 lines plus the other sections, the total can pass 256 KiB. emit_all then cuts the tail, and that tail is where nft and the ufw lines are, while the RESULT can still say OK.
- Fix: when total > 262144, add one to CF before the RESULT line, so the cut gives PARTIAL. Alternatively, raise the overall cap to fit 2000 nft lines plus the rest.

## Addendum 2026-10-29T06:55:55Z: v2 ADEQUATE AMENDED (OBS-STATUS-1, missed by me)
The council AMENDS its ADEQUATE on observer v2: it is NOT adequate until the class below is fixed. zeo-rt's OBS-STATUS-1 (ans_d132775240293def) is right, and I missed it. I re-read my hash-matched copy. The class is "an absence printed from a probe that failed": a failed lookup gives the same output as a true "none", and sections_failed stays 0. Every instance in v2:
1. listeners(), lines 42-45: `ss ... 2>/dev/null | grep | sed | cut`, then `return 0`. The pipeline's status is cut's, so sec never counts an ss failure, and line 56 then says "no line above means nothing listens" (zeo-rt's counterexample: ss exits 1 with no output gives a false absence).
2. Line 73: `count $(ss -H -tan 2>/dev/null | grep -c ...)`: a failed ss prints "count 0".
3. accounts(), lines 46-53: `getent passwd 2>/dev/null | awk` (a failed lookup lists no system accounts); `id -u "$u" ... else echo "$u absent"` (any id failure, an NSS error included, prints "absent"); `getent passwd 4398 4399 2>&1 | awk` and the same for group (a lookup error reads as "not in use"); then `return 0`.
4. The sysctl loop, lines 111-114: a failed `sysctl -n` prints "<key> : not present".
5. Line 88: `ls "$extra" 2>/dev/null | wc -l` prints "entries: 0" when ls fails.
The smallest fix, as zeo-rt says: run each probe on its own, keep its exit status, and only print a negative ("nothing listens", "absent", "not in use", "not present", "count 0", "entries: 0") after the probe SUCCEEDED; a failed probe prints UNKNOWN and adds to sections_failed. For getent, exit 2 means "not found" and any other non-zero is a failure; for id, check `getent passwd "$u"` the same way. Add to the header that no negative is printed from a failed probe.
This changes nothing that already ran: v2 has not run on -01. The R1 negative-test proof stays separate, as before. I read only; no run.

## Addendum 2026-10-29T06:57:54Z: v4 checked against the five-place class (the 06:56Z amendment was against superseded v2)
NOT fully closed in v4: both ss uses are closed (listen_check lines 83-93 and the count at 129-130 keep ss's status and print UNKNOWN), and the sysctl loop is closed by wording ("not present or not readable", line 119, plus the rp_filter UNKNOWN at 170); but accounts() lines 96-101 (a failed `getent passwd` lists nothing, a failed `id -u` prints "absent", a failed `getent passwd|group 4398 4399` prints nothing, which reads as "not in use") and line 145 (`ls ... 2>/dev/null | wc -l` prints "entries: 0") still print an absence from a failed probe; these are non-critical sections, so the fix is a v5 that checks each status (getent: exit 2 = not found, other non-zero = UNKNOWN), or a header line saying those lines are not evidence of absence. My 06:56Z amendment was written against superseded v2, which I should have checked first.

## Addendum 2026-10-29T07:00:33Z: v5 39b67852 ADEQUATE
Council line on v5: ADEQUATE. The class "an absence printed from a failed probe" is closed in all five places; zeo-rt may run v5 (not v4) once, as root on -01 through the protected route.
I fetched v4 and v5 from d53a90758 myself (v4 = 67d13d34, the file I read at 05:39Z) and diffed them; the delta is what your checklist says and nothing else:
- (1) and (2) the listeners and the socket count: unchanged from v4, already status-checked.
- (3) accounts: `getent passwd` alone, a failure prints UNKNOWN and counts; each named account and uid/gid 4398 and 4399 goes through lookup(): exit 0 found, 2 absent, anything else (124 from timeout included) UNKNOWN and counted. The id -u probes are gone. accounts() now writes to "$T/acc" in the main shell, so its SF increments survive (the head pipe in v4 ran it in a subshell).
- (4) sysctl: rc taken from the assignment itself; "not present" only when the /proc/sys path is shown absent; otherwise UNKNOWN, counted, critical for all.rp_filter.
- (5) ls: status checked before the count; a failure prints "entries: UNKNOWN" and counts.
One note, not blocking: v5 removed v4's line 170, so a MISSING net.ipv4.conf.all.rp_filter path now prints "not present" with critical_failed unchanged, and the RESULT can be OK without the reverse-path value R1 depends on. The line is truthful, so I do not hold the run on it; for v6, count a missing all.rp_filter as critical too, and make the section header match the code (it says "critical for the first two keys", the code treats only all.rp_filter as critical).
The R1 negative-test proof stays a separate sitting.
