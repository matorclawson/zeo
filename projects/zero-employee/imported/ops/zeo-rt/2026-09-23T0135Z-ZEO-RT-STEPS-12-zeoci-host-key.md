---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0135Z-ZEO-RT-STEPS-12-zeoci-host-key.md"
source_sha256: 04fd94f73015bac2c40d016f505a64e0c47304f91d363d8b9d4929de16851c46
source_bytes: 4763
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-12 — zeoci SSH host key: not persisted, not pinned (read-only report)

**Block:** `ZEO-RT-STEPS-12` · **Written:** 2026-09-23T01:35Z · **Status:** report for the elders; nothing changed · **Rules:** R-19 (F-19), R-20, R-25

## STEPS-11 outcome

The ledger is on `origin/ops` at `9e6a3d9a`, containing `4fe15eff`, `e9e97b57`, `51be4319`
(`merge-base --is-ancestor` checked against the fetched ref). After STATE.md was committed the
org pre-push preflight passed; a second refusal, `only explicit branch updates are qualified`,
came from pushing a detached `HEAD`. A local `ops` branch was created in `org-zeo-rt` and pushed
with `-u`. Full governance ran: 183 graded, 0 failed.

## Question

Is `zeoci`'s SSH host key persisted and pinned across a restart? Asked because
`zeoci-org-move.sh` stops and restarts `zeoci`. **The script stays held until the elders rule.**

## Answer: neither

**Not persisted. The guest regenerates all three host keys on every boot.**

- Lima writes a fresh cloud-init `instance-id` per start. The current cidata `meta-data` has
  `instance-id: iid-1789754614`, which is Unix time 2026-09-18T18:03:34Z, the current boot's
  start (`ha.pid`, `journalctl --list-boots` boot 0 at 18:03:35Z).
- The guest has 24 directories under `/var/lib/cloud/instances/`, each a different `iid-`,
  so cloud-init has treated 24 starts as 24 new instances.
- `/var/log/cloud-init.log` shows `ssh-keygen -t rsa|ecdsa|ed25519` at each of the last three
  boots (2026-09-14 17:18:42Z and 17:48:58Z, 2026-09-18 18:03:37Z), each after
  `previous iid found to be` a different id.
- The current host keys' mtimes are 2026-09-18 18:03:37.96Z, matching that last run.
- No drop-in stops it: `/etc/cloud/cloud.cfg.d/` holds only `05_logging.cfg`, `90_dpkg.cfg`,
  and `README`, with no `ssh_deletekeys` anywhere in `/etc/cloud/`. R-19a's
  `99-zeo-host-keys.cfg` was applied to the org worker guest, not to `zeoci`.

Current fingerprints, recorded so a restart can be compared against them:

```
256  SHA256:kSKuhv1yhnEJ8W4m+C4myjjFQPpxqN41W8ac9spLVHk root@colima-zeoci (ED25519)
256  SHA256:HZthoOu7vsGMLCoKCiSoFKY90AdHwVWnLAcUpC1j/Qk root@colima-zeoci (ECDSA)
3072 SHA256:Ol/B+8cHM3tf3uO1Bcbg/XN+fyr7W0EFP2cj7gCNYow root@colima-zeoci (RSA)
```

**Not pinned. Nothing on the host checks the guest's key.**

- `~/.colima/_lima/colima-zeoci/ssh.config` and `~/.colima/ssh_config` (both Lima-generated
  and rewritten on each start) set `StrictHostKeyChecking no` and
  `UserKnownHostsFile /dev/null`.
- `colima.yaml` has `sshPort: 0`, so the forwarded port changes on each start (now 60553).
- The qualification path reaches the guest only through the pinned colima binary
  (`operating-proof-20260909/bin/colima`, `55278419…`) and `profile: zeoci`
  (`qualification-e6781b6e/gate-plan.json`). The gate plan, `receipt.json` and `preflight.txt`
  have no host-key or fingerprint field.

## What this means for `zeoci-org-move.sh`

1. **A restart will not break qualification connectivity.** No pin exists to break, unlike the
   worker guest in R-19. On that narrow question the script is safe.
2. **Its "proves the guest over ssh" step cannot prove identity.** With checking disabled, the
   proof establishes that something on `127.0.0.1:<new port>` accepted Lima's key, not that it
   is the same guest. Every signed qualification receipt carries that same limit today.
3. If the elders want a pin before or after the move, R-19a's recipe applies unchanged:
   the `ssh_deletekeys: false` drop-in, one restart, fingerprints compared before and after,
   and a clean `cloud-init.log` for the second boot. It changes the venue, so under R-20 it is
   the operator's call. The one restart it needs could be the restart the move script already
   performs, if the drop-in goes in first. The pin itself cannot be a Lima `ssh.config` edit,
   because Lima rewrites that file; it would have to be a `known_hosts` the qualification path
   supplies, which is runtime code (the F-20 family), not venue config.

## Ruling requested

(a) Run `zeoci-org-move.sh` as is, accepting an unpinned venue as today; or (b) persist first
(drop-in, then use the move's restart as the proof restart), and file a pin as SOW-02 code; or
(c) something else. Until then, nothing on `zeoci` or `org` changes.

## Reads used

`colima list`; `~/.colima/_lima/colima-zeoci/{ssh.config,cloud-config.yaml,lima.yaml,colima.yaml}`;
`bsdtar -xOf cidata.iso meta-data|user-data`; in the guest via `colima ssh -p zeoci`:
`ls -l /etc/ssh/ssh_host_*_key.pub`, `ssh-keygen -lf`, `ls /etc/cloud/cloud.cfg.d/`,
`/var/lib/cloud/data/instance-id`, `ls /var/lib/cloud/instances/`, `journalctl --list-boots`,
`grep` of `/var/log/cloud-init.log`. No writes on the host or in the guest.
