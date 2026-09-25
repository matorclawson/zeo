---
sow: zeo-rt
rev: ax
n: 50
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: aw
requested_by: "the elders' ruling r4 on SOW-45 to SOW-49 (sha256 3847b2f2…faae), §6: record it verbatim, run the read-only probes §1, §3 and §4 need, file the SOW of §3's order step 1; operator 2026-09-25 ~17:40Z: 'B is approved with the conditions in §3 … Tell ZEOAPP §3 condition 5 once you've answered it … Nothing is installed before the elders rule.'"
status: RULING-REQUESTED
done_when: "the elders have ruled on §3 conditions 1, 3, 4 and 5, the seat socket, and the volume change; step 1 stands on matormini; ZEO-RT then writes steps 2a, 2b and 2c from a fresh probe"
restaufwand: "the elders' ruling; the operator's step-1 correction (two short guarded steps); one runtime PR (the seat socket); then the per-step runbook"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: bfb2b8a0
last_head_work_repo: 7b0f37f3
issue_first: true
next_three_acts:
  - "elders: rule on §B (conditions 1, 3, 4, 5, and the seat socket), §C (the volumes) and §A (the step-1 correction)"
  - "done: step 1 corrected (1-fix-a on the iMac, 1-fix-b on matormini), confirmed by a live read; operator: the Public folder decision"
  - "ZEO-RT: after the ruling, the seat-socket PR, then steps 2a, 2b and 2c from a fresh probe"
ledger:
  - claim: r4-recorded
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "elders-ruling-r4-sow45-49-as-received.txt sha256 3847b2f25c08608737a18b9d4eaeb96445f8bdea37862bd65488c6f89fc3faae, equal to the operator's"
  - claim: step1-ran-on-the-imac
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "probes-r4.txt: zeo-gateway ABSENT on matormini (user, group, home); the only directory event since v1 is the 15:35:33 deletion (step 0); the step-1 paste began at the iMac's bare prompt"
  - claim: volumes-ignore-ownership
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "probes-r4.txt: diskutil info shows Owners Disabled on /Volumes/AIPEMedia1 and /Volumes/ZeoOrg20260920"
---

# ZEO-RT-SOW-50: r4 recorded; the operator runtime proposed; two corrections

**The ruling, verbatim:** `elders-ruling-r4-sow45-49-as-received.txt`, sha256 `3847b2f25c08608737a18b9d4eaeb96445f8bdea37862bd65488c6f89fc3faae`, equal to the operator's. **The probes:** `probes-r4.txt`, 2026-09-25 17:41Z, read-only.

## A. A correction first: step 1 ran on the iMac, not on matormini

**The finding.** `zeo-gateway` does not exist on matormini: there is no user, no group and no home. The only directory-service event for it since v1 is the deletion at 15:35:33 (local) by step 0. **Step 1 was never run on matormini.**
- The operator's step-1 paste began at the bare `❯` prompt of the iMac's shell.
- Step 0 and step S both began at `rodbot@Mac-mini`.

So step 1 most likely created `zeo-gateway` on the iMac, and its `STEP 1 OK` readback came from there. **r4 §1's acceptance of step 1 rests on that readback.**

**ZEO-RT's part.** ZEO-RT read matormini after step 0 but not after step 1, and did not notice the prompt. From now on:
- every step for a host begins with a host guard, and stops on the wrong machine;
- ZEO-RT confirms every step from a live read on the target host before recording it.

**The correction** (the texts are in evidence):
- **1-undo-imac:** step 1's own undo, run on the iMac. It stops if it finds itself on matormini.
- **1-matormini:** step 1 unchanged, plus a guard that stops unless the host is `Mac-mini`.

Both are acts r3 and r4 have already ruled (order of acts 1, and its undo). The operator runs them one at a time, with their readbacks, unless the elders object. ZEO-RT reads step 1's result live on matormini.

## B. The operator runtime (r4 §3, order step 1)

**Condition 1: its own user, `zeo-runtime`.**
- UID and GID 451 (free), its own primary group, not `staff`, not admin.
- Password `*`, hidden, shell `/usr/bin/false`: a LaunchDaemon starts it, and nothing logs in as it.
- Home `/Users/zeo-runtime`, `root:wheel 755`.
- Runtime root `/Users/zeo-runtime/runtime`, `zeo-runtime` `700`, on the internal disk (APFS, Owners Enabled, 160 GiB free).
- Created the way step 1 created `zeo-gateway`: one step, host-guarded, with a readback and an undo.

**Condition 2 (ruled; recorded here): root owns what decides what runs.**
- The binary is `/usr/local/libexec/zeo/zeo`, `root:wheel 755`, one file for the gateway and the runtime.
- The plist is `/Library/LaunchDaemons/org.zeroemployee.zeo.operator.plist`, `root:wheel 644`. It sets `UserName zeo-runtime` and `KeepAlive`, and runs `daemon run --runtime-root /Users/zeo-runtime/runtime --operator-socket /private/var/zeo-operator/operator.sock --gateway-user zeo-gateway`.
- The operator socket's directory is `/private/var/zeo-operator`, owned by `zeo-runtime`, group `zeo-gateway`, `0750`. That is the only shape #166 accepts, because it requires the directory to be owned by the runtime's own user.

**A gap in #166 for this layout: seats need a door.**
- **The problem.** `zeo.sock` admits only its own user. Under `zeo-runtime`, it would refuse every seat, since every seat is `rodbot`, and seats need the runtime for the ledger and messaging (build order 3).
- **The proposal: a seat socket.** It admits the kernel UID of `rodbot`, configured by name the way `--gateway-user` is, and it serves seat methods only (`ledger.*`, `console.*`, `terminal.*`), **never `operator.*`**.
  - It sits in a directory like the operator socket's, with group `zeo-seats` holding `rodbot`.
  - `zeo.sock` stays for `zeo-runtime` alone.
- **The PR.** One runtime PR, gated as usual, before step 2c. Its tests show:
  - `rodbot` is admitted for seat methods and refused `operator.*`;
  - another UID is refused.

**Condition 3: updates stay outside self-deploy.**
- Until a proposal is ruled, each update is the operator's act.
- It installs deploy-watch's signed, log-proven build of a merged commit to `/usr/local/libexec/zeo/zeo`, then restarts the job.
- Each install records the sha256, the commit and the log digest.
- The seventh self-deploy slot is dropped.

**Condition 4: reading the records.**
- **The proposal: a read-only deploy key.**
  - A step generates the key as `zeo-runtime`, so the private half is born in its home (`700`).
  - The operator adds the public half to `rodriveracom/org-zeroemployeeorg` as a **read-only deploy key**.
  - The runtime keeps its own clone in its root and fetches it. No seat can write that clone or read the key.
  - It uses no one's personal token, and it never touches a seat's checkout.
- **Later.** It moves to the gold mirror App (R-36k), when rollout step 1 creates it.
- **Not proposed:** the operator's token, or a seat's token (r3's e2 rule).

**Condition 5: telling seats apart. A seat's name is asserted, not proven.**
- Every seat runs as `rodbot`, so the kernel UID cannot say which seat is speaking.
- The runtime can prove a seat's identity only for a provider process it launched itself: the work ledger's peer session maps the caller's process to an endpoint the runtime started.
- Seats today are started by `zclaude` in tmux, not by the runtime. So `from.seat` on a seat's message is the name the seat asserts, recorded as `seat_claimed`.
- **zeoapp shows seat attribution as claimed.** ZEO-RT has told ZEOAPP.
- It becomes proven only when seats are launched through the runtime, a change for its own ruling.

**Condition 6.** The store starts empty and restores no actors. The three dormant stores are not read or changed.

**Condition 7.** After items 1–12 pass, ZEO-RT writes the steps that unload the three dormant jobs and archive their plists and roots.

**Readbacks 10–12** are added to r3 §7 as ruled:
- 10: `rodbot` cannot write the runtime's binary, plist, root or store;
- 11: `rodbot` cannot read its store;
- 12: the job restarts after a kill.

## C. The volumes (r4 §1)

| Volume | Filesystem | Owners | Mode |
|---|---|---|---|
| `/Volumes/AIPEMedia1` (repos and worktrees) | HFS+ | **Disabled** | `775 rodbot:staff` |
| `/Volumes/ZeoOrg20260920` | APFS | **Disabled** | `755 rodbot:staff` |
| `/Volumes/ZeoWork` | APFS | Enabled | `755 rodbot:staff` |
| `/Volumes/ZeoCI20260914` (the CI VMs) | APFS | Enabled | `755 rodbot:staff` |
| `/Volumes/ZeoNativeCI20260915` | APFS | Enabled | `755 rodbot:staff` |

- **The volumes that ignore ownership.** On a volume with Owners Disabled, macOS treats every file as owned by whoever is looking. So every account on matormini, `zeo-gateway` and a future `zeo-runtime` included, can **read and write** the repos and worktrees on AIPEMedia1 and everything on ZeoOrg20260920. No `chmod` can protect anything there until ownership is on.
- **Who needs them.** Only `rodbot`: its seats, its launchd jobs, colima's VMs (run as `rodbot`), and the operator's SMB mount of ZeoWork from the iMac, which authenticates as `rodbot`.
  - The only other accounts on matormini are `_oahd` and, once created, `zeo-gateway` and `zeo-runtime`.
  - `riverar` and `zeobuild` are not accounts on matormini; they live on eng-uk-0006.
- **The proposal, as operator steps with readbacks and undos:**
  1. **Turn ownership on,** for AIPEMedia1 and ZeoOrg20260920: `diskutil enableOwnership`.
     - **Risk:** files keep their stored owner, which may not be `rodbot`. If they come back owned by `_unknown` (99), `rodbot` loses write access.
     - So the step reads a sample of stored owners right after enabling. If they are not `rodbot`, it stops and names the next act: `chown -R rodbot:staff` on that volume. That step is its own, long on a large volume, and is run with `rodbot`'s seats paused.
  2. **Close the top of each volume** to other accounts: `chmod 750` on the mount point, `rodbot:staff`.
     - **Breaks:** nothing that runs as `rodbot`.
     - It does cut off `zeo-gateway` and `zeo-runtime`. That is intended: the runtime reads records only through its own clone (condition 4).
- **§7 item 9** (`zeo-gateway` cannot list or read either volume) extends to `zeo-runtime` and to every volume above. Step 3 waits for it.

**The Public folder's guest access** is the operator's decision. If he wants it off, ZEO-RT gives him the steps with a readback.

## D. matormini and `tailscaled` (r4 §4): the probe, for the later SOW

- **The variant.** The standalone macOS app with its system extension (`io.tailscale.ipn.macsys`, 1.102.2). A Homebrew CLI (1.102.2, another commit) talks to it.
- **Management.** No MDM: not DEP-enrolled, no enrollment. FileVault is on.
- **`sudo`:** `root`, `rodbot` and `_mbsetupuser`.
- **A way in without the tailnet.** sshd listens on every interface, so the LAN address `10.136.146.103` works from the same network. Screen Sharing is not loaded.
- **A Funnel is live, and CI uses it.**
  - `https://mac-mini.tail29b7b0.ts.net:8443` goes through the Funnel to `127.0.0.1:48000`. That port is an ssh forward into `colima-wp-control`, the Woodpecker server.
  - It is the Woodpecker URL in the org server's plan, so GitHub's webhooks and Woodpecker's OAuth callback arrive through it.
  - `tailscaled` has no Funnel, so a switch would cut them off.
  - Whether CI survives that needs its own read: whether the controller dispatches every required pipeline itself when no webhook arrives. Main's pipelines today are webhook-created.
  - That read, and a replacement, belong to the §4 SOW. It is written only after eng-uk-0006 passes r19 §5.

## Update, 18:00Z: ZEOAPP applied condition 5

- **zeoapp** `3eb9848` (branch `zeoapp/threads-2026-09-25`) shows every seat's name with "(claimed)".
- **Its rule:** `senderProven` holds only when `from.seat == "operator"` **and** `seat_claimed == false`, or for the operator's own local reply. A missing field reads as a claim.
- **The contract, as ZEO-RT will build it:** the runtime sets `seat_claimed: false` only on messages that arrive on `operator.sock`. Every seat message carries `seat_claimed: true`, and the field is never omitted.

## Update, 18:15Z: step 1-fix-a done; the iMac is clean

The operator ran step 1-fix-a on the iMac (`step1-fix-a-readback-operator.txt`).
- The host was `rodimac`.
- It removed user `zeo-gateway` and group `zeo-gateway` (GID 450, RealName "zeo-gateway (primary group only)", the name step 1 sets), and the empty home.
- The readback shows all three gone.

This confirms §A: step 1 had run on the iMac. Step 1-fix-b, which is step 1 on matormini with its host guard, is next.

## Update, 18:10Z: step 1-fix-b done; step 1 now stands on matormini

- **The operator's readback.** The operator ran step 1-fix-b inside `ssh rodbot@mac-mini` (`step1-fix-b-readback-operator.txt`): `host: Mac-mini`, `== created user zeo-gateway`, **STEP 1 OK**.
- **ZEO-RT's live read confirms every line** (`step1-fix-b-zeort-live-read.txt`, 18:07:27Z):
  - UID and GID 450, in its own group;
  - shell `/bin/sh`, password `*`, hidden;
  - home `root:wheel 755`, empty;
  - not in `admin` or `staff`;
  - no `authorized_keys`.
- **Groups.** The only other groups are the ones every account on the Mac is in: `everyone`, `localaccounts`, `_lpoperator`, and the Public folder's `com.apple.sharepoint.group.1`.
- **§A is closed.** r4 §1's acceptance of step 1 now rests on a matormini readback.
