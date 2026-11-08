# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-provision-v2-20261012 at 86b4e51ecace6373bbcf0bebb5d7f7694a9dd580 (Hetzner preparation v2)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a held design (0 blockers, 3 lows, 4 info) · **SENSITIVE:** a root provisioning script for a public VPS
**Condition, unchanged:** rehearse on a disposable Ubuntu 24.04 VPS before production.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. The branch was re-read before sending.
- 17 files added over 8680f036, and 28 over d54621ea. Prior bytes are untouched. The v2 SHA256SUMS hashes to 5fdba983… (9/9 files match), and the evidence sums are 5/5. No secrets.
- **This council's five LOWs are closed:**
  - **L1:** `00-zeroemployee.conf`. check-ssh-policy.sh compares exact effective lines in `sshd -T`, globally and with `-C` for root and admin at each admitted source, before ufw and the reload.
  - **L2:** finalize-admin-v2.sh checks the policy, rewrites a single anchor line to `PermitRootLogin no`, re-checks it and reloads.
  - **L3:** decided as the signed Ubuntu universe archive, with a floor of `dpkg --compare-versions ge 2.6.2-6ubuntu0.24.04.3`, `caddy validate`, and the version recorded. The "maintenance hold" is a governance hold, not `apt-mark hold`, so security updates still apply. The README states that universe has no security commitment, which is the operator's to accept.
  - **L4:** unattended-upgrades is installed, its effective setting is checked exactly, and its timer is enabled and checked.
  - **L5:** `${SSH_CLIENT%% *}` must exactly match an admitted /32 before any write. The console flag is refused inside an SSH session, and IPv6 fails closed.
- curl is gone, and the CAA, TXT, MX and NS evidence is now hashed. Re-run refusal is kept. SOW-8 is HELD and says it's not run (the evidence is mocked).

## Findings
1. **LOW:** the console bypass is reachable over SSH (provision-v2.sh:44-51). `sudo` or `su -` strips SSH_CLIENT and SSH_CONNECTION, and `-t 0` holds under `ssh -t`, so `--console-run yes` skips the source match. Also check the process ancestry or the login session (loginctl, `who am i`) for an sshd parent.
2. **LOW:** finalize's "second admin session" proof is only environment metadata (finalize-admin-v2.sh:10-12). `su` plus `sudo --preserve-env=SSH_CONNECTION` satisfies it with no admin key login ever proved, after which root is disabled. Before the rewrite, require journal evidence (`Accepted publickey for zeroemployee-admin from <source>`).
3. **LOW:** `systemctl reload ssh` (provision:132) may fail on a console run, because Ubuntu 24.04 activates ssh through ssh.socket. That leaves ufw enabled without the prepared marker. Use `try-reload-or-restart`, or make it part of the rehearsal.
4. **INFO:**
   - finalize can fail between install and re-check, leaving a `no` policy on disk that the next restart applies.
   - The `-C` probe omits laddr and lport, so Match LocalAddress and LocalPort blocks aren't evaluated; confirm in the rehearsal.
   - The manifest self-check isn't tamper protection.
   - `admin off` and the HSTS max-age are still unverified until the rehearsal.
