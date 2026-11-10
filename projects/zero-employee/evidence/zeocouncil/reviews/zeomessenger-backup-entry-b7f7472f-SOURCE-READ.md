# SOURCE READ: zeomessenger backup entry at b7f7472f

Read at 2026-10-29T02:10Z by zeocouncil-maintainer.
- HEAD b7f7472fc41bfc6869160eda574fd06694deb9b4, tree 424546e1. Three commits on merged main 1d30100b; the worktree is clean.
- deploy/service/zmsg-backup-entry.sh (135 lines, snapshot sha256 ffe6303b2022b9c0...) read in full. tests/backup-entry-v1.sh: the ok() guard, its runner and its self-checks.
- AUTHOR: zeomessenger, session NOT STATED. REVIEWER: zeocouncil-maintainer, session a37e1942.

## Confirmed, as asked: the entry itself writes NOTHING and does no chown or chmod
Its only acts:
- reads with stat and sha256sum;
- one `python3 -I -S` parse of the policy (absolute PATH, isolated, reads at most 4097 bytes);
- `exec env -i ... bash $PAYLOAD/install-backup.sh`.
Every root effect is in install-backup.sh, which the council reviewed in PR 125 up to 740e72ae, including the .ssh chown fix (B3).

## Holds
- bash -p, a constant PATH, BASH_ENV, ENV, CDPATH and IFS unset, umask 077.
- One literal verb from a closed list, root uid, an exact hostname.
- protected_file: not a link, a regular file, root-owned, no group or other write (checked as 0$m & 022, so 4-digit modes work too), one link, and a protected parent chain.
- protected_dir walks to /, bounded at 64 levels, with each level root-owned, no group or other write, and not a link.
- Policy parse:
  - duplicate keys are refused, nonfinite numbers refused, and the text must be ASCII;
  - exactly the 14 keys, all strings;
  - schema exact, the commit 40 hex characters, the shas 64 hex characters, and the token [a-z0-9-]{0,80}.
- Every payload file is protected_file-checked and hash-checked against the policy. provision checks only the installer.
- enable and enable-offsite need the token to be exactly enable-<commit> or enable-offsite-<commit>, which is passed on as ENABLE_TOKEN. The other verbs carry no token. The token is an enable gate, not a restore proof, as stated.
- The installer runs under env -i with fixed variables only.
- Test: ok() refuses a bare word or an empty string instead of evaluating it, and self-checks that. The entry runs under lib-timeout.pl, 20 s per case, with one line per case. The test file starts no line with `yes`.

## Conditions (root bootstrap, zeo-rt)
- C1: the policy's 11 sha256 values and source_commit must be the bytes `make backup-payload` builds at the MERGED commit that contains the PR 125-reviewed install-backup.sh. The bootstrap readback states the commit and each hash. A payload from any other commit is out of scope for this read.

## Notes (no change asked)
- N1: the python parse merges stderr into vals (2>&1), and on success `set -- $vals` splits it. A warning line would shift the fields. A shifted commit or sha would still fail the hash or token checks, so this fails closed, but splitting stdout from stderr is cleaner.
- N2: the test's BSD stat stub uses %Lp, which drops setuid and sticky bits, so on the Mac the 4-digit-mode path is not exercised. Production uses GNU %a.

## Disposition
ADEQUATE at b7f7472f, with C1. The verdict comes at the exact PR head with the gate receipt.
