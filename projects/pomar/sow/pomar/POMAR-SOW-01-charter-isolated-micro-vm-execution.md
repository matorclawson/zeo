---
sow: pomar
n: 1
rev: 3
created: 2026-09-23
updated: 2026-09-24
supersedes: "rev 2 (POMAR-SOW-01-prototype-charter-rev2-2026-09-23.md, sha256 9b0e91066176e5e5d751af93e458f82a3a5cd2234670262d33bc7e2e1a9f72fa)"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "POMAR charter: isolated micro-VM execution on Apple silicon, CI job class first, toward replacing Woodpecker"
authority: elders, on the operator's direction (R-32d, R-32e, R-32f, R-34) and the operator's answers of 2026-09-23/24
anchors:
  - claude/ZEO-mac-host-design-review-r3-candidate-design-2026-09-22.md
  - claude/ZEO-mac-host-design-review-r3-addendum-effect-ledger-keying-2026-09-22.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-ci-capacity-is-per-job-and-ephemeral-R34-2026-09-24.md
  - "elders' review r2 of POMAR-SOW-02 and rulings r1–r7 on POMAR-SOW-03 (2026-09-23/24)"
not_anchors: "design review r1 and r2, charter rev 1 and rev 2, and elders' review r1 are SUPERSEDED; read them only for why a rule exists, never to build against"
sow_repo: org-zeroemployeeorg
sow_worktree: "/Users/rodbot/zeo/code/org-pomar on the MacBook Pro (git-real path confirmed in POMAR-SOW-02)"
work_repo: pomar                     # zeroemployeeorg/pomar — PUBLIC
work_worktree: "/Users/rodbot/zeo/code/pomar on the MacBook Pro"
branch: main
records_branch: records/pomar
records_path: projects/pomar/sow/pomar/
last_host: ENG-UK-0006
last_head_sow_repo: "see POMAR-SOW-03 (records/pomar); this charter is landed by ZEO-LEDGER (R-30, R-32b)"
last_head_work_repo: "main @ 6fa4432a at the macOS 27 re-verification; PR 6 in progress"
pins:
  macos: "27.0 (26A428); the baseline for all phases; a change re-runs the affected gate (§2.4)"
  clt: "Command Line Tools 27.2 (27.2.0.0.1.1789365486), Swift 6.4; frozen through P-D; no Xcode"
  go: "go1.27.0 darwin/arm64, brew-pinned; GOTOOLCHAIN=local in make verify"
  containerization: "0.45.0 @ 9eacc197d7c3663eb29cbab6d51244ede6d1cd7d, exact:, graph pinned in host/Package.resolved"
  vminit: "ghcr.io/apple/containerization/vminit:0.45.0@sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c; arm64 manifest sha256:1fd7044462959fdb8851ceff94c172bb46f0e1635319f805e1ef9d8b1fe8bd73 — PAIRED with containerization; guest trust root"
  kernel: "Kata 3.32.0 kata-static-3.32.0-arm64.tar.zst (sha256 8736c054d9223974735394f822000823baef509e1c33405ec798240fa9b6e4b5) -> vmlinux-6.18.35-197-debug sha256 fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d; guest trust root; the debug question is measured before P-D"
  base_image: "docker.io/library/golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452; arm64 manifest sha256:4220c5d84f685eb34a728d389bab47674b46f433b5218ae9a75a5fbd5e0be724"
  container_cli: "1.4.1 @ 9a8917ca2da5cd6ba059b9ba5ca5a74892e9bb7d, Apple-signed pkg — INSTRUMENT ONLY"
ledger:
  - claim: P-0 host prepared, and the reboot procedure proven
    state: PROGRESS
    commit: none
    check: "operator runbooks 1–3 applied and read back (POMAR-SOW-03 §22–§23); the 26.4 reboot test accepted as evidence; the P-C-clearing reboot test runs on 27 with the daemon (§4.4)"
  - claim: P-A host recon
    state: FINDING
    commit: "records/pomar @ 968c2240 (POMAR-SOW-02)"
    check: "elders' review r2 of POMAR-SOW-02; pins adopted"
  - claim: P-B skeleton and compatibility (design step 1, CI class)
    state: PROGRESS
    commit: "zeroemployeeorg/pomar main @ 6fa4432a; plan PRs 1, 2, 3, 5, 4 merged; PR 6 open"
    check: "make verify on the MacBook Pro at each merge head; first vsock-only boot 298 ms (26.4) / 365 ms (27.0); the R-34 order 6, 8′, A, 7, 9, 10, 11 (§6)"
  - claim: P-C restart contract, egress enforcement and the paid CI failure shapes (CI class)
    state: PENDING
    commit: none
    check: "the G2 and G3-enforcement batteries and the §3a tests, each with host-side evidence, never broker logs alone; prerequisites in §6 P-C"
  - claim: P-D speed, capacity and 24-hour soak
    state: PENDING
    commit: none
    check: "the soak's retained footprint, pressure and disk series; the R-34 capacity plan with measured peaks; the timing table against Woodpecker for zero-employee"
  - claim: P-E attempt-spec contract and shadow readiness
    state: PENDING
    commit: none
    check: "the versioned contract doc plus a conformance test run by make verify; a ruling request for the ZEO-RT integration SOW"
project: pomar
requested_by: "the elders' charter, posted by the operator as org-zeroemployeeorg comment 5807472116; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-24 · **Status:** `HANDOVER`. This is the charter of the POMAR stream, which files from `POMAR-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 3, replacing rev 2 in full

**What changed from rev 2.** Everything the elders' review of SOW-02 and rulings r1–r7 on SOW-03 decided is now charter text, so a fresh reader needs no ruling trail to know the decided state:

1. **The work repo is `zeroemployeeorg/pomar` and it is PUBLIC** (rev 2 said `rodriveracom/pomar`, private). §3 carries the public-hygiene rules, the Apache-2.0 license and DCO.
2. **The host is `ENG-UK-0006`**, an MDM-managed MacBook Pro the operator has ruled acceptable for all phases. The rev 2 "no version changes" promise becomes a **mechanical version check** (§2.4). The baseline is **macOS 27.0 / CLT 27.2** after the operator's deliberate upgrade of 2026-09-24.
3. **Process shape decided:** Swift only in the per-attempt helper that links Containerization; the manager and coordinator are Go (R-32e over rev 2 §6's "Swift manager"). Pomar's manager runs as a **LaunchDaemon as `rodbot`**, gated on a VZ-from-daemon test (§4.4, §6 P-C). `rodbot` has no password and no GUI session, so rev 2 §4 step 4 is replaced.
4. **The network shape:** vsock-only is the CI default, on the stated criterion (enforcement without root); PR 10 measures both shapes.
5. **R-34** raises the capacity model into P-B: APFS clone per attempt, budgeted caches with eviction, claim-time admission by measured peak + 10 GiB with CPU/memory slots. The P-B order is **6, 8′, A, 7, 9, 10, 11**.
6. **The pools:** the prototype pool is the MacBook's internal disk (about 926 GiB, shared, so the 85% floor applies). **ZeoWork is a drive of matormini** (operator, 2026-09-24); a production pool there needs the new ruling R-32d requires, and the gates re-run there before cutover.
7. **Second CI job class:** `rodriveracom/zeoconnect` (Python, private).
8. **Pins** now include `vminit` (paired with Containerization, trust root) and the kernel by sha256; §3b's `gh` token wording corrected; the no-Python rule is a hook, not a memory; the entitlement check is in the code path.
9. **Seat token:** a ruling request (issuecomment-5804915906, options A/B/C) exists but has not reached the elders; it is ruled separately and folded into rev 4 or an addendum.

# POMAR-SOW-01: charter

## 1. Goal and definition of done

**Goal.** Replace Woodpecker with Pomar: isolated, per-attempt ARM64 Linux micro-VMs on Apple silicon, run by a Go coordinator and manager and a thin Swift per-attempt helper on Apple's Containerization, under macOS 27. CI comes first. Agent actors, the original subject of the design review, come after CI (§8).

**Definition of done for this charter.** Pomar is **ready for a cutover decision** on `zero-employee`'s CI:

- G2, G3's enforcement half and the §3a tests pass for the CI job class on the MacBook Pro;
- the R-34 capacity model is implemented and the 24-hour soak has run with no unbounded footprint or disk growth, and disk returning to its idle baseline after every job;
- the host survives a reboot by the tested procedure with no login by anyone;
- the attempt-spec contract is documented and conformance-tested;
- a ruling request for the ZEO-RT integration SOW (shadow mode) has been filed.

The cutover itself, the production-host and production-pool decisions, and Woodpecker's retirement are the operator's, under R-32f and R-34, and outside this charter.

**The honest timeline point.** Pomar does not make this week's CI faster. This week's CI reliability comes from R-31 and R-34b. POMAR never competes with that work for the operator's approvals (R-32c).

## 2. Anchors, and how this charter departs from them

**Binding:** design review **r3** and its **addendum 1**; R-32; R-34. They stay binding except where this section says otherwise. Every departure is named here.

1. **Host.** r3 runs its gates on `matormini-01`. This charter runs them on the **MacBook Pro `ENG-UK-0006` (M4 Max, 16 cores, 48 GB, ~926 GiB internal disk)**, per R-32d and the operator's acceptance of 2026-09-23 (explicit approval to work on it; the MDM is for device-theft security). Results are prototype evidence. If the production host differs, G2, G3's enforcement half, the §3a tests and the soak re-run there before cutover. Capacity figures are per host and never carried over. r3 §1.5's standing rule reads here as "no real credential until G3's enforcement half passes on the MacBook Pro."
2. **Job class first.** r3 proves actor execution; this charter proves the **CI job class** first (R-32f). For CI: the guest holds no credential (source by copy-in from a host mirror; packages through a host proxy; G3's isolation half satisfied structurally and shown by provisioning-path review); the guest performs no external effect (verdicts go to the coordinator; the effect ledger has no CI entries, and an attempt that tries an outbound effect fails under G3's enforcement half); G1 does not apply and moves to §8.
3. **Why G3's enforcement half still matters for CI.** A CI attempt runs untrusted PR code. Without enforced egress, a PR could reach the LAN, matormini or the internet from our address. apple/container #2062 (an `--internal` network permitting outbound TCP by literal IP) is exactly that failure.
4. **Versions: a mechanical check, not a promise (replaces rev 2's "no version changes").** The host is MDM-managed with zero deferral allowance, so the org cannot prevent an enforced update; it detects it. Before any gate or the soak, the stream reads back `sw_vers`, the CLT version, `softwareupdate --list` and the MDM managed-update keys, and **refuses to start if an enforced update is pending**. At the start and end of every gate run the same are recorded; a mismatch **voids** the run, which re-runs from the start. An enforced restart mid-soak voids the 24-hour window. A gate run on battery is void (`pmset -g batt` at start). The operator's own upgrades happen between gates, never during one; a deliberate upgrade re-runs the affected gates and re-records the baseline.
5. **Network shape.** vsock-only is the default for the CI class: enforcement must need no root and no operator act (a host packet filter needs root); an absent interface is stronger evidence than a filtered one and rules out #2062 by construction; CI needs no interface. An in-guest shim exposes the host proxy on a localhost port over vsock so `GOPROXY` and `HTTPS_PROXY` work unmodified; the allowlist lives at the host end. PR 10 still measures both shapes (the `container` #2062 baseline; vmnet host mode attached to a real VM with capture; the vsock-only interface listing and channel inventory). Host mode isolating fully without `pf` is recorded as available for a later job class; the CI default changes only if PR 9 shows the real job needs an interface, which is a stop for a ruling.

Carried over from r3 unchanged, and named because they bind: **§1.8** (a service-manager, Docker-in-guest or Testcontainers need is a stop for a ruling); **§1.7** (one VM-owning helper per attempt; a ledger reconciled against live processes on every manager start).

## 3. Rules specific to this stream

- **Venue (R-32d).** VMs, images and volumes only on the MacBook Pro, only under `/Users/rodbot/zeo/pomar-data`, and only through Pomar's code or Apple's `container` CLI (an instrument; its data under the data root via `--app-root`/`--log-root`). Every object is written to the cleanup ledger *before* it is created, with a **class** (`attempt`, torn down with its attempt; `cache`, persisting under the retention policy). Structural directories are declared in code, created by an idempotent init, and never ledgered; `pomar venue status` reports anything unaccounted and never deletes it; the root itself is never torn down by Pomar. Heavy work is refused above 85% fill while the data root is on the shared internal disk. No port is forwarded to the LAN. Nothing is done on matormini.
- **Pools (R-34).** The prototype pool is the MacBook's internal disk. **ZeoWork is a drive of matormini.** A production pool on ZeoWork requires the new ruling R-32d demands, and charter §2.1's re-run of the gates on that host; nothing in this charter moves work to matormini.
- **Account.** The stream runs as `rodbot`, a standard account with no password and SSH public-key login only; no sudo. Installs, power settings and anything needing an admin are operator acts, prepared as exact commands and read back.
- **Languages (R-32e).** Swift only in the per-attempt helper that links Containerization. The coordinator, manager, CLI, proxy, mirror and tools are Go. No Python anywhere; the stream's kit carries a PreToolUse hook that refuses `python`, `python3`, `pip` and `perl`.
- **Signing and entitlement.** A binary that uses Virtualization.framework is ad-hoc signed with `com.apple.security.virtualization` as the last build step; `make verify` reads the entitlement back. **In the code path:** the helper spawn and every VM-booting command read the entitlement from the binary they are about to run and refuse without it, because `swift test` relinks without it (paid twice, SOW-03 §3.3 and §23).
- **Public repo hygiene.** `zeroemployeeorg/pomar` is PUBLIC. Nothing private enters it: no host names, IP literals, account or seat names, private repo names, internal paths, evidence, readbacks or logs. The hygiene gate runs in `make verify` on every head, with its deny-list held on `records/pomar` and copied in at build time; hits are reported without echoing the value; it fails closed without the list. Fixtures in the public repo are synthetic; the `zero-employee` and `zeoconnect` runs produce evidence in records only. Public docs derived from design review r3 are rewritten, never copied.
- **License.** Apache-2.0, with `LICENSE`, `NOTICE` (holder: Rod Rivera) and a DCO in `CONTRIBUTING.md`; no CLA; the Pomar name and marks are not licensed with the code.
- **Dependencies pre-approved by this charter:** the pins table above (Containerization and its resolved graph; `vminit`, paired; the kernel; the base image; the `container` CLI as instrument; the Go standard library). Everything else goes to the elders first: any other OCI image, any Go module or Swift package outside Containerization's graph, any toolchain.
- **Merges in `zeroemployeeorg/pomar`.** Not on the zeo CI (R-32c). The gate is `make verify` on the MacBook Pro at the PR's exact head, log retained as evidence. The operator approves the exact head; the stream merges (the operator merging himself is recorded as fact, not a problem). One concern per PR.
- **Test sources.** `zero-employee` at a pinned `main` commit, cloned from the host-side mirror; then `rodriveracom/zeoconnect` (Python, private) as the second job class, its gate being that repo's `make verify` or the target its Makefile declares. Never DuckTyper (R-9).
- **No untrusted code before enforcement.** Until P-C's G3 enforcement half passes, guests run only pinned commits of `main` the operator has already approved.

## 3a. The CI failure shapes paid on 2026-09-23/24 (Pomar must not repeat them; tested in P-C and P-D)

1. **A clean exit nobody restarts.** Pomar's manager runs as a LaunchDaemon with `KeepAlive` true and a heartbeat every cycle (R-31a); logs on the internal disk. **Test:** kill the daemon, and make it exit 0; both times it is back within its throttle interval with a fresh heartbeat.
2. **A source that changes under a running pass halts the executor.** Every attempt is pinned to a commit SHA at admission and sees only that snapshot; a newer push supersedes the attempt, which is cancelled cleanly and recorded, never stopping the executor or another attempt. **Test:** push mid-attempt; the attempt is superseded, a concurrent attempt completes.
3. **Stores that fill and wait for a human (R-34a.3, 34a.6).** Caches carry size budgets, eviction is oldest-first and ledgered, terminal attempt records are retained under the same rule. Admission is at claim time only; a running attempt is never refused. If the host disk truly fills, the attempt fails with reason `host-disk-full`, its clone is torn down, and the manager keeps serving. **Test:** on a bounded APFS volume holding a small data root, fill it under a clone-backed attempt; expected `failed`/`host-disk-full`, clone gone, next admission refused with a named reason until eviction makes room, then admitted. Guest I/O errors, a paused VM and a hang are treated as the same failure; the test records which shape this macOS produces.
4. **Every lane re-downloads the same artifact.** Package and module caches are host-side, budgeted, and reached through the proxy read-only. **Measured in P-D:** cold and warm times, bytes fetched per attempt.
5. **Transport failures treated as a stop** (R-28). Mirror, proxy and package fetches retry with backoff; the attempt fails with a named transport reason only after its deadline; nothing stops the host. **Test:** drop the host's network mid-attempt, restore it.
6. **A full disk refuses a job mid-run** (R-34). Covered by 3: admission is by the job class's measured peak plus 10 GiB, with CPU and memory slots; the 85% floor applies only on the shared internal disk.

## 3b. Keys and credentials on the host

- **GitHub, per seat:** `gh` over HTTPS, one config directory per seat (`~/.config/zeo-seats/<seat>`). When the login keychain is unavailable (an SSH session), `gh` writes its token to a mode-600 file in the seat config directory; that is accepted. The token is a fine-grained token scoped to `zeroemployeeorg/pomar` (and read on the test-source repos), never a classic org-wide token. The operator logs each seat in; the stream never runs `gh auth`. The stream's git never touches the token directly; it uses the credential helper. **The seat-token ruling request (options A/B/C) is ruled separately.**
- **Inbound SSH to the MacBook Pro:** the operator's iMac key only, for the admin account and for `rodbot`. The unnamed key found in P-A was retired with a backup on 2026-09-23.
- **Access from matormini** (for the ZEO-RT integration) is added only when that integration SOW rules it, with a key created on matormini for that purpose, restricted in `authorized_keys`.
- **A private key is created on the machine that uses it, and never copied.** The stream never creates, reads or moves keys.

## 4. P-0: host preparation (operator acts; the stream verifies)

1. **The agent account** `rodbot`: Standard, no password, SSH public-key only. Done.
2. **The prep script** (`mbp-prep-v1.sh`): never sleeps on AC, Remote Login on, automatic macOS upgrades off with security data on. Done; `autorestart` is not supported on this MacBook (recorded, acceptable while on AC). The host name stays `ENG-UK-0006`; it never appears in the public repo.
3. **Wired Ethernet** (en12) and a DHCP reservation. Wired: done. Reservation: optional, UNKNOWN until answered.
4. **The daemon and the reboot test.** Pomar's manager runs as a **LaunchDaemon with `UserName=rodbot`**, `KeepAlive` true, `HOME`, `TMPDIR` and the data root set explicitly in the plist, the plist being the only root-owned artifact, installed once by runbook with a readback. **Prerequisite (P-C):** a transient daemon installed by runbook shows that Virtualization.framework boots a guest from a daemon context with no GUI session; the result is filed as a FINDING before the permanent daemon is written. If VZ refuses, the fallback is ruled on that evidence; a password for `rodbot` and running as `riverar` are both rejected.
   **The reboot test** (run on 26.4 once, 2026-09-24 00:35Z, and accepted as evidence; the **P-C-clearing run is on 27 with the daemon installed**): `sudo reboot` over SSH; from the iMac, `ssh riverar@ENG-UK-0006.local` and enter the password, which unlocks FileVault and drops; reconnect; **confirm the daemon is running and has written a heartbeat, with no login by anyone**. Record each stage's time. iMac-side lines refuse to run on the MacBook. Password authentication stays on for SSH until this has passed on 27; hardening sshd is a later, separate step.
5. **Installed by the operator:** `container` 1.4.1 (Apple-signed pkg, signature verified; `container system start` only under the data root via PR 10), Go brew-pinned, Docker Desktop stopped with its own AutoStart off, CLT 27.2 with the upgrade. No CLT updates from now through P-D.

## 5. P-A: host recon — DONE (POMAR-SOW-02, reviewed by elders' review r2)

The findings that shaped this revision: the public work repo; the MDM (Kandji) enrollment; `rodbot`'s account shape; CLT-only builds; the `container` CLI absent; Docker Desktop present and unused; the pins.

## 6. The phases after recon (one SOW per step; one concern per PR)

**P-B: skeleton and compatibility** (design step 1, CI class) — IN PROGRESS, `POMAR-SOW-03`.

Merged: PR 1 (skeleton, `make verify`, hygiene gate, license, DCO); PR 2 (Swift host on Containerization 0.45.0, ad-hoc signing; the entitlement finding that falsified the elders' vmnet premise); PR 3 (data root and cleanup ledger, classes, unaccounted check); plan PR 5 (first vsock-only boot: 298 ms on 26.4, 365 ms on 27.0, guest shows only `lo`); plan PR 4 (process shape: Go coordinator and manager, Swift helper per attempt, reconciliation with pid-reuse guards, all six G2 shapes run live once).

Remaining, in the ruled order (R-34):

1. **PR 6:** host-side bare mirrors under the data root; refs resolved to SHAs at admission; a throwaway source snapshot per attempt, destroyed with it; guests never see the mirror, a remote or a credential. Carries the in-code entitlement check.
2. **PR 8′:** one read-only base rootfs per image digest as a budgeted cache, hash-verified at first use per boot; an APFS `clonefile` per attempt as an `attempt` object. Measured: clone time and per-attempt bytes written, beside the old 133 s unpack.
3. **PR A:** claim-time admission by the job class's measured peak disk plus 10 GiB, CPU and memory slots (the memory cap is the slot, because a guest costs min(peak touched, cap) for its lifetime, r3 §1.2), vCPU and memory as job-class parameters, cache budgets with oldest-first ledgered eviction, and the §3a.3 bounded-volume test. Ships with PR 5's values as stated placeholders; no capacity claim from placeholders.
4. **PR 7:** input copy-in over vsock.
5. **PR 9:** `pomar run --spec` runs `zero-employee`'s `make verify` at a pinned commit end to end, then `zeoconnect`'s gate; records init, filesystem, networking and process-control needs (a §1.8 need is a stop); **measures each job's peak disk, memory and CPU**; total time beside Woodpecker's for the same `zero-employee` commit.
6. **PR 10:** the network-shape finding: the `container` #2062 baseline on this host; vmnet host mode attached to a real VM, with capture; the vsock-only interface listing and channel inventory; whether the macOS firewall interferes; the vminit cross-check against `container`'s pull; whether `container`'s launchd registration works with no GUI domain.
7. **PR 11:** the Go module and package caching proxy, as a budgeted cache.

Then the **capacity plan**: concurrent jobs = min(CPU slots, memory slots, free space ÷ (peak disk + 10 GiB)), with measured numbers, stated for this host only.

**P-C: restart contract, egress enforcement and the paid failure shapes** (CI class).

Prerequisites: the VZ-from-daemon FINDING; the permanent daemon installed; the reboot test on 27 with the daemon; the helper asserting its own identity by an exclusive `flock` on a per-attempt lock file holding its pid, start time and attempt id (so liveness and identity no longer depend on parsing `ps`); the persistent non-timeout `wait` error induced and bounded.

- **G2.** The battery plan PR 4 ran once, on purpose: coordinator killed mid-attempt; manager SIGKILLed and restarted with the ledger reconciled; induced failed VM start with no orphan; a removed entry reaped; never "stopped" while running (#2286 shape); the daemon killed and made to exit 0 (§3a.1). The host then advertises G2a or G2b. The smoke-001 deadlock's failure path (SOW-03 §12.3) is cited as prior evidence.
- **G3's enforcement half.** r3's whole battery from a root process in the guest, with every proxy setting removed first: literal-IP TCP out, UDP, ICMP; TCP to the host gateway and every host-local service except the proxy; DNS to any other resolver; resolver, route and interface changes; raw TLS, SSH and QUIC; all must fail, also with a second attempt running concurrently. Evidence is host-side capture, or proof that no interface exists. Allowed: the host mirror, the caching proxy, allowlisted registries through the proxy. Grading: enforcement changes need no root or operator act; evidence is never proxy logs.
- **§3a tests 1, 2, 3 and 5.**

**P-D: speed, capacity and a 24-hour soak.** Alternate build-heavy and idle attempts for 24 hours under the mechanical version check; record host footprint against Σ(caps), memory pressure, startup, disk growth and eviction, disk returning to baseline after every job, behaviour at exhaustion on the bounded volume. The kernel debug-vs-non-debug A/B runs before the soak and one kernel is pinned for it. Capacity from measurement, never estimate. The timing table against Woodpecker for the same `zero-employee` commits, graded against R-27c; `zeoconnect` shows Pomar's time alone. The reboot procedure runs once more during the soak window.

**P-E: the contract and shadow readiness.** A versioned attempt-spec (image digest, source repo and pinned commit and mirror, command, caps, egress allowlist, deadline; event stream, verdict, supersession, refusal reasons, artifacts; the transport by which a controller on another machine submits, proposed default SSH to the Pomar host with a restricted key), with a conformance test under `make verify`; and the ruling request for ZEO-RT's shadow-mode SOW in `zero-employee` (same jobs as Woodpecker, verdicts compared never posted, disagreements recorded). POMAR supports that SOW and does not write it.

## 7. Notifications and approvals

- **R-29c.** Notify the operator at the moment you block, with one line naming the act.
- **R-32c.** At most three streams waiting on an operator approval; a PR approval counts, an operator-act bundle does not. A fourth files its request, reports `HELD` on approval capacity, and continues with work that needs none.

## 8. After this charter (not now)

**Actors**, following r3 and the addendum as written, each a new charter revision when the CI cutover decision is made: G1 session continuity; the credential broker with real credentials; G3's isolation half with a canary; the effect ledger keyed by logical action; sshd hardening. **Production pool and host** (ZeoWork on matormini, or another machine): a new ruling under R-32d and R-34, with the gates re-run there.
