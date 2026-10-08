# zeoconnect-production-01: server record, 2026-10-08

The operator created this server in the Hetzner console. This seat generated the admin
key and specified the form fields, then verified the server read-only over SSH. Nothing
was installed or changed on the server by this seat.

## Identity

| Field | Value |
|---|---|
| Name | `zeoconnect-production-01` |
| Type | CAX11, ARM64 (`aarch64`), 2 vCPU, 3.8 GiB usable RAM, 38 GB disk (34 GB free) |
| OS | Ubuntu 26.04.1 LTS; Python 3.14.4 from the system (zeoconnect will ship its own pinned runtime) |
| IPv4 | `167.233.92.24` (egress readback matches) |
| IPv6 | host `2a01:4f8:1c1f:ab0e::1`, network `2a01:4f8:1c1f:ab0e::/64` (egress readback matches the host address) |
| SSH host key (Ed25519) | `SHA256:l8cvhzzBvshRuUIvvxgzVCeaUoEVZbywTDN01Xiqtmc`. **Trust on first use:** not yet checked against the Hetzner console output. Pinned in `~/.ssh/known_hosts_zeoconnect` on matormini. |
| Admin key | `zeoconnect-admin-matormini-20261008`, `SHA256:XTJdtmACKcX19iidjYI93zepaK7j4ozY96lgX/+Iia8`. It is the only key in root's `authorized_keys`. The private half stays on matormini (`~/.ssh/id_ed25519_zeoconnect_hetzner`, 0600, no passphrase). |
| Labels requested | `project=zeo`, `app=zeoconnect`, `environment=production` |
| Backups | requested on (the operator's form; not readable without `hcloud`) |

## State at first login (uptime 0 minutes)

- **sshd:**
  - `passwordauthentication no`
  - `kbdinteractiveauthentication no`
  - `permitrootlogin prohibit-password`
  - `pubkeyauthentication yes`

  These match the cloud-config drop-in.
- **Updates:** `unattended-upgrades` is installed and enabled.
- **cloud-init:** still `running` (package upgrade) at readback.
- **Clock:** timezone `Etc/UTC`.
- **Listening:** only `22/tcp` publicly; DNS stub and chrony are on loopback.
- **Accounts:** only `root` (and `sync`) have login shells.

## Open finding: the Hetzner firewall is not in effect

The rules specified were:
- 22 from `109.175.157.1/32` and `109.175.157.4/32`;
- 443 from Cloudflare's ranges;
- ICMP.

There is no port 80 rule.

**Observed from matormini (`109.175.157.1`):**
- TCP 443, 80 and 8443 to `167.233.92.24` are **refused at once** (the host answers with a reset).
- Control: the same client reaches `1.1.1.1:443`, so this is not a local sandbox effect.

With the firewall attached, those packets would be **dropped** (a timeout). So the
`zeoconnect-production` firewall is either not attached to the server or does not carry
these rules.

**Risk today:** low, because nothing listens besides key-only SSH. But SSH is reachable
from anywhere.

**Required before any service listens:** attach the firewall and re-run the probe. Expect
443 and 80 to time out from matormini, and 22 to stay reachable.

## Next

1. The operator attaches the firewall; this seat re-probes.
2. The operator compares the host-key fingerprint above with the console's
   `SSH HOST KEY FINGERPRINTS`.
3. SOW 04 deploy templates (systemd, Caddy with a Cloudflare Origin certificate, the
   actuator, the off-server ARM64 artifact) are reviewed before anything is installed.
