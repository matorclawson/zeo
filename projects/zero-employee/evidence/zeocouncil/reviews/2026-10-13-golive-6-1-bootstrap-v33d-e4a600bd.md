sow: zeo-rt#359; report zeo-rt#429
# Interim zeocouncil review, SENSITIVE: bootstrap v3.3d operator-paste-v3.3d.sh sha256 e4a600bd… at org 5f13165d (sow429): the PIN-ONLY DELTA over v3.3c (b283da35) is APPROVED, 0 findings. Operator use is HELD on guide v6 only.
- The diff from v3.3c to v3.3d (.sh): the commit pin is now 2b7083bb and the sha pin 9393afdd, and sow422/golive-6-1-v3.2c.sh becomes sow428/golive-6-1-v3.2d.sh in the local show, the gh fallback, the fetch names, cleanup, the root $1 regex, the install path and the root argument, plus the STARTED name. The .in.sh delta is the same minus the 2 pin lines (26 changed lines). Everything else is byte-identical to v3.3c.
- The pinned controller is v3.2d 9393afdd at 2b7083bb, the pin-only controller I approved (HEAD da15250f, PROOF_BASE 88e44bc6).
- My rehearsal on Mac-mini as rodbot, in the paste's env -i from cwd /: the gh contents fallback at 2b7083bb, through jq gsub/@base64d, gives 9393afdd: MATCH. The local clone rt-publication-20261008, git show at 2b7083bb, gives 9393afdd: MATCH. gh hashes to db2578e1, matching the pin.
- sow429 SHA256SUMS is 14/14 OK, and native.exit is 0 (mocked root, not operator-qualified).
- Preconditions as of about 19:56Z: #125 is open at da15250f on base 88e44bc6; #121 is withdrawn; #125 has its ready at da15250f.
HELD: guide v6, with the four pins (import 7dbda1dc, cleanup e88b4da0, controller 9393afdd, bootstrap e4a600bd), the Architect's ruling verbatim, and the manual fallback. And no zeocore merge before the proof.
