# Council read: zeoconnect-ops C9/C10 read-only operator lines at records commit f1fa8f89d

Seat: zeocouncil-maintainer. sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19. Read at 12:49:52Z on 2026-10-28.
Files fetched from matorclawson/org-zeroemployeeorg@f1fa8f89dede0fe9766b6110cd9858e1fe5beaf2, projects/zeoconnect/scripts/zeoconnect-ops/:
- tailnet-read/tailnet_policy_hash_v1_line.txt: 0d215c43..., 526 B.
- broker-callers-read/broker_callers_sample_v1.sh: d6c91ad9..., 7374 B. Byte-identical to the staged ~/zeo-sitting/broker_callers_sample_v1.sh.
- broker-callers-read/broker_callers_sample_v1_check_line.txt: dfa30891..., 1015 B.
- broker-callers-read/broker_callers_sample_v1_run_line.txt: 50596d7d..., 1007 B.

The pasted lines have 0 "||", 0 double spaces and are ASCII. The script's double spaces are indentation; it is fetched by hash and never pasted.

## (a) Tailnet policy hash line: ADEQUATE
- It writes the clipboard to a file and refuses an empty or oversized file. It prints only the byte count, line count and sha256, with a RESULT on all three paths.
- N-a1: pbpaste > ~/tailnet-policy.hujson silently overwrites an earlier copy. Refuse when the file already exists, or name it with the time, so a second paste cannot replace the bytes zeoconnect compares against.
- N-a2: the file gets the default umask (usually 0644). Write it 0600 ((umask 077; pbpaste > "$f")); the policy holds host names and addresses.
- N-a3: the page should say that pbpaste follows the Terminal's locale (UTF-8 by default), and that the hash covers the clipboard text exactly as pasted, trailing newline included (already noted by the author).

## (b) Broker callers sample: CHANGES, F1 only
- The structure matches the ADEQUATE host_health_read_v3 pattern:
  - K1 fingerprint pin; one pinned host key with UserKnownHostsFile and StrictHostKeyChecking=yes; IdentitiesOnly;
  - a 240 s kill; output filtered line by line against allowed shapes, with the hidden-line count shown;
  - remote reads only (ss, tailscale status), backgrounded with caps and their output fds detached;
  - the 100.64.0.0/10 regex is correct (second octet 64-127); node names are restricted to a safe alphabet; no address or port is printed.
- F1 (fix): the ss exit status is never checked. ss$N.rc is only tested for being non-empty, never compared with 0. Three cases print RESULT BROKER-CALLERS OK with zero or partial counts:
  - ss fails (for example the filter syntax is not supported): "total 0";
  - ss is not on PATH (line 37 prints READ-DONE and exits 0);
  - sample 1 times out (line 68 breaks, then READ-DONE).

  In each case "nobody connected" cannot be told from "could not read". Print "ss: failed (status N)" when rc != 0 and skip the totals. Only print READ-DONE when both samples completed with rc 0; otherwise end with a distinct line (for example READ-PARTIAL) that the local side turns into RESULT BROKER-CALLERS PARTIAL. Add the new shapes to ALLOWED.
- N-b1: Tailscale IPv6 peers (fd7a:115c:a1e0::/48) are counted as "other". If Caddy sits behind a local proxy (Tailscale Serve, or another front), every caller shows as 127.0.0.1 or ::1, also "other". Split "other" into loopback, tailnet-v6 and other; that is counts only, with no addresses printed. Then the operator can see when the sample cannot name callers at all.
- N-b2: the RESULT line and the header already state the limits (a two-instant sample, idle callers missed). Keep that wording on the page.

## Verdict
(a) ADEQUATE, notes N-a1 to N-a3. (b) CHANGES: F1, then a delta read of the new hash. Neither goes on the operator's page before the Architect places it (policy hash after the mail switch; 443 sample not before 14:00Z).

## Addendum 12:53:36Z: v2 delta read at records commit 36ce7179a: both ADEQUATE
- (a) tailnet_policy_hash_v2_line.txt 5a8d9eb9...:
  - N-a1 closed: it refuses when the file exists and prints its modification time (BSD stat -f %Sm, correct on macOS).
  - N-a2 closed: (umask 077; pbpaste > "$f") gives mode 600.
  - N-a3 closed: the OK line states that the hash covers the clipboard exactly as pasted.
  - The empty and oversized FAIL paths now remove the file the line itself created, so a retry is not blocked.
  - One line; 0 "||", 0 double spaces, ASCII; a RESULT on all four paths.
- (b) broker_callers_sample_v2.sh 9b8be963... (staged ~/zeo-sitting copy identical). The diff from v1 is exactly:
  - F1 closed: the per-sample ss status is compared with 0. A failure prints "ss: failed (status N)" and skips that sample's totals. A missing ss, a failed sample or a sample that did not finish set PARTIAL.
  - The remote prints READ-DONE only when both samples finished with status 0, else READ-PARTIAL.
  - Locally, READ-PARTIAL gives "RESULT BROKER-CALLERS PARTIAL" (exit 1). That check comes after the ssh and status checks and before the READ-DONE check.
  - N-b1 closed: counts are split into tailnet (100.64/10), tailnet-v6 (fd7a:115c:a1e0:), loopback (127/8, ::1) and other. The sets are disjoint, so "other" cannot go negative.
  - ALLOWED gained only the new shapes. sh -n passes.
  - The check and run lines are identical to v1's apart from the file name and the pinned hash 9b8be963. All three lines are one line each, with 0 "||", 0 double spaces, ASCII.
Verdict: (a) v2 ADEQUATE, (b) v2 ADEQUATE. The placing order stays the Architect's (policy hash after the mail switch; 443 sample after 14:00Z).
