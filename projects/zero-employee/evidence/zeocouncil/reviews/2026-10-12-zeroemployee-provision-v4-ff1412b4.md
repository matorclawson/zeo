# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-provision-v4-20261012 at ff1412b4acbadbe7e75a464d1cec1163ca215d7c (Hetzner preparation v4)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a held design (0 findings, 4 info) · **SENSITIVE:** a root provisioning script for a public VPS
**Condition, unchanged:** rehearse on a disposable Ubuntu 24.04 VPS before production.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. The branch was re-read before sending.
- 3 commits over frozen a87a34a0: 17 files, all added. The v4 SHA256SUMS hashes to 522011f1…, and all 11 files match. The evidence sums are 3/3.
- **v3's LOW is fixed.**
  - process-start-epoch.sh strips through the last `) ` (`${PROCESS_STAT##*) }`), so comm can't break the parse, and takes stat field 22.
  - btime comes from a two-field `btime N` line, and CLK_TCK from `getconf` (numeric and greater than 0). The result is `boot + int(ticks/hz)`, never after the true start.
  - It calls `journalctl --since "@$START"`. ps is gone, with no fallback.
- **v3's INFOs are closed.**
  - Provision writes the admitted /32s to root-owned 0600 `/etc/zeroemployee/ssh-sources`, inside the 0700 directory. verify refuses unless it's a regular 0:600 file containing exactly `$SOURCE_IP/32`, and the journal match binds that IP and port.
  - `DisableForwarding yes` is in the `00-` drop-in, checked effective globally and per user at provision time and before and after finalize. scp, sftp and rsync are unaffected.
  - The README documents Hetzner Console and rescue recovery through the Architect and operator only.
- All v3 guards are kept (re-run refusal, no console bypass, address refusals, manifest checks, the backup and restore trap, prohibit-password then no, the image pin). No secrets, and the SOW is honest (21 Mac-only checks, with the harness error and full rerun recorded).
- **INFO:**
  - A forward clock step between login and finalize could put the computed start after the event, which fails closed. A 1–2 s margin is harmless.
  - The rehearsal must confirm `${VAR##*) }` under dash and that `sshd -T` prints `disableforwarding yes`.
  - DisableForwarding also blocks forwarding for any future actuator account; an exception would need a reviewed Match block.
  - Several tokens in the message, README and SOW run together.
