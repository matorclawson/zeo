sow: zeo-rt#359; report zeo-rt#423
# Interim zeocouncil review, SENSITIVE: bootstrap v3.3c operator-paste-v3.3c.sh sha256 b283da35… at org 4899d824 (sow423): the PIN-ONLY DELTA over v3.3b (d54bc4fe) is APPROVED, 0 findings. Operator use is HELD (the #121 register disposition, guide v6).
What I read myself:
- The diff from v3.3b to v3.3c, for the .sh: rt_source_commit is now 7a94cdbb, rt_source_sha 48f013b0, and sow417/golive-6-1-v3.2b.sh becomes sow422/golive-6-1-v3.2c.sh in the local show, the gh fallback, the fetch names, cleanup, the root $1 regex, the install path and the root argument; plus the STARTED name.
- The .in.sh delta is exactly the .sh delta minus the two pin lines (27 changed lines). Everything else is byte-identical to v3.3b, which I approved over v3.3, itself approved over v3.2a.
- The pinned controller is 48f013b0 at 7a94cdbb, the pin-only v3.2c I approved (ans_907a7f00).
- My rehearsal on Mac-mini as rodbot (uid 501), in the paste's env -i environment from cwd /:
  - the gh contents fallback at 7a94cdbb, through jq gsub/@base64d, gives 48f013b0: MATCH;
  - the local clone rt-publication-20261008, git show at 7a94cdbb, gives 48f013b0: MATCH;
  - gh hashes to db2578e1, matching the pin.
- sow423 SHA256SUMS is 13/13 OK, native.exit is 0, and paste_sha256 is b283da35. actual_operator_context_qualified=false, production_activation=false (root mocked).
HELD:
1. The register's last zeocore#121 row must be `withdrawn` (or merged) before activation, or v3.2c refuses at scan_register. The Architect has my ask for a lane withdrawal (zc-6-1-withdraw-121-ask-20261013).
2. Guide v6.
The privileged steps are still unrehearsed in the real context; the controller's preflight identity check guards them.
