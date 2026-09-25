---
sow: zeo-rt
rev: as
n: 45
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: ar
requested_by: "operator 2026-09-25 ~14:20Z: 'Elders' ruling r3 on SOW-44, sha256 36910a41…, is attached. Record it verbatim in your next SOW, and send ZEOAPP the parts that concern it (§2 the key, §3, §5). Write the operator's steps for the zeo-gateway user as §8 sets them out … Only step 1, creating the user, is for now.'"
status: PROGRESS
done_when: "steps 0, 1 and S are done with their readbacks recorded; the operator-connection PR (§1–§2) is merged with its tests green; steps 2–4 are then done with the §7 readbacks recorded"
restaufwand: "the operator's steps 0, 1 and S (minutes each); the operator-connection PR, about a day; then steps 2–4"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 93906236
last_head_work_repo: 3a65a565
issue_first: true
next_three_acts:
  - "ZEO-RT: build the operator-connection PR (r3 §1–§2): operator.sock, the UID boundary with the path as a second check, zeo.sock refusing operator methods, the seat-refusal tests"
  - "operator: merge it once green; then steps 2 (install the gateway, root-owned), 3 (authorize the key) and 4 (the §7 readbacks), one at a time"
  - "elders: the world-readable ZeoWork and AIPEMedia1 volumes, and the guest SMB share (findings, not acted on)"
ledger:
  - claim: ruling-r3-recorded
    state: FINDING
    commit: zero-employee@3a65a565
    check: "elders-ruling-r3-sow44-as-received.txt sha256 36910a41c3857233af4bc5f3393dc4076c63cc9eb875d5597773843434ce04ea, equal to the operator's"
  - claim: seat-to-root-via-colima-sudoers
    state: FINDING
    commit: zero-employee@3a65a565
    check: "colima-sudoers-and-owners.txt: /etc/sudoers.d/colima gives %staff NOPASSWD root for /opt/colima/bin/socket_vmnet, which is rodbot:staff 755; not exercised"
---

# ZEO-RT-SOW-45: ruling r3 recorded; the operator's steps for zeo-gateway; a seat-to-root path found

**The ruling, verbatim:** `elders-ruling-r3-sow44-as-received.txt`, sha256 `36910a41c3857233af4bc5f3393dc4076c63cc9eb875d5597773843434ce04ea`, equal to the one the operator gave. It approves zeoapp-runtime contract v1 with conditions. ZEOAPP has been sent the parts that concern it: §2 (the key), §3 (seat messages as data) and §5 (the relay).

## 1. A defect of ZEO-RT's: the key was authorized before r3 allowed it

- **What happened.** Before r3 arrived, ZEO-RT gave the operator a v1 setup (`superseded-setup-v1.sh.txt`). It created `zeo-gateway` **and** authorized the iMac app's key. The operator ran it, and the key test answered `zsh:1: no such file or directory: /usr/local/libexec/zeo/zeo-gateway-serve`, exit 127.
- **Why it was harmless.** The key could reach only a command that does not exist.
- **Why it breaks r3.**
  - It breaks §1: no gateway key may be authorized until the operator-connection PR is merged with its tests green.
  - It breaks §2: the v1 user owns its own home (`zeo-gateway:staff 700`). Its primary group is `staff`, and `rodbot`'s home is `drwxr-x--- rodbot:staff`. `sysadminctl` also put it in `com.apple.sharepoint.group.1` and `_lpoperator`. It has a login shell (`/bin/zsh`) and a random password (`v1-state-before-rollback.txt`).
- **The cause.** ZEO-RT wrote steps ahead of the ruling it had just asked for. From now on, a step that touches an account waits for the ruling that governs it.
- **The remedy.** Step 0 below: the key comes out first. Nothing is deleted; the old home goes to a root-only archive.

## 2. The probe (R-35 amendment 1, r3 §8)

Read on matormini at 14:21:26Z (`probe-matormini-r3.txt`):
- macOS 26.6.2.
- `rodbot` is an admin. `sudo -n true` as `rodbot` fails, so a password is required.
- Remote Login is on (port 22), and admits every user: there is no `com.apple.access_ssh` group and no Allow or Deny rules. StrictModes is at its default (yes).
- When the probe ran, the name `zeo-gateway` and ID 450 were free, and `/Users/zeo-gateway` did not exist. That was before ZEO-RT learned the operator had already run v1.
- `rodbot`'s `~/.ssh` is `700`, and its `~/.config` is `755`. The `staff` group has no nested groups.

## 3. A finding: any seat can become root through colima's sudoers rule

- **The rule.** `/etc/sudoers.d/colima` lets the group `staff` run `/opt/colima/bin/socket_vmnet …` as root with no password.
- **The hole.** That file is owned by `rodbot:staff` and has mode `755`, so `rodbot`, and therefore every seat, can overwrite it. A seat could replace it and then run its own code as root through `sudo -n`, even though `sudo -n true` fails (`colima-sudoers-and-owners.txt`).
- **Consequences.** That breaks r3 §2.3 (seats cannot become root), and with it every user boundary on matormini.
- **Not exercised.** ZEO-RT only read the file and its owners.
- **The fix is step S:** make the file root-owned. Colima still runs it. The other NOPASSWD targets (`/usr/bin/pkill`, `/sbin/route`) are root-owned, and `pkill` only reads PID files from the root-owned `/opt/colima/run`.
- **The readback for §7 item 6 is extended.** `sudo -n true` failing is not enough. Every NOPASSWD target must be unwritable by `rodbot`, and step S's readback lists them.

## 4. The operator's steps (r3 §8)

Each step starts on the iMac: open Terminal, run `ssh rodbot@mac-mini`, then paste the step. `sudo` asks for `rodbot`'s password on the terminal. There is no secret in any text.

Each step is safe to run again. It says so when it finds its work done, and it stops, changing nothing, when it finds something half-done. It prints a readback for the operator to paste back before the next step. The full texts are in evidence.

| Step | What | When | Undo |
|---|---|---|---|
| 0 | Take back v1: the key first (archived), then the home (archived, root-only), the group memberships, the user and group `zeogw` | now | none: it only restores the state before v1; the archive keeps everything |
| 1 | Create `zeo-gateway` as r3 sets it: UID and GID 450, its own primary group (not `staff`, not admin), shell `/bin/sh`, password `*` (none can log in), hidden, home `root:wheel 755`, no key | now, after step 0 | `r3-step1-undo.sh.txt` |
| S | Make `/opt/colima/bin/socket_vmnet` `root:wheel 755` | now, after step 1 | see below |
| 2 | Install the gateway binary and its forced command, root-owned, outside any repo, with the binary's sha256 and the merged commit recorded | after the operator-connection PR is merged green | written then |
| 3 | Authorize the key (root-owned `.ssh` and `authorized_keys`, `restrict`, forced command) | after step 2 | written then |
| 4 | The §7 readbacks, 1–8, as `zeo-gateway` and from a seat's pane | after step 3 | none: read-only |

**Step S's undo is not provided as a block.** It would give the file back to `rodbot:staff`, which reopens the path from a seat to root. ZEO-RT's tools refused to write it, and ZEO-RT agrees it shouldn't exist as a ready paste. If colima misbehaves after step S, tell ZEO-RT, which finds out why rather than reopening the hole.

## 5. Seat messages: the flood limits (r3 §3)

ZEO-RT sets these numbers for `say` to the operator with `kind: message`:
- **Body:** at most 16 KiB of markdown.
- **Per seat:** at most 20 messages an hour, with a burst of 5.
- **Over the limit,** the runtime refuses with `ledger.rate_limited`, and nothing is stored.

## 6. Next for ZEO-RT

The operator-connection PR (§1–§2), with tests:
- a seat's `hello` and `message.post` are refused on both sockets;
- the UID is the boundary, and the path is a second check;
- `records.relay` refuses a fifth verb and shell characters (§5), when it comes.

## Update, 14:40Z: step 0 done

The operator ran step 0 at 14:35:33Z (`step0-readback-operator.txt`): **STEP 0 OK**.

- The key was removed first and archived.
- The v1 home is in `/Users/Shared/zeo-gateway-v1-archive` (`root:wheel 700`).
- The user and the group `zeogw` are gone, and no group names `zeo-gateway`.
- **No gateway key is authorized on matormini,** so r3 §1 holds again.
- ZEO-RT confirmed read-only that the name and ID 450 are free again.

Step 1 is next.

## Update, 14:50Z: step 1 done

The operator ran step 1 (`step1-readback-operator.txt`): **STEP 1 OK.**
- `zeo-gateway` has UID and GID 450, in its own group. It is not in `admin` or `staff`.
- It has shell `/bin/sh`, password `*`, is hidden, and has home `root:wheel 755`.
- No `authorized_keys`.

**Two groups every account is in.** `id` also lists `com.apple.sharepoint.group.1` and `_lpoperator`, which step 1 did not add. Every account is in both through nesting (`implicit-groups-and-volumes.txt`):
- the first is the access group for the SMB share "Rodbot's Public Folder" (`/Users/rodbot/Public`) and nests `everyone`;
- `_lpoperator` nests `localaccounts`.

Neither opens `rodbot`'s files to `zeo-gateway`: `rodbot`'s home is `750 rodbot:staff`, and `zeo-gateway` is not in `staff`, so it can't enter it. r3 §2.4 holds.

**Two findings for the elders, not acted on.**
1. `/Volumes/ZeoWork` (`755`) and `/Volumes/AIPEMedia1` (`775`) are readable by every account through their "others" bits, so `zeo-gateway`, or any account, could read the repos and worktrees there. The gateway never needs to (r3 §2.4). Closing it (`o-rx` on both) is the operator's act, and it needs a check that nothing else relies on it.
2. The Public folder share allows guest access. It is outside the gateway's path, and recorded.

Step S is next.

## Update, 15:35Z: step S done; the seat-to-root path is closed

The operator ran step S: `/opt/colima/bin/socket_vmnet` went from `rodbot:staff 755` to `root:wheel 755` (sha256 `fb1f792a…`, unchanged content; `stepS-readback-operator.txt`).

**A defect in the step's readback.** Its NOPASSWD list printed nothing, because ZEO-RT's pattern took `NOSETENV:` for the command in `NOPASSWD:NOSETENV: <cmd>`. ZEO-RT re-read it with a corrected pattern, as `rodbot` (`stepS-check-zeort.txt`):
- every NOPASSWD target in `/etc/sudoers.d/colima` (`socket_vmnet`, `/sbin/route`, `/usr/bin/pkill`) is root-owned, and so are `/opt`, `/opt/colima` and `/opt/colima/bin`;
- `rodbot` cannot write `socket_vmnet`, and `sudo -n true` fails.

**The seat-to-root path is closed. r3 §2.3 holds for everything `rodbot` can read.**

**The limit.** `/etc/sudoers` itself is readable only by root, so ZEO-RT could not list its NOPASSWD lines. Step 4's root-run readback re-checks every NOPASSWD target in `/etc/sudoers` and `sudoers.d`, with the corrected pattern.

**Colima** runs `socket_vmnet` only when a VM with a network address starts. Ownership doesn't affect running it, so the next restart of the `zeoci` VM is the live proof. ZEO-RT watches it.

**The operator's steps are done for now.** Steps 2–4 wait for the operator-connection PR, merged green.
