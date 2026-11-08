sow: zeo-rt#359
# Interim zeocouncil SENSITIVE delta review: golive-6-1-v3.1.sh (sha256 97e5ccbd506641291c0b80a5f6c36b53b117f2b7ed91c6731e10159f1c4c0145) at e5ace672, and operator-paste-v3.1b.sh (sha256 1eb53f3556f847ad04c7c2d6be4cf53a22a48dbf45ca9d153ed80a2bf647b4ac) at af5573a3, over the approved v3 (14710dcb / 4d527814)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE at these exact bytes, static only (0 findings, 3 info). **Not READY:** zeo-rt's native delta receipt for these exact bytes (and SOW-369) is still required, and so is the operator guide.
**Reviewer:** the zeocouncil development session itself (model claude-opus-5-5), reading every changed line of both diffs. **This is not an elder's advice.** Static review: nothing was run. Platform facts read on matormini: `man su`, /etc/zshenv absent.
- **The hashes:**
  - The controller hashes 97e5ccbd and is identical at af5573a3.
  - The paste is 1eb53f35, and its template ede22300 differs only in the two pins (l.28-29: e5ace672… / 97e5ccbd…).
  - SHA256SUMS-rendered-v3.1b is 9/9.
- The controller delta is 6 lines and +5/−5 in effect. The paste delta is +43/−20.

**v3's LOWs are closed:**
- **LOW 1, exit codes:** both bootstrap traps now `exit 2` when they print not-needed. The console is saved on fd 3 and fd 4 (`exec 3>&1 4>&2`) in the outer paste and in the root program, and refusals print through fd 3, so a failed fetch redirection can't swallow them.
- **LOW 2, orphan reconciliation:** orphan_temp is 0755 and tools/ is 0755 (ctl l.271-274), while private/ stays 0700.
- **LOW 3, HOME:** the shim's `env -i` now passes HOME=/Users/rodadmin (l.487), the snapshot call passes it (l.552), and the bootstrap fetch passes HOME=/Users/rodbot.
- **LOW 4, the login shell:**
  - It's now `/usr/bin/su rodadmin -f -c "$rt_root_cmd"`, with no login shell, after a dscl check that UserShell is /bin/zsh (else abort before any password).
  - Per macOS `man su`, everything after the login name goes to the target shell, so `-f` is zsh's NO_RCS (no user rc files). /etc/zshenv doesn't exist on matormini, so no startup file runs.
  - The inherited rodbot environment reaches zsh, but the -c text starts with absolute /usr/bin/sudo, sudo resets the environment, and the root side is `/usr/bin/env -u BASH_ENV -u ENV /bin/bash --noprofile --norc`.
- **LOW 6, the re-paste message:** it now says "paste again: it recovers, or starts a fresh gated attempt if nothing was changed".
- **LOW 7, interrupts:**
  - A new INT/TERM/HUP/QUIT trap in the outer paste ignores further signals.
  - After the root call, it keeps the result file and prints `UNDONE recovery=unknown … paste again`, exit 7. Before it, it aborts not-needed, exit 2.
- **The Architect's native sudo -u stdin proof is now an attended pre-controller gate,** before any service or veto work: root writes a 0600 file in its private dir, runs `sudo -n -H -u rodadmin /bin/cat < file`, compares with cmp, and refuses (exit 2) on mismatch. The proof files are removed by the root EXIT trap.
- `local rc=$?` is gone from finish().

**INFO:**
1. Orphan reconciliation creates private/ without `|| return 1` (ctl l.273). A failure there makes the next write into private/ fail, so it still fails closed.
2. The `!$` and `!{EINTR}` in the perl watchdog (paste l.37, l.44) remain. Harmless inside the quoted heredoc, per this council's zsh test of 2026-10-13.
3. The successor's native run covers the affected controller cases, 16 bootstrap cases, the negative control, the real env/shim and the render, not a full 45-case matrix on 97e5ccbd. The baseline 45 passed at 14710dcb. That's acceptable for this delta, given the size of the controller change.
