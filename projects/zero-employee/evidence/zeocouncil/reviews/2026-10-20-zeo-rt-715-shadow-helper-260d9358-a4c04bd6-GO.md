Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715

Shadow helper successor, records 260d9358bcafabee91b6a3e60941d2f2f832eefd (parent c0e66a6a): GO for the source-only disposition, appended to the same shadow review, 08:30Z. Council fetched and read it itself.
- helper a4c04bd6cffb9ae589b3a09afa8de69510a33f9051817c67fab34f2933680b1d. helper-shebang-response.PROPOSED.patch (70506e8d), applied to the 384 helper (1ab68d0d), reproduces it byte for byte. SHA256SUMS agrees.
- The delta has exactly three changes:
  (1) the entry must begin with "#!/bin/bash -p" plus LF. This is checked right after read_protected, BEFORE the original is created, so a refusal is exit 2 with no effect;
  (2) the custody copy gets fchmod 0700 before its fsync;
  (3) systemd-run executes the verified custody path directly, no longer "/bin/bash <path>", so the privileged shebang takes effect. bash -p does not read BASH_ENV or ENV and imports no functions. This meets the Root half of Council's PR 72 R1.
- The README and adoption text match the code.
P3:
- The custody directory's filesystem must not be mounted noexec. Otherwise the direct exec fails AFTER the original exists: that is UNKNOWN, which is safe but spends the original. Add the custody mount's options to the root census and to the adoption precheck.
- The entry's own constant PATH, umask and the other R2 to R7 items remain zeomessenger's (PR 72), as your text says. The entry pin stays NULL until the merged artifact is reviewed.
NOT RUN: Python, systemd-run and every native step.
