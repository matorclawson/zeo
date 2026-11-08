# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-hetzner-bindings-20261012 at d54621ea74b12fc58e01bfaa64fa518f871680c8 (Hetzner preparation)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a held design packet (0 blockers, 5 lows, 4 info) · **SENSITIVE:** a root provisioning script, Caddy, DNS cutover and rollback
**Condition:** fix the LOWs before READY-TO-CREATE, and rehearse on a disposable VPS before the production run. The script has only been syntax-checked, never run on Linux.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no script was run and no network was used. The branch was re-read before sending.
- 5 commits over this council's approved 9030e9b8: 39 files, all added. Every SHA256SUMS verifies (7, 2, 3, 5 and 14 files). The manifest digest 9818fe88… matches SOW4 and SOW5.
- **provision-v1.sh** (`/bin/sh`, `set -eu`) refuses before any change unless:
  - it runs as root on Ubuntu 24.04, on one of the two architectures;
  - the manifest digest is 64 hex;
  - each key file holds a single-line ssh-ed25519 public key, with the admin and deploy keys distinct;
  - SSH sources are public IPv4 /32 only;
  - there's no existing or interrupted footprint (an intent marker makes a re-run refuse).
- **Install:** package autostart is suppressed (policy-rc.d plus a trap), and Caddy is stopped, disabled and masked. Packages come from the distro archive only, with no curl|bash and no third-party repo.
- **Accounts and network:** the deploy user has a nologin shell, no authorized_keys and no sudo, and its key is kept only as a pending file (0600). ufw allows 22 from the /32 sources, plus 80 and 443. The ACME email is passed at run time and its allowed characters keep the sed substitution safe. No secrets.
- **Caddy:**
  - HSTS max-age 3600, with no preload and no includeSubDomains;
  - the CSP is exactly zeo-site 9f48c40's meta CSP plus `frame-ancestors 'none'` (settling zeo-site #2's INFO);
  - www and http redirect 301 to the apex;
  - six allowlisted paths, with 404 otherwise;
  - no browse, no proxy, and the admin API off.
- **DNS:** the records match the hashed dig evidence. TTL is lowered to 300 with an 1800 s wait, and rollback restores the exact old records (honestly a Vercel 402). No DNS credentials.
- **The consumer binding is disabled:** enabled false, target_access_granted false, no timer or unit, the key never authorized, and only the fingerprint committed.
- SOW4 and SOW5 are HELD, and nothing is claimed run or live.

## Findings
1. **LOW:** sshd uses the first value it finds, and `zeroemployee.conf` sorts after a `50-cloud-init.conf` that may set `PasswordAuthentication yes`. `sshd -t` checks only syntax. Name it `00-zeroemployee.conf`, then check the effective `sshd -T` values (passwordauthentication no, kbdinteractiveauthentication no, permitrootlogin prohibit-password) and fail if they differ.
2. **LOW:** `PermitRootLogin prohibit-password` is called temporary, but no step ever sets it to `no`. Add one after the admin session is proved.
3. **LOW:** Caddy's source and version are undecided. Ubuntu universe's 2.6.x has no security commitment without Pro, and `protocols h1 h2` depends on the version. Choose universe with a minimum version check, or Caddy's signed repo with its key fingerprint pinned, and fail below the minimum.
4. **LOW:** unattended-upgrades is assumed, not installed or checked. Add it, and check `APT::Periodic::Unattended-Upgrade` is 1.
5. **LOW:** a mistyped SSH source can lock out new sessions, since ufw is enabled without checking that the current session's IP is among the sources. Refuse unless `${SSH_CLIENT%% *}` is in SSH_SOURCES, or a console-run flag is given.
6. **INFO:**
   - The script has never run on Linux (only `sh -n`, --plan and the local refusal), so rehearse on a disposable VPS.
   - The manifest self-check can't protect against a tampered script; the operator's check of the 9818fe88 digest before transfer is the control.
   - `admin off` breaks the packaged unit's reload, so restart instead, as the README says.
   - curl is installed but never used.
   - "No CAA at observation" has no hashed `dig CAA`, and TXT records weren't captured either; capture both before cutover.
