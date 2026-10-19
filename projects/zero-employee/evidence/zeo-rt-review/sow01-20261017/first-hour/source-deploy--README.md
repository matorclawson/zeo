# Installing zeocouncil serve (Phase 1)

The review lane runs as `_zs-zeocouncil` under launchd. It takes signed verdicts on 127.0.0.1:7745, writes the merge
register, and posts `council/approve` as mator-approver. Until the shared signed release exists (RULING-471, zeocore),
the binary is the interim the Architect ruled (B1): built with `go build` from the exact reviewed PR 6 head on the
fork, with the head and the binary's sha256 recorded. No signature is claimed. It runs under the same named unsigned-bootstrap exception as zeomerger, which the operator signs in Part 2 and which expires on 2026-10-26 (ans_5aa85cad7194d158). Record the build's head and sha256 here:

| Head | Binary sha256 | Built by, at |
|---|---|---|
| (filled at the release-ready head) | | |

Root runs steps 2 to 5 (zeo-rt's Part 2, the Architect's attended setup). Nothing here prints a key.

## 1. Build (any seat, from the reviewed head)
```
git -C zeocouncil checkout --detach <reviewed PR 6 head>
make -C zeocouncil verify
cd zeocouncil && go build -trimpath -ldflags "-X main.version=<head12>" -o zeocouncil ./cmd/zeocouncil
shasum -a 256 zeocouncil          # record it beside the head
```

## 2. Files and directories (root)
| Path | Owner, mode | What |
|---|---|---|
| `/usr/local/libexec/zeocouncil/zeocouncil` | root:wheel 0755 | the binary |
| `/usr/local/etc/zeocouncil/config-v1.json` | root:wheel 0644 | `config-v1.json`, byte for byte |
| `/usr/local/etc/zeocouncil/lane-v1.json` | root:wheel 0644 | `policy/lane-v1.json`, byte for byte |
| `/usr/local/etc/zeocouncil/trusted-v1.json` | root:wheel 0644 | `trusted-v1.json` |
| `/private/var/db/zeo-service-users/_zs-zeocouncil/` | _zs-zeocouncil 0700, under root 0755 | the service's home |
| `.../_zs-zeocouncil/mator-approver.pem` | _zs-zeocouncil 0400 | the approver App's key |
| `/private/var/db/zeo-council/` | _zs-zeocouncil 0700, plus a named ACL letting _zs-zeomerger traverse it | the register's directory |
| `/private/var/db/zeo-council/register.jsonl` | _zs-zeocouncil 0600, plus a named ACL letting _zs-zeomerger read it only | the merge register |
| `/private/var/db/zeo-council/journal/` | _zs-zeocouncil 0700, with no merger grant | the journal and lane.lock |

The service refuses to start unless:
- the key file is absolute, a regular file, not a symlink, 0400 or 0600, and owned by `_zs-zeocouncil`;
- its directory is that user's at 0700;
- the directory's parent is root's and not writable by group or other.

Mode bits don't show ACLs. Read all three back with `ls -led`, and check that no other principal is granted access.

**The App's ids** are in `config-v1.json`. They were read back on 2026-10-12, after the operator created
mator-approver; both are public:
- `app_id` is `5289508`, the `.id` of `https://api.github.com/apps/mator-approver`;
- `approver_user_id` is `341600801`, the `.id` of `https://api.github.com/users/mator-approver%5Bbot%5D`.

Read both back again before installing. If either differs, stop: the config is wrong.

That id is also zeomerger's `approver_user_id`. Installations are found per repository at run time.

**The App's permissions:** serve reads each PR, its files and its commits, and reads and posts statuses, all with this App. It needs **Pull requests: Read-only** and **Commit statuses: Read and write** (metadata is implicit), and nothing else. Its tokens ask for exactly pull_requests:read and statuses:write. The check is `curl -s https://api.github.com/apps/mator-approver` showing `{"metadata":"read","pull_requests":"read","statuses":"write"}`. The Architect is ruling on this (ruling-approver-read-permission-v1); with statuses alone, every decision fails at its first PR read.

## 3. The register at cutover (A1)
The Architect's register is copied unchanged, as the first lines of the council's register. Today it is
`/Volumes/ZeoWork/zeo-evidence/architect/merge-queue/events-v1.jsonl` (704 lines at sha256 1194af4a…5cad119 when this
was written).

**Before the copy, the Architect stops writing it** and states its line count and full sha256. The copy waits for that
statement, so no line can land in the old register after the copy. Then, before serve's first start:
```
R=/private/var/db/zeo-council/register.jsonl; Q=/Volumes/ZeoWork/zeo-evidence/architect/merge-queue/events-v1.jsonl
test ! -e "$R" || { echo "refused: $R exists"; exit 1; }
wc -l < "$Q"; shasum -a 256 "$Q"   # must equal the Architect's stated count and sha256
cp "$Q" "$R" && cmp "$Q" "$R" && chown _zs-zeocouncil "$R" && chmod 0600 "$R"
shasum -a 256 "$Q" "$R"            # both lines name the stated sha256
```
- The two acknowledged short-sha lines stay as they are. zeomerger lists them in `acknowledged_register_lines`.
- The council's writer reads them as history, and never writes such a line.
- From the copy on, the council's register is the only one written. If go-live is abandoned before serve's first
  ready line, the Architect resumes the old register from the copy's last line.

## 4. Check the key (as the service user)
```
sudo -u _zs-zeocouncil /usr/local/libexec/zeocouncil/zeocouncil keycheck --config /usr/local/etc/zeocouncil/config-v1.json
```
It prints `keycheck ok: app_id=… slug=mator-approver public_key=SHA256:…`. The fingerprint is GitHub's base64 form,
the same one the App's settings page shows.

## 5. Start
```
cp deploy/ac.zeo.zeocouncil.plist /Library/LaunchDaemons/ && chown root:wheel /Library/LaunchDaemons/ac.zeo.zeocouncil.plist
launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.plist
curl -s http://127.0.0.1:7745/v1/health
```
At load, serve reads the key from custody and runs the keycheck before it listens. A wrong key, a key out of custody, or a refusal from GitHub stops it, and launchd retries every 30 seconds. A pass logs `keycheck ok: app_id=… slug=… public_key=SHA256:…`, which is the role user's load-time proof (ans_ab6dceb54097c8ba). Decide requests are limited to 30 a minute per remote IP. On loopback every local submitter shares that one bucket, so a looping script delays everyone; a 429 means wait a minute. `/v1/health` shows the version, the phase and the last Reconcile. Logs go to `zeocouncil.log` in the service's home.

## 6. Go live: one scratch PR end to end (r15 §5 item 5)
1. A seat opens a one-line docs PR on rodriveracom/zeocouncil from the fork under `zeocouncil/`.
2. The Architect signs an approve and submits it:
   ```
   zeocouncil verdict sign --key <seed file> --id architect-delegate-v2 --in verdict.json > env.json
   zeocouncil submit env.json
   ```
3. Check that the register's last line is that PR's `ready` with receipt `apr1-<repo_id>-<pr>-<head>`, and that the
   head carries `council/approve` = success from mator-approver.
4. zeomerger merges it. That is the recorded end-to-end approval.

## 7. Rotating a trusted key
A trusted key is rotated through a reviewed PR, never by editing `/usr/local/etc`. The holder generates the new seed
in a 0700 folder of its own, and sends only the public line that `verdict keygen` prints (it creates the seed 0600 and
never overwrites one):
```
zeocouncil verdict keygen --id <new id> --role delegate --identity architect --out <named seed file>
```
The PR replaces the entry in `trusted-v1.json`; the file keeps its name, because `config-v1.json` names that path. After
the merge, root installs the file byte for byte, and restarts serve, which reads trusted keys only at start:
```
install -o root -g wheel -m 0644 deploy/trusted-v1.json /usr/local/etc/zeocouncil/trusted-v1.json
launchctl kickstart -k system/ac.zeo.zeocouncil
curl -s http://127.0.0.1:7745/v1/health
```
`architect-delegate-v1` was retired this way on 2026-10-13: nobody held an accounted copy of its seed.

## Rollback
```
launchctl bootout system/ac.zeo.zeocouncil
```
The register and journal stay. The Architect resumes queue-v1 from the council's register. Nothing is deleted.
