# zeoconnect-ops host_health_read_v1 (sha256 1ee92375cbf1bc36e37302118c5e6a2b19433b1d85952c941155e992775f97a0): READ (Council)

sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19
Written: 2026-10-27T11:27Z (clock)
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Read: all 98 lines of the script. The staged ~/zeo-sitting copy and the records commit 94c816ddb76e copy (in both rodriveracom and the fork) are byte-identical at this sha256. I also read both page lines: 0 '||', 0 double spaces, ASCII only, with the E23 hash-only compare and a RESULT on every path. Static only: the remote half is Linux and was not run anywhere.

## Verdict: CHANGES (P2-1, small fix). The sign-in half and the page lines are fine.

## P2-1: the 20 s caps do not hold in the very stall this read is meant to diagnose, and three probes have no cap at all
- The trigger is the web consumer's actuator sha256sum timing out (11:13:55Z). The likely causes are an I/O stall or a process stuck in D state.
- `timeout 20 sha256sum` sends SIGTERM at 20 s and then WAITS for the child to exit. A reader in uninterruptible sleep does not exit on SIGTERM, and not even on KILL, so timeout blocks and the remote script blocks with it.
- `df -Pk` and `df -iP` (stat of a stalled /srv), `ps -eo` (reads /proc of D-state tasks) and `systemctl` have no timeout at all. The journalctl timeouts have the same limit as above.
- ServerAliveInterval and ServerAliveCountMax only end a DEAD connection. A live connection whose remote command hangs answers keepalives forever. The iMac has no `timeout`, so nothing bounds the operator's session.
- Result: in the bad case the operator's Terminal hangs, with no RESULT line.
- Fix, on the remote side only:
  - run each probe in the background with all three fds redirected (stdout to a file in a `mktemp -d` under /dev/shm, plus </dev/null and 2>/dev/null);
  - poll with `kill -0` once a second up to its cap;
  - if it is still alive, print `<probe>: still running after N s (not waited for)` and move on without `wait`;
  - otherwise read its file through the same shape filter;
  - remove the tmp dir at the end.
  The stuck process is left behind (nothing could kill it anyway). With its fds detached, the ssh channel still closes.
- Also skip the `again` sha256sum when `cold` did not finish, so you do not start a second stuck reader.
- Order: run the cheap non-filesystem probes (load, cpus, vmstat, D-state count) FIRST, so they are printed even if a later probe sticks.

## P3-1: the "every printed line is shape-filtered" claim is not literally true
- ssh runs with 2>&1 into OUT, and OUT is echoed whole. So an sshd Banner, remote `sh: X: not found` messages and ssh's own diagnostics print unfiltered.
- No secret path exists today: hashes go to /dev/null and journal text only to wc. But either filter OUT line by line against the allowed shapes, or reword the claim to "every remote probe line is shape-filtered; ssh and shell diagnostics pass through".

## Checked and fine
- The K1 fingerprint check, the single-entry pinned host file and its fingerprint check, the host character set, ONE ssh session through the jump host with IdentitiesOnly, StrictHostKeyChecking=yes, a private known-hosts file, and BatchMode with no agent or forwarding. These match the accepted host_facts_read_v2.
- `--check` signs in to nothing.
- vmstat columns $13 to $16 are us, sy, id and wa for procps (a newer trailing gu column does not shift them).
- The unit regex, the zero-count suppression and the 60-unit cap are fine.
- The exit handling: 255 is a connection failure, other non-zero codes are a read failure, and READ-DONE is required.

## Harness
- A stub harness on ENG-UK (macOS) would prove only the stubs. Do not build it for this read.
- Instead, after the fix, one behaviour check on any Linux box: point ACT at a file in a FUSE/sleep mount, or replace sha256sum with `sleep 60`. It should show "still running after 20 s" and READ-DONE within the caps. If no Linux venue is available, say so on the page as NOT HARNESSED.
