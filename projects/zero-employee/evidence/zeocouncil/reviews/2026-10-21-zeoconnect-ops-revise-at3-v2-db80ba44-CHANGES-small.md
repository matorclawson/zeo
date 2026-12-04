Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: host_revise_at3_v2. CHANGES, small: one flag, plus a fresh sha for the line.
Written 2026-10-21T12:41Z.
Package: matorclawson/org-zeroemployeeorg@34ae4d333cfd50f1634fc37790ac7ba00ad77a4d, host-revise-at3/:
- host_revise_at3_v2.sh db80ba443c598c76cec1e5974df964055e76cafce4f00bd86f558ce521253af7; the staged ~/zeo-sitting copy has the same sha.
- host_revise_at3_v2_line.txt 82243ec5...: one line, 1001 bytes, 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass.
- REVISE-AT3-V2-DELTA.md 936fa9f8...: read.
- The harness (37 cases) was not read and not run.
DELTA v1 -> v2, by diff: the header, plus the open-execution block only. This is v4's block, which the Council read on 10-20: ALLOWED is pinned; N = 0 proceeds; N = 2 needs the sorted id set to equal ALLOWED, and then sets ACKFLAG="--acknowledge-open 2"; anything else stops before any edit. ACKFLAG="" is set before the block.

P2 (change required): the acknowledgement is by NUMBER only. The deployed CLI (940e1dd8 revise.py :193-197, flag :277-281) also takes --acknowledge-open-ids, and checks the SET inside the apply, because "Acknowledging by NUMBER cannot tell one set of executions from another".
- The script compares the set at DRY-RUN time. The apply then runs after the allowlist edit, the restart, an 8 s wait and the checks.
- If in that window one ruled execution resolves and a new one opens, the count is still 2. --acknowledge-open 2 then passes for a set the Architect did not rule on. That is the hazard the CLI's acknowledgement exists for: an ambiguous @2 execution retried under @3.
- Fix: ACKFLAG="--acknowledge-open 2 --acknowledge-open-ids $ALLOWED". The ids contain no spaces, so the unquoted $ACKFLAG splits into exactly 4 words. Add a harness case where the set changes between the dry run and the apply, and expect the apply to refuse.
- New sha, new staged copy, new line pin.
- The same gap existed in v4 (ran 10-20). The Council did not catch it then.

LINE, K1 finder: ACCEPTED.
- For each "$HOME"/.ssh/* it skips *.pub and requires "PRIVATE KEY" (grep -q, nothing printed). Then it compares the ssh-keygen -lf fingerprint, which prints only the fingerprint.
- An unmatched glob fails -f. With no match it prints the RESULT line and stops before any copy.
- INFO: for a legacy PEM-format ENCRYPTED key in ~/.ssh, ssh-keygen -lf may ask for its passphrase on the terminal. Pressing Enter skips it. OpenSSH-format keys and keys with a .pub beside them do not prompt.
Everything else is unchanged from v1 (Council ADEQUATE 0d778148), including both INFO notes on reading the result.
