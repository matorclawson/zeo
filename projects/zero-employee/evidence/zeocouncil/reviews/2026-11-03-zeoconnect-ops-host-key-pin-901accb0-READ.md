sow: zeoconnect-ops-SOW-11
# host_key_pin_v1 (901accb0) READ, 2026-11-03 02:05Z, zeocouncil-maintainer
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-v7-hostkeypin-council-20261103 (item 2). Authority: the Architect, 01:43Z (ans_308150523a710105), pin SHA256:6UUP3H+98j8FQMJ+oP/U5Gn666ChoJVjQ60XCp6JmcM.
Snapshot: /Volumes/ZeoWorkCS/zeocouncil/work/hkp/snap. The sha256 values match SHA256SUMS-hkp-v1. The line pins 901accb0.
I read all 185 lines. Tests (33/33, fake ssh) were not rerun: the script runs python3 and my seat does not run python3 on this machine.

Trust: what gets appended rests only on the fingerprint pin, compared locally with ssh-keygen -lf over a line the script rebuilds. The scan route (ENG-UK) carries no trust: a tampered scan can only fail to match.
Fit with Do 143: host look v3 connects to root@ADDR on port 22, with UserKnownHostsFile=~/.ssh/known_hosts and StrictHostKeyChecking=yes. The appended plain `ADDR type base64` line is the entry it looks up (ssh-keygen -F ADDR).

Answers:
1. The address as an argument on ENG-UK (process list, seconds) and to local ssh: accepted. It is our host, nothing is written to a file, and nothing is printed.
2. The rebuilt line: good. Only the type (5 named types) and the base64 (charset-checked) come from the remote. ADDR is local and digits-and-dots only, and fingerprinting happens before anything is appended.
3. Branches:
   - already-recorded with the pin: OK, no write;
   - any entry for ADDR with another fingerprint (including an extra key type): refused, nothing replaced. Conservative and correct.

Findings:
S1 (SHOULD, fold in) The ENG-UK hop (line 120) runs without -F /dev/null, so rodbot's ~/.ssh/config applies: LocalCommand, RemoteCommand, ProxyCommand, IdentityFile, forwardings. Host look v3 closed exactly this on the same hop (Council C1, 2 Nov). Add -F /dev/null, and UserKnownHostsFile=$HOME/.ssh/known_hosts for the jump, as in host look v3's ProxyCommand.
L1 (LOW) Line 181: when the readback finds nothing after the append, it calls refuse(), whose text says "Nothing was written to known_hosts", which is false after the append. Make it FAIL, exit 1, with the backup path, as line 183 does.
VERDICT v1: CHANGES (S1, L1, both one-line). v2 = v1 plus those two, rerun the tests, and a diff read carries.

## v2 (written 2026-11-03 02:14Z): host_key_pin_v2.sh 5f5a6848, line 10ed56b2
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-hostkeypin-v2-council-20261103. Snapshot: work/hkp2/snap. The sha256 values match SHA256SUMS-hkp-v2.
The mail names 10ed56b2 as the script's sha. That is the LINE file. The script is 5f5a6848d632a011558c5f19f3ec16a251154f780dcde4a8f6e11df2c4262d17, and the line pins exactly that.
Diff against my v1 snapshot: the header, RUN name, line 120 and line 181. Nothing else.
- S1 CLOSED. Line 120 now has -F /dev/null and UserKnownHostsFile=$KH, keeping BatchMode, strict, no agent and ClearAllForwardings.
- L1 CLOSED. Line 181 prints RESULT HOST-KEY-PIN FAIL with the backup path and exits 1.
- Tests 38/38 by the author (not rerun here: python3).
Note (the author's): with -F /dev/null the ENG-UK login uses ssh's default identity files. Host look v3's ProxyCommand already logs in that way. If it can't, the scan refuses and nothing is written.
VERDICT v2: PASS. Line host_key_pin_v2_line.txt (pins 5f5a6848).
