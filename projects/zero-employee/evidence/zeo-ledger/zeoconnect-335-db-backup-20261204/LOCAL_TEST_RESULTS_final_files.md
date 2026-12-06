sow: zeoconnect-ops-SOW-11

# Retention report, Box key and sub-account scripts, sweeper, restore test v6: tests on the Mac mini (29 Oct 2026)

**Status:** FINDING. Same conditions and limits as the earlier records (stand-ins for sftp, hcloud and ssh-keyscan; throwaway PostgreSQL 17.11; generated test copies with pins filled in the copy only). Nothing ran on -01, against the Box or against Hetzner.

| Script | Case | Result |
|---|---|---|
| retention report | a fixture Box with 9 daily and 6 weekly receipted sets, an unreceipted folder, a receipted partial folder, a partial unreceipted folder, a stray file and an odd folder | daily 7 KEEP and 2 OUTSIDE, weekly 4 KEEP and 2 OUTSIDE, 2 UNRECEIPTED, 1 PARTIAL, ODD counted for both classes, nothing printed from odd names |
| retention report | one of the newest 7 daily sets loses a file | that set is MISSING; the older sets move into the window (the report keeps more, never less) |
| retention report | stand-in command log, box listing before and after | only `ls` (20) and `df` (1) were used; the box is unchanged |
| retention report | listing fails / df fails / extra argument / empty Box pin / receipts log missing | `FAIL ls` / capacity `na` and OK / `FAIL pre01` / `FAIL pre02` / `FAIL pre02`; no private directory is left |
| first draft of the report | produced MISSING for old receipted sets that had been pruned, and read the df columns wrong | both fixed before this record (a pruned older set is not an alarm; df uses columns 1 to 3) |
| Box keygen | `--check`; no `EXPECT_SERVER_ID`; wrong id; the real run; a second run | check makes nothing; refused; refused; key pair 0600/0644 and a one-line known_hosts with the pinned fingerprint, the public line printed; the second run refuses to overwrite; no work directory left |
| sub-account script | missing or wrong `FP_DB`; `--check`; first apply; second apply | refused before the box; check changes nothing (no create call); creates, installs exactly the one key (hash read back), password reset; the second run installs nothing and creates nothing |
| sub-account script | the SFTP install fails | the account is put back to safe (SSH off, external off), the script stops; a rerun after the fix completes |
| sweeper | an old kept run directory with a live postmaster, a recent one, an old unconsumed test file and identity; the restore lock held | with the lock held nothing is swept; then the old directory (postmaster stopped first), the old test file and the identity are removed, the recent directory stays |
| restore test v6 | live postmaster in a kept directory; a failed start | stopped by validated PID and the directory removed, the restore OK; failed start leaves no process |
| restore test v6 | a version of N5/N7 signalling where the pattern could match another process | not tested (needs a second process whose arguments contain the path) |

**Not tested:** the systemd units (no systemd here), the real Hetzner API and Box (flags, user names, `df` output), real age, custody, bash 5, GNU tools, the real OpenSSH client.
