# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-provision-v3-20261012 at ccc308d6c0ccd6a1160881ec6927682dabe4fa00 (Hetzner preparation v3)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a held design (0 blockers, 1 low, 4 info) · **SENSITIVE:** a root provisioning script for a public VPS
**Condition, unchanged:** rehearse on a disposable Ubuntu 24.04 VPS before production. Fix the LOW before that rehearsal, because finalize can't succeed with it (it fails closed).
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. The branch was re-read before sending.
- 2 commits over 95513abc: 17 files, all added, with the earlier packets byte-unchanged. The v3 SHA256SUMS is da54bf0d… (10/10), and the evidence sums are 4/4. No secrets.
- **v2 LOW 1 is closed.** The console bypass is gone (`--console-run` is now an unknown option). An empty SSH_CLIENT or SSH_CONNECTION refuses, the transport metadata must agree with itself, the local side must be IPv4 port 22, and the session IP must be an admitted /32.
- **v2 LOW 2 is closed in design.** verify-admin-session.sh walks the PPid chain from /proc (up to 64 steps, with a cycle guard) to an `sshd` ancestor. It reads the journal filtered on that `_PID`, `_COMM=sshd`, `--boot` and `--since <ancestor start>`, and requires an exact `Accepted publickey for zeroemployee-admin from <IP> port <port> ssh2: … <fp>`, with the fingerprint taken from the single installed key. su from root is refused, because its event says `for root`.
- **v2 LOW 3 is closed.** It runs `try-reload-or-restart ssh.service` when the service is active, otherwise requires ssh.socket active, and never restarts the socket.
- **The v2 INFOs are addressed.** The `-C` probes include laddr and lport. On failure, finalize restores the backed-up prohibit-password policy, which already passed its check, including on signals, and a failed restore fails closed when re-run. Re-run refusal is kept.
- SOW-10 is HELD, with its 29 checks all local and mocked, and native behaviour stated as not run.

## Findings
1. **LOW:** `--since "$START"` (verify-admin-session.sh:22, :26) gets `ps -o lstart=` output such as `Mon Oct 12 22:23:57 2026`. systemd's timestamp parser most likely rejects the month-name form (and single-digit days get a double space), so journalctl fails, "SSH journal is unavailable", and finalize fails every time. That fails closed, since root stays prohibit-password, and the fixtures test only the awk matcher. **Fix:** compute the start from /proc/$PID/stat field 22 plus btime in /proc/stat and pass `--since @<epoch>`, or convert with `date -d`. Check the format natively in the rehearsal.
2. **INFO:**
   - verify doesn't require the session's source IP to be an admitted /32, and the drop-in doesn't set `DisableForwarding yes`, so a loopback admin login through a forwarded agent would pass without proving the public SSH path. Persist the admitted sources and match them, and add `DisableForwarding yes`.
   - The ancestry walk depends on the name `sshd`. OpenSSH 9.8 and later name the session process `sshd-session`, which fails closed. Keep the image pinned, or accept both names after the rehearsal.
   - The provision gate still trusts environment variables that a console root could export deliberately (the source match still applies).
   - Document the Hetzner rescue and root-password reset as the recovery path once root login is disabled.
