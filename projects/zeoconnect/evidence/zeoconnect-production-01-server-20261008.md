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
- 22 from `[operator home address redacted]/32` and `[operator home address redacted]/32`;
- 443 from Cloudflare's ranges;
- ICMP.

There is no port 80 rule.

**Observed from matormini (`[operator home address redacted]`):**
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

## Update, 2026-10-08: firewall resolved

The operator created the `zeo-production` hcloud context on matormini. The token was
entered by the operator in their own terminal; this seat never saw it.

**Readback** (`hcloud firewall describe 11757450`): `firewall-1`, applied only to server
`169309321`.
- **TCP 22** from:
  - `[operator home address redacted]/32` and `[operator home address redacted]/32`;
  - three Tailscale `100.x` addresses, which have no effect on a public firewall;
  - `[operator home address redacted]/29`, added by the operator.
- **TCP 443** from the 22 Cloudflare ranges.
- **ICMP** from anywhere.

There is no port 80 rule.

**Root cause of the SSH timeouts:** matormini reaches Hetzner from `[operator home address redacted]`, as
`SSH_CLIENT` on the server confirmed. That is neither `.1` (what Cloudflare sees) nor `.4`
(what ipify sees). The office leaves from different addresses depending on the
destination.

**Verified:**
- From matormini, 80, 443 and 8443 time out (dropped).
- 22 accepts the admin key.
- ICMP answers.
- The server is labelled `app=zeoconnect`, `environment=production`, `project=zeo`.
- Backups are enabled (window 10–14 UTC).

**cloud-init:** `done`.

**Still open:**
- The server reports `reboot required` after the initial package upgrade. A reboot
  waits on operator approval.
- The SSH rule could be narrowed to `[operator home address redacted]/29` alone (or `.5/32` plus eng-uk's
  address), and the `100.x` entries removed. Proposed, not done.
- The host key is still trust-on-first-use.

## Update, 2026-10-08: SSH rule tidied, reboot, Supabase linked (operator-approved)

**Firewall** (`hcloud firewall replace-rules 11757450`):
- The TCP 22 sources are now only `[operator home address redacted]/29`. The three Tailscale `100.x` entries
  and the two `/32`s it already covers were removed.
- ICMP and TCP 443 (22 Cloudflare ranges) are unchanged.
- Before and after JSON were read back. The firewall is still applied only to
  `169309321`. SSH was rechecked from `[operator home address redacted]`.

**Reboot:**
- boot id `f2b7c500…` → `520d960b…`, back after about 30 s;
- kernel `7.0.0-30-generic` → `7.0.0-38-generic`;
- no reboot pending; `systemctl is-system-running` reports `running`;
- still only 22 listening publicly.

**Supabase:** the operator created project `zeoconnect-production`
(`rcwwvyutvqzjwivcufdn`) in organisation `wzkxstlvuyuqqqgewdpr`.
- It is `ACTIVE_HEALTHY`, running Postgres 17.11.0.003.
- **Region `eu-west-1` (Ireland).**
- The repository's pinned CLI (2.116.0, `npm ci`) was already signed in. The repository
  is linked; that writes only the git-ignored `supabase/.temp/`.
- `migration list --linked`: **all 18 local migrations are absent on the remote**, so the
  database is empty. Nothing was pushed.

**Latency** from the server (best of 5 TCP connects to the transaction pooler, port 6543):

| Pooler | Best connect |
|---|---|
| `aws-0-eu-west-1` (Ireland) | 29.6 ms |
| `aws-0-eu-central-1` (Frankfurt) | 11.1 ms |

A request makes several round trips: the tenant `set_config`, the runtime-identity check
and the queries. So Ireland adds roughly 20 ms per round trip on every request. The
project is empty, so moving it now costs nothing; later it would mean a migration.

**Not done, and why:**
- **No migrations were pushed.** The receipt guard and #722 require a first execution on
  an **authorised non-production** venue. This project is production. The elders stated
  that the freeze is not to be routed around by writing a receipt.

## Update, 2026-10-08: Supabase project moved to Frankfurt

The operator deleted the Ireland project (`rcwwvyutvqzjwivcufdn`; it no longer appears in
`supabase projects list`). They created `zeoconnect-production` again as
**`tkidehqviltrkdyloeqi`** in **`eu-central-1`**: `ACTIVE_HEALTHY`, Postgres 17.11.0.003.

**Local repository:**
- relinked to the new project (only `supabase/.temp/` changes, which git ignores; the
  working tree stays clean);
- pooler host `aws-1-eu-central-1.pooler.supabase.com`.

**Database:** `migration list --linked` shows 18 local migrations and **0 applied**. The
database is empty and nothing was pushed.

**From the server:**
- TCP connect to the pooler takes about 11 ms on both 6543 and 5432 (Ireland was about
  30 ms).
- The direct `db.<ref>.supabase.co` host resolves to IPv6 only. The server has IPv6, but
  the runtime uses the pooler anyway.

**Still pending:** the authorised non-production venue for the first migration run. That
is required by the receipt guard and #722.
