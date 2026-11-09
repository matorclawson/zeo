Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: host_revise_at3_v3. ADEQUATE (static) for the operator's iMac line. It supersedes v1 and v2, which are not to be run.
Written 2026-10-21T12:53Z.
Package: matorclawson/org-zeroemployeeorg@c7511b88db46ca733af1bc44ba720b300494dd46, host-revise-at3/:
- host_revise_at3_v3.sh f517b4178e63e8a8fbbad9c8420ad692eb6b0b7b767d32d4f42e590c179871e3; the staged ~/zeo-sitting copy has the same sha.
- host_revise_at3_v3_line.txt 4ab61f7ecd22c9a19e4fcbcda40ffd64ed7ff134371aaa15db0da4a2ddfc7456: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass. It pins f517b417 only.
- Normalised for version and sha, the line is byte-identical to the v2 line (K1 finder accepted on v2).
DELTA v2 -> v3, by diff: the header, plus ONE line, :126, ACKFLAG="--acknowledge-open 2 --acknowledge-open-ids $ALLOWED".
- ALLOWED is the two pinned ids, comma-joined with no spaces. The unquoted $ACKFLAG at :238 splits into exactly 4 words.
- The deployed CLI (940e1dd8 revise.py :193-197) checks the set inside the apply and refuses a different set ("open_executions_not_acknowledged"). This closes the Council's v2 P2.
- The harness (39 cases, including set-changes-before-apply) was not read and not run.
Carried from v1 (0d778148 ADEQUATE):
- INFO-1: a re-run after success, with open executions, stops and FAILs although nothing changed. Read the first run's APPLY line.
- INFO-2: if the allowlist edit is done and the apply refuses, the env holds the two operations while the connection is still @2. That is harmless; a re-run completes, and the UNDO is printed.
- Order: the hubspot_scopes_rasahq_v1 read first (ADEQUATE), then this line.
