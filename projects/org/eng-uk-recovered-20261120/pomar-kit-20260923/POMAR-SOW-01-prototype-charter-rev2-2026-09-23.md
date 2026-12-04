---
sow: pomar
n: 1
rev: 2
created: 2026-09-23
updated: 2026-09-23
supersedes: "rev 1 of this charter, delivered 2026-09-23 and never landed or consumed"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "POMAR charter: isolated micro-VM execution on Apple silicon, CI job class first, toward replacing Woodpecker"
authority: elders, on the operator's direction of 2026-09-23 (R-32d, R-32e, R-32f)
anchors:
  - claude/ZEO-mac-host-design-review-r3-candidate-design-2026-09-22.md
  - claude/ZEO-mac-host-design-review-r3-addendum-effect-ledger-keying-2026-09-22.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
not_anchors: "design review r1 and r2 are SUPERSEDED; read them only for why a rule exists, never to build against"
sow_repo: org-zeroemployeeorg
sow_worktree: "/Users/rodbot/zeo/code/org-pomar on the MacBook Pro; POMAR-SOW-02 confirms the git-real path"
work_repo: pomar                     # rodriveracom/pomar, private, created by the operator
work_worktree: "/Users/rodbot/zeo/code/pomar on the MacBook Pro; POMAR-SOW-02 confirms the git-real path"
branch: main
records_branch: records/pomar
records_path: projects/pomar/sow/pomar/
last_host: none                      # charter delivered as a file; landed by ZEO-LEDGER (R-30, R-32b)
last_head_sow_repo: none
last_head_work_repo: none            # the repo does not exist yet
ledger:
  - claim: P-0 host prepared, and the reboot procedure proven
    state: PENDING
    commit: none
    check: "the operator's mbp-prep-v1 apply log; the §4 reboot test run end to end and recorded in POMAR-SOW-02 or the SOW after it"
  - claim: P-A host recon
    state: PENDING
    commit: none
    check: "POMAR-SOW-02 FINDING with a retained readback of each §5 item; pins proposed"
  - claim: P-B skeleton and compatibility (design step 1, CI class)
    state: PENDING
    commit: none
    check: "make verify on the MacBook Pro at the merge head; one zero-employee make verify completed inside an ARM64 guest, with its log and timings as evidence"
  - claim: P-C restart contract, egress enforcement and the paid CI failure shapes (CI class)
    state: PENDING
    commit: none
    check: "the G2 and G3-enforcement batteries and the §3a tests in §6 P-C, each with host-side evidence, never broker logs alone"
  - claim: P-D speed, capacity and 24-hour soak
    state: PENDING
    commit: none
    check: "the soak's retained footprint, pressure and disk series, and the timing table against Woodpecker for the same commits"
  - claim: P-E attempt-spec contract and shadow readiness
    state: PENDING
    commit: none
    check: "the versioned contract doc plus a conformance test run by make verify; a ruling request for the ZEO-RT integration SOW"
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `HANDOVER`. This is a charter handed to the POMAR stream, which files from `POMAR-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 2, replacing rev 1 in full

**What changed from rev 1:**

1. **The host is prepared before any work** (new P-0, §4). The design's host-operations rules (r3 §1.9) now apply to the MacBook Pro instead of waiting for a production host:
   - it never sleeps, and SSH is always on;
   - FileVault stays on, and the machine is unlocked over SSH after a restart;
   - macOS upgrades are manual;
   - the stream runs in a dedicated standard account, `rodbot`.
2. **The org's CI failures of 2026-09-23 become acceptance tests** (§3a), so that Pomar cannot repeat them.
3. **Alignment points with r3 are made explicit:**
   - jobs that need Docker or a service manager inside the guest (r3 §1.8);
   - pinned and frozen versions during gate runs (r3 §4);
   - the Virtualization entitlement.
4. **A key and credential policy for the host** (§3b).

# POMAR-SOW-01: charter

## 1. Goal and definition of done

**Goal.** Replace Woodpecker with Pomar: isolated, per-attempt ARM64 Linux micro-VMs on Apple silicon, run by a Go coordinator and a thin Swift host on Apple's Containerization, under macOS 26. CI comes first. Agent actors, the original subject of the design review, come after CI (§8).

**Definition of done for this charter.** Pomar is **ready for a cutover decision** on `zero-employee`'s CI:

- G2, G3's enforcement half and the §3a tests pass for the CI job class on the MacBook Pro;
- the 24-hour soak has run with no unbounded footprint or disk growth;
- the host survives a reboot by the tested procedure;
- the attempt-spec contract is documented and conformance-tested;
- a ruling request for the ZEO-RT integration SOW (shadow mode) has been filed.

The cutover itself, the production-host decision and Woodpecker's retirement are the operator's, under R-32f, and outside this charter.

**The honest timeline point.** Pomar does not make this week's CI faster. This week's CI reliability comes from R-31: re-pin 1, PR 144, re-pin 2. POMAR never competes with that work for the operator's approvals (R-32c).

## 2. Anchors, and how this charter departs from them

**Binding:** design review **r3** and its **addendum 1**. They stay binding except where this section says otherwise. r1 and r2 are superseded: read them for why a rule exists, never to build against. Every departure is named here, so that nothing drifts silently.

1. **Host.** r3 runs its gates on `matormini-01`. This charter runs them on the **MacBook Pro (M4 Max, 48 GB)**, per the operator's decision and R-32d.
   - The results are prototype evidence.
   - If the production host is different (matormini, or another machine), G2, G3's enforcement half, the §3a tests and the soak re-run there before cutover.
   - Capacity figures are per-host and are never carried over.
   - r3 §1.5's standing rule ("no real credential until G3's enforcement half passes on matormini-01") reads here as "passes on the MacBook Pro."
2. **Job class first.** r3 proves actor execution. This charter proves the **CI job class** first (R-32f). For CI:
   - **The guest holds no credential of any kind.** Source comes in by copy-in from a host-side mirror, and package fetches go through a host-side proxy. G3's isolation half is therefore satisfied structurally for this class, and shown by review of the provisioning path (r3 G3 (i)). Canary and broker testing move to §8.
   - **The guest performs no external effect.** Verdicts go back to the coordinator. Posting a status to GitHub stays with the controller (ZEO-RT). So the effect ledger (r3 §1.10 and the addendum) has no CI entries to exercise. That is a rule, and it is tested: an attempt that tries any outbound effect fails under G3's enforcement half.
   - **G1 (session continuity) does not apply to CI.** It moves to §8.
3. **Why G3's enforcement half still matters for CI.** Everything else is simplified; this is not. A CI attempt runs untrusted PR code. Without enforced egress, a PR could reach matormini, the LAN or the internet from our address. The #2062 shape is exactly that failure.
4. **Host operations brought forward.** r3 §1.9 (FileVault unlock over SSH, no sleep, a tested reboot procedure) applied only to the production host. Here it applies to the MacBook Pro from P-0, because G2 and the soak are meaningless on a host that sleeps or can't come back unattended.

Carried over from r3 unchanged, and named because they bind P-B:

- **§1.8.** If a CI job needs a service manager, Docker inside the guest, or Testcontainers, the stream records it and stops for a ruling. It does not adopt a second environment type on its own.
- **§4.** Tests run against pinned versions of macOS, Containerization and each tool. The versions are recorded with every result. **No version changes during a gate or the soak.** macOS upgrades are off (P-0), and a version bump re-runs the affected gates.
- **§1.7.** One VM-owning helper per attempt, and a ledger reconciled against live processes on every start.

## 3. Rules specific to this stream

These are on top of the template's hard lines:

- **Venue (R-32d).** VMs, images and volumes only on the MacBook Pro, only under `/Users/rodbot/zeo/pomar-data`, and only through Pomar's code or Apple's `container` CLI.
  - Every object is written to the cleanup ledger *before* it is created.
  - It is torn down with its data when its experiment ends.
  - Heavy work is refused while the disk is above 85% full.
  - No port is forwarded to the LAN.
  - Nothing is done on matormini.
- **Account.** The stream runs as `rodbot`, a standard (non-admin) account. It has no sudo. Installs, power settings and anything needing an admin are operator acts, prepared as exact commands.
- **Languages (R-32e).** Swift only in the host process that links Containerization. Everything else is Go. No Python.
- **Signing.** A binary that uses Virtualization.framework must be signed with the `com.apple.security.virtualization` entitlement. Ad-hoc signing for local development is part of the build. It is not a credential and needs no operator act.
- **Dependencies pre-approved by this charter:**
  - Apple's `containerization` Swift package, with its transitive graph pinned by `Package.resolved`;
  - Apple's `container` CLI, installed by the operator, for comparison experiments;
  - the Go standard library.

  Everything else goes to the elders first: the Linux kernel image Containerization boots, every OCI base image (pinned by digest), and any Go module or Swift package outside Containerization's graph.
- **Merges in `rodriveracom/pomar`.** The repo is not on the zeo CI, and it isn't added to it (R-32c). The gate is `make verify`, run on the MacBook Pro at the PR's exact head, with the log retained as evidence in the step's SOW. Rod approves the exact head, and the stream merges.
- **Test sources.** CI jobs run against `zero-employee` at a pinned `main` commit, cloned into the host-side mirror. Never DuckTyper (R-9). A second, non-Go job comes from a repo the operator names in reply to POMAR-SOW-02.
- **No untrusted code before enforcement.** Until P-C's G3 enforcement half passes, guests run only pinned commits of `main`, which the operator has already approved. PR heads never run before then.

## 3a. The CI failure shapes paid on 2026-09-23 (Pomar must not repeat them; tested in P-C and P-D)

Each item was paid for on 2026-09-23 by the org's current CI, and each becomes a test Pomar must pass.

1. **A clean exit nobody restarts.** Controllers held and exited 0, and `KeepAlive {SuccessfulExit:false}` never brought them back. The outages were 02:35Z, 03:20Z to 09:58Z, 04:32Z and 13:02Z.
   - Pomar's own services run under launchd with `KeepAlive: true`, and write a heartbeat every cycle (R-31a).
   - Their launchd log files stay on the internal disk.
   - **Test:** kill each service, and also make it exit 0. Both times it is back within its throttle interval, with a fresh heartbeat.
2. **A source that changes under a running pass halts the executor.** Merges of DuckTyper #183 at 11:45Z and #187 at 13:40:55Z each held the server.
   - Every attempt is pinned to a commit SHA at admission, and the guest sees only that snapshot.
   - A newer push or merge *supersedes* the attempt, which is cancelled cleanly and recorded. It never stops the executor or any other attempt.
   - **Test:** push to the source branch mid-attempt. The attempt is superseded, the executor keeps serving, and a concurrent attempt completes.
3. **Stores that fill every few PRs and wait for a human.** DuckTyper's source store is about 462 MiB per request and fills after about three PRs.
   - Attempt data has retention: terminal attempts are evicted oldest-first, and evictions are recorded.
   - When eviction cannot make room, admission *refuses and notifies*. It never stops the host, and never corrupts a running attempt (R-31c).
   - **Test:** fill the bounded test volume. New admissions are refused with a named reason, running attempts finish, and admission resumes after eviction.
4. **Every lane re-downloads the same artifact from an empty cache.** DuckTyper lanes each fetch a 42.7 MB binary, and three lanes can't fit even one download in their 900s limit.
   - Package and module caches are host-side and persistent. Guests reach them through the proxy, read-only.
   - **Measured in P-D:** cold and warm times, and bytes fetched from the internet per attempt.
5. **Transport failures treated as a stop** (R-28).
   - A failed mirror fetch, proxy call or package fetch is retried with backoff, and the attempt fails with a named transport reason only after its deadline.
   - Nothing in Pomar stops the host on a transport failure.
   - **Test:** drop the host's network during an attempt, then restore it.

## 3b. Keys and credentials on the host

- **GitHub, per seat:** `gh` over HTTPS, one config directory per seat (`~/.config/zeo-seats/<seat>`). There is no SSH key for GitHub, so there are no seat key files on disk, and each seat's token can be revoked on its own. The operator logs each seat in; the stream never runs `gh auth`.
- **Inbound SSH to the MacBook Pro:** the operator's own key only, from his iMac, authorized for the admin account and for `rodbot`.
- **Access from matormini** (for the ZEO-RT integration) is added only when that integration SOW rules it. It uses a key created on matormini for that one purpose, restricted in `authorized_keys`.
- **A private key is created on the machine that uses it, and never copied.** The stream never creates, reads or moves keys.
- **Existing keys found on the MacBook Pro** are listed by fingerprint in P-A. The operator keeps or retires each one; a key whose purpose nobody can name is retired.

## 4. P-0: host preparation (operator, before launch; the stream verifies it in P-A)

1. **The agent account.** Create `rodbot` in System Settings → Users & Groups as a **Standard** user.
2. **The prep script.** Run `mbp-prep-v1.sh check` from the admin account, then `apply`. Apply does four things:
   - the machine never sleeps on AC or with the lid closed;
   - Remote Login is on;
   - automatic macOS upgrades are off, while security data updates stay on;
   - optionally, a stable host name (`pomar-mbp`) and the operator's iMac key are authorized.
3. **Wired Ethernet if possible,** and a DHCP reservation on the router, so that `pomar-mbp.local` and its address stay stable.
4. **The reboot test.** Do this once, before P-C:
   1. `sudo reboot` over SSH.
   2. From the iMac, `ssh <admin>@pomar-mbp.local` and enter the password. This unlocks FileVault; the connection then drops, which is expected.
   3. Reconnect by SSH.
   4. Log in to `rodbot` through Screen Sharing, so that its launch agents start.

   Record how long each stage took, and whether it worked over Wi-Fi. Password authentication stays on for SSH until this test has passed, since the FileVault unlock uses the account password. Hardening sshd, such as key-only authentication, is a later, separate step, re-tested with the same reboot.

   What remains manual after a reboot (the unlock, and the `rodbot` login) is recorded as a finding against R-31e. Automating it is an open item.

## 5. P-A: host recon (block 1, read-only, filed as POMAR-SOW-02)

Record each item with a retained readback:

- the host: `sw_vers`, `uname -m`, `sysctl hw.memsize hw.ncpu`, `scutil --get LocalHostName`, and `id` (it must be `rodbot`, not an admin);
- **P-0's state.** Read the operator's prep log from `/Users/Shared/zeo-prep/`, then re-read `pmset -g custom`, whether port 22 is listening, and the software-update policy. Mismatches are reported, never fixed;
- the toolchains: `xcodebuild -version`, `swift --version`, `go version`, `container --version` (each may be absent; say so);
- the disk: `df -h /System/Volumes/Data`, and the free space under `~/zeo`;
- security: `fdesetup status`, and the firewall's state. Changing the firewall is decided in P-B, because it may block guest-to-host connections to the mirror and the proxy;
- any virtualization or container tools already on the machine: list them, touch nothing;
- **keys.** Fingerprints of `rodbot`'s `authorized_keys` and names of any other files in `~/.ssh`. Never the contents;
- **whether `gh` works for the seat in this session.** Its token is in the login keychain, which may be locked when the session was started over SSH; say which was the case.

End with:

- **(a)** proposed pins for macOS, Xcode/Swift, Go, the `container` CLI, the Containerization tag, the kernel image and the first OCI base image, each with its source link;
- **(b)** the exact commands the operator must run, including installs;
- **(c)** the P-B plan, cut into PRs.

Then stop for the elders' review.

## 6. The phases after recon (one SOW per step; one concern per PR)

**P-B: skeleton and compatibility** (design step 1, CI class).

- **The repo.** A `Makefile` whose `make verify` runs gofmt-check, `go vet` and `go test` for the Go side, and `swift build` and `swift test` for the host, including the entitlement signing.
- **Process shape** (r3 §1.7): the Go coordinator CLI (`pomar`), a Swift host with one VM-owning helper per attempt, and a ledger reconciled against live processes on start.
- **The first job.** `pomar run --spec <file>` runs one real job end to end: `zero-employee`'s `make verify` at a pinned commit, from the host mirror, inside an ARM64 guest. The output streams back, and the guest is torn down.
- **Record:**
  - what the job needed from init, the filesystem, networking and process control, including any §1.8 need, which is a stop for a ruling;
  - at least two of the r3 §1.4 transfer mechanisms, compared on cold and warm times and on cleanup cost;
  - which r3 §1.6 network shape Containerization supports cleanly on this macOS: vsock-only, or an isolated vmnet with a host packet filter;
  - whether the macOS firewall interferes with either shape;
  - startup time to the first command;
  - total time, next to Woodpecker's time for the same commit.
- **Caches** (§3a.4). Go module and package caches served by a host-side caching proxy written in Go.

**P-C: restart contract, egress enforcement and the paid failure shapes** (CI class).

- **G2.**
  - Kill the coordinator mid-attempt: the guests are unaffected.
  - SIGKILL the Swift manager and restart it: the ledger reconciles.
  - Induce a failed VM start: it leaves no orphaned helper.
  - Remove a helper's ledger entry: that helper is detected and reaped.
  - An attempt is never reported stopped while its VM runs (the #2286 shape).
  - The host then advertises G2a or G2b, whichever it actually provides.
- **G3's enforcement half.** r3's whole battery, from a root process in the guest, with every proxy setting removed first:
  - literal-IP TCP out, UDP, ICMP;
  - TCP to the host gateway and to every host-local service except the proxy;
  - DNS to any other resolver;
  - resolver, route and interface changes;
  - raw TLS, SSH and QUIC.

  All must fail, and the battery also runs with a second attempt running concurrently. The evidence is host-side packet capture, or proof that no interface exists in the vsock-only shape. **Allowed:** the host mirror, the caching proxy, and the allowlisted registries through the proxy. Nothing else.
- **§3a tests 1, 2, 3 and 5.**

**P-D: speed, capacity and a 24-hour soak.**

- **The soak.** Alternate build-heavy and idle attempts for 24 hours on the MacBook Pro, with no version changes. Record host footprint against Σ(caps), memory pressure, startup times, disk growth and GC, and behaviour at disk exhaustion inside a bounded test volume.
- **Capacity.** Derive a concurrent-attempt count from those measurements, not from an estimate.
- **The timing table.** Pomar against Woodpecker for the same `zero-employee` commits, graded against R-27c (p95 at most 20 minutes from push to posted status). Pomar's share of that budget is stated, together with §3a.4's bytes fetched per attempt.
- **The reboot procedure** (§4) runs once more during the soak window, and the soak resumes after it.

**P-E: the contract and shadow readiness.**

- **The contract doc.** A versioned attempt-spec, carrying the image digest, source (repo, pinned commit, mirror), command, caps, egress allowlist and deadline. It defines the event stream, the verdict, supersession (§3a.2), refusal reasons (§3a.3) and the artifacts. It states the transport by which a controller on another machine submits: the proposed default is SSH to the Pomar host with a restricted key (§3b). A conformance test for it runs under `make verify`.
- **The ruling request.** Filed so that ZEO-RT opens its own SOW in `zero-employee` to add a Pomar executor in **shadow mode**:
  - the same jobs as Woodpecker;
  - verdicts compared, never posted;
  - disagreements recorded.

  POMAR supports that SOW and does not write it.

## 7. Notifications and approvals

- **R-29c.** Notify Rod at the moment you block, with one line naming the act. Expect blocks for installs, power and network settings, repo creation, collaborator access, seat logins, reboots and PR approvals.
- **R-32c.** Before asking for an approval, check whether three streams are already waiting on Rod. If so, report `HELD` on approval capacity, and keep working on what needs none.

## 8. After this charter (not now)

**Actors.** These follow r3 and the addendum as written, and each is filed as a new charter revision when the CI cutover decision is made:

- G1, session continuity;
- the credential broker with real credentials;
- G3's isolation half, with a canary;
- the effect ledger keyed by logical action;
- automating the post-reboot unlock and login;
- sshd hardening.
