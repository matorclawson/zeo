Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-209; Architect msg-architect-20261027T184113Z-0ff983
REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:44:38Z

# zeomerger PR 20 release: check, install and explain lines, ADEQUATE

Files: check-line.txt sha256 2cd8a4588e2d3b5ffe942b9f5c4a9f01d10f1439487ffd06dbd62f1ad78b998d; install-line.txt a67f8414bd1d9f00e1bedcd3531ab20496c73daa7817dc4a59f3f298a35550ff; explain-line.txt ad8a464dd5fda9ebb76338d3023017a4f3ae3e855b2cd2c7833479d7a5b3a129. Each is one line, with zero double spaces, zero '||' and ASCII only.

Verified by me against live bytes:
- The release dir's zeomerger is 7e66521a and its RELEASE.json is 95f9e574.
- RELEASE.json: commit 8f0196c5, signed true, two_build_equal true, independent_caches true, binary_sha256 7e66521a.
- zeomerger main = 8f0196c5, with parents 8d9415b5 and fc18662e: the reviewed head is the second parent.
- The packet installer zeomerger-install-v12.sh is 6a738190, the delta I read in records item 493, and the lines pin exactly that hash in the copy check.

Checks on the lines themselves:
- The check and install lines are byte-identical except for the mode word (diffed). Each refuses on mktemp, copy or sha256 mismatch with a RESULT, copies into a root-owned mktemp dir, and execs the pinned installer with the release values.
- Explain: it refuses unless the installed binary is the pinned 7e66521a, then runs `zeomerger explain` as _zs-zeomerger, with a RESULT on both branches. `$?` in the else branch is the explain status.
- The undo line comes from the installer after install (stamp-bound), as the installer design intends. The generator command for it is named.

ADEQUATE. Order: check, then install, then explain after the next pass.
