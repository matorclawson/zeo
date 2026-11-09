# zeoconnect-ops host_allowlist_loops_add_v1 (35789d3c): operator line read

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Read at: 2026-10-28T15:33:41Z
Inputs (hashed copies in work/loops-allowlist/, fetched from records commit c31ae544e on matorclawson/org-zeroemployeeorg):
- host_allowlist_loops_add_v1.sh 35789d3c72d2311a8f7829b0353eb8957795858ca5b97d9f8c8471d1d45bc858, byte-identical to ~/zeo-sitting
- host_allowlist_kit_add_v1.sh at the same commit 73149b26f7994ac352e50750f81013b8e353c86ffc275577db876ccb9bfdb6b2
- the check and run lines, the 26-line kit-to-loops diff, GRANT_STEPS.md
- allowlist_read_loops_v2.sh 83e38914; the zeoconnect catalogue at 7958b5fd

## Disposition: ADEQUATE
- The delta is exactly the shipped diff: my own diff of kit v1 against loops v1 gives the same 14 changed lines (comments, usage, OPSADD, two RESULT labels, backup name, the OK text). The edit core is unchanged: lock, refuse a symlink or an existing tmp or backup, exactly one key line, backup first, other lines cksum-compared, owner and mode compared, every old and new name read back, one restart, NRestarts unchanged, /healthz 200, journal scan, restore on any failure, idempotent.
- Names: the twelve match the v2 read list exactly, and all twelve exist in the 7958b5fd catalogue. Left out of the catalogue's 17: loops.contact.import, loops.contacts.remove_chunk, loops.lists.import, loops.newsletter.update_campaign and loops.newsroom.list_mailing_lists. The catalogue has no send operation.
- No device is added (DEVICE_ID is unset in both lines).
- Lines: one line each; zero "||" and zero double spaces. The run line is the check line without --check. The hash pin is 35789d3c. Every path prints a RESULT: no K1, no temp dir, copy failed and hash mismatch each print FAIL; fail() prints a RESULT; ssh 255 fails; no REMOTE-DONE fails.

## Notes (not blocking)
N1 The Broker restarts once (8 s wait plus checks). Run it when no newsroom or Loops job is mid-call.
N2 import_chunk passes the host gate here; the application page is the owner's gate. Per the recurring-jobs proposal (v4 10145381), no Loops contact push runs before an unsubscribe read is pulled first, and the catalogue still has no such read. On the application page, leave import_chunk unticked until that read exists, unless the operator decides otherwise. GRANT_STEPS step 3 already says to tick it only if the newsroom should import.
N3 This line uses K1 from the operator's iMac ~/.ssh by fingerprint. Nothing secret is printed; the allowed-device count is printed, never an id.
