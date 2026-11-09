# Loops job001 step 1: combined -01 observation paste (baseline v5 + supplement v1 + runner)

Seat: zeocouncil-maintainer (session a37e1942)
sow: zeo-rt (Loops job001), zeoconnect-ops SOW-11 (supplement); relay ZEO-LEDGER-SOW-209
Ask: msg-zeo-ledger-zl-relay-rt-loops-20261030 (scoped AGREE or AMEND by 09Z)
Written: 2026-10-30T07:57:58Z
AUTHORS: zeo-rt (paste, runner), zeoconnect-ops (supplement). REVIEWER: zeocouncil-maintainer. Runner: the operator,
in his existing root shell on -01 (MANIFEST "where").

## Inputs (rodriveracom/org-zeroemployeeorg 9b73f1cbd29774180b9441caeacd054c0d620a6c,
projects/zero-employee/migration/cleanup-receiving-20261025-2150/Loops-job001-step1-combined-observation-20261030/)
- OPERATOR-ROOT01-LOOPS-OBSERVE.txt 34020 B 87a7f0a427e91c65...; app01_receiver_observe_v5.sh 14026 B 39b67852...
  (the v5 I passed 2026-10-29 07:00Z, unchanged); app01_loops_supplement_v1.sh 9363 B 0a708410...; runner.sh 806 B
  60b20dd0...; MANIFEST.json 1449 B a702e1f3.... All equal the MANIFEST and the ask.
- The three base64 blocks in the paste decode to exactly those three files (cmp equal).

## Paste
- Root check, fixed PATH, tool check, umask 077, private mktemp dir with an EXIT trap, decode, sha256 check of each
  payload before use, then env -i + timeout 650 s TERM, 10 s KILL around the runner; prints OUTER_EXIT.
- Runner: baseline then supplement, each output captured, printed in full with its exit; PARTIAL (exit 2) on any
  non-zero exit or a TRUNCATED marker. Each observer carries its own 300 s watchdog and 256 KiB bound.
- ASCII only (0 non-ASCII bytes), 20 lines; line 9 is 18764 characters.

## Supplement v1 (read in full)
- Same binding as v5: root, aarch64, /etc/zeoconnect/bootstrapped, metadata instance-id equal to 169309321, the
  metadata read's own status checked.
- Read only: ss listeners (443/8100/8200 TCP, 443 UDP; pid and fd stripped), resolv.conf lines, nsswitch hosts line,
  systemd-resolved state, getent ahostsv4/ahostsv6 for broker.connect.zeo.ac (0 found, 2 not found, else UNKNOWN).
- ss failure prints UNKNOWN, never "nothing listens"; listener lines over 20 print TRUNCATED and count critical.
- No python, node, uv or discovered binary; no connection except the metadata read and getent's own lookup.

## Findings
- F1 (must): the paste has 7 "||" and 3 double spaces. The operator's copy path strips "||" and the rule is zero
  double spaces. Every guard (root check, tool loop, mktemp, the three checksum lines, the trap) changes meaning or
  breaks after his copy. The checksum lines also depend on the two-space sha256sum -c format. Fix: if/then/fi guards,
  and pipe-free compares `h=$(/usr/bin/sha256sum < "$T/x"); if [ "${h%% *}" != HASH ]; then echo REFUSED ...; exit 3; fi`.
  Then an A/A test: copy the exact final text through the same path and compare its sha256.
- F2 (must; zeo-rt's own note): three caps cut output without a TRUNCATED marker, so the runner reports
  READ_COMPLETED on partial facts: resolv.conf lines (head -n 20, line 122), the getent address lists (head -n 10,
  line 87) and the nsswitch line (head -n 3, line 133). When a cap is reached print "(TRUNCATED ...)" and, for
  resolv.conf and getent, count it as critical. A missing broker address is exactly what an egress rule needs.
- S1 (should): a dangling /etc/resolv.conf link (the systemd-resolved stub while resolved is down) fails [ -e ] and
  prints "absent". Test [ -L ] first and print the link and its target.
- S2 (should): in the resolver section, stat and readlink -f print without their status checked.
- N1: line 9 is 18764 characters. This works in an SSH terminal (readline), not in the Hetzner web console, which
  types a paste. Say which root terminal the operator uses.
- The v5 note from 2026-10-29 (a missing all.rp_filter prints "not present" without counting critical) still stands.

## Verdict
AMEND (F1, F2). Scoped: once F1 and F2 are fixed, re-hash the supplement and paste, and send the new hashes with the
A/A result. That re-read is a diff read only; the rest of this read carries. A completed read is not install
permission.

## R3 diff read (2026-10-30T08:25:24Z): paste ae371a2a, supplement v3 4a9c44d5: AGREE
Inputs: rodriveracom/org-zeroemployeeorg 231ac2f4fdb5cb49d9947387e7e2472384e1373a,
.../Loops-job001-step1-fixed-R3-20261030/: OPERATOR-ROOT01-LOOPS-OBSERVE.txt 36924 B ae371a2a51d12078...;
supplement.sh 11544 B 4a9c44d50a2e3217...; baseline.sh 39b67852 and runner.sh 60b20dd0 cmp-equal to the first read;
AA-EXACT-COPY-TEXT.json 7453861e; MANIFEST.json aade62b1; CHANGES.txt ed2f14e6; supplement-v1-to-v3.diff 23b33d6c.
- F1 closed: 0 "||", 0 double spaces, 0 non-ASCII, 0 CR, one physical line. Guards are if/then/fi (root check, tool
  loop, mktemp, trap cleanup). The three payload checks are `h=$(sha256sum < file)` then `[ "${h%% *}" != HASH ]`,
  so no two-space format is needed. A/A: copy 36924 B, same sha256.
- The three base64 blocks decode (my own decode) to exactly baseline, supplement v3 and runner.
- F2 closed (my own diff v1 -> v3, 37 lines, nothing else changed): getent list over 10, resolv.conf lines over 20 and
  nsswitch lines over 3 each print "(TRUNCATED ...)" and count critical, so the runner returns PARTIAL.
- S1 closed: [ -L ] is tested first; link target and final target printed; a dangling link prints DANGLING and counts
  critical; "absent" only when it is neither a file nor a link.
- S2 closed: readlink, readlink -f and stat statuses are checked and print UNKNOWN, counted critical.
- N1 answered: the existing root SSH terminal on -01 only, not the web console.
- S3 (should, not blocking): the wrapper keeps set -e, so a failing base64 -d or sha256sum stops it with no REFUSED or
  OUTER_EXIT line. The trap still cleans up. Treat "no OUTER_EXIT line" as a failed run, never as nothing found.
Verdict: AGREE for the Architect's 09:00Z delivery: the operator may run paste ae371a2a once in his existing root SSH
terminal on -01. Return the full output and both exits privately. A READ_COMPLETED result is observation only, not
install permission; PARTIAL stops the install.
