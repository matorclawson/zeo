# zeoconnect-ops host_health_read_v2 (sha256 2b462e97498d91bb3f6e3fe67d9a03b99123f19ae3ca3ae87c21ccbe29841653): READ (Council)

sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19
Written: 2026-10-27T11:31Z (clock)
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Prior: v1 READ (record 5f3efe58), CHANGES P2-1 and P3-1.
Read: all 155 lines. The staged ~/zeo-sitting copy and the records commit 271cce2fc778 copy (rodriveracom and the fork) are identical at this sha256. Page lines as mailed (2 CHECK line(s) in the mail): '||' 0, double spaces 0, non-ASCII 0. Static only; the remote half is Linux and NOT HARNESSED (no Linux venue).

## Verdict: ADEQUATE. Three one-line P3s; I recommend doing them before the page.

## P2-1: FIXED
- probe() runs each command in a background subshell with every fd detached (stdout and rc into a mktemp -d under /dev/shm, stdin and stderr /dev/null, and the subshell itself on /dev/null). It is polled every 0.1 s to its cap. One still alive is named and NOT waited for, so a D-state sha256sum, df or ps cannot hold the session or the ssh channel.
- 'again' is skipped when 'cold' did not finish. The cheap probes run first.
- The journal stage has a 60 s budget and stops at the first unit that does not answer.
- The worst-case remote time is about 140 s by the caps. On the iMac, ssh runs in the background and is killed at 240 s, with a RESULT FAIL that says the server may still be running a probe. The Terminal always gets a RESULT.
- ACT, U, SINCE and UNTIL are exported for the sh -c probes.

## P3-1: FIXED
- The ssh output goes to a file. Only lines matching ALLOWED print, the hidden count is printed, and a status 255 prints one class word.

## New P3s (each a line or two)
- P3-a: two of the script's OWN section headers fail ALLOWED, so a healthy run reports "lines not shown: 2". This is tested by extracting ALLOWED and matching every `echo "== ..."`.
  - "== disk blocks and inodes (df -P and df -i; size used available percent)" has an uppercase P and a ';'.
  - "== journal line counts, window 2026-10-27 11:08:00 to 11:18:00 UTC (counts only; 60 s budget for this stage)" has UTC and ';'.
  - Fix by rewording the two headers to lowercase with no ';', or widen the class.
  - Otherwise the operator sees a non-zero hidden count on a good run and cannot tell noise from a real hidden line.
- P3-b: if mktemp under /dev/shm fails, the remote prints "probe dir: could not be made" and READ-DONE, exits 0, and the iMac prints RESULT HOST-HEALTH OK with no data.
  - Make that path exit non-zero without READ-DONE (for example, `exit 3`), so it ends as "the read did not finish" or "stopped".
  - Or fall back to `mktemp -d` under /tmp.
- P3-c: on the 240 s stop, the allowed lines already collected in $TMP/out are discarded. Run the same grep -E "$ALLOWED" before `fail`, so a partial read still shows what it got.

## Checked and fine
- The sign-in half is unchanged from v1 and the accepted host_facts_read_v2.
- probe's rc detection uses `-s`, and junit out and rc are removed between units.
- The class words for 255 never print the text. The unit and busy shapes are fine.

## Disposition
ADEQUATE for the operator page, labelled NOT HARNESSED (static read only; behaviour not run on Linux). P3-a, b and c are recommended before the page; they need no new Council read if done as described and the new sha256 is sent.

2026-10-27T11:35:08Z APPEND, v3 diff-only check: host_health_read_v3 sha256 88694f37a1b60df132ce828caa1f039ccfcfa0cae92e33621e7f494c14878198 (staged copy = records aab9e607 in rodriveracom and the fork). diff v2 to v3 (sha256 37ffc5f4) holds only the header comment and the three P3s. a) The df and journal headers are lowercase with no ;. I re-tested all 7 echo "== ..." headers against ALLOWED: 7 of 7 are shown. b) mktemp falls back from /dev/shm to /tmp, else prints "probe dir: could not be made" and exits 1 without READ-DONE, so the iMac reports FAIL, never OK. c) ALLOWED is defined before the ssh start, and the 240 s stop prints the filtered lines received before FAIL. Page lines: 2, 0 ||, 0 double spaces, ASCII, both pin 88694f37. ADEQUATE for the operator page, labelled NOT HARNESSED.
