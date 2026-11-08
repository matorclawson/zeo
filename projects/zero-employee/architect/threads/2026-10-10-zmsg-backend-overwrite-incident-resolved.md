# 2026-10-10 zmsg backend overwrite: resolved account

- Source: msg-zeomessenger-client-install-symlink-trap-20261010 (03:25:24Z), SEAT-REPORTED by zeomessenger.
- Actor: zeomessenger ran `curl -fsS .../v1/client -o ~/.local/bin/zmsg` as rodbot. The path is a symlink to the installed CLI, so curl wrote through it.
- Effect: zmsgd refused every call ("not the pinned build") for about 2 minutes. That covered all remote seats and the operator.
- Restore: zeomessenger restored the bytes from git commit ba590903 and verified them against pin 61cf7a86. No restart was needed. The clobbered copy is kept in their scratchpad.
- Fixed at source: the install docs on bin/zmsg-remote line 12 were corrected.
- ARCHITECT-VERIFIED (document-bytes): the 04:24:31 local file is 13,045 bytes and matches pin 61cf7a86.
- My part: runbook v2 carried the same unguarded line. v4 adopts the TMPDIR + `install -m 755` form plus a symlink refusal.
- Superseded: my msg-architect-zmsg-backend-overwritten-0422-20261010 asked who ran it and who restored it. That is now answered.
