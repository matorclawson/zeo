sow: zeoconnect-ops-SOW-11 (Architect msg-architect-arch-batch-v7-no-backups-20261018). Council review of the production ZEOconnect host census /Volumes/ZeoWork/zeoconnect-ops/key-swap/census/census-before-20261018T131759Z.txt (141688 B, sha256 c370d10d9e844217f015df9a69a249024a30ede52143b51d2170f51c5264f0e5, verified; mode 0600; 938 lines). It was taken after key-swap step 2 and before step 3, per zc-zcops-keyswap-9b83-v1's order. Verdict id zc-zcops-census-before-c370-v1.
VERDICT: ADEQUATE. No unknown door; the state is exactly what step 2 should leave. Step 3 v3 may proceed (its approval stands).
DOORS:
- Root's authorized_keys holds exactly 2 keys: the old one (SHA256:XTJdtm..., no comment) and K1 (SHA256:K8mxaQ..., zeo-internal-admin-20261017). The step-2 backup .bak-zc-keyswap2-20261018T131536Z holds only the old key.
- No other user has an authorized_keys file.
- sshd effective for root: prohibit-password, pubkey yes, password no, trustedusercakeys none, authorizedprincipalsfile none, authorizedkeyscommand none, AuthorizedKeysFile .ssh/authorized_keys .ssh/authorized_keys2.
- sshd_config.d holds only 10-zeoconnect.conf (92 B, Oct 8).
ACCOUNTS: uid 0 is root only; login shells are root and sync; the sudo group is empty; adm is syslog only; sudoers is stock plus @includedir with 90-cloud-init-users (135 B, not dpkg-owned; the cloud-init default) and README.
PERSISTENCE:
- The units are stock Ubuntu, Hetzner cloud-init and snapd, plus caddy, tailscaled, zeoconnect-broker, zeoconnect-web and the zeoconnect-intake timer.
- Non-package systemd files are only the four zeoconnect units and caddy.service.d/zeoconnect.conf.
- cron: stock; no user crontabs.
- No /etc/ld.so.preload.
- profile.d is stock apart from 01-locale-fix.sh (Apr 20, with .bashrc and .profile at the same time).
- /usr/local/bin is empty; /usr/local/sbin holds zeoconnect-hubspot-intake (Oct 12, 0750); /usr/local/lib/python3.14 (the app runtime).
- dpkg --verify: only the Caddyfile is modified (expected) and apparmor.d/disable is missing (benign).
LOGINS: 640 Accepted lines, all publickey for root, 0 Failed or Invalid lines in the window.
- 634 with the old key from [operator-home-egress], 2026-10-08T03:30 to 2026-10-09T04:34 (the provisioning bursts).
- NONE between 2026-10-09 and 2026-10-18.
- Today, from [operator-home-egress]: the old key at 13:15:35 (step 2) and K1 at 13:18:00 (the census run).
Every login used one of the two expected keys, from the same /24.
P3 for the AFTER census:
- print the CONTENT of /etc/sudoers.d/90-cloud-init-users and sshd_config.d/10-zeoconnect.conf, not only their listings;
- 'last' isn't installed (the journal and auth.log cover it).
- The source moved from .5 to .2 inside [operator-home-egress]: the Architect should confirm both are the operator's network (expected; not a finding).
