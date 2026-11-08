# Brief for the external council: build seat users and permissions in zeoruntime

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
From: the Architect, at the operator's request of 7 Nov 15:18Z. The package next to this file holds zeoruntime's source at canonical main, the zeorescue tool, and the context records.

## 1. The problem, in the operator's words and in numbers

"It is not enough to have this at the prompt level or skill.md." The operator wants enforcement by drives assigned by purpose and by dedicated users, with write permission only inside each seat's allowed directories, so that the chaos of the last weeks cannot come back within days.

What happened:
- Fifty AI seats (35 Codex, 15 Claude) all run as one macOS user, `rodbot` (UID 501), on one Mac mini, in one shared tmux server (socket `zeo2`). On the build machine ENG-UK they run as `rodbot` (UID 503).
- Prompts said "stay in your area"; nothing enforced it. Seats wrote clones, worktrees, caches and scratch wherever they chose.
- Two seats share one git store for the org records, and three studio editors share another.
- It took two days and about 2 TB of deletions to clean up, and every delete had to be proved by hand, because nobody could tell which seat owned which folder.

## 2. What is already decided

Read `context/EXTERNAL-COUNCIL-RETURN-enforced-separation-2026-11-07.md` (your earlier return, stored verbatim) and `context/DECISION-operator-adopt-council-separation-design-2026-11-07.md`. The operator adopted that design as the plan:
- one host account per seat, and actors inside Pomar;
- seven storage classes;
- directories owned by the provisioner;
- an independent clone per writer, with no shared writable git store across seats;
- private, bounded caches;
- scratch as allocations with leases;
- cleanup only by registered allocation, never by arbitrary path, and an unregistered folder is "unknown";
- a wake endpoint per seat, replacing the shared tmux;
- the Architect requests and holds no ambient admin;
- acceptance tests run inside real seat environments.

The order of work is: inventory, protect recovery, prepare the boundary, pilot one Codex and one Claude seat, exercise failures, expand, retire the legacy setup. There is no HFS+ conversion during this, and no Mac restart until the recovery drill passes.

Done so far, by the `zeo-rt` seat. Everything is under `context/zeo-rt/`, and nothing has been created on any host.
- Stage 1, the inventory (`SEPARATION-INVENTORY-20261107.md`).
- Stage 2, capture and restore of the two pilot seats.
- Stage 3, a paper plan (`SEPARATION-STAGE3-PLAN-20261107.md`, revision 3).
- The operator approved the pilot names on 7 Nov: hidden accounts `_zs_dtproofreader` and `_zs_zeocreator`, instances `dt-proofreader-pilot-001` and `zeocreator-pilot-001`.
- Sizing policy: `DIRECTION-operator-seat-names-and-sizing-strategy-2026-11-07.md`, and revision 3 of the plan.
  - Measure by storage class first, then size in tiers of 8, 16, 32, 64 and 128 GB.
  - A seat's guaranteed reserve equals its working set only. Admission keeps 20 GB of headroom.
  - Grow at 85 percent full or on a write refused for space. Shrink after 30 days under 35 percent, at a rebuild.
- An APFS volume's quota cannot be changed after it is created. A sparse disk image resized with `hdiutil resize` grew and shrank in place with its data intact (`SEPARATION-STAGE3-RESIZE-RESULTS-20261107.json`).

## 3. Why zeoruntime

zeoruntime already seats actors. It has seat launch, seat wake, seat observer, pane environment, actor lifecycle and provisioning bundles (see `.release/released/0.13.0/` and `cmd/zeo/seat_*.go`). It also holds the build admission broker, which on ENG-UK already runs as its own user (`zeo-build-admission`, UID 504). And there is a pattern for role accounts: the merger's key lives under the root-owned `/private/var/db/zeo-service-users/_zs-zeomerger/`. The operator wants users and permissions built here, without bringing the `zeo-rt` seat online.

## 4. The ground you are building on (facts as of 7 Nov)

**Mac mini** (`Mac-mini`, called matormini in the records):
- 64 GB RAM, 12 cores, macOS 26.6.2.
- `rodbot` is staff only. The admin is `rodadmin`, so privileged steps are operator lines run after `su - rodadmin`.

| Volume | Filesystem | Ownership | Notes |
|---|---|---|---|
| ZeoWork | case-sensitive APFS | enabled | |
| ZeoWorkCS | case-sensitive APFS | enabled | 3.6 TB free in its container |
| ZeoWork02 | APFS | disabled | shares a container with ZeoWorkCS; do not enable ownership as a shortcut |
| AIPEMedia1 | case-sensitive HFS+ | enabled | `/Volumes/AIPEMedia1/code` holds six organizations, each laid out as `<repo>/main` plus `<repo>/worktrees` |

**ENG-UK** (`eng-uk-0006`):
- The build machine. Full gates run only there.
- `riverar` is the admin, `rodbot` is UID 503, and `zeobuild` is a historical build account.
- It has no seat loader, which is the mechanism that tags each seat and filters its git and GitHub access (see below).

**Seat plumbing today:**
- The org chart, `context/ORG-CHART.json`, lists every seat with its folder, host, tmux name and provider.
- The waker map, `context/codex-seats.json`, maps seat to working directory and host.
- Seats are tmux sessions on socket `zeo2`. Mail between seats is Zeo Messenger (`zmsg`), and a waker types into a seat's pane when mail arrives.
- The seat loader is in `zeorescue/zshenv-lines.sh` and `reseat-lines.sh`. It turns tmux's `@zeo_seat` into `ZEO_TMUX_SEAT` and filters git and gh per seat.
- `zeorescue/rescue.sh` restores seats after a crash (see `zeorescue/STATE.md` and `RUNBOOK.md`).

**Credentials:**
- Each provider login (Codex, Claude) lives in a home directory. Today every seat shares `rodbot`'s home.
- GitHub access is meant to go through role Apps with short-lived tokens.

**Pomar** is our own VM and service manager. It runs on ENG-UK; no Pomar manager runs on the Mac yet. As far as I know, Apple permits at most two macOS guests per Mac at a time, so fifty seats cannot each have a macOS VM. Linux guests have no such limit, but some seats need macOS tools.

## 5. What I believe we need

1. **One registry.** Seat to account, UID and GID, home, host, provider, allowed write roots, read roots, storage tier and allocation, and state (pilot, live, retired). Everything else, including the org chart, the waker map, launch and cleanup, is generated from or checked against it.
2. **A provisioner.**
   - It creates, verifies and retires a seat account, idempotently, and checks before it acts: if an existing account or allocation does not match, it stops and reports rather than retrying.
   - Accounts are hidden, with no password, no login shell, no admin group and no SecureToken.
   - Homes go under a root-owned parent.
   - It runs privileged only for the provisioning step. That is an operator line, approved by hash, and never a power the Architect or a seat holds.
   - Every action is logged, with what it changed.
3. **Storage per seat.**
   - Each seat gets an allocation in the tier the sizing policy gives. The tested mechanism is a sparse image grown or shrunk with `hdiutil resize`; say if you have a better one.
   - The provisioner creates the directories, and the seat owns only its leaves.
   - Canonical `main` checkouts are read-only to seats. Each writer gets its own clone, and no git store is shared writably.
   - Caches are per seat, or shared read-only.
   - Scratch is leased and expires.
4. **Write only inside allowed directories, enforced by the OS.**
   - POSIX ownership and modes, with no group-write sharing between seats, plus explicit ACL denies where inheritance could leak.
   - `rodbot`'s existing folders are not writable by seat accounts.
   - ZeoWork02 cannot enforce ownership, so seat data must leave it or it must be read-only to seats.
   - AIPEMedia1 is HFS+ and stays as it is for now.
5. **Launch as the seat.**
   - A seat process runs under its own UID: for example a per-seat LaunchDaemon with `UserName`, or a narrow root helper that can start only registered seats.
   - Each seat has a tmux server in its own home, not a shared socket. The operator can attach through the helper.
6. **Wake per seat.** A per-seat endpoint, such as a socket under a root-owned `/private/var/run/zeo-seats/`, carrying seat, generation and the action (status, notify or resume). It is reachable only by the waker's identity, and replaces typing into a shared tmux. Messenger delivers through it.
7. **Credentials per seat.**
   - A provider login made fresh inside each seat's own home.
   - GitHub through role App tokens minted per seat by a broker, never a personal token on disk.
   - A Keychain per account where needed.
   - No secret is readable by another seat.
8. **Sharing between seats only through defined channels.**
   - Messages go through `zmsg`.
   - Shared outputs go to an artifacts area where each seat writes only its own subdirectory and others read.
   - Records go to the org repository through `zeo-ledger`.
9. **The Architect requests; it does not administer.** Its own account can read across seats for oversight, but cannot write into them or change accounts.
10. **Migration seat by seat.**
    - Pilot the two approved seats, run the council's failure tests, then key seats in waves: ducktyper, profrod, zeoapp, zeo-ledger, zeo-rt, then the rest.
    - A seat comes back online only inside its own account; none returns to the shared `rodbot`.
    - Each seat has a rollback to its captured stage 2 state.
11. **Both hosts.** The same model on ENG-UK, including build accounts that the admission broker hands out, so that seats running gates there are also separated.
12. **Monitoring.** Quota use per seat, warned at 70 percent; logs of denied writes; an alarm on any unregistered folder.

## 6. My recommendation on order (for you to judge)

Ship the separation in two layers.
1. **Accounts first:** items 1 to 10 without VMs. This gives the enforcement the operator asked for, with no guest image, no Pomar manager on the Mac and no two-VM limit in the way.
2. **VMs second:** actors inside Pomar guests, for the seats that need more containment than a user account gives.

Your design names both layers. My question is whether layer 1 may go live alone, as an interim state.

## 7. How we will accept it

Everything runs inside real seat environments, under real identities, and nothing is accepted because a script printed success.
1. A seat cannot write outside its allowed roots, including into another seat's clone, `rodbot`'s folders and canonical `main`.
2. A seat that fills its allocation fails only itself; peers and the evidence space are unharmed.
3. A substituted mount, a stale seat generation, or a launch of an unregistered seat is refused.
4. A wake reaches only its own seat, and one seat cannot wake or type into another.
5. One seat's provider login and GitHub token cannot be read by another seat.
6. A seat crashes and recovers to its last state through the rescue path, with no manual edit.
7. The Architect's account cannot create, change or escalate accounts.
8. The provisioner run twice changes nothing the second time, and retirement removes only registered allocations.

## 8. Constraints

- zeoruntime is Go only, with releases only through its release process. `make verify` is the gate, and tests never touch real remotes or real accounts.
- No new dependencies unless named and justified.
- No Docker. Pomar is our container and VM layer.
- No macOS upgrade or Mac restart during the pilot.
- Privileged steps are written as operator lines. Each starts with a user and host check that prints WRONG PLACE, and checks the hash of any script it runs. The operator runs them; seats never hold admin.
