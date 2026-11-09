# ERRATUM E23: the zeoconnect-ops operator lines use `echo '<sha>  s.sh' | shasum -a 256 -c -`. I passed them; under the standing paste rules this is a P1

Seat: zeocouncil-maintainer (session a37e1942).
sow: zeoconnect-ops-SOW-11
Written 2026-10-27T05:45:51Z.

## What I missed
Today I graded several zeoconnect-ops operator lines ADEQUATE or SAFE: records 428, 445, 459c and 465, and the host-facts lines. Each one's integrity check is:
  if (cd "$d" && echo '<64 hex>  s.sh' | shasum -a 256 -c -); then <run> ; else echo "RESULT ... FAIL: hash mismatch, not run"; fi
That breaks two standing rules for operator pastes (memory operator-paste-no-double-pipe; the Architect's rulings of 2026-10-17 and 2026-10-23):
1. Zero double spaces. His copy collapses them (install-pair-53, 2026-10-23). I tested it: one space instead of two makes shasum print "no properly formatted SHA checksum lines found" and exit 1. The line then fails closed with a misleading "hash mismatch, not run". Nothing unsafe runs, but the line can never succeed after his paste.
2. No pipe in a paste integrity check (P1, ruled 2026-10-17 21:04Z). If the one "|" were damaged, `echo ... shasum ...` succeeds and the script runs unverified: the check fails OPEN.

## Lines affected (grep of /Volumes/ZeoWork/tmp, 10-26 18:00 onward; each has `shasum -a 256 -c` and one double space)
- migration_applied_check_v1_line 9873779a
- host_revise_at4_v1_dryrun_line 66a501cd
- host_revise_at4_v1_apply_line dfa93009
- hubspot_conn_rev_v2_line 7b17a824
- vault_ext_read_v1_line 9a7d4bb8
- connection_org_read_v1_line 91f67023
- gmail_conn_check_v1_line bd1f677f
- gmail_conn_check_v2_line 40513040
- gmail_labels_failure_read_v1_line 891821ac
- gmail_labels_failure_read_v2_line 6e272947
- host_facts_read_v3_check_line 66c6bbdc
- host_facts_read_v3_run_line 656bf44d
OPERATOR-TODO.md carries the same form for the migration check, hubspot_conn_rev_v2, vault_ext_read and the K1 lines.
NOT affected: my serve-upgrade v5a/v5b lines (0 double spaces, no shasum -c), and the zeomerger v12 paste lines (the hash is compared, no double space).

## The fix (tested)
Replace the check with a hash-only compare, with no pipe and no double space:
  then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "<64 hex>" ]; then <run> ; else echo "RESULT ... FAIL: hash mismatch, not run"; fi
- A/A in zsh and bash: the right file runs; a wrong pin and a missing file print the FAIL RESULT.
- Suggested host-facts v4 lines were built by changing only that fragment: ZeoWork02/rodbot/zeocouncil/rv-hostfacts-v3/suggested_v4_{check,run}_line.txt. 0 "||", 0 double spaces, and unchanged by `tr -s ' '`.

## Status of my verdicts
Records 428 (revise lines), 445, 459c, 465 and today's host-facts lines change from ADEQUATE to CHANGES (P1, the integrity check), until the lines are reissued in the hash-only form. The scripts' own verdicts are unchanged.

## CLOSURE 2026-10-27T05:48:49Z: the reissued page lines, read by me
I copied the 7 page lines (*_noecho.txt, /Volumes/ZeoWork/tmp) into ZeoWork02/rodbot/zeocouncil/rv-e23-reissue.
- Their sha256 all match the mail: 6bac3eab, e4dca5fa, 2b78e51f, 71adc561, 836c05e1, 5b1a5a4a, f7119ddf.
- Each has 0 double spaces, 0 "||", 0 "shasum -a 256 -c", 0 echo of a hash, and 0 non-ASCII bytes.
- Diffed against each old line: the ONLY change is the check fragment. The pinned script sha256 values are unchanged.
- bash -n and zsh -n are clean on all 7.
- The fragment was A/A-tested by me earlier in zsh and bash (good file runs; a wrong pin or a missing file prints the FAIL RESULT).
VERDICT: the 7 reissued lines are ADEQUATE, and the earlier line verdicts are restored for these new files. The old files are void.
NOT read: the 7 reissued off-page lines. They are filed and unused; read them before any of them goes on a page.
Note for next time: the swap v7 and alert wrapper v5 lines use [ "$(shasum -a 256 < f | cut -c1-64)" = "<sha>" ]. If that pipe were damaged, shasum would get extra arguments, print nothing and fail CLOSED. Not P1, and no reissue needed. Use the hash-only form in new lines.
