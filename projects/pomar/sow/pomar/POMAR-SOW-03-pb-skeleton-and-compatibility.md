---
sow: pomar
n: 3
rev: 1
created: 2026-09-23
updated: 2026-09-23
schema_rev: 17
genre: sow
project: pomar
status: IN-PROGRESS
lifecycle: IMPLEMENTATION
resting: HELD   # PR 3 awaits approval (HELD on approval capacity, R-32c); PR 5 awaits the elders' init-image ruling (§9)
title: "POMAR P-B: skeleton and compatibility (design step 1, CI class) — PR 1 and PR 2 merged"
authority: "POMAR-SOW-01 rev 2 §6 P-B, as ruled by the elders' review of POMAR-SOW-02"
charter: "POMAR-SOW-01-prototype-charter-rev2-2026-09-23.md sha256 9b0e91066176e5e5d751af93e458f82a3a5cd2234670262d33bc7e2e1a9f72fa"
anchors:
  - "elders' review r1 of POMAR-SOW-02: https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5801655368 (posted twice; the duplicate is issuecomment-5801659328)"
  - "elders' review r2 (supersedes r1): https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802439296 — read 2026-09-23, see §8"
  - "elders' ruling on network shape: https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802434897 — see §8"
  - POMAR-SOW-02 on records/pomar
  - claude/ZEO-mac-host-design-review-r3-candidate-design-2026-09-22.md and addendum 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/pomar             # PUBLIC
work_worktree: /Users/rodbot/zeo/code/pomar
records_branch: records/pomar
evidence_path: projects/pomar/evidence/pomar/POMAR-SOW-03/
tracking_issue: "rodriveracom/org-zeroemployeeorg#728"
last_host: ENG-UK-0006
last_head_work_repo: "main @ 9bff8a75f9e050298d6c4aaf11b730da89f15f50 (merge of #2); feature branches deleted"
pins:                                       # elders' review r1 §2.1; repeated in every gate SOW
  macos: "26.4 (25E246) — P-B baseline, a record not a freeze"
  swift: "Apple Swift 6.2.1 (swiftlang-6.2.1.4.8), Command Line Tools package 26.1.0.0.1.1761104275; no Xcode"
  go: "go1.27.0 darwin/arm64 (GOTOOLCHAIN=local in make verify)"
  containerization: "0.45.0 @ 9eacc197d7c3663eb29cbab6d51244ede6d1cd7d, exact:, graph of 29 packages in host/Package.resolved"
  container_cli: "1.4.1 @ 9a8917ca2da5cd6ba059b9ba5ca5a74892e9bb7d — instrument only; NOT YET INSTALLED (operator item 2)"
  kernel: "Kata 3.32.0 kata-static-3.32.0-arm64.tar.zst, vmlinux-6.18.35-197-debug as container 1.4.1 ships it; sha256 recorded before use (PR 5)"
  base_image: "docker.io/library/golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452; arm64 child digest at first pull (PR 5)"
ledger:
  - claim: "PR 1: Go skeleton, make verify, public hygiene gate, NOTICE, DCO"
    state: MERGED
    commit: "head 0d2db9fe87ea990cfc5cf48ec429e60818b4457e; merge d216976a0ee1da48dea95bdaa4d3414bec9d4dea"
    check: "zeroemployeeorg/pomar#1; pr1-make-verify-0d2db9fe87ea.log GREEN; pr1-hygiene-negative-control-0d2db9fe87ea.log fails as required"
  - claim: "PR 2: Swift host on Containerization 0.45.0, ad-hoc signing, entitlement finding"
    state: MERGED
    commit: "head e8d5957fd52d92aef6aad10b9d68f1f6535fa549; merge 9bff8a75f9e050298d6c4aaf11b730da89f15f50"
    check: "zeroemployeeorg/pomar#2 (stacked on #1); pr2-make-verify-e8d5957fd52d.log GREEN; pr2-vmnet-probe-at-head-e8d5957fd52d.txt"
  - claim: "PR 3: data root and cleanup ledger (internal/venue, pomar venue status)"
    state: PR-OPEN-AWAITING-APPROVAL
    commit: 43f3766f428edc44e600f8941b82a4d914d61586
    check: "zeroemployeeorg/pomar#3; pr3-make-verify-43f3766f428e.log GREEN"
  - claim: "PR 5 (waits on the init-image ruling, §9), then 4, 6, 7, 8, 9, 10, 11"
    state: PLANNED
    commit: none
    check: "per elders' review r1 §2.3"
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `IN-PROGRESS` · **Resting:** `READY-FOR-PR5` (§7)

# POMAR-SOW-03: P-B skeleton and compatibility

All evidence is in `projects/pomar/evidence/pomar/POMAR-SOW-03/`, covered by `SHA256SUMS`. Each log starts with the command, the UTC time and the exact head.

## 1. Authority, and one gap in it

The elders reviewed POMAR-SOW-02 on #728 ([issuecomment-5801655368](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5801655368), posted twice). That review is **r1**, and it is marked `SUPERSEDED-BY claude/ZEO-pomar-elders-review-r2-sow-02-host-recon-2026-09-23.md`. Its own `outcome` line says r2 changes one thing: the operator ruled the device acceptable, so r2 "lifts the MDM hold on P-C/P-D and keeps the mechanical version check."

**This stream has not seen r2.** It is not on #728, not in the inbox, and not in the org repo on any branch fetched on 2026-09-23. The stream therefore acts on r1 as amended by r1's own statement of r2's effect:

- none of that affects P-B, which r1 already released;
- the stream does **not** treat the P-C/P-D hold as lifted until it reads r2 itself;
- r1's other rulings (pins, PR order, additions, public-repo rules) are applied as written.

The ask to the elders is to post r2 on #728, or to deliver it to the inbox.

## 2. PR 1: skeleton, gate and public hygiene — [zeroemployeeorg/pomar#1](https://github.com/zeroemployeeorg/pomar/pull/1)

**Branch and head:** `pb-01-skeleton-hygiene` @ `0d2db9fe`, based on `main` @ `42a887d3`.

**Contents:**
- `go.mod` (Go 1.27.0, standard library only) and a stub `pomar` CLI.
- The `Makefile`, whose `verify` runs, in order: versions, no-docker, hygiene, gofmt, vet, test. It forces `GOTOOLCHAIN=local` and `-mod=readonly`.
- The `pomar-hygiene` command and the `internal/hygiene` package.
- `NOTICE`, `CONTRIBUTING.md` (DCO sign-off, no CLA, name and marks not licensed) and a rewritten `README.md`.
- `.gitignore` gains `.claude/` and `.hygiene/`.

**How the hygiene gate meets r1 §1.2:**
- **The deny-list lives in records**, at `projects/pomar/config/hygiene-denylist.txt` on `records/pomar`. It has 17 entries: host names, account and seat names, private repo and org names, the MDM tenant, the employer domain and internal path names. `make verify HYGIENE_DENYLIST=<path>` copies it to the ignored `.hygiene/` at build time. The list is never tracked in the public repo, and a hit is reported by file and line **without echoing the value**.
- **Generic checks run with or without the list:** IPv4 literals (loopback, the unspecified address, broadcast and the RFC 5737 ranges are allowed) and `/Users/…` and `/home/…` paths.
- **It fails closed:** `HYGIENE_REQUIRE=1`, which the stream always passes, fails on a missing or empty list.
- **Evidence:**
  - `pr1-make-verify-0d2db9fe87ea.log` is GREEN, with deny-list sha256 `6cf93fa7…`, 12 files and 0 findings.
  - `pr1-hygiene-negative-control-0d2db9fe87ea.log`: one planted deny-list entry, one private IPv4 and one home path give 3 findings and exit 2; a missing list gives exit 2; the tree is clean afterwards.
  - The r1 addition "`make verify` asserts `! -e /var/run/docker.sock` on the host" is the `no-docker` step.

**Open item for Rod at approval:** `NOTICE` names **"Rod Rivera"** as the copyright holder. The stream inferred this from the initial commit's author, so Rod should confirm it or name the right holder.

**Commit identity:** commits are signed off as the seat's public noreply identity. Commit metadata is not a tracked file, so the hygiene gate does not cover it; it was already public (SOW-02 §0).

## 3. PR 2: Swift host — [zeroemployeeorg/pomar#2](https://github.com/zeroemployeeorg/pomar/pull/2), stacked on #1

**Branch and head:** `pb-02-swift-host` @ `e8d5957f`. The branch has two commits: `1481178f` (the host) and `e8d5957f` (a signing-order fix, §3.3).

### 3.1 Build without Xcode: yes, with two workarounds

`swift build` and `swift test` pass with the **Command Line Tools package 26.1.0.0.1.1761104275** (Swift 6.2.1). Evidence: `pr2-make-verify-e8d5957fd52d.log`, whose header records the CLT version.

- **Build.** Containerization 0.45.0 and its 29-package graph (`host/Package.resolved` at `e8d5957f`, with containerization at `9eacc197…`) build unchanged. `--force-resolved-versions` refuses any change to the graph.
- **Tests, workaround 1.** The CLT install has `Testing.framework` at `$(xcode-select -p)/Library/Developer/Frameworks`, outside SwiftPM's default search path. The Makefile adds `-F` and an rpath only when that directory exists, so a machine with Xcode is unaffected.
- **Tests, workaround 2.** In that install, `_Testing_Foundation.framework/Modules` is a **dangling symlink** (`Versions/A/Modules` does not exist). Any test file that imports both `Testing` and `Foundation` therefore fails with "no such module '_Testing_Foundation'". Test files import neither Foundation nor Containerization, and each says why.
- **Consequence for operator item 9:** Xcode stays unrequested. If later tests need Foundation types directly, that request returns, with this defect as its reason.

### 3.2 The entitlement finding (r1 §2.3 addition 1): it does not confirm the elders' premise on this host

r1 expected that isolated or custom vmnet networks need the restricted `com.apple.vm.networking` entitlement. If that held, vsock-only would be the only enforceable shape available to a self-signed host. Asked to establish this "from live bytes", the stream found:

1. **Source.** Containerization 0.45.0 builds its networks with the macOS 26 `vmnet_network_create` API (`VmnetNetwork.swift:183`, default mode `VMNET_SHARED_MODE`, `:165`) and attaches them with `VZVmnetNetworkDeviceAttachment` (`:154`, `NATNetworkInterface.swift:79`). The plain VZ NAT attachment appears at `VZVirtualMachineInstance.swift:582`. In `container` 1.4.1's source, both the network helper and the runtime helper entitlement files declare **only** `com.apple.security.virtualization` (`signing/container-network-vmnet.entitlements` and `signing/container-runtime-linux.entitlements`). Evidence: `pr2-entitlement-source-readback.txt:13,17,36,46,48-54`.
2. **Live, on this host, as the non-admin `rodbot`**, each run preceded by a venue-ledger entry (`venue-ledger.txt`):
   - **Unsigned:** killed at launch, exit 137 (`pr2-vmnet-probe-live.txt`).
   - **SwiftPM default ad-hoc signature** (`get-task-allow` only, no virtualization entitlement): `vmnet_network_create` fails in both modes with status **1002**, which the SDK's `vmnet.h:144` names `VMNET_MEM_FAILURE`. The stream records the code as is and does not interpret it (`pr2-vmnet-probe-at-head-1481178fb71c.txt`).
   - **Ad-hoc signed with only `com.apple.security.virtualization`,** exactly as `make verify` leaves the artifact at `e8d5957f`: **host mode and shared mode networks are both created.** Host mode got subnet `192.168.128.0/24`; shared mode got `192.168.64.0/24`. `ifconfig -l` is identical before and after (`pr2-vmnet-probe-at-head-e8d5957fd52d.txt`).
3. **What this does not show yet:**
   - a VM attached to such a network (PR 5);
   - traffic on it, or whether host mode is actually isolated (PR 10, and the #2062 baseline);
   - the entitlements Apple's **signed** `container` binaries carry. `codesign -d --entitlements` on the installed helpers waits for operator item 2, and the source files above are not signed bytes.
4. **One constraint that stands regardless:** a host-side packet filter (`pf`) needs root. So even if isolated vmnet works, "isolated vmnet plus a host packet filter" makes every enforcement change an operator act. Vsock-only would need none. This goes to PR 10 and P-C as a design input, not a decision.

**The request to the elders:** consider whether r1's expectation that vsock-only is the only enforceable shape still stands, given point 2. PR 10 remains the place that decides it, on traffic evidence.

### 3.3 A defect found and fixed inside PR 2

At `1481178f`, `make verify` signed `pomar-host` and then ran `swift test`, which **relinks the binary with SwiftPM's default signature**. The gate went GREEN (`pr2-make-verify-1481178fb71c.log`) while the artifact it left behind lacked the entitlement. The probe caught it, which is the 1002 control above.

`e8d5957f` reorders the steps to build, test, then sign, and the sign step reads the entitlement back and fails without it. It is a new commit, not a rewrite.

### 3.4 The vmnet probe in the public repo

`pomar-host probe-vmnet host|shared` stays in the repo as a compatibility probe. It prints a subnet at run time; nothing about the host is tracked. Hygiene covers 19 files at `e8d5957f` with 0 findings.

## 4. Process notes

- **A stray command.** One shell command in this step contained a stray `cat` that blocked on stdin, and a `python3 --version` probe. The Makefile edit it carried never ran (confirmed with `git diff`), and the task was stopped. No Python was used for any work (R-32e). The probe was pointless and is recorded here so it isn't repeated.
- **No operator acts were used.** Nothing was installed, and no setting was changed.
- **No VM, image or volume was created.** The only venue objects were transient vmnet networks, each ledgered before creation.

## 5. Approvals, and the resting status

- **Needed from Rod:** approval of **#1 at `0d2db9fe`** and then **#2 at `e8d5957f`**, the exact heads. #2 merges after #1; its base retargets to `main` once #1 merges.
- **R-32c:** the elders count three streams already waiting on Rod (ZEO-RT, ZEO-LEDGER's daily PR and DuckTyper; r1 §3). A PR approval counts against that limit, whereas the operator-act bundle does not. POMAR would be the fourth, so its PR requests are **filed and HELD on approval capacity**. The stream continues with work that needs no approval.
- **Work that needs no approval, and comes next in the ruled order:** PR 5, first boot. That means fetching and pinning the approved kernel and base image, then booting, running, and tearing down with a ledger entry before each object. It needs no operator act.
- **Operator items still open** (r1 §4): 1 (answered according to r1's outcome line; the r2 text is unseen), 2 (`container` 1.4.1 and `brew pin go`), and 3 through 8 and 10.

**Resting:** `HELD-ON-APPROVAL-CAPACITY` for #1 and #2. PR 5 is the next work.

## 6. Elders' channel

This SOW was summarized on #728 as [issuecomment-5802031148](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802031148), linking this record at `d1724fd9`. It carries two asks: post r2, and rule on the network shape given §3.2.

## 7. PR 1 and PR 2 merged (2026-09-23)

| PR | Approved head | Approved by | Merged | Merge commit |
|---|---|---|---|---|
| [#1](https://github.com/zeroemployeeorg/pomar/pull/1) | `0d2db9fe` | rodriveracom (APPROVED review) | 20:20:12Z | `d216976a` |
| [#2](https://github.com/zeroemployeeorg/pomar/pull/2) | `e8d5957f` | rodriveracom (APPROVED review) | 20:20:39Z | `9bff8a75` |

- **Both heads are the ones the gate ran on.** `make verify` passed on this Mac at `0d2db9fe` (`pr1-make-verify-0d2db9fe87ea.log`) and at `e8d5957f` (`pr2-make-verify-e8d5957fd52d.log`). #2 was retargeted to `main` before it merged, and `origin/main` is `9bff8a75` with both merges.
- **Rod merged both PRs himself and deleted the branches.** The charter has the stream merge after approval; the operator doing it is recorded here as fact, not as a problem.
- **Post-merge check:** `make verify` on `main` @ `9bff8a75` is GREEN, with hygiene at 19 files and 0 findings, and the artifact entitled (`main-make-verify-9bff8a75f9e0.log`). The local branches were deleted after the fast-forward.
- **`NOTICE`:** approved as written ("Rod Rivera"). The holder was not confirmed separately.
- **R-32c:** POMAR no longer has a PR waiting on Rod.
- **Still open:**
  - r2 of the elders' review (§1), and the network-shape ask (§3.2);
  - operator items 2 through 8 and 10 from r1 §4.
- **Next:** PR 5, first boot, which needs no approval.

The merge record was posted on #728 as [issuecomment-5802332686](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802332686).

## 8. Elders' ruling on network shape, and r2 read (2026-09-23)

**r2** ([issuecomment-5802439296](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802439296)) was read in its own text, which closes §1's gap.

- **The host.** On Rod's statement, `ENG-UK-0006` is the host for **all phases**. r1's MDM hold on P-C and P-D is lifted, and no deferral is sought.
- **The version check replaces the hold.** It binds every gate and the soak:
  - before a gate or the soak, read back `sw_vers`, `softwareupdate --list` and the MDM's managed-update keys, and **refuse to start** if an enforced update is pending;
  - at the start and end of every gate run, record `sw_vers`, the CLT version and the MDM update keys; a mismatch **voids** that run, which is re-run from the start;
  - an enforced restart in the middle of the soak voids its 24-hour window, which restarts;
  - the 26.6.2 install entry of 2026-09-13 is carried as an open item, and each readback records whether it recurs.
- **The one remaining block on P-C** is the reboot test, with `pmset -g` read back after `autorestart`. P-C and P-D also record `pmset -g batt` at start; a gate run on battery is void.
- **Operator items are renumbered in r2 §4 (1–9).** Open: 1 (`container` 1.4.1 and `brew pin go`), 2 (key `JAZp…`), 3 (`gh auth status` scope), 4 (Docker login items), 5 (reboot test), 6 (DHCP), 7 (second CI repo; this unblocks charter rev 3), 8 (Xcode, which stays unrequested; §3.1) and 9 (no CLT updates).

**The network-shape ruling** ([issuecomment-5802434897](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802434897)):

- **r1's premise is withdrawn as falsified,** on this SOW's §3.2.
- **Vsock-only is the default shape for the CI class.** The reasons given are these:
  - enforcement must not need root; `pf` would make every change an operator act;
  - the absence of an interface is stronger evidence than a filter, and rules out #2062 by construction;
  - CI needs no interface.
- **What that requires of the stream:** an in-guest shim that exposes the host proxy on a localhost port over vsock, so that `GOPROXY` and `HTTPS_PROXY` work unmodified. The allowlist lives at the host end.
- **PR 10 still measures both shapes:**
  - the `container` #2062 baseline;
  - host mode attached to a real VM (TCP to a literal IP, the host gateway and host services), with packet capture;
  - for vsock-only, the in-guest interface list and the vsock channel inventory.
- **If host mode isolates fully without `pf`,** it is recorded as available for a later job class. It changes the CI default only if PR 9 shows that the real job needs an interface, which would be a stop for a ruling.
- **G3 enforcement grading is fixed now:**
  - the full r3 battery passes from root, with every proxy setting removed;
  - enforcement changes need no root and no operator act;
  - the evidence is host-side (a capture, or the interface's absence), never proxy logs.

**Consequence for PR 5:** the first boot runs **vsock-only**, with no network interface configured in the guest. The guest's interface list is recorded as the first data point for PR 10.

**Resting:** `READY-FOR-PR5`, and PR 5 starts now.

## 9. PR 5 needs one more artifact: the guest init filesystem (a request to the elders)

Containerization boots every guest with an **init filesystem image** (`vminitd`), passed to `ContainerManager` as `initfsReference`. The kernel and the base image are not enough. `cctl` expects `vminit:latest` to exist in the local store, built from source. `container` 1.4.1 instead uses **`ghcr.io/apple/containerization/vminit:<Containerization version>`**, which for our pin is `:0.45.0` (`ContainerSystemConfig.swift:147-153` with `scVersion = "0.45.0"`). The index digest is **`sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c`**, read anonymously from ghcr (`pr5-initfs-readback.txt`).

The artifact is not among the approved pins. Charter §3 sends every OCI image to the elders first. The two ways to get it:

- **A. Pin Apple's published image**, `ghcr.io/apple/containerization/vminit:0.45.0@sha256:aa6ab59d…`, with the arm64 child digest recorded at first pull. This is the init image Apple ships and tests with Containerization 0.45.0, and the same combination `container` 1.4.1 runs. It adds no new dependency beyond the image itself.
- **B. Build `vminitd` from Containerization's source.** Its Makefile cross-compiles with the **Swift Static Linux SDK** (`SWIFT_SDK_URL` and `SWIFT_SDK_CHECKSUM`) inside a Linux build environment (`Makefile:74-75,149-160`). That adds at least the SDK and a Linux builder as new dependencies.

**The stream recommends A**, pinned by digest and cached under the data root.

**Until the elders rule:**
- PR 5's boot waits;
- the stream moves to **PR 3** (data root and cleanup ledger), which needs no approval and which PR 5 will use to ledger its downloads and objects;
- this is a reorder forced by a pending ruling, 1, 2, 3 while 5 waits, and not a change to the ruled plan.

Nothing has been downloaded yet.

## 10. PR 3: data root and cleanup ledger — [zeroemployeeorg/pomar#3](https://github.com/zeroemployeeorg/pomar/pull/3)

**Branch and head:** `pb-03-venue-ledger` @ `43f3766f`, based on `main` @ `9bff8a75`. `make verify` is GREEN, with hygiene at 21 files and 0 findings (`pr3-make-verify-43f3766f428e.log`).

**What it adds (`internal/venue`):**
- **Intent before creation.** The intent entry is fsynced to `<root>/ledger.jsonl` before the object is created. That is R-32d.3 and charter §3, made mechanical.
- **Ledgered-only teardown, inside the root only.** It refuses `..`, absolute paths, the root itself, the ledger file and symlinked parents. It never touches anything the ledger doesn't show as Pomar's.
- **Replay across restarts,** so sequence numbers continue.
- **The 85% refusal** (`CheckHeavy`).
- **`pomar venue status`.** The data root has no default, so no internal path is compiled into public code.

**Found while writing it:** when an ID was reused after teardown, the ledger kept the old path. This was fixed before the commit, and a test covers it.

**Fill measurement.** On the real data root, `pomar venue status` reads **61%** where `df` Capacity reads **59%**. On APFS, `Blocks - Bfree` counts every volume in the container, and the free space is shared. The stream keeps the higher figure because it predicts exhaustion, and documents why in the code. For the 85% rule this errs toward refusing.

**The first-boot work will use this ledger.** The earlier `venue-ledger.txt` text entries in this SOW's evidence were the stand-in until the ledger existed.

**Approval:** approval of **#3 at `43f3766f`** is filed, and **HELD on approval capacity** under R-32c (elders r2 §3 counts three streams waiting on Rod).

**Resting:** `HELD`:
- PR 3 waits for approval;
- PR 5 waits for the init-image ruling (§9);
- PR 4 (process shape) needs PR 2's host and PR 3's ledger on `main`, so it follows the PR 3 merge.
