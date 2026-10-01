---
sow: pomar
n: 3
rev: 1
created: 2026-09-23
updated: 2026-09-25
schema_rev: 17
genre: sow
project: pomar
status: HANDOVER   # closed 2026-09-25 (§41); P-C continues in POMAR-SOW-04 (was PROGRESS; IN-PROGRESS before §40)
lifecycle: HANDOVER   # was IMPLEMENTATION, not in the enum; corrected 2026-09-25 (§40)
resting: CLOSED-HANDED-OVER   # #12–#14 merged; r14; handed to POMAR-SOW-04 (§41)
requested_by: "POMAR-SOW-01 rev 2 §6 P-B, as ruled by the elders' review of POMAR-SOW-02 (r1, issuecomment-5801655368); continued under charter rev 3"
done_when: "every P-B plan PR merged or re-ruled (6, 8′, A, 7, 11′, 9 zero-employee half, 12, 13; 9 zeoconnect half, 11″, 10, 11 as the rulings order them), each with make verify GREEN at its approved head and its evidence on records/pomar"
restaufwand: "none here: the open items are carried into POMAR-SOW-04 (§41.4)"
title: "POMAR P-B: skeleton and compatibility (design step 1, CI class) — plan PRs 1–5 merged"
authority: "POMAR-SOW-01 rev 2 §6 P-B, as ruled by the elders' review of POMAR-SOW-02"
charter: "POMAR-SOW-01 rev 3 as posted on #728 (issuecomment-5807472116), sha256 1247e016cfa6e1b7ce39c72350160351d9f47398415572c8985008e23f44998f; rev 2 (sha256 9b0e9106…) superseded"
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
last_head_work_repo: "main @ 673f15a16ed18f5a5de78d4ed95bddb0a401b974 (merge of #7); feature branches deleted"
pins:                                       # elders' review r1 §2.1; repeated in every gate SOW
  macos: "27.0 (26A428), baseline from 2026-09-24 by operator decision (elders' ruling issuecomment-5805578441 §2); P-B evidence before §23 was on 26.4 (25E246) and stands"
  swift: "Apple Swift 6.4 (swiftlang-6.4.0.34.1), Command Line Tools package 27.2.0.0.1.1789365486; no Xcode; CLT frozen again through P-D"
  go: "go1.27.0 darwin/arm64 (GOTOOLCHAIN=local in make verify)"
  containerization: "0.45.0 @ 9eacc197d7c3663eb29cbab6d51244ede6d1cd7d, exact:, graph of 29 packages in host/Package.resolved"
  container_cli: "1.4.1 @ 9a8917ca2da5cd6ba059b9ba5ca5a74892e9bb7d — instrument only; installed 2026-09-24 by runbook 2 block 1 (Apple Developer ID signed, notarized; readback commit 9a8917c)"
  kernel: "Kata 3.32.0 kata-static-3.32.0-arm64.tar.zst (sha256 8736c054d9223974735394f822000823baef509e1c33405ec798240fa9b6e4b5, 696573576 bytes) -> vmlinux-6.18.35-197-debug sha256 fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d — guest trust root"
  base_image: "docker.io/library/golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452; arm64 manifest sha256:4220c5d84f685eb34a728d389bab47674b46f433b5218ae9a75a5fbd5e0be724"
  vminit: "ghcr.io/apple/containerization/vminit:0.45.0@sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c; arm64 manifest sha256:1fd7044462959fdb8851ceff94c172bb46f0e1635319f805e1ef9d8b1fe8bd73 — PAIRED with containerization 0.45.0; guest trust root"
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
    state: MERGED
    commit: "head 9b2ae0a68e240c957da0ca1646baa518f548ef4e; merge fbc1e9ccee89a85cc84597678994f5427ceff1a5"
    check: "zeroemployeeorg/pomar#3; pr3-make-verify-9b2ae0a68e24.log GREEN (earlier head 43f3766f superseded by §13)"
  - claim: "plan PR 5 (GitHub #4): first boot, vsock-only guest from pinned kernel, vminit and base image"
    state: MERGED
    commit: "head 36f47e315e04eac54b1ef25a34b11872be47c0b1; merge 71f823f32da96d06634e8dedb1aa6e1b99a6aa94"
    check: "zeroemployeeorg/pomar#4 (stacked on #3); pr5-make-verify-36f47e315e04.log GREEN; boot evidence at a9683f71 (pr5-first-boot-a9683f71ce48.log), unchanged by §13"
  - claim: "plan PR 4 (GitHub #5): process shape; per-attempt Swift helper, Go manager, reconciliation against live processes"
    state: MERGED
    commit: "head 1e47cd743f60e22cd1c5fe230b3604aa33a0c11b; merge 6fa4432ae880e55e28a3f4439f7f2742f8776aa7"
    check: "zeroemployeeorg/pomar#5; pr4-make-verify-1e47cd743f60.log GREEN; pr4-g2-shapes.log (six live shapes); pr4-manager-run1..4.log; pr4-manager-events.jsonl"
  - claim: "plan PR 6 (GitHub #6): source mirrors pinned at admission; entitlement self-check; stable Swift test builds"
    state: MERGED
    commit: "head 8a81d54d409bbf8129a61f39bb35b7128ada18cf; merge b2db3cd75209d25185e5ba3f15195629496257b6"
    check: "zeroemployeeorg/pomar#6; pr6-make-verify-8a81d54d409b-run{1,2,3}.log GREEN; pr6-mirror-live, pr6-source-attempt, pr6-entitlement-controls"
  - claim: "plan PR 8′ (GitHub #7): read-only base rootfs per image digest, APFS clone per attempt"
    state: MERGED
    commit: "head 0032f4ef3edbcfcd3b79518a2390b16b58179026; merge 673f15a16ed18f5a5de78d4ed95bddb0a401b974"
    check: "zeroemployeeorg/pomar#7 (stacked on #6); pr8-make-verify-0032f4ef3edb-run{1,2,3}.log GREEN; pr8-base-and-clones (clone <1 ms, attempt 1–2 s)"
  - claim: "plan PR A (GitHub #8): claim-time admission, CPU and memory slots, cache budgets with ledgered eviction, host-disk-full"
    state: MERGED
    commit: "head 7e210381780e3d0defed137e9b0118bb4d593e34; merge e9d324ba69040e451d84361310337ab50ccdc531"
    check: "zeroemployeeorg/pomar#8; prA-make-verify-7e210381780e.log GREEN (deny-list required, 17 entries, 0 findings); prA-host-disk-full-runs.log runs 1–4"
  - claim: "plan PR 7 (GitHub #9): transfer mechanism A, the pinned source copied into the guest over vsock"
    state: MERGED
    commit: "head c1d92d272060936c4b9cb305e398dc0c0de636e3; merge 327b350e9129e10c4786d2ae2db1d5a2aad18406"
    check: "zeroemployeeorg/pomar#9; pr7-make-verify-c1d92d272060.log GREEN (deny-list required); pr7-copy-in-runs.log"
  - claim: "plan PR 11′ (GitHub #10, stacked on #9): Go module proxy for guests over vsock"
    state: MERGED
    commit: "head 652646ff2534614ba544c75f50cbb16fb044418d; merge 277ef37236c400cddd71fe12525c747948f9260b"
    check: "zeroemployeeorg/pomar#10; pr11p-make-verify-652646ff2534.log GREEN (deny-list required); pr11p-live.log G3-egress-1..5 and positive rows; held until A is switched (r9 §1.3)"
  - claim: "plan PR 9, zero-employee half (GitHub #11, stacked on #10): make verify in a guest; peaks from the VM service; capacity plan"
    state: MERGED
    commit: "head 0b02a54f3d16487da5d5cd43f7636077aa0a9e47; merge 83509d29f4adddc270641be24531e6ef9d6001e1"
    check: "zeroemployeeorg/pomar#11; pr9-make-verify-0b02a54f3d16.log GREEN (deny-list required); pr9-ze-verify-runs.log A1–A8"
  - claim: "r12 (GitHub #12): the CI class as ruled, a per-host concurrency limit, a base with pinned Debian packages (jq)"
    state: MERGED
    commit: "head 0fa1cc4b9a2b9e9f21f0993a01094f40fba0779f; merge 3a93110d"
    check: "zeroemployeeorg/pomar#12; pr12-make-verify-0fa1cc4b9a2b.log GREEN (deny-list required); pr12-jq-run.log make verify GREEN in a guest"
  - claim: "r9 §2.2 (GitHub #13, stacked on #12): VM-service orphan check, reported and never signalled"
    state: MERGED
    commit: "head ba747dec9fae9dac1268807cbcaa073f601294f8; merge 3b41975b"
    check: "zeroemployeeorg/pomar#13; pr13-make-verify-ba747dec9fae.log GREEN (deny-list required); pr13-orphan-live.log (induced kill: VM service gone within 1 s, 0 orphans)"
  - claim: "DESIGN-01 step 1 (GitHub #14, stacked on #13): each attempt records its pins; the job home is /pomar/job"
    state: MERGED
    commit: "head 24b4cf6476f62a7c115f9c25055b460d5e0905d2; merge 9ca36631accb2c621183c0850a6e8dbd9e42bd2c"
    check: "zeroemployeeorg/pomar#14; pr14-make-verify-24b4cf6476f6.log GREEN (deny-list required); pb14-gate-head.log make verify GREEN in a guest at this head"
  - claim: "plan PRs 9 (zeoconnect half, waits for zeocore on PyPI), 11″, 10, 11 (order per rulings r9 §3, r10 §4); #15 (inputs): carried into POMAR-SOW-04"
    state: PLANNED
    commit: none
    check: "per elders' review r1 §2.3"
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-24 · **Status:** `IN-PROGRESS` · **Resting:** `CLOSED-HANDED-OVER` (§41)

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

## 11. Elders' ruling on the init image (2026-09-23), applied

The ruling is [issuecomment-5802656133](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5802656133): **option A is approved, and B is rejected for this charter.** Its conditions, and how each is met:

1. **Pairing rule.** `vminit` is versioned with Containerization and moves only with it, to the matching tag. The pins table lists the pair, and `internal/smoke/pins.go` says so.
2. **The tag never floats.** Before booting, `pomar smoke boot` asks each registry which digest the tag points at, and fails unless it is the pinned one (`CheckPinned`, tested against a fake registry for both the match and a moved tag). The pull itself goes by digest reference (`repo@sha256:…`), and `pomar-host` fails if the pulled digest differs from the pin.
3. **The guest's trust roots.** The **kernel** and **`vminit`** are recorded as the guest's trust roots: the kernel runs the guest, and `vminitd` is PID 1 with the vsock channel to the host. That is why both are held to digest pins from their publishers (Kata's release, and Apple's registry), more strictly than a base image.
4. **Cross-check at install. OPEN.** When `container` 1.4.1 is installed (operator item 1), the stream reads back which `vminit` digest it pulls and records whether it matches.

## 12. Plan PR 5, first boot — [zeroemployeeorg/pomar#4](https://github.com/zeroemployeeorg/pomar/pull/4), stacked on #3

**Numbering:** GitHub numbers PRs in order of opening. Plan PR 3 is **#3**, and plan PR 5 is **#4**. From here, this SOW names each by both.

**Branch and head:** `pb-05-first-boot` @ `a9683f71`, based on `pb-03-venue-ledger` @ `43f3766f`. `make verify` is GREEN, with hygiene at 27 files and 0 findings (`pr5-make-verify-a9683f71ce48.log`).

### 12.1 Kernel fetch (`pr5-fetch-kernel-63edfe47d6ee.log`, at `63edfe47`)

- The tarball `kata-static-3.32.0-arm64.tar.zst` is **696,573,576 bytes, sha256 `8736c054d9223974735394f822000823baef509e1c33405ec798240fa9b6e4b5`**. It downloaded in 74 s.
- The extracted `vmlinux-6.18.35-197-debug` is **30,423,552 bytes, sha256 `fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d`**. That is now the kernel pin, and `boot` refuses any other.
- The tarball was **torn down** after extraction (ledger seq 5).
- **Extraction used ContainerizationArchive**, which is already in the pinned graph. The host's `bsdtar` 3.5.3 lacks zstd, and Homebrew's `zstd` was not used.

### 12.2 A ledger-order violation, found and fixed

At `63edfe47`, `fetch-kernel` created `<root>/tmp` (`pomar-host`'s `TMPDIR`) **before** writing its ledger intent. The directory was empty afterwards, because the decompressor cleaned up. The next run ledgered it (seq 8-9), but it had existed without an intent from 20:53 to 20:55Z. That breaks the intent-first rule for about two minutes, for one empty directory.

`d1fa61ed` fixes it: every use of the temp directory goes through `ensureCache`, which ledgers before creating, and a test covers it. The parent directories `downloads/`, `kernels/` and `store/containers/` are structure holding ledgered objects. They are created unledgered, and that is recorded here as a known gap for the elders to rule on if they want it closed.

### 12.3 A deadlock, found and fixed (`smoke-001`)

At `d1fa61ed`, `pomar-host boot-smoke` blocked its main thread on a semaphore while the task doing the work was queued on the main actor (Swift 6 top-level code is main-actor isolated). **Nothing ever ran.** The store stayed at 0 bytes for about 10 minutes, and a stack sample showed only the main thread, waiting (`pr5-first-boot-deadlock-sample.txt`).

The stream sent SIGTERM to its own `pomar-host` process. **The failure path worked:** the ledger recorded `failed` (seq 11) and then `removed` (seq 12) for `smoke-001`. No container directory or VM process remained (`pr5-first-boot-d1fa61ed13fb.log`, the tail). `a9683f71` fixes it with top-level `await`.

### 12.4 The boot (`smoke-002`, `pr5-first-boot-a9683f71ce48.log`, exit 0)

| Item | Value |
|---|---|
| host and versions | macOS 26.4 (25E246); `pomar-host` ad-hoc signed with only `com.apple.security.virtualization`; run as `rodbot` (non-admin) |
| pins checked | kernel sha256 matches; `vminit:0.45.0` and `golang:1.27.0-bookworm` tags still point at their pinned digests; pulled digests equal the pins |
| arm64 manifests (now pinned) | image `sha256:4220c5d8…0be724`; vminit `sha256:1fd70444…8bd73` |
| network | `ContainerManager(network: nil)`, `create(networking: false)`, 0 interfaces configured. **Inside the guest, `/sys/class/net` lists only `lo`, and `/proc/net/dev` shows only `lo`.** This is PR 10's first vsock-only data point. |
| guest | `Linux smoke-002 6.18.35 #1 SMP … aarch64 GNU/Linux`, 2 vCPU, 1 GiB, 2 GiB rootfs |
| **time from VM create/start to first command output** | **298 ms** (whole command run: 300 ms) |
| cold image pull (vminit + golang) | 182.9 s |
| cold rootfs unpack (2 GiB ext4) | 131.4 s |
| total | 314.7 s, dominated by the cold pull and unpack; warm runs come with PR 7/8 |
| teardown | the ledger shows the VM `created` then `removed`; `store/containers/` is empty; **no `Virtualization.VirtualMachine` process remains**; the host's `ifconfig -l` is identical before and after |
| left in place, ledgered and open | `kernels/…` (29 MB), `store` (1.8 GB image cache), `tmp` (0 B). These are the host-side caches the ruling asks for. |

**What this establishes for the plan:** ad-hoc signing with only the virtualization entitlement **boots a VM** on this host. That was the high-uncertainty item the elders moved PR 5 forward to test (r2 §2.3), and it is now answered with evidence. A vsock-only guest has no interface but loopback.

**Not yet shown:** a command talking to the host over vsock (the proxy shim, later), warm-path timings (PR 7/8), and `zero-employee`'s job (PR 9).

**Approvals:** **#3 at `43f3766f`**, then **#4 at `a9683f71`**. Both are filed and **HELD on approval capacity** under R-32c.

**Next without approval:** plan PR 4 (process shape: coordinator, manager, one helper per attempt, ledger reconciliation). It builds on #3's venue and #4's boot, so it stacks on #4.

## 13. Elders' ruling on structural directories (2026-09-23), applied

The ruling is [issuecomment-5803308290](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5803308290). **Structural directories are not ledgered.** Three conditions stand in for that, plus a class on every ledger entry. Each landed as follows.

| Ruling | Where it landed |
|---|---|
| **Structure is declared**: one fixed list and one idempotent `init` | `venue.Structure = [downloads, kernels]`; `Venue.Init()`; `pomar venue init`. The smoke steps call `Init()` on every start. |
| **Structure holds only ledgered objects**: `status` reports **unaccounted** entries; tests fail on them; runtime reports and never deletes | `Venue.Unaccounted()` walks the root without following symlinks. A directory on the way to an open object is not flagged, but its other contents are still checked. `pomar venue status` lists unaccounted entries and **exits 3** when there are any. Tests cover strays at the top, strays inside structure, strays beside an object on its path, the leftover of a torn-down object, a symlink, and that nothing is deleted. |
| **The root is never torn down by Pomar** | The root is not a valid object path (`.`, `./`, `a/..` refused, and tested). `Teardown` reaches ledgered objects only. |
| **Object class on every entry**: `attempt` or `cache` | An `Entry.Class` or `Object.Class` field. `Intent()` requires a valid class. `Classify()` assigns one exactly once to an object ledgered before classes existed. `status` shows `UNCLASSIFIED` for such objects. |

- **Naming.** The ruling calls this field "kind", but `Kind` already names the object type in the code (`vm`, `image`, `volume`, `download`, `network`). The lifecycle field is therefore called **`Class`**. The meaning is exactly the ruling's.
- **`tmp/`.** The ruling's list of structure includes `tmp/`, and it also keeps the `d1fa61ed` fix of ledgering `tmp/`. The stream keeps `tmp/` as a ledgered **cache** object, because it is created for `pomar-host`'s use and not as the shape of the root. Structure is `downloads` and `kernels` only.
- **`store/containers/`** lies inside the ledgered `store` cache, so it is accounted without being listed as structure.

**Where it landed, and why.** The venue work went into **#3**, which is the venue's own concern and was still unapproved. Its new head is **`9b2ae0a6`**, GREEN (`pr3-make-verify-9b2ae0a68e24.log`). **#4** took it through a **merge commit**, not a rebase, and adapted the smoke code: the tarball and the VM are `attempt`; the kernel, the store and `tmp` are `cache`. Its new head is **`36f47e31`**, GREEN (`pr5-make-verify-36f47e315e04.log`). Both PR descriptions carry an update note. **The heads Rod is asked to approve have changed accordingly.**

**Applied to the real data root** (`structural-dirs-apply-36f47e315e04.log`):
- **before:** 3 open objects, all `UNCLASSIFIED`, 0 unaccounted;
- **applied:** `classify` set the kernel, the image store and `tmp` to `cache` (ledger seq 16–18), and `init` ran idempotently;
- **after:** 3 cache objects, **0 unaccounted**.

**Carried forward:** the deadlock's failure-path evidence (§12.3) goes into the P-C SOW as prior evidence for G2, as the ruling asks. The class field is in place before PR 9 and the §3a.3 test.

**Approvals:** **#3 at `9b2ae0a6`**, then **#4 at `36f47e31`**. Both are HELD on approval capacity under R-32c.

## 14. #3 and #4 merged (2026-09-23)

| GitHub PR | Plan PR | Approved head (= gated head) | Approved by | Merged | Merge commit |
|---|---|---|---|---|---|
| [#3](https://github.com/zeroemployeeorg/pomar/pull/3) | 3, venue and ledger | `9b2ae0a6` | rodriveracom (APPROVED) | 22:47:19Z | `fbc1e9cc` |
| [#4](https://github.com/zeroemployeeorg/pomar/pull/4) | 5, first boot | `36f47e31` | rodriveracom (APPROVED) | 22:49:06Z | `71f823f3` |

- Rod merged both PRs and deleted the branches. The local branches were deleted after the fast-forward.
- **Post-merge:** `make verify` on `main` @ `71f823f3` is GREEN, with hygiene at 27 files and 0 findings. `pomar venue status` on the data root shows 3 cache objects and **0 unaccounted** (`main-make-verify-71f823f32da9.log`).
- R-32c: POMAR has no PR waiting on Rod.
- **Plan PRs merged: 1, 2, 3, 5.** Remaining, in ruled order: **4** (process shape), then 6, 7, 8, 9, 10, 11.
- **Still open:** r2 §4 operator items 1–7 and 9 (item 1, the `container` install, also gates the vminit cross-check, §11.4).

**Resting:** `READY-FOR-PLAN-PR4`.

## 15. Readings confirmed; plan PR 4 design, stated before building

The elders' note [issuecomment-5804531700](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5804531700) confirms both §13 readings: the field is `Class`, and `tmp/` is a ledgered cache object, so structure is `downloads/` and `kernels/`. It also accepts the application as landed. **There is no open elder item on P-B.** Their next review point is plan PR 4, and they will look hardest at reconciliation against live processes, since that is the G2 mechanism.

**Plan PR 4 design (r3 §1.7), stated here so it can be objected to before it lands:**

1. **One VM-owning helper per attempt, in Swift:** `pomar-host helper`. It is the only process that links Containerization and owns a VM. It boots the attempt's guest (vsock-only, pinned kernel, init and image, as in #4), runs the command, and stops and deletes the guest when the command ends or on SIGTERM. It writes its state and exit status into the attempt's own directory. It starts in its own session, so neither the manager's nor the coordinator's death signals it.
2. **The manager is Go, and this is a reading of R-32e over charter §6's "Swift manager".** R-32e allows Swift "only in the host process that links Containerization". Here that is the helper. The manager spawns helpers, keeps the table (attempt → helper pid, process start time, endpoints), serves the coordinator, and reconciles; it never touches a VM, so it has no reason to link Containerization. If the elders read §6 as binding, the manager moves to Swift and nothing else in the design changes.
3. **Coordinator ↔ manager** is HTTP over a Unix socket (Go standard library), with the socket inside a ledgered cache object in the data root. `pomar attempt start|list|stop` is the coordinator CLI.
4. **Reconciliation on every manager start, the G2 mechanism**, runs over two sets: the table's entries, and the live processes owned by this user whose executable is the signed `pomar-host` running `helper`.
   - **A table entry whose process is alive and is the same process** is **adopted**. "The same process" means the pid matches **and** the recorded process start time matches **and** the command line names the entry's attempt, which **guards against pid reuse**.
   - **A table entry whose process is gone, or whose pid now belongs to another process,** is marked **lost**. Its attempt objects are torn down through the venue, and the attempt is reported. It is **never reported stopped while a helper for it still runs**, which is the #2286 shape.
   - **A live helper with no table entry** is an **orphan**. It is reported, sent SIGTERM, then SIGKILL after a bounded wait, and the reaping is recorded. Only processes matching all three criteria (our uid, our helper executable, the `helper` subcommand) are candidates; no other process is ever signalled.
   - The reconciliation logic is written against an injected process lister, so every branch has a unit test, including pid reuse. The live runs then exercise the real lister.
5. **Evidence in the PR's SOW entry:** live runs of each G2-required shape that P-B can reach:
   - the coordinator killed mid-attempt, guest unaffected;
   - the manager SIGKILLed and restarted, entry adopted;
   - a failed VM start (bad kernel path), no helper left;
   - an entry removed, orphan detected and reaped;
   - never "stopped" while running.

   P-C repeats these on purpose as the G2 battery. This PR builds the mechanism and shows it working once.

## 16. Plan PR 4, process shape — [zeroemployeeorg/pomar#5](https://github.com/zeroemployeeorg/pomar/pull/5)

**Branch and head:** `pb-04-process-shape` @ `1e47cd74`, based on `main` @ `71f823f3`. `make verify` is GREEN, with hygiene at 35 files and 0 findings (`pr4-make-verify-1e47cd743f60.log`). The design is as stated in §15; the Go manager is reading 2, and the elders have not yet answered on it.

### 16.1 What was built

- **`pomar-host helper` (Swift)**, one per attempt. It is the only process that links Containerization. It boots a vsock-only guest from the pinned kernel, `vminit` and image, runs the command, and stops and deletes the guest on exit or SIGTERM. It writes `status.json` and `output.log` into the attempt's record directory, and runs in its own session.
- **`internal/manager` (Go)**, which has:
  - the attempt table (`attempt → pid, lstart, state`), saved atomically;
  - a `flock`, so one manager holds a data root;
  - `Start`, which ledgers the attempt record and VM objects before spawning a helper with `Setsid` and `TMPDIR` inside the root;
  - a liveness watcher;
  - `Stop`, which moves the attempt to `stopping` and makes it terminal only when the helper exits;
  - `Remove`, for terminal attempts only;
  - an HTTP API on a Unix socket (mode 600) inside the ledgered `manager` cache object;
  - an append-only event log.
- **`internal/manager/reconcile.go`**: the pure reconciliation function of §15.4.
- **`internal/proc`**: the process lister over `ps`.
- **The venue:** `attempts` joined `Structure`, and `EnsureCache` moved into `venue`.
- **The CLI:** `pomar manager` and `pomar attempt start|list|stop|rm|reconcile`.

### 16.2 Found while building

1. **Signalling a reused pid.** My first version could have signalled a pid that had been reused: `Stop` sent SIGTERM from the table alone, and `reap` escalated to SIGKILL without re-checking. Both now re-verify identity (uid, exact binary, `helper`, attempt) immediately before any signal. Caught in self-review before any run.
2. **A test expectation that was wrong.** When a pid's start time differs **and** that process is a helper for the same attempt, reconciliation reports the entry **lost** and the process an **orphan**. That is right, because the newer process is not the recorded one, and the test now asserts both.
3. **Tooling slips, recorded as they happened.**
   - A `perl` one-line edit aborted, which skipped a chained `cat`; it was redone by hand, and `go vet` caught the gap.
   - **A pointless `python3 -c 1` was run once** while I was switching tools. It did no work, but it breaks R-32e's "no Python", after §4 recorded the same slip. The stream now edits with the editor tool or `perl` and runs nothing that invokes Python.
   - The harness's ad-hoc `pgrep -f 'helper --attempt a1'` also matched my own shell, so two "helper before" lines in shape 2 list the zsh subshell. The manager is immune to this because it requires the exact binary path; the harness used exact-path patterns from then on.

### 16.3 Live evidence: every G2 shape P-B can reach (`pr4-g2-shapes.log`, `pr4-manager-run{1..4}.log`, `pr4-manager-events.jsonl`)

| Shape (r3 G2 / charter §6 P-C) | What happened | Result |
|---|---|---|
| The coordinator is killed mid-attempt | a loop of `pomar attempt list` (every 0.2 s) was SIGKILLed | the helper kept pid 84531 and ticks continued (16 → 19) |
| The manager is SIGKILLed mid-attempt | `kill -9` of manager run 1 | the helper and the VM process stayed alive, and ticks continued with no manager (19 → 25); the socket refused |
| The manager restarts, and the ledger reconciles | manager run 2 | **`reconcile-adopted a1 pid=84531 alive, same process`**; the attempt continued (tick 41) |
| Never reported stopped while running (#2286) | `attempt stop a1`, then state sampled every 0.25 s against the exact-path helper check | `stopping` while alive, `stopped` only after exit; **0 violations**; no VM process; the containers directory empty |
| An induced failed VM start | kernel `chmod 000` after the manager verified it; `attempt start a2` | `failed`: VZErrorDomain Code=2, "Failed to open the kernel file" (EACCES). **No helper, no VM process, no container directory left.** Kernel mode restored; its sha256 is unchanged (`fb2cfb79…`). |
| A helper orphaned (its entry removed) | manager run 2 SIGKILLed, `table.json` moved aside, manager run 3 started | **`reconcile-orphan a3 pid=86924` → `reap-sigterm` → `reap-exited` within about 1 s.** The helper stopped its guest (`phase: stopped`), and the VM object was removed (ledger seq 35). |
| A stale entry for a dead helper | run 3 stopped gracefully; the old table (a3 `running`, pid 86924) restored; manager run 4 | **`reconcile-lost a3 … no process with this pid`**, then `ended-lost` |
| Afterwards | `attempt rm` for a1, a2 and a3 | 0 attempts, **0 helpers, 0 VM processes**, 4 cache objects, **0 unaccounted**; manager stopped |

**Timing note:** every attempt still unpacks its own 2 GiB rootfs, about 130 s before boot, so the failed-start case reported `failed` after 134 s. Removing that is plan PR 7/8.

**Known limits, for P-C:**
- The helper's wait loop retries `wait` once a second and treats any error as "not yet". A persistent error other than a timeout would keep it waiting until it is stopped. That is bounded by stop/reap, but P-C should induce it.
- Helper identity relies on `ps` command lines. A binary path containing spaces would not match; ours has none, and this is documented.
- This PR runs each shape once. P-C repeats them on purpose, concurrently, as the G2 battery, and cites the §12.3 smoke-001 failure path as prior evidence.

**Approval:** **#5 at `1e47cd74`**, filed and **HELD on approval capacity** under R-32c. The Go-manager reading (§15.2) is open with the elders.


## 17. Elders' ruling on the Go manager (2026-09-23), applied

The ruling is [issuecomment-5804791652](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5804791652).

1. **The manager is Go: confirmed.** R-32e governs the charter's wording, and charter rev 3 will correct §6. No design change.
2. **#5's reconciliation is accepted.** Two further items go to P-C (on top of §16.3's three):
   - **Helper identity by `flock`, not `ps`.** The helper takes an exclusive lock on a per-attempt lock file inside its ledgered record, and writes its pid, start time and attempt id there. Liveness becomes "the lock is held"; identity becomes "the holder matches the file"; `ps` becomes a cross-check. This also removes the lost-versus-orphan double finding for a restart of the same attempt.
   - **The persistent non-timeout `wait` error** is induced, and its bound measured.
3. **A mechanical guard replaces memory for the no-Python rule.** It landed in the stream's kit, not the public repo:
   - **The guard:** `~/zeo/bin/pomar-no-python-hook.sh` (evidence copy: `no-python-hook.sh`). It is a Claude Code PreToolUse hook on Bash, wired into the work checkout's untracked `.claude/settings.local.json` and the kit's `setup/pomar-settings.local.json`, so a relaunch keeps it.
   - **What it refuses:** any command in which the Python interpreter, pip or the Perl interpreter appears as a **command word**. That means at the start, after a shell separator, a pipe, `(`, a backtick or `$(`, or behind `env`, `command`, `exec`, `nohup` or `time`, or by full path. It exits 2 and prints the R-32e line. Plain mentions in arguments pass.
   - **Pipe-tested, 14 cases:** 9 blocked, 5 allowed. The allowed ones include a grep for the word, an echo of it, and a commit message containing it.
   - **The Perl interpreter is refused too,** as the ruling lists. The stream used it for several edits in §§12–16. From now on, edits go through the Edit and Write tools.
   - **Firing 1 (induced, to prove it live):** a short-circuited probe (`false`, then the Python interpreter) was refused.
   - **Firing 2 (false positive):** the stream's own records command was refused. It appended this section through a heredoc whose markdown named the interpreters inside backticks, and the guard read those as command words. It failed closed, as it should. The section was then written with the Write tool and appended with `cat`. Both firings are in `no-python-hook-first-fire.log`.
   - **Consequence:** a command whose text quotes an interpreter name in backticks is refused. The stream writes such text with the Write tool, and does not loosen the guard.
4. **Next in the ruled order:** plan PR 6 (host-side source mirror, attempts pinned to a commit SHA).

## 18. #5's approval: not yet recorded on GitHub

Rod wrote in the session that the PR is approved. GitHub shows **no review on #5**: `reviewDecision=REVIEW_REQUIRED` at head `1e47cd74`, and the reviews list is empty. #1–#4 were each approved by a GitHub review at the exact head, and the merge rule rests on that. The stream **has not merged #5**, and has asked Rod either to submit the review on GitHub at `1e47cd74` or to confirm that head explicitly.


## 19. #5 merged (2026-09-23)

| GitHub PR | Plan PR | Approved head (= gated head) | Approved by | Merged | Merge commit |
|---|---|---|---|---|---|
| [#5](https://github.com/zeroemployeeorg/pomar/pull/5) | 4, process shape | `1e47cd74` | rodriveracom (APPROVED review, 23:46:13Z) | 23:46:20Z | `6fa4432a` |

- **§18 is closed.** The GitHub review now exists at the exact head. Rod merged #5 and deleted the branch, and the local branch was deleted after the fast-forward.
- **Post-merge:** `make verify` on `main` @ `6fa4432a` is GREEN, with hygiene at 35 files and 0 findings. `pomar venue status` shows 4 cache objects and 0 unaccounted (`main-make-verify-6fa4432ae880.log`).
- R-32c: POMAR has no PR waiting on Rod.
- **Plan PRs merged: 1, 2, 3, 4, 5.** Remaining, in ruled order: **6** (host-side source mirror, attempts pinned to a commit SHA), then 7, 8, 9, 10, 11.

**Resting:** `READY-FOR-PLAN-PR6`.


## 20. Operator acts as a copy-paste runbook (2026-09-24)

**The operator's direction:** whatever the stream needs from him must be posted on #728 as exact copy-paste blocks, with fallbacks and recovery, assuming he needs hand-holding. "Unless you do that, nothing will happen." The operator acts listed in SOW-02 §5 and r2 §4 were prose, so none of them could happen as written.

**Runbook 1:** [issuecomment-5804915669](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5804915669). The script text is in evidence as `operator-runbook-01.md`.

| Block | Where / as | What |
|---|---|---|
| 0 | MacBook / `riverar` | preflight: account, host, admin, sudo, network, power; changes nothing |
| 1 | MacBook / `riverar` | download `container` 1.4.1; check that Apple signed it; install; read it back; `brew pin go` only if Go is 1.27.0; never runs `container system start` |
| 2 | MacBook / `riverar`, then iMac | retire the `JAZp` key (unless Rod names it): back up first, refuse without the iMac key, verify before replacing, print the restore line, read back fingerprints and names; then an SSH test from the iMac |
| 3 | MacBook / `riverar` | Docker Desktop out of login items (osascript, or manual steps as fallback), and Docker's own `AutoStart` off with backup and verify-or-restore; never opens Docker |
| 4 | MacBook / `riverar` | `pmset -a autorestart 1`, with a readback; "not supported" is recorded as an answer |
| 5 | MacBook, then router | print MAC, address and router page for a DHCP reservation (optional; the reply is `reserved` or `declined`) |
| 6 | reply | name the second CI repo from a table of the active non-Go org repos (none has a Woodpecker pipeline) |
| 7a–7g | MacBook and iMac | the §4 reboot test in seven stages: before-state and reboot on typed confirmation; iMac wait loops with 10-minute bounds; SSH FileVault unlock; wait for macOS; Screen Sharing login as `rodbot`; after-state; relaunch of the stream with `zclaude … --continue` |

**Properties of every block:**
- It checks its account and host, and stops before changing anything if they are wrong.
- It is safe to run twice.
- It writes its log to `/Users/Shared/zeo-prep/pomar-opN-*.log`, which the stream reads, so Rod pastes nothing back.
- It names the reply to give when stuck.

**Checked before posting:**
- All 8 embedded scripts pass `bash -n`.
- op5 and op7f were dry-run as `rodbot`, with their logs sent to scratch.
- op2's key filter was not dry-run, because the hard lines forbid creating test keys; it verifies its result before replacing the file.

**The r2 §4 item 3 token readback was taken by the stream itself, without `gh auth`,** from response headers: `X-Oauth-Scopes: gist, read:org, repo`. That fails r2's fine-grained condition. The condition as written can't be met, because the stream needs repos under two owners. Options A (two per-owner fine-grained tokens), B (an accepted exception) and C (moving repos) went to the elders: [issuecomment-5804915906](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5804915906).

**Resting:** `READY-FOR-PLAN-PR6`. The runbook is for Rod; the token question is for the elders. Neither blocks plan PR 6.


## 21. Runbook 1 failed at block 1 on paste; runbook 2 removes pasting (2026-09-24)

**What happened** ([issuecomment-5804998435](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5804998435)):
- Block 0 completed (`/Users/Shared/zeo-prep/pomar-op0-preflight-20260924T000252Z.log`).
- Block 1 failed twice with `syntax error near unexpected token 'fi'` at line 17. In Rod's paste, the curl line reads `…installer-signed.pkg\; then`: a backslash that is not in the runbook.
- **Cause:** Rod's interactive zsh has `url-quote-magic`, which backslash-escapes special characters following a URL as they are pasted, heredoc lines included.
- **Nothing was changed.** Bash rejects the file at parse time, before executing it; the two op1 logs contain only the start line.
- **This was the runbook's defect.** `bash -n` on the source could not catch a mangling that happens in the operator's line editor.

**Fix, runbook 2** ([issuecomment-5805017063](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5805017063)):
- **The scripts are placed by the stream.** The stream copies the same scripts, unchanged, into `/Users/Shared/pomar-ops/` (dir 755, files 644, owned by `rodbot`).
- **One short line per block.** Each block is `cd /Users/Shared/pomar-ops && echo "<sha256>  <script>" | shasum -a 256 -c - && bash <script>`. It contains no URL, so zsh has nothing to escape. It runs only if the file matches the hash printed in the issue. That also guards against the file changing between review and run, since the stream owns the directory.
- **Tested both ways** as `rodbot`: a matching hash prints `OK`, and a wrong hash prints `FAILED` and does not run.
- **The iMac-side lines 7b–7e and the 7g relaunch** are unchanged, because they contain no URL followed by escapable characters.
- **Evidence:** `pomar-ops/` (the placed scripts) and `pomar-ops.sha256`.

**Rule going forward, for the stream's own runbooks:** never ask the operator to paste a script body. Place it, and hand over a one-line hash-check-and-run. Keep URLs out of anything he pastes.


## 22. Runbook 2 executed by Rod; the reboot test, run once (2026-09-24)

**Rod's report** is [issuecomment-5805373171](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5805373171). He wrote: "ran everything … only login with Screen Sharing, log in as rodbot was not possible, as rodbot has no password, is only ssh publickey". **The stream's reading** is [issuecomment-5805419929](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5805419929). The op logs are copied, with IP and MAC addresses redacted, to `operator-logs/`.

| r2 §4 item | Block | Outcome | Evidence |
|---|---|---|---|
| 1 `container` 1.4.1 + `brew pin go` | 1 | **Done.** The package is signed by *Developer ID Installer: Apple Inc. – Containerization (UPBK2H6LZM)* and notarized (package sha256 `c0d2716a…6a4`); readback `container CLI version 1.4.1 (build: release, commit: 9a8917c)`; Go 1.27.0 pinned | `pomar-op1-container-go-20260924T003032Z.log` |
| 2 key `JAZp…` | 2 | **Retired**, with a backup at `authorized_keys.bak-20260924T003152Z`. Only `SHA256:G/GAj+8L…` (the iMac) remains. `~/.ssh` holds `authorized_keys` and the backup only. "rodbot SSH OK" from the iMac. An earlier attempt as rodbot was refused with no change, as designed. | `pomar-op2-retire-key-20260924T003152Z.log` |
| 3 `gh auth status` scope | — | Read by the stream from response headers: `gist, read:org, repo`. **This fails r2's condition**; options went to the elders (§20). | §20 |
| 4 Docker login items | 3 | **Partial.** Docker is not running and is not a legacy login item, but its own `AutoStart` is still `true`: `plutil` could not parse the settings file ("Unexpected character { at line 1"), so the original was restored untouched. **Runbook 3's op3b** edits it with `jq` instead (backup, verify, restore). Its logic was tested on sample files, and its sha256 is `bd2558e1…66af`. | `pomar-op3-docker-login-20260924T003241Z.log`, `pomar-ops/op3b-docker-autostart.sh` |
| 5 reboot test | 7 | **Run once**; see below | `pomar-op7a-…`, `pomar-op7f-…` |
| 5 autorestart | 4 | `pmset` accepted it but doesn't list it: **not supported on this MacBook.** §1.2's UNKNOWN is closed. | `pomar-op4-autorestart-20260924T003312Z.log` |
| 6 DHCP | 5 | Details printed; **no reply yet, so UNKNOWN** (optional) | `pomar-op5-dhcp-info-…` |
| 7 second CI repo | 6 | **`rodriveracom/zeoconnect`** (Python, PRIVATE). The seat has WRITE and reads it; default branch `main`; no Woodpecker pipeline | `post-reboot-readback-20260924.txt` |

**The reboot test timeline**, from the MacBook's records. The iMac times file holds only the last stage, because 7c yielded a MacBook shell and 7d/7e ran inside it.

| Stage | UTC | Δ |
|---|---|---|
| reboot command | 00:35:34 | 0 |
| kernel boot (`kern.boottime` 1790210159) | 00:35:59 | +25 s |
| FileVault unlocked over SSH, from the LAN (the next shell's "Last login: 01:36:43" local); riverar gets a console session | ≈00:36:43 | ≈+69 s |
| riverar SSH shell | 00:37:25 | +111 s |
| after-state: FileVault On, SSH listening, wired en12, **Tailscale up**, macOS 26.4 (25E246) unchanged | 00:40:57 | +5 m 23 s |
| stream relaunched with `zclaude … --continue`; this conversation resumed | ≈00:41 | — |

**Findings:**
1. **`rodbot` has no password, so it has no desktop session, ever.** After the reboot, `gui/503` is absent and `user/503` exists only while SSH is open (`post-reboot-readback-20260924.txt`). Charter §4 step 4 is therefore not applicable, and §3a.1's launchd services cannot be user agents. **Proposed:** a LaunchDaemon with `UserName=rodbot`, installed through a runbook. **Its prerequisite test is whether Virtualization.framework boots a guest from a daemon context with no GUI session.** The direction was asked of the elders.
2. **macOS 27 (26A428) is offered as Recommended, with a restart action.** The MDM targets 27.0 with 0 deferrals. Under r2 §1.1, gates refuse to start while an *enforced* update is pending, and whether this one is enforced is not visible locally. Asked of the elders and the operator.
3. **Runbook defect: an iMac-side step can run on the MacBook when a preceding SSH yields a shell.** From now on, every iMac-side line guards itself with `[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ]`.
4. **Versions are unchanged across the reboot:** macOS 26.4 (25E246), CLT 26.1, Go 1.27.0, `container` 1.4.1. The data root has 4 cache objects and 0 unaccounted, and no Pomar or VM process is left.

**Ledger:** P-0's claim in SOW-02 moves from PARTIAL to **run once, awaiting the elders' acceptance** (finding 1 and the reconstructed timings). The stream recommends accepting it now and re-running with the daemon.

**Resting:** `READY-FOR-PLAN-PR6`. The open items are the elders' rulings on findings 1–2 and the token (§20), and Rod's optional runbook 3 plus the DHCP reply.


## 23. macOS 27 baseline and re-verification (2026-09-24)

**The ruling** is [issuecomment-5805578441](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5805578441). Rod upgraded the MacBook to macOS 27 by his own decision, before any gate. Evidence gathered on 26.4 stands as P-B compatibility evidence. The stream re-verifies as §2 of the ruling lists. Also in this session: op3b ran, and Docker's own `AutoStart` is now `false`, with a backup (Rod's paste on the session, 2026-09-24T02:04Z).

### 23.1 The new baseline (`macos27-baseline-readback.txt`)

| Item | 26.4 era | Now |
|---|---|---|
| macOS | 26.4 (25E246) | **27.0 (26A428)**, kernel 27.0.0, booted 00:55:16Z |
| Command Line Tools | 26.1.0.0.1.1761104275 | **27.2.0.0.1.1789365486** (installed ≈01:26Z with the upgrade) |
| Swift | 6.2.1 | **6.4** (swiftlang-6.4.0.34.1) |
| Go | 1.27.0 | 1.27.0 (brew-pinned) |
| `container` | — | 1.4.1 (9a8917c) |
| `softwareupdate --list` | macOS 27 offered | **"No new software available"**: nothing enforced pending |
| MDM keys | 27.0 target, 0 deferrals | `LastAttemptSystemVersion = 27.0 (26A428)`; `AutomaticallyInstallMacOSUpdates = 0` |
| FileVault, firewall, sleep | On / on / never | unchanged |

The pin table in the frontmatter is updated. **CLT is frozen again from here through P-D.**

### 23.2 CLT workarounds (`macos27-clt-workaround-check.log`)

1. **The Testing framework search path is no longer needed.** `swift test` without the `-F`/rpath flags passes on CLT 27.2.
2. **The Foundation cross-import is no longer broken.** `_Testing_Foundation.framework/Modules` now exists. A temporary test file importing both `Foundation` and `Testing` **passed on runs 2 and 3**. Run 1, which was the first test build after the Swift 6.2.1→6.4 change, failed with a Testing `_sourceLocation()` macro note, probably stale explicit-module state. The probe file was removed each time, and the tree is clean.
3. **Both workarounds stay in the code for now; they are harmless.** Removing them is a PR in its own right, not a silent change.

### 23.3 `make verify` on `main` @ `6fa4432a` under macOS 27: GREEN (`macos27-make-verify-6fa4432ae880.log`)

Hygiene 35 files, 0 findings; Go and Swift tests pass; the artifact is entitled. **SwiftPM 6.4 moved build products** from `.build/arm64-apple-macosx/debug/` to `.build/out/Products/Debug/`. The Makefile resolves them through `--show-bin-path` and is unaffected. The manager matches helper identity on the exact path, which is simply the new path for new runs.

### 23.4 Smoke boot on 27

- **Run a (`macos27-smoke-boot-6fa4432ae880.log`) FAILED, and it was the stream's own error:** VZ Code=2, "The process doesn't have the com.apple.security.virtualization entitlement". The CLT probe's `swift test` in §23.2 had relinked `pomar-host` with SwiftPM's default signature, which is the §3.3 defect: signing must come last. The log's own entitlement readback shows `get-task-allow` only. **The failure path worked:** the VM was failed and removed, no VM process remained, and the interfaces were unchanged.
- **Run b, after `make swift-sign` (`macos27-smoke-boot-b-6fa4432ae880.log`), exit 0.** Guest `6.18.35 aarch64`; `/sys/class/net` = `lo` only; **365 ms** from VM start to first output (298 ms on 26.4); image pull 5 ms (cache hit); cold rootfs unpack 133 s; teardown clean; 0 unaccounted.
- **Lesson carried forward:** any sequence that runs `swift test` after signing must re-sign before a VM run. P-C runs will always call `make verify` or `make swift-sign` immediately before booting.

### 23.5 vmnet probe on 27 (`macos27-vmnet-probe-6fa4432ae880.txt`)

Ad-hoc signed, virtualization entitlement only, as non-admin. **Host-mode and shared-mode networks are created, with the same subnets as on 26.4. The interface list is unchanged.** PR 10's baseline is now on the same OS as its measurements.

### 23.6 The vminit cross-check (r2 condition 4): deferred to plan PR 10

`container system start` documents `--app-root` and `--log-root`, so the instrument's data **can** live under the data root, and r1 §2.4's recorded-exception path is not needed. Doing that properly means the venue must ledger the instrument directory before it exists, and `pomar` has no command for that yet. That is a small code change and lands in plan PR 10, which uses the `container` CLI for the #2062 baseline anyway. It is also where the daemon question gets a free data point: `container` registers its own launchd services, and `rodbot` has no GUI domain.

**Resting:** `READY-FOR-PLAN-PR6`. The P-C prerequisites now outstanding are the VZ-from-daemon test (a runbook, prepared when P-C opens), the reboot test on 27 with the daemon, and the token ruling (§20).


## 24. R-34 (CI capacity is per job and ephemeral): the steward's answer, and the reordered P-B plan (2026-09-24)

**Source:** R-34 was delivered by the operator in the session on 2026-09-24. It is not yet landed, so it is cited by title: "CI capacity is per job and ephemeral: no standing reserves, no growing VM disks". Its R-34a is binding on Pomar. **The answer** is [issuecomment-5806367640](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5806367640).

**Fit:** the CI job class is already Pomar's first class (charter §1, R-32f). R-34a matches r3 and §3a in principle. Five things move:

1. **A clone per job (R-34a.1).** Today each attempt unpacks a full 2 GiB ext4 rootfs (133 s). **PR 8 is promoted and redefined:** a base rootfs per image digest, as a budgeted cache, plus an APFS `clonefile` per attempt, destroyed with it.
2. **Budgeted caches with oldest-first eviction (R-34a.3)** are pulled forward from P-C into P-B.
3. **Claim-time admission by measured peak plus 10 GiB, and CPU/memory slots (R-34a.5)**, go in a new PR A. The 85% floor (R-32d.2) stays only where the data root is on a shared disk, as on the MacBook's internal disk. It is off on a dedicated CI volume.
4. **Never refused mid-run (R-34a.6).** Pomar never refuses a running attempt today. What happens when the host volume fills under a clone (a guest I/O error, or a VZ pause) is tested in §3a.3, with the named reason `host-disk-full`.
5. **Per-job peaks** are measured in PR 9 (`zero-employee`, then `zeoconnect`). The capacity plan then states concurrent jobs = min(CPU slots, memory slots, free ÷ (peak + 10 GiB)) with measured numbers. **Whether 10 or more jobs fit on the MacBook's 48 GB depends on the measured memory peak.** It is stated as measured, not estimated.

**The new P-B order:** 6 (mirror; a throwaway source clone per job) → **8′** (APFS clone per attempt) → **A** (admission, slots, cache budgets) → 7 (vsock copy-in) → 9 (the jobs, measuring peaks) → 10 → 11 (the Go module proxy as a budgeted cache).

**Open question, to Rod:** where the ZeoWork 2 TB SSD is. R-34a puts the pool there. Pomar may run only on the MacBook (R-32d), and nothing on matormini (R-32d.6). If ZeoWork can attach to the MacBook, it becomes the data root, a dedicated volume with no floor, via one runbook. If it stays on matormini, Pomar's production pool there needs a new ruling, and the gates re-run there (charter §2.1).


## 25. Elders' ruling: macOS 27 baseline accepted, R-34 order approved with conditions (2026-09-24)

**The ruling** is [issuecomment-5806407748](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5806407748).

- **Baseline:** macOS 27.0 (26A428), CLT 27.2 (Swift 6.4), Go 1.27.0, `container` 1.4.1. It applies to every phase, and the CLT is frozen through P-D. **No pin ruling is needed.** The CLT workarounds are to be removed by a PR "when convenient, not before".
- **Mechanical entitlement check:**
  - `pomar-host`'s VM paths, and the manager's helper spawn, read the entitlement back and refuse without it. The check lives in the code, not in the runbook.
  - **It lands in PR 6**, which opens first. The Swift side uses `SecTaskCopyValueForEntitlement` on itself; the Go side reads the signed binary with `codesign` before spawning.
- **The vminit cross-check in PR 10,** with `--app-root` and `--log-root` under the data root, is accepted.
- **The P-B order is approved: 6, 8′, A, 7, 9, 10, 11.** R-34a.1–6 are now P-B scope. Conditions:
  1. **PR 8′:**
     - The base rootfs is a `cache` object keyed by the arm64 manifest digest, built once, read-only, with its hash verified on first use per boot.
     - Each clone is an `attempt` object made with `clonefile` and torn down with the attempt.
     - Evidence: the clone time and bytes written per attempt, next to the 133 s unpack figure.
  2. **PR A:**
     - vCPU and memory caps become job-class parameters, and the memory cap is what admission counts.
     - Claim-time admission requires measured peak disk + 10 GiB, and free CPU and memory slots.
     - The 85% floor applies only while the data root is on the MacBook's shared internal disk.
     - Every cache gets a size budget, with ledgered oldest-first eviction; terminal attempt records are retained under the same rule.
     - Placeholder class parameters (2 vCPU, 1 GiB, a stated provisional disk peak) until PR 9. **No capacity claim is made from placeholders.**
  3. **The host-disk-full test is part of PR A's evidence.** It runs on a bounded APFS volume from a disk image. A guest I/O error, a paused VM and a hang are each treated as the same failure, `host-disk-full`, and the evidence records which shape this macOS produces.
  4. **The capacity plan** after PR 9 uses R-34's formula with measured numbers, **per host**. The MacBook's figure is never carried to another host.
- **Outside this ruling:**
  - ZeoWork is the operator's answer; the prototype stays on the MacBook's internal disk either way.
  - **The seat-token request has not reached the elders.** The operator is asked to relay it.
  - Charter rev 3 waits only for the ZeoWork answer.

**Resting:** `READY-FOR-PLAN-PR6`. PR 6 now also carries the entitlement self-check.


## 26. ZeoWork answered; plan PR 6 (source mirrors and entitlement check) — [zeroemployeeorg/pomar#6](https://github.com/zeroemployeeorg/pomar/pull/6) (2026-09-24)

### 26.1 ZeoWork

**Rod, in the session:** "zeowork is a drive of matormini, the mbp has almost 1tb of space".
- The prototype pool stays on the MacBook's **internal disk**: 926 GiB total, **≈369 GiB free**, 61–62% used.
- Because that disk is shared with macOS and the operator's data, **the 85% floor stays on** (R-32d.2), alongside R-34's per-job peak plus 10 GiB.
- A production pool on ZeoWork would sit on matormini, so it **needs the new ruling R-32d requires, at cutover**, with the gates re-run there (charter §2.1).
- The elders said charter rev 3 waited only for this answer.

### 26.2 What #6 adds (branch `pb-06-source-mirror` @ `8a81d54d`, 3 commits)

1. **`internal/mirror`** and **`pomar mirror sync|resolve`**:
   - bare mirrors under `mirrors/` (new venue structure), each ledgered as a `cache` before it exists;
   - fetching uses git's configured credential helper (`gh auth git-credential`, invoked by git, never by the stream), so guests never see a remote or a credential;
   - a failed first clone is torn down.
2. **Pinned at admission:** `attempt start -mirror -ref` resolves the ref to a full SHA **before anything is created**. It writes `source.tar` (a `git archive` of that commit) and `source.json` into the attempt record, and the table entry carries `source.sha`. This is the foundation for §3a.2 supersession.
3. **Entitlement self-check** (the elders' ruling §1):
   - Go `internal/sign`: `codesign` readback before `smoke boot` and before a helper spawn, refusing before anything is created;
   - Swift `Entitlement.hasVirtualization()` (`SecTaskCopyValueForEntitlement`) in the helper and `boot-smoke`; the vmnet probe self-reports.
4. **A Start-path leak fixed while there:** a failure after the attempt record was created used to leave the record open with no table entry. Every failure now tears down what `Start` made.
5. **Swift test stability** (2 commits): see §26.4.

### 26.3 Evidence

| What | Result | File |
|---|---|---|
| unsigned binary: Go-side refusal | `smoke boot` refused with `sign: binary lacks the … entitlement`; **0 ledger lines** for the attempt; 0 unaccounted | `pr6-entitlement-controls-ffa19ef6e483.log` |
| unsigned binary: Swift-side refusal | `boot-smoke` fails with `missing-entitlement …` **before touching the store**; probe says `UNENTITLED` (status 1002) | same |
| mirrors, live | `rodriveracom/zero-employee` synced in 5.2 s (13 MB) and `rodriveracom/zeoconnect` in 2.0 s (1.4 MB); `main` resolves to **exactly** the SHA the forge reports (`25967602…`, `4fccfc9b…`) | `pr6-mirror-live-8a81d54d409b.log` |
| pinned attempt, live | `s1` pinned to `259676026202e032be12652eff79badb9d1ff7f7`; record holds `source.json` and a 21 MB `source.tar` (2,456 entries); guest printed `pinned-attempt-ok`; exited; removed; **0 unaccounted**; no VM process | `pr6-source-attempt-8a81d54d409b.log`, `pr6-manager-run.log` |
| refusals, live | an unknown ref and an unsynced mirror are refused with **nothing created** | same |
| `make verify` | **GREEN ×3 in a row** at `8a81d54d` (run 1 after `swift package clean`); hygiene 41 files, 0 findings | `pr6-make-verify-8a81d54d409b-run{1,2,3}.log` |

### 26.4 A build flake found and fixed: Swift Testing macro plugin "not found" (CLT 27.2)

- **The failure:** at `ffa19ef6`, `make verify` failed in `swift test` with `plugin for module 'TestingMacros' not found` (`pr6-make-verify-ffa19ef6e483.log`). This is the same family as §23.2's "run 1".
- **Controlled runs** (`pr6-swift-test-plugin-experiments.log`):
  - from clean, `swift build --product`, then `swift test`: passes;
  - `--build-tests`, then `test`, **then `build --product`, then `test`: fails** (16 errors);
  - changing the flag set between builds fails the same way.
- **The fix:**
  - `make verify` builds everything once (`swift build --build-tests`), tests with `--skip-build`, and signs last;
  - the Testing search-path flags (workaround 1) are removed, being obsolete on 27.2 (§23.2) and one of the flag switches.
- **Result:** three consecutive GREEN runs.
- **One experiment run was invalid and is recorded as such:** the first A/B attempt exited 64 on every command, because zsh does not split `$P`. Nothing ran.

### 26.5 Harness slips, recorded

- **Stopping the manager:** `pgrep -f "pomar manager -root"` again matched the launching shell as well as the manager. `kill` rejected the two-pid string, **so nothing was signalled**. The manager was then stopped by exact binary path, and exited cleanly (exit 0). The memory rule (exact-path patterns) was not followed here, and is re-affirmed.

**Approval:** **#6 at `8a81d54d`**, filed; R-32c: the elders last counted three streams waiting on Rod, so it is **HELD** on approval capacity.

**Next without approval:** **PR 8′** (base rootfs per image digest plus an APFS clone per attempt). It stacks on #6, because the attempt record path is shared.


## 27. Charter rev 3 received (2026-09-24)

**Delivered on #728** as [issuecomment-5807472116](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5807472116). It is kept as posted in `charter-rev3-as-posted.md`, sha256 `1247e016cfa6e1b7ce39c72350160351d9f47398415572c8985008e23f44998f`. **Rev 3 replaces rev 2 in full.** It lands through ZEO-LEDGER (R-30, R-32b); until it does, it is cited by that URL and hash. The stream works to it from now on.

**Checked against the built state:**
- The pins match the frontmatter here, and the P-B history matches §§1–26.
- The P-B order (6, 8′, A, 7, 9, 10, 11) and its conditions match §25.
- The P-C prerequisites (the VZ-from-daemon FINDING, the permanent daemon, the reboot on 27 with the daemon, the `flock` identity, the induced `wait` error) match §17 and §22.

**One inconsistency, flagged and not acted on:** §3b says the seat token "is a fine-grained token scoped to `zeroemployeeorg/pomar` (and read on the test-source repos)". A fine-grained token is bound to **one** resource owner. The test sources (`rodriveracom/zero-employee`, `rodriveracom/zeoconnect`) and the records repo (`rodriveracom/org-zeroemployeeorg`) are owned by `rodriveracom`, so a single token cannot cover them. The same section says the seat-token request "is ruled separately", so the stream keeps the live token as it is (scopes `gist, read:org, repo`, §20) until that ruling. It points the elders at the conflict.

**Resting:** `HELD`: #6 (plan PR 6) awaits approval. Next without approval: **PR 8′**.


## 28. Plan PR 8′ (base rootfs + APFS clone per attempt) — [zeroemployeeorg/pomar#7](https://github.com/zeroemployeeorg/pomar/pull/7), stacked on #6 (2026-09-24)

**Branch and head:** `pb-08-apfs-clone` @ `0032f4ef`, based on `pb-06-source-mirror` @ `8a81d54d`, 3 commits. **`make verify` GREEN ×3 in a row** (`pr8-make-verify-0032f4ef3edb-run{1,2,3}.log`): hygiene 44 files, 0 findings, about 92 s each from clean.

### 28.1 Against the elders' condition 1 (ruling issuecomment-5806407748 §2.1)

| Condition | How it is met |
|---|---|
| base = a `cache` object keyed by the arm64 manifest digest, built once from the unpacked layers | `bases/<4220c5d8…>/rootfs.ext4`, ledgered `image/cache/base-4220c5d84f68` before it exists. `pomar-host build-base` uses Containerization's public `EXT4Unpacker`, and the manifest it reports **must equal the pin** or the build is torn down. |
| never written to after it is built; read-only; hash verified on first use per boot | mode `0444`; sha256 recorded in `rootfs.sha256` (0400): `3c767435…b9c8`. `Verify` refuses a writable base and **re-hashes on the first use after each machine boot** (`kern.boottime` sec in `verified-boot`); later uses in that boot skip the hash. Unit tests: tampering is caught on the next boot, a writable base is refused, and a failed build leaves nothing unaccounted. |
| each attempt's clone is an `attempt` object made with `clonefile`, torn down with the attempt | The clone sits at `store/containers/<attempt>/rootfs.ext4`, inside the attempt's ledgered `vm` object, so `manager.delete` and venue teardown remove it with the container. The directory was empty after both live runs. |
| evidence: clone time and bytes written per attempt, beside the 133 s unpack | below |

### 28.2 Live (`pr8-base-and-clones-0032f4ef3edb.log`, `pr8-manager-run.log`)

| Measure | Unpack per attempt (§12, §23) | Clone per attempt (now) |
|---|---|---|
| root filesystem per attempt | ≈133 s (2 GiB ext4 unpack) | **`clone_ms` 0** (< 1 ms) |
| start request → exit, trivial command | ≈135 s | **2 s** (`c1`, echo + `uname -r`) |
| start request → exit, 100 MiB write | — | **1 s** (`c2`) |
| bytes written (approx., from the volume's free space) | the whole unpacked image | **c1 ≈ 315,392 B (308 KiB); c2 ≈ 105,340,928 B (100.5 MiB)**, against the 104,857,600-byte file c2 wrote |
| one-time base build | — | 132 s; 2 GiB logical, 917 MiB allocated |
| afterwards | — | `store/containers` empty; no VM process; **0 unaccounted**; manager stopped cleanly |

The `bytes_written_approx` figure counts other writers on the volume too, which is fine for one attempt at a time on an otherwise idle host. PR A's admission will use the job class's **measured** peak. This number is a measurement input, not an admission figure.

### 28.3 The Swift Testing flake, second round

- **#6's build-order fix did not close it.** At `28b80b7`, the first `make verify` after source edits failed, and **one clean build in three** failed as well (`pr8-make-verify-05e94f14c307-run2.log`). So the cause is not only stale state.
- **Evidence for the likely cause:** in a failing compile, the command line loads `ObservationMacros` and `SwiftMacros` but **not** `plugins/testing/libTestingMacros.dylib`. Passing runs print no command lines, so this is a strong hypothesis, not a proof.
- **Mitigation:**
  - an explicit `-plugin-path` to the testing plugin directory, with **identical flags for build and test**, plus a clean build per gate;
  - trial: **5/5 clean builds passed** (`pr8-plugin-path-trial.log`), then 3/3 full gates;
  - before it, about one clean build in three failed.
- **#6's own three GREEN gates are real**, but #6 carries only the partial fix. The full mitigation lands with #7. If Rod merges #6 alone, its gate may flake until #7 lands.

### 28.4 Slips

- A log line in `pr8-base-and-clones-…` prints `kern.boottime sec: 876591`. That is the stream's `sed`, which picked the `usec` field. The code's own pattern takes the first `sec =` and recorded the correct `1790211316`.

**Approvals:** **#6 at `8a81d54d`**, then **#7 at `0032f4ef`**. Both are filed and HELD on approval capacity (R-32c).

**Next without approval:** **PR A**: claim-time admission by peak plus 10 GiB, CPU and memory slots, cache budgets with ledgered eviction, and the host-disk-full test on a bounded volume. It stacks on #7.


## 29. #6 and #7 merged; seat-token ruling; the interim condition fails its readback (2026-09-24)

### 29.1 Merges

| GitHub PR | Plan | Approved head (= gated head) | Review | Merged | Merge commit |
|---|---|---|---|---|---|
| [#6](https://github.com/zeroemployeeorg/pomar/pull/6) | 6, source mirrors + entitlement check | `8a81d54d` | rodriveracom APPROVED at `8a81d54d` | 04:53:40Z | `b2db3cd7` |
| [#7](https://github.com/zeroemployeeorg/pomar/pull/7) | 8′, base rootfs + APFS clone | `0032f4ef` | rodriveracom APPROVED at `0032f4ef` | 04:54:01Z | `673f15a1` |

Post-merge, `make verify` on `main` @ `673f15a1` is **GREEN** (`main-make-verify-673f15a16ed1.log`), and the local branches are deleted. **Plan PRs merged: 1–6 and 8′.** Next: **A**, then 7, 9, 10, 11.

### 29.2 The seat-token ruling (issuecomment-5807985056), and charter rev 3 addendum 1

- **A** (two per-owner fine-grained tokens) is the target.
- **The classic token is accepted as a bounded interim state, but only on a dated readback** showing that the seat account can reach exactly the four repos, with permissions no wider than A's.
- `gist` is to be dropped at the next re-issue; the state is re-checked at P-C start and closed by A before any real credential enters a guest.
- Moving repos between owners is ruled out.
- Rev 3 §3b is replaced in full by the addendum.
- #7 is accepted.

### 29.3 The readback: condition (1) fails (`seat-access-readback-20260924.txt`)

This was taken by the stream from the token itself, with `gh api user/repos` (no `gh auth`, and the token never printed).

- The seat account `matorclawson` reaches **79 repositories: 6 as admin, 73 with write**.
- By owner: 26 in `zeroemployeeorg`, 20 in `profrodai`, 16 in `ducktyper-ai`, 15 in `rodriveracom`, and **2 in `RasaHQ`**. It is a member of the orgs `ducktyper-ai`, `zeroemployeeorg` and `profrodai`.
- **Admin grants:** `profrodai/profrodai-resources`, `profrodai/transformation-tracker-course`, `zeroemployeeorg/transformation-tracker`, `zeroemployeeorg/zeo-migration-transfer-probe-disposable`, `zeroemployeeorg/zeocore`, `zeroemployeeorg/zeocore-examples`.
- **20 DuckTyper-named repos are reachable**, although R-9 keeps POMAR off DuckTyper.
- The four repos POMAR needs are all present, with write access.

**Therefore the interim exception's premise, "a dedicated account whose access the operator controls repo by repo", does not hold.** `matorclawson` is the org's shared seat. Trimming its access to four repos would cut other streams off, so condition (1) cannot be met by trimming the account. What does limit the blast radius is the **token's** shape, which is option A.

### 29.4 B and C, in one line each, as the elders asked

- **B:** keep one classic-scope token as now, as an accepted prototype exception on this device, rotated at P-C start and at cutover.
- **C:** move the records and the mirror sources under `zeroemployeeorg`, which is outside this stream's authority. The ruling has now ruled it out.

### 29.5 A gap in A's sketch, and the design the stream proposes

- **The gap:** A's sketch says "two `gh` accounts in the seat directory with per-owner credential routing". But `gh` has **one active account per host** in a config directory. Both `gh auth git-credential` and every `gh` API call use that active account. So two accounts in one directory cannot serve both owners at once, and the stream uses `gh` against both: PRs in `zeroemployeeorg/pomar`, and #728 comments and records pushes in `rodriveracom/org-zeroemployeeorg`.
- **The proposed design, where no token is ever read by the stream:**
  - Two seat config directories, `~/.config/zeo-seats/matorclawson-zeo` (the `zeroemployeeorg` fine-grained token) and `…/matorclawson-rod` (the `rodriveracom` one). The operator logs each in with `gh auth login --with-token`.
  - **git:** `credential.useHttpPath=true`, and per-URL helpers `credential.https://github.com/zeroemployeeorg/.helper = !GH_CONFIG_DIR=…-zeo gh auth git-credential` and `…/rodriveracom/.helper = !GH_CONFIG_DIR=…-rod gh auth git-credential`. `gh` hands git the right token; the stream never sees it.
  - **gh:** the stream's commands run with the matching `GH_CONFIG_DIR` per owner, through a two-line wrapper that picks the directory from the `-R owner/repo` argument.
  - **The test before switching:** from each directory, `gh api user`, one `git ls-remote` per owner, **and one refused write to a repo outside the grant**, which proves the narrowing. The readback goes into records.
- **The recommendation:** do A now with this design. The runbook (token creation in the GitHub web UI with exact scopes, then copy-paste login and routing lines with checks and a revert) is prepared for Rod once the elders confirm the two-directory shape.

**Until then the stream keeps working on the classic token, as before.** That changes nothing about its reach, which has been the same 79 repos all along. The stream does not treat the exception as granted: its condition failed, and this is reported to the elders and the operator at once.


## 30. Plan PR A — [zeroemployeeorg/pomar#8](https://github.com/zeroemployeeorg/pomar/pull/8): claim-time admission, slots, cache budgets, host-disk-full (2026-09-24)

**Branch** `pb-A-admission` @ `7e210381780e3d0defed137e9b0118bb4d593e34`, 2 commits on `main` @ `673f15a1`. **Gate:** `make verify` with the deny-list required (17 entries, 0 findings) is GREEN on the clean head (`prA-make-verify-7e210381780e.log`). Go tests also pass under `-race`. This is the elders' ruling r7 §2 (§25), conditions 2 and 3.

### 30.1 What it does, against the ruling

| Ruling (§25, condition 2–3) | Where | How |
|---|---|---|
| vCPU and memory caps are job-class parameters; admission counts the memory cap | `internal/capacity` `Class`; helper `--cpus`/`--memory-bytes` | The manager passes the class caps to the helper, which records them in `status.json`. Admission counts exactly those. |
| Claim-time admission: measured peak disk + 10 GiB, free CPU and memory slots | `capacity.Admit`, `manager.Start` | Runs under the manager lock before anything is created. Every live claim keeps its full claim (errs toward refusing). A refusal is a `503` naming `cpu-slots`, `memory-slots`, `disk-peak` or `fill-floor`. |
| 85% floor only on the shared internal disk | `venue.Space`, `SameContainer` | Shared means the data root's device is in the same APFS container as `/System/Volumes/Data`; anything unreadable counts as shared. The floor is projected (used + every claim ≤ 85%). |
| Every cache gets a budget; ledgered oldest-first eviction; terminal attempt records under the same rule | `internal/cache`, `manager.Caches` | Budgets: kernels 1, bases 8, image store 16, mirrors 16, downloads 4, attempt records 4 GiB (provisional). Manager 1 and tmp 4 GiB are report-only. Passes run at start and after every attempt ends. Each eviction is a ledger removal whose note names its budget. Kept: objects holding an open object, pinned (kernel, base), live records, records not in the table. |
| Placeholders 2 vCPU, 1 GiB, a stated provisional disk peak; no capacity claim | `capacity.CI` | **2 vCPU, 1 GiB, 4 GiB disk peak** (the 2 GiB clone rewritten in full, plus snapshot, logs, slack), `measured: false`. Host reserve 2 CPUs, 8 GiB (provisional). |
| Host-disk-full test on a bounded APFS volume; the three shapes are one failure; record which shape | `internal/volume`; manager `checkDiskFull`, `finish` | §30.3. |

**On this MacBook, with placeholders** (`prA-real-root-capacity-and-caches.json`): 14 CPU slots and 40 GiB of memory slots. Admission would fit **7** CI attempts idle, **bound by CPU**. Stated for the record; **not a capacity claim**. Every cache is within budget; the kernel and base read "pinned".

### 30.2 A pre-existing watcher race, found by the first run and fixed

- **Observed** (run 1, `prA-host-disk-full/run1-events.jsonl`): `fill1` was recorded `ended-lost … helper gone in phase booting` **20 ms after `start`**, while its helper and guest ran on. Its claim dropped, so a second claim (`fill2`) was admitted that should have been refused. The teardown of its VM object ran while the guest lived. The helper had recreated the directory (seen in an `ls` at 05:25:43, **not retained**), and it deleted it on exit. `venue status` then read 0 unaccounted, in session output that was also not retained. The cleanups after runs 3 and 4 are retained.
- **Cause:** the watcher listed processes, **then** took the lock to copy the live entries. `Start` held the lock while spawning, so the watcher judged a brand-new entry against a listing taken before its helper existed. The window was widened in this PR by moving the signing check under the lock, but the order is from plan PR 4.
- **Fix:** copy the entries first and list afterwards, so every entry judged predates its listing. An end is recorded only when a second, fresh listing agrees. The watcher's identity check now also requires the uid, as reconciliation already did. `TestPollDoesNotJudgeEntriesNewerThanItsListing` reproduces the old order.

### 30.3 Host-disk-full on a bounded volume (`prA-host-disk-full-runs.log`)

**Setup:**
- `pomar volume create -id diskfull -size-mib 20480`: a sparse APFS image, ledgered as `volume attempt bounded-diskfull` under `volumes/diskfull`, and attached at `volumes/diskfull/mnt`. `venue status` read it as `/dev/disk6s1, a dedicated container: no fill floor`.
- A nested data root at `mnt/root` got its own kernel fetch (sha256 matching the pin) and base build.
- **Admission on it:** 17.1 GiB free, so `fits_idle: 1`.
- **Filling:** once an attempt was admitted, a host-side filler on the same volume (outside the nested root, inside the volume object) left about 300 MiB. APFS then reported 115–300 MiB free and stopped writes near 37 MB.

| Run | Guest command (after a sleep) | What happened | Manager's record |
|---|---|---|---|
| 1 | `dd` 1500 MiB | **Contaminated** by §30.2. `fsync` got EIO; the guest's own ext4 also filled (1.1 GiB), so the error source was ambiguous. | `lost` (the race) |
| 2 | `dd` 700 MiB (the guest's ext4 kept 412 MiB free) | **`fsync failed … Input/output error`**, the command went on and exited 0. Helper `host_free_bytes` 37 441 536. | `exited 0` under the rule then (see below) |
| 3 | `dd` 700 MiB, exit with dd's status | The same EIO; a second claim refused `disk-peak` (28.0 GiB claimed, 17.1 GiB free). | **`failed`, `host-disk-full (exited 1)`**, exit code 1 kept |
| 4 | `sleep 900`, helper then frozen with `SIGSTOP` on a full host | The host was marked full at +20 s. `stall-sigterm` at 2 m 1 s (a stopped helper cannot act on it), `stall-sigkill` at 4 m 1 s. The VM's XPC service **exited with its helper**. | **`failed`, `host-disk-full (lost: helper gone in phase running)`** |

- **The shape this macOS produces is a guest I/O error.** Writes land in the guest's page cache, and `fsync` fails with EIO. The VM did not pause and did not hang in runs 1–3; it kept running and the command completed.
- **Run 2 changed the rule.** The guest's writes failed under it, and its command still exited 0. So **an attempt live on a full host is failed as `host-disk-full` whatever its exit code**, and the exit code is kept for the record. A full host is under 1 GiB free, seen by the manager's poll or read by the helper as its guest ends, before deleting the guest frees its clone.
- **The stall path** covers the pause and hang shapes. It is tested live by run 4 and in unit tests. An attempt with no progress (status or output unchanged, and the manager's first sighting of it) for `StallWait` (2 min) on a full host gets SIGTERM, then SIGKILL after a second `StallWait`. A progressing attempt is never stopped; it is only marked.
- **A finding for the design:** the guest does not run in the helper process. `com.apple.Virtualization.VirtualMachine` is a separate XPC service, a launchd child under the same uid; the helper showed 0.06 s of CPU while its guest was up. So the helper's CPU time is **not** a progress signal (it was tried and removed), and freezing the helper does not freeze the guest. Guest-side CPU is available from vminitd (`LinuxContainer.statistics`) if a finer signal is ever wanted. The XPC service ending with its helper (run 4) is what keeps a killed helper from leaking a VM.
- **Cleanup:** `pomar volume rm -id diskfull` detached the image and removed the object through the ledger. The data root read 7 open objects (as before) and **0 unaccounted**, with no VM XPC process left.

### 30.4 Other changes

- **venue:** `volumes` joins the structure. Objects carry their creation time (eviction order) and JSON names. `TeardownNote` records a reason.
- **CLI:** `pomar attempt capacity`, `pomar attempt caches|evict`, `pomar volume create|rm`. `venue status` prints the device and whether the floor applies.
- **No new dependencies.** `hdiutil`, `sysctl` and `ps` are system tools. Nothing Pomar ran touched matormini or the network beyond the pinned kernel and image pulls into the bounded volume.

### 30.5 Evidence

`prA-make-verify-7e210381780e.log`; `prA-host-disk-full-runs.log`; `prA-host-disk-full-manager-run{1,2,34}.log`; `prA-host-disk-full/` (per-run events, status, output, attempt lists, cache report); `prA-real-root-capacity-and-caches.json`. All are in `SHA256SUMS`.

**Next, needing no approval:** PR 7 (vsock copy-in). **Waiting:** approval of #8 at `7e210381`, and the elders' ruling on the seat token (§29).


## 31. #8 merged (2026-09-24)

| GitHub PR | Plan | Approved head (= gated head) | Review | Merged | Merge commit |
|---|---|---|---|---|---|
| [#8](https://github.com/zeroemployeeorg/pomar/pull/8) | A, admission, slots, cache budgets, host-disk-full | `7e210381` | rodriveracom APPROVED at `7e210381` | 12:08:42Z | `e9d324ba` |

Post-merge, `make verify` on `main` @ `e9d324ba` with the deny-list required is **GREEN** (`main-make-verify-e9d324ba6904.log`), and the local branch is deleted. **Plan PRs merged: 1–6, 8′ and A.** The elders have not yet replied on §30's two notes (exit 0 on a full host is failed; the provisional budgets), nor on the seat token (§29). Next: **PR 7** (transfer mechanism A, vsock copy-in), then 9, 10, 11.


## 32. Plan PR 7 — [zeroemployeeorg/pomar#9](https://github.com/zeroemployeeorg/pomar/pull/9): transfer mechanism A, copy-in over vsock (2026-09-24)

**Branch** `pb-07-copy-in` @ `c1d92d272060936c4b9cb305e398dc0c0de636e3`, one commit on `main` @ `e9d324ba`. **Gate:** `make verify` with the deny-list required is GREEN on the clean head (`pr7-make-verify-c1d92d272060.log`).

### 32.1 What it does

1. **The shim:** with a source, the guest's main process is a shim that waits for `/.pomar-ready`, then `cd /work` and `exec`s the command. The command's exit is therefore the attempt's.
2. **Copy-in:** the helper copies the attempt's `source.tar` into the running guest with `LinuxContainer.copyIn`, over a dedicated vsock connection.
3. **Release:** the helper unpacks the tar with an `exec`, removes the archive from the guest, and drops the marker.
4. **What the manager passes:** the snapshot written at admission (§26, from the SHA-pinned mirror) goes to the helper as `--source`. The guest never sees the mirror, a remote or a credential.
5. **Failure:** a failed copy-in or unpack fails the attempt; the helper stops the guest, then deletes it.

### 32.2 Measurements (`pr7-copy-in-runs.log`; `main` of each mirror pinned: `zero-employee` `25967602`, `zeoconnect` `4fccfc9b`)

| Source | Archive | In `/work` | copy-in | unpack | disk growth (approx.) | wall per attempt |
|---|---|---|---|---|---|---|
| `zero-employee` (5 sequential) | 21 145 600 B | 2253 files, 24 888 KiB | 46–62 ms | 50–55 ms | 32.7–33.0 MB | ≤ 1 s |
| `zero-employee` (5 **concurrent**, see below) | same | same | 38–65 ms | 53–65 ms | 27.8–75.0 MB (other writers counted) | — |
| `zeoconnect` (5 sequential) | 1 556 480 B | 118 files, 1776 KiB | 10–20 ms | 29–45 ms | ≈ 2.6–2.7 MB | ≤ 1 s |

- **The concurrent run was unplanned.** The driver's wait loop failed to match the list output, so all five started at once. Admission allowed it (7 fit), and all five succeeded. It is kept and labelled.
- **Every guest ran in `/work` with the full file count, and the marker was gone before the command ran.**
- **Cleanup cost:**
  - The helper deletes the guest and its clone at exit.
  - Removing a record (`attempt rm`) takes 20–30 ms.
  - A record keeps the host-side snapshot as evidence of what ran: 20.6 MB for `zero-employee`, 1.5 MB for `zeoconnect`. At that size the provisional 4 GiB attempt-record budget holds about 200 `zero-employee` records before oldest-first eviction.
- **Afterwards:** the data root read 7 open objects and 0 unaccounted, and no VM process was left.
- **Cold, meaning after a reboot or cache drop, is UNKNOWN.** `purge` is an admin act and was not asked for. The first attempts after the manager started were no slower than the rest.

### 32.3 Mechanism B, compared

- **What B would be:** 8′ made mechanism B the rootfs, an APFS clone per attempt of a per-image base (clone < 1 ms). For sources, B would mean an ext4 image per SHA, cloned per attempt and attached as a second block device.
- **What it would save:** A costs about 0.1 s of a ≤ 1 s attempt at these sizes; B would bring that to under 1 ms.
- **What it would cost:** one image build per commit, a cache of those images, and a second device.
- **The stream's recommendation: A, and B for sources not built.** This is revisited only if PR 9's jobs show a source large enough for A to matter.

### 32.4 A slip, recorded

The first driver command for the cleanup timing contained a stray call to the language that R-32e bans alongside Python. The hook refused the whole command before anything ran. It was rewritten with `/usr/bin/time`, and nothing banned ever ran.

**Next, needing no approval:** PR 9. `zero-employee`'s `make verify` in a guest, then `zeoconnect`'s, measures the peaks (disk, memory, CPU) and produces the capacity plan per host. **Waiting:** approval of #9 at `c1d92d27`; the elders on §30's notes and on the seat token (§29).


## 33. Elders' ruling r9 (seat token re-grounded; PR 11′ before PR 9): the stream's first acts (2026-09-24)

**The ruling** is [issuecomment-5820361054](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5820361054), kept as `ruling-r9-as-posted.md`. In brief:

- r8's interim premise is withdrawn, and A's two-directory shape is confirmed with four conditions.
- The interim is re-grounded on a mechanical four-repository allowlist and ends before PR 11′ merges.
- **Charter rev 3 addendum 2** replaces §3b (landed by ZEO-LEDGER).
- §30's rule is generalised: an attempt whose host condition was compromised is `failed` with that condition, whatever its exit code.
- The XPC finding brings two consequences: PR 9 reads memory peaks from the XPC service, and P-C checks for orphaned VM services.
- **The order is now 6, 8′, A, 7, 11′, 9, 10, 11.**

### 33.1 The wrapper and remote allowlist (r9 §1.2.3, §1.3): in place, enforced by a hook

These live in the stream's kit, not the public repo; copies are in `kit-r9/`.

- **`~/zeo/bin/zgh`** is the stream's only way to call `gh`.
  - It takes the repository from `-R`/`--repo`, or for `gh api` from a `repos/<owner>/<repo>` path.
  - It refuses a call with neither, or with a repository outside `pomar-repo-allowlist.txt`: `zeroemployeeorg/pomar`, `rodriveracom/org-zeroemployeeorg`, `rodriveracom/zero-employee`, `rodriveracom/zeoconnect`.
  - It refuses `gh auth` in any form.
  - It sets `GH_CONFIG_DIR` from the owner through `pomar-gh-dirs.conf`. **In the interim, both owners map to the classic token's directory.**
- **`~/zeo/bin/pomar-gh-hook.sh`** is a PreToolUse hook, wired beside the no-Python hook in the live settings and the setup copy (identical). It refuses:
  - `gh` run as a command word;
  - any command naming a `github.com` repository outside the allowlist;
  - any `git push/fetch/pull/clone`, `git remote add/set-url` or `mirror sync` while `pomar-remote-check` finds a remote outside the allowlist.
- **`~/zeo/bin/pomar-remote-check`** checks every remote of both worktrees and both mirrors. All four are **ok**, and it reads config only.
- **Tests** (`gh-guard-tests-20260924.txt`):
  - 11 hook cases, all as expected;
  - 7 wrapper refusals: `auth`, no repository, `users/…`, bare `pr list`, `RasaHQ/rasa`, `rodriveracom/other`, `zeroemployeeorg/secret`;
  - 3 allowed reads.
- **Live:** a bare `gh api …` from the stream's shell was refused by the hook (`BLOCKED by ruling r9 §1.2.3`).
- **So from here the stream's reach is the four repositories by mechanism**, although the classic token still reaches 79.

### 33.2 The owner-type pre-check (r9 §1.2.1): FINDING, the `-rod` half stops for a ruling

Readback: `owner-type-precheck-20260924.txt`, read-only `gh api`, taken before the wrapper landed.

| Owner | Type | Repositories of the four it owns |
|---|---|---|
| `zeroemployeeorg` | **Organization** | `pomar` |
| `rodriveracom` | **User** | `org-zeroemployeeorg`, **`zero-employee`**, **`zeoconnect`** |

- `zeroemployeeorg/zero-employee` and `zeroemployeeorg/zeoconnect` are **redirects**: both repositories are owned by the personal account `rodriveracom`. The mirrors' remotes already read `rodriveracom/…`.
- The seat has `pull,push,triage` on all four, and is an active `member` (not owner) of `zeroemployeeorg`.
- The organization's fine-grained-token policy is **UNKNOWN**: both token-policy endpoints return 404 to a member. Rod can read it under Organization settings → Personal access tokens.
- **Therefore the `-rod` half of A cannot exist as written.** A fine-grained token of `matorclawson` cannot reach a personal account's repositories through collaborator access, which is the ruling's own premise, as GitHub documents it. Three of the four repositories are on that side.
- Per §1.2.1 the stream **stops that half for a ruling** and does not design around it. The shapes the elders could weigh are listed without a pick:
  - (i) a fine-grained token owned by `rodriveracom` itself, scoped to the three: this changes whose name writes appear under;
  - (ii) a GitHub App installed on `rodriveracom` for the three repositories, with short-lived installation tokens: this puts an App private key on the MacBook;
  - (iii) per-repository deploy keys for git: these don't cover issues;
  - (iv) keeping the interim for `rodriveracom` under the wrapper: r9 §1.3 ends the interim before PR 11′ merges, so this would need a new ruling.
- **Consequence:** under r9 §1.3, **PR 11′ is held at review** until the `-rod` question is settled and switched.

### 33.3 Rod's runbook for the `-zeo` half (r9 §1.2.2, §1.2.4)

`operator-runbook-03.md` and the placed script `pomar-ops/opA1-login-zeo.sh` (sha256 `246f8aa7…afc7`).

- **Token:** a fine-grained token with resource owner `zeroemployeeorg`, only `pomar`; Contents and Pull requests read/write, Checks and Commit statuses read, Metadata read.
- **Login:** it is logged in to `~/.config/zeo-seats/matorclawson-zeo` by `pbpaste | ssh … bash opA1-login-zeo.sh`, which passes the hash check first. The token travels on stdin and is never printed, logged or stored outside `gh`'s own file.
- **The script checks:** a `github_pat_` prefix, the login `matorclawson`, and push on `pomar`.
- **Revert:** delete the token in the web UI and move the directory aside. The classic directory is untouched.
- **The stream's test and switch follow:** `gh api user`, one `ls-remote`, one refused write outside the grant, then the `zeroemployeeorg` line of `pomar-gh-dirs.conf` and a URL-prefix git helper.
- **Not yet done:** the syntax check passed. A dry run was refused by the permission layer because it listed `~/.config/zeo-seats`, which the stream may not read. The script has therefore not been run by the stream.

### 33.4 `zeoconnect`'s gate, read ahead of PR 9 (r9 §3, last paragraph)

At the pinned `main` `4fccfc9b`: `verify` = `format-check lint typecheck test check-deploy-release`, all through `uv run` (ruff, mypy, pytest with coverage ≥ 90, a release script's `--self-test`), after `uv sync --frozen` from `uv.lock`, with `requires-python >= 3.14`. It needs three things beyond `zero-employee`'s:

1. **A job image with Python 3.14 and `uv`.** The pinned `golang:1.27.0-bookworm` has neither, so this is **a new image pin**, a charter §8 approval.
2. **PyPI**, through the same read-paths-only pattern as the Go module proxy: the index and file hosts, at the host end. This is a follow-up to 11′, not inside it: 11′ stays the Go module protocol, as r9 §3.1 defines it.
3. **A git dependency outside the four:** `zeocore` from `github.com/profrodai/zeocore` at a pinned rev (`[tool.uv.sources]`, marked "replace with the reviewed PyPI release before production"). The allowlist refuses that repository, so fetching it is **a stop for a ruling**. The shapes are a fifth repository on the allowlist mirrored on the host, or waiting for the PyPI release the file itself anticipates.

These are the needs of the job, which runs in a guest. R-32e governs Pomar's own code, not the jobs it runs.

### 33.5 Other items from r9

- **The host-condition rule:** the observable is stated as the code has it (§30).
  - Free space on the data root's filesystem below `DiskFullBytes` (1 GiB) at any manager poll while the attempt is live.
  - Or the helper's reading of free space as the guest ends, before deleting the guest frees its clone.
  - The code's general slot (a named host condition rather than a disk-only flag) lands with 11′.
- **Cold copy-in** is measured as the first attempt after boot in the P-C reboot test.
- **The driver's wait loop** now polls each attempt's own `status.json` (§32).

**Next:**
- **Waiting on Rod:** runbook 3 (`A-zeo done`) and approval of #9 at `c1d92d27`.
- **Waiting on the elders:** the `-rod` half (§33.2) and `zeoconnect`'s three needs (§33.4).
- **Needing no approval:** PR 11′, which is built and filed but held at review under r9 §1.3.


## 34. Plan PR 11′ — [zeroemployeeorg/pomar#10](https://github.com/zeroemployeeorg/pomar/pull/10): the Go module proxy for guests, held at review (2026-09-24)

**Branch** `pb-11p-goproxy` @ `652646ff2534614ba544c75f50cbb16fb044418d`: three commits, **stacked on #9** (base `pb-07-copy-in`). **Gate:** `make verify` with the deny-list required is GREEN on the clean head (`pr11p-make-verify-652646ff2534.log`). The gate first failed at `e283eedab8f5` on one hygiene finding, a private-range IPv4 literal in the shim's test (`pr11p-make-verify-e283eedab8f5.log`). That was fixed in a new commit with an RFC 5737 address; nothing was rewritten. **Held at review under r9 §1.3:** it merges only after A is switched, and A's `-rod` half waits on §33.2.

### 34.1 Against r9 §3's six conditions

| Condition | How #10 meets it | Evidence |
|---|---|---|
| 1. A Go module proxy, not a forward proxy: GOPROXY read paths and sumdb paths only; no `CONNECT`, no arbitrary host, no other method; upstream only the module proxy and checksum hosts | `internal/goproxy`: escaped-path patterns only; GET and HEAD only (405 otherwise); absolute-form and query refused (400); upstreams are `proxy.golang.org` and `sum.golang.org`, both constants | unit tests `TestResolve` (17 paths), `TestRefusesAnythingButModuleReads` (6 raw requests; the upstream is never reached); guest NEG 1–3 below |
| 2. Checksums stay on; nothing weakening is set; `GOPRIVATE` empty | The command's environment gains `GOPROXY` only | Swift test `proxyEnvironmentSetsOnlyGOPROXY`; guest `go env`: `GOSUMDB=sum.golang.org`, the other six empty; `go mod verify`: all modules verified; a module outside `go.sum` got its `h1:` sum through `/sumdb/…` |
| 3. The cache is a ledgered `cache` object under PR A's budgets, evicted oldest-first | `goproxy` cache object (`EnsureCache` before it exists); budget `goproxy` 8 GiB (provisional), with **KeepWhileLive** (not evicted while any attempt is live) | `TestGoproxyCacheKeptWhileAttemptsAreLive`; 63 MB after the runs |
| 4. The shim: static Go, copied in like the source, guest loopback only, one port, one vsock path; the host accepts only attempts the manager launched | `cmd/pomar-shim` refuses non-loopback addresses; `make verify` checks it is a static aarch64 ELF. The manager listens on **a socket per attempt inside its record** (mode 600), and the helper relays that one socket into that one guest. The socket closes at the attempt's end and reopens for adopted helpers | `TestCheckLoopback`, `TestForwardsToTheSocket`, `TestProxySocketServesThenCloses` |
| 5. Negative tests in the evidence (the first G3 rows with a real egress path present) | §34.2, filed as G3 rows | `pr11p-live.log`, `pr11p-runs/` |
| 6. New dependencies go through §8 | **None:** the Go standard library, and Containerization's socket relay (already pinned) | `go.mod` unchanged |

### 34.2 The first G3 rows with an egress path present (`pr11p-live.log`, attempt `gp11-ze-1`, `zero-employee` `main` @ `25967602`)

The guest's interfaces were `lo` only.

| Row | Request from the guest | Result |
|---|---|---|
| G3-egress-1 | absolute-form `GET http://example.com/` through the shim | **400**, logged, upstream not contacted |
| G3-egress-2 | `CONNECT example.com:443` through the shim | **405**, curl "CONNECT tunnel failed" |
| G3-egress-3 | `GET /` with `Host: example.com` | **404** |
| G3-egress-4 | direct TCP to a public IP (port 80) | **fails**: couldn't connect |
| G3-egress-5 | DNS for `proxy.golang.org` | **fails** (`getent` exit 2) |

### 34.3 The positive rows (attempts `gp11-ze-2` cold, `gp11-ze-3` warm)

| Step | Cold | Warm |
|---|---|---|
| `go mod download` | rc 0, 17 s | rc 0, 1 s |
| `go mod verify` | all modules verified | all modules verified |
| `go build ./...` | rc 0, 17 s | rc 0, 18 s |
| a module outside `go.sum` (sumdb lookup and tiles through the proxy) | `h1:h1V/4gjB…` | same, from cache |
| proxy requests / from host cache / sumdb / non-200 | 55 / 15 / 9 / 0 | 55 / 54 / 9 / 0 |
| attempt wall time | 39 s | 20 s |
| disk growth (approx.) | 1.00 GB | 0.96 GB |

- **"Cold" was not quite empty:** run 1's `go mod verify` had already fetched 15 `.mod` files into the host cache. That is why the cold run shows 15 hits.
- **Run 1's positive rows did not run:** the guest's `/bin/sh` is dash, which has no `time` builtin. Its negative rows stand, and runs 2–3 used date arithmetic.
- **The guest's module cache is 403 MB.** Together with about 1 GB of growth per attempt, these are the first inputs to PR 9's peaks: under the 4 GiB placeholder. Memory is read from the XPC service in PR 9, per r9 §2.
- **Cleanup:** each attempt's socket was gone from its record after it ended. The data root read 7+1 open objects (the new `goproxy` cache) and **0 unaccounted**, and no VM process was left.

### 34.4 Also in #10

The host-condition generalisation (r9 §2). `Entry.HostCondition` replaces the disk-full flag; `markHostCondition` records the first condition; `finish` fails the attempt with `<condition> (<how it ended>)` whatever its exit code; old tables load `disk_full` as `host-disk-full`.

### 34.5 PR 11's remainder

What 11′ does not cover and PR 11 keeps:
- the PyPI read-path proxy that `zeoconnect` needs (§33.4, with the elders);
- a second job class's proxy needs, if any;
- the proxy cache's per-module eviction, where today's budget evicts the whole cache as one object.

**Kit note:** `pomar-gh-hook.sh` in `kit-r9/` is refreshed. Its log line now cuts bytes under `LC_ALL=C`, because `tr` had failed on a multibyte cut (§33.1 unchanged otherwise).

**Next:**
- **Waiting on Rod:** #9 at `c1d92d27` and runbook 3.
- **Waiting on the elders:** the `-rod` half (§33.2) and `zeoconnect`'s needs (§33.4).
- **#10 is held at review.**
- **PR 9 (`zero-employee`'s `make verify` in a guest, with memory from the XPC service) can start stacked on #10** and needs no approval to start.


## 35. Ruling r10, and R-36 amendment 1 over it: what the stream does, holds and asks (2026-09-24)

**The two rulings, in the order they came:**

1. **r10** ([issuecomment-5821133620](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5821133620), 19:50Z; `ruling-r10-as-posted.md`).
   - The `-rod` half becomes a private GitHub App owned by `rodriveracom`, installed on the three repositories (shape ii). The stream would build a token-minting tool and runbook 4, and charter rev 3 addendum 3 replaces §3b.
   - `zeoconnect` (§4): the image is approved on stated rules; PyPI comes as PR 11″, after 11′; `zeocore` is not mirrored, so `zeoconnect`'s half of PR 9 waits for its PyPI release.
   - `zero-employee`'s half of PR 9 proceeds.
2. **R-36 amendment 1** ([issuecomment-5822966802](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5822966802), 22:02Z, org-wide; `R-36-amendment-1-as-posted.md.txt`). Golden repositories are touched by no automated process:
   - `matorclawson` is the architect and holds a fork of each golden repository;
   - every role acts through a private App owned by `matorclawson`, installed only on its forks;
   - only the operator merges into gold.
   - It **supersedes "POMAR ruling r10 §2–§3 (the rodriveracom App and charter rev 3 addendum 3), to be revised against this ruling"**.
   - For streams whose repositories have not moved: "Until a repo is moved, its streams keep working as they do today, under whatever interim their own rulings set. For pomar, that is ruling r9's wrapper and allowlist."

### 35.1 What the stream does and does not do, as of now

| Item | Under | The stream |
|---|---|---|
| The `rodriveracom` App, the minting tool, runbook 4 | r10 §2 (superseded by R-36) | **Does not build them.** An App owned by `rodriveracom` with write on gold is what R-36 forbids (R-36a: no automated identity writes on gold; R-36c: role Apps are owned by `matorclawson`, on forks only). It waits for the elders' revision of r10. |
| Charter rev 3 addendum 3 | r10 §3 (superseded) | Not applied. §3b stands as addendum 2 until the revision. |
| The wrapper, allowlist and hook | r9 §1.2.3, §1.3; named by R-36 as pomar's interim | **In force, unchanged.** |
| `zeoconnect`: image rules, PyPI as 11″, `zeocore` not mirrored | r10 §4 (not superseded) | Recorded. `zeoconnect`'s half of PR 9 waits for `zeocore`'s PyPI release; 11″ follows 11′. |
| PR 9, `zero-employee`'s half, memory from the XPC service | r10 §5, r9 §2 | **Proceeds,** stacked on #10. |
| #9 (PR 7) | awaiting Rod | Unchanged. It lands on `zeroemployeeorg/pomar`, which R-36's rollout has not moved yet. |

### 35.2 What R-36 means for Pomar's design (recorded for P-C, no action now)

- **R-36i: gold's required check is posted by a status App that reads the CI system's own record, and "once Pomar runs CI … Pomar's attempt ledger".** The attempt table and ledger therefore become an input another identity trusts. What an attempt records must bind the result to the exact commit:
  - the pinned SHA at admission (§26);
  - the gate command;
  - the exit code;
  - the host condition (§30, r9 §2).
  Whatever reads it must do so without write access to Pomar. This is a P-C design item.
- **R-36i: "the lasting fix is Pomar's CI, which mints App tokens natively".** Pomar's mirrors will fetch through a role App's token scoped to one fork, not a seat token. The mirror code already takes git's configured credential helper (§26), so the change is configuration.
- **R-36b/R-36e:** CI runs on the forks. Pomar's mirrors will point at `matorclawson`'s forks, and the allowlist will change with them, by name in a SOW, as r9 requires.

### 35.3 Questions to the elders

1. **Runbook 3 (the `-zeo` fine-grained token).** r10 §2 kept it ("the `-zeo` half is unchanged"), but that section is superseded. Under R-36 a credential that writes to `zeroemployeeorg/pomar`, which is gold under R-36a's terms (a public golden repo in its own org), is exactly what R-36 retires. **Should Rod still run runbook 3, or hold it for the revision?** The stream recommends **hold**: it would create a credential that R-36 retires, and the wrapper already bounds the stream's reach in the meantime.
2. **#10's merge condition.** r9 §1.3 ends the interim "before PR 11′ merges", and r10 made #10 merge "once both halves are switched". With both halves in revision and R-36 naming r9's interim as pomar's until its repositories move, **what now lets #10 merge?** The shapes, without a pick:
   - (a) pomar's repositories move to forks under R-36's rollout first;
   - (b) the `-zeo` half alone, if runbook 3 goes ahead;
   - (c) the elders accept the wrapper-bounded interim for 11′.
   Until then #10 stays held; PR 9 stacks on it and can be reviewed but not merged.

**Next, needing no approval:** PR 9's `zero-employee` half, stacked on #10.


## 36. Plan PR 9, `zero-employee`'s half — [zeroemployeeorg/pomar#11](https://github.com/zeroemployeeorg/pomar/pull/11): its `make verify` in a guest, measured peaks, and this host's capacity plan (2026-09-24/25)

**Branch** `pb-09-ze-verify` @ `0b02a54f3d16487da5d5cd43f7636077aa0a9e47`: three commits, **stacked on #10** (base `pb-11p-goproxy`). **Gate:** `make verify` with the deny-list required is GREEN on the clean head (`pr9-make-verify-0b02a54f3d16.log`). The gate first failed at `23d53f5cec1e` on 8 hygiene findings, all the guest path `/home/pomar` (`pr9-make-verify-23d53f5cec1e.log`). The path moved to `/pomar/home` in a new commit, with nothing rewritten. **#11 merges only with #10**, which is held (§35.3 q2).

### 36.1 What it adds

- **Git sources** (r9 §3, "the git bundle goes into PR 9").
  - `attempt start -git` writes a bundle of the requested branch and of `main` from the mirror. It refuses unless the pinned SHA is in the branch's history.
  - In the guest, `git init` then a fetch into `refs/remotes/origin/*`, a detached checkout of the pinned SHA, and a verification. There is no remote and no credential helper (probe: `remotes=0`, `credential_config=0`).
  - **Sizes:** the bundle of `zero-employee` `main` is **11 293 280 B**, against **21 145 600 B** for its tree tar. Fetch plus checkout takes 323–333 ms.
- **Unprivileged jobs.**
  - The command runs as uid/gid 1000 with `HOME=/pomar/home`, registered in `passwd` and `group` if the image lacks it.
  - This was Pomar's own choice, not a job need: running as root made one of `zero-employee`'s tests refuse to run (`organization`: "requires a NONZERO uid").
- **Peaks from the VM service** (r9 §2.1).
  - **Linking:** the manager links each attempt to the one `com.apple.Virtualization.VirtualMachine` process that started within 2 minutes after its helper. It never guesses when two could match (tested), and re-checks the pid's start time before each reading.
  - **Samples, every 2 s:** `phys_footprint_peak` via `footprint(1)` (about 30 ms a reading); CPU time and peak cores; and the data root's largest free-space drop.
- **The guest root filesystem is now 16 GiB.** A1 filled the 2 GiB clone ("no space left on device" in the guest). The sparse base still occupies 919 MB; it was rebuilt in 131 s, and the ledger holds one `replaced: capacity 2147483648 bytes, now 17179869184` removal. The pins comment says why.
- **Class caps are settable on the manager's command line** for measurement. The class stays `measured: false` until the elders accept this plan.

### 36.2 The runs (`pr9-ze-verify-runs.log`, `pr9-runs/`; `zero-employee` `main` @ `259676026202`; module proxy warm)

| Run | Caps | Wall | Result | Memory peak (VM service) | Peak cores | CPU s | Disk peak (host) |
|---|---|---|---|---|---|---|---|
| A1 | 2 vCPU · 1 GiB · 2 GiB rootfs | 46 s | guest ENOSPC | 1 248 854 016 | 2.08 | 84 | 1 161 003 008 |
| A2 | 2 · 1 GiB | 309 s | 74 ok; fail: `authoring`, `cipolicyrelease` (`jq`), `organization` (root), `cipolicymirror` (**killed**) | 1 248 854 016 | 2.63 | 393 | 2 365 874 176 |
| A3 | 2 · 2 GiB | 312 s | 75 ok; `cipolicymirror` passes, so the kill was memory | 2 324 692 992 | 2.06 | 392 | 2 256 961 536 |
| A4 | 2 · 2 GiB · uid 1000 | 312 s | 75 ok; `organization` passes; `seatprofile`: "unknown userid 1000" | 2 323 644 416 | 2.07 | 393 | 2 288 553 984 |
| A5 | 2 · 2 GiB · uid 1000 registered | 314 s | **76 ok; fail `authoring`, `cipolicyrelease`: `jq` only** | 2 323 644 416 | 2.09 | 393 | 2 346 418 176 |
| A6 | the gate's other four steps | – | **`make_exit=0`**: `verify-projects`, `verify-release-fragment` (base `origin/main` from the bundle), `check-test-host-safety`, `verify-no-python` | – | – | – | – |
| A7 | 1 · 2 GiB | 441 s | 76 ok; `jq` only | 2 323 644 416 | 1.09 | 387 | 2 252 845 056 |
| A8 | 2 · 2 GiB, **at #11's head** | 314 s | 76 ok; `jq` only; `uid=1000 home=/pomar/home` | 2 323 644 416 | 2.07 | 393 | 2 316 857 344 |

**What the numbers say:**
- **Memory:** the VM service's `phys_footprint` is the cap plus 150–250 MB, reached in the first seconds and flat after. RSS reads about 2.25 GB at a 1 GiB cap: it double-counts, so it is not used.
  - **The job needs more than 1 GiB** (killed at 1 GiB) **and at most 2 GiB.**
  - Admission counts the cap, so the host really pays about 0.3 GB more per attempt than it counts. The 8 GiB host reserve absorbs that up to about 25 attempts, well above any slot count below. The stream recommends that admission count the cap plus a measured per-VM overhead (0.3 GB here).
- **CPU:** the job saturates its vCPU cap and uses about 390 CPU-seconds either way. 1 vCPU takes 1.4× as long as 2.
- **Disk:** peak free-space drops of 2.25–2.37 GB. The stream proposes the class disk peak be set at **3 GiB**, rounded up from 2.37.
- **The one open job need is `jq`** (§36.4).
- **Not measured:**
  - the Woodpecker time for the same commit, which the stream cannot read (§36.4);
  - several attempts at once: the plan below projects from single runs;
  - a cold module proxy for this job (§34 has a cold figure for a smaller build).

### 36.3 The capacity plan for this MacBook, from measured numbers (r7 §2.4, R-34's formula; never carried to another host)

**Host:** 16 logical CPUs (12 performance, 4 efficiency), 48 GiB, so **14 CPU slots and 40 GiB of memory slots** (reserve 2 CPUs, 8 GiB). The data root shares the system container, so the 85% floor holds: 536.5 GiB used of 901.7 GiB container capacity, leaving **230 GiB** under the floor. Each claim is the disk peak plus 10 GiB; at 3 GiB that is **13 GiB**, so **17** claims fit.

| Class | CPU slots | Memory (cap / host cost) | Disk | **Concurrent** | Wall per job | Jobs per hour (projected) |
|---|---|---|---|---|---|---|
| 2 vCPU · 2 GiB | 14 ÷ 2 = **7** | 40 ÷ 2 = 20 (cost 7 × 2.32 = 16.3 GB) | 17 | **7** (CPU) | 314 s | 80 |
| 1 vCPU · 2 GiB | 14 ÷ 1 = **14** | 20 (cost 14 × 2.32 = 32.5 GB, inside 40) | 17 | **14** (CPU) | 441 s | 114 |

- **R-34's target of ≥ 10 parallel projects is met only by the 1-vCPU class.** It also gives more jobs per hour on this host, at 1.4× the time per job.
- These are **projections from single runs:** 14 guests at once have not been run, and 4 of the 16 logical CPUs are efficiency cores. The stream proposes a concurrency run (7 × 2 vCPU and 14 × 1 vCPU) before any capacity claim, as the next step once the class is chosen.

### 36.4 Questions and needs for the elders and Rod

1. **`jq` in the job image.** `zero-employee`'s tests call `jq` (47 refusals in 2 packages), and the official `golang:1.27.0-bookworm` image lacks it. The shapes, without a pick:
   - (a) a job image that includes `jq`, digest-pinned under the same rules r10 §4a set for `zeoconnect`'s image (an official upstream image; if none carries Go 1.27 and `jq`, that is itself a finding);
   - (b) Pomar derives a job image from the pinned official one plus Debian's `jq` package, fetched through a read-only Debian proxy: a new egress path, and a new capability;
   - (c) `zero-employee` makes the `jq`-dependent tests skip or embed their JSON check, which is that project's decision.
2. **The class:** 1 vCPU · 2 GiB (14 concurrent, meets ≥ 10) or 2 vCPU · 2 GiB (7). The disk peak is 3 GiB either way, the admission memory counts cap plus 0.3 GB, and the host reserve stays 2 CPUs and 8 GiB. The class becomes `measured: true` only on the elders' word.
3. **The Woodpecker comparison (r9, PR 9's clause).** The stream cannot read Woodpecker, which runs on matormini, where nothing is POMAR's. **Rod:** the duration of `zero-employee`'s `make verify` pipeline for commit `259676026202`, read from Woodpecker's UI, would complete the row.
4. Still open from §35.3: runbook 3 (hold), and what lets #10 (and so #9's children, #11) merge.

**Next, needing no approval:** the concurrency run once the class is chosen; the P-C orphan check for VM services (r9 §2.2), which the new link makes possible. **Waiting on Rod:** #9 at `c1d92d27`.


## 37. #9, #10, #11 merged; ruling r11; condition 4.2 held in code; concurrency measured, and the capacity plan corrected (2026-09-25)

### 37.1 Merges

| GitHub PR | Plan | Approved head (= gated head) | Review | Merged | Merge commit |
|---|---|---|---|---|---|
| [#9](https://github.com/zeroemployeeorg/pomar/pull/9) | 7, copy-in | `c1d92d27` | rodriveracom APPROVED at `c1d92d27` | 02:07:36Z | `327b350e` |
| [#10](https://github.com/zeroemployeeorg/pomar/pull/10) | 11′, module proxy | `652646ff` | rodriveracom APPROVED at `652646ff` | 02:08:02Z | `277ef372` |
| [#11](https://github.com/zeroemployeeorg/pomar/pull/11) | 9, `zero-employee` half | `0b02a54f` | rodriveracom APPROVED at `0b02a54f` | 02:11:07Z | `83509d29` |

- **Order:** #10 merged after #9, and at the head its G3 evidence was taken on (`652646ff`). So r11 §4.1's re-run is not needed, and §4.3 holds.
- **Gate:** post-merge `make verify` on `main` @ `83509d29` with the deny-list required is **GREEN** (`main-make-verify-83509d29f4ad.log`), and the local branches are deleted.
- **Plan PRs merged:** 1–7, 8′, A, 11′, and 9's `zero-employee` half.

### 37.2 Ruling r11 ([issuecomment-5825566029](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5825566029); `ruling-r11-as-posted.md`)

- **Runbooks 3 and 4 are withdrawn.** `pomar-ops/opA1-login-zeo.sh` stays as a record and **is never run**; it was never run.
- **Pomar's target identity** is its R-36 role App on `matorclawson`'s forks. That is the steward's work, not this stream's.
- **The interim ends** when pomar's seat moves to that App or pomar's repositories move to forks, whichever comes first.
- **#10 may merge under the wrapper-bounded interim** on three conditions, all met (§37.1, §37.3).
- **Charter rev 3 addendum 4** replaces §3b; addendum 3 is void.
- **The attempt record as R-36i's input** is a P-C design item with stated fields, filed as a design memo before it is built.

### 37.3 r11 §4.2, held in code: only the named test sources run in guests

- `pomar-remote-check` refuses a mirror whose remote is not `rodriveracom/zero-employee` or `rodriveracom/zeoconnect` (`NOT-A-SOURCE`). A negative control with a `pomar` mirror exits 1.
- The hook refuses a `mirror sync` naming any other repository.
- **Tests:** 5 of 5 cases pass (`gh-guard-tests-20260924.txt`, appended). The live hook also refused the stream's own first test command, because its text named non-source syncs. The cases were then run from a file (`pr9-runs/r11-hook-cases.sh`).
- Kit copies are refreshed in `kit-r9/`.

### 37.4 Concurrency, measured (`pr9-concurrency/`; `main` @ `83509d29`; `zero-employee` @ `259676026202`; 2 GiB each; disk peak class 3 GiB)

Starts were 1.2 s apart, and every VM service linked uniquely (no `link` notes). Host memory pressure stayed at 74–92% free with **0 swap-outs** throughout.

| Run | Concurrent | Admission | Per-job wall | CPU s per job | Result | All done |
|---|---|---|---|---|---|---|
| 7 × 2 vCPU | 7 | the 8th **refused** `cpu-slots` (16 > 14) | 352–357 s | 466 | **all 7: 76 ok, `jq` only** | 372 s |
| 14 × 1 vCPU | 14 | the 15th **refused** `cpu-slots` | 610–641 s; two at **1043 and 1067 s** | 494–510 | **8 of 14 had extra failures** | 1067 s |
| 10 × 1 vCPU | 10 | – | 506–530 s | 451–471 | **all 10: 76 ok, `jq` only** | 540 s |

**At 14-way, the extra failures are timing failures caused by contention:**
- `money`: "record p95 1085.75ms exceeds 500ms";
- `service`: "coordinator did not become ready … within 5 s", and a receipt not written in time;
- `standingrecovery`: `fence_lost`;
- two attempts hung in a test until Go's 10-minute timeout (`TestStartupCancellationAndLateReturnCannotOverwriteLaterRun`).

None of these appeared alone, at 7 × 2 vCPU, or at 10 × 1 vCPU. **So a CI result produced at 14-way is not a trustworthy result for this job**, although admission allowed it.

**§36.3's plan is corrected:**
- **The CPU slots were counted wrongly for this host.** 16 logical CPUs minus a 2-CPU reserve gave 14. The clean ceiling measured falls between 10 and 14, matching **12 performance cores minus the 2 reserved = 10**; the 4 efficiency cores do not carry a gate's timing budget.
- **The stream proposes that CPU slots count performance cores only (minus the reserve) on Apple silicon.** On this host that makes 10.

| Class | Slots (P-cores − 2 = 10) | Concurrent, measured clean | Per job under that load | Jobs per hour, measured |
|---|---|---|---|---|
| 2 vCPU · 2 GiB | 10 ÷ 2 = 5 (7 also measured clean) | 7 measured / 5 by the rule | 352–357 s at 7 | ≈ 71 at 7 |
| 1 vCPU · 2 GiB | 10 | **10** | 506–530 s | ≈ 67 |

**R-34's ≥ 10 parallel is met on this MacBook only by the 1-vCPU class under the performance-core slot count,** at about 67 jobs an hour. The 2-vCPU class gives similar throughput with fewer, faster jobs. Memory (10 × 2.32 = 23 GB) and disk (10 × 13 GiB claims = 130 GiB against 230 GiB under the floor) do not bind.

### 37.5 Asks

1. **The elders:** the class (1 vCPU · 2 GiB with 10 slots, or 2 vCPU · 2 GiB), and the slot rule (performance cores − 2 on Apple silicon). Also the earlier proposals: a 3 GiB disk peak, and admission counting the cap + 0.3 GB. The code changes are small (a `hw.perflevel0.logicalcpu` read, and the class figures) and wait for the word, so that no capacity claim precedes it.
2. **The elders:** `jq` (§36.4 q1), unchanged.
3. **Rod:** the Woodpecker duration for `zero-employee` @ `259676026202` (§36.4 q3), unchanged.

**Next, needing no approval:** the P-C design memo for the attempt record as R-36i's input (r11 §6), and the VM-service orphan check (r9 §2.2).


## 38. Woodpecker's time, automated; ruling r12; the class limit confirmed; `zero-employee`'s gate GREEN in a guest — [zeroemployeeorg/pomar#12](https://github.com/zeroemployeeorg/pomar/pull/12) (2026-09-25)

### 38.1 Woodpecker's time is the stream's to get, and now it is automatic

The stream had asked Rod for Woodpecker's duration (§36.4 q3). Rod: "how am i even supposed to know the time for that? … it is your responsibility to provide the necessary scripts to keep track of it and do this automated." He was right; the stream should not have asked.

- **Where the figure lives:** Woodpecker posts commit statuses to GitHub ("Pipeline is running" … "Pipeline was successful"). The stream reads them through `zgh` on the allowed repositories, with no operator act.
- **The kit tools** (copies in `kit-r9/`):
  - `pomar-woodpecker-time OWNER/REPO SHA` prints each Woodpecker pipeline's state, start, end and seconds.
  - `pomar-compare-woodpecker ATTEMPT…` puts a Pomar attempt next to Woodpecker for the same pinned commit: SHA and mirror from the attempt's record, repository from the mirror's remote. It waits for the manager to record the end, fixing a race found on its first use.
- **The figures:** `zero-employee` @ `259676026202` took **390 s** on Woodpecker (green). Its three predecessors took 398, 388 and 385 s.
- **What Woodpecker runs** (`.woodpecker/runtime-go-v1.yml`):
  - `make verify` as `nobody`, with `GOMAXPROCS=2 -p=2`, on a linux/arm64 pool;
  - in a locally built image `sha256:195bad14…` (`pull: false`), which has `jq`;
  - with `RELEASE_BASE=HEAD^1` on `main`.
- **The Pomar figure on the jq base:** **318 s, green**. It uses the same resources, and runs as uid 1000 with `RELEASE_BASE=origin/main`.

### 38.2 Ruling r12 ([issuecomment-5825989118](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5825989118); `ruling-r12-as-posted.md`)

- **The class is (b): 2 vCPU · 2 GiB.**
  - The 1-vCPU class is refused for this job.
  - **The stream's "performance cores − 2" rule is not adopted.** 7 × 2 vCPU and 14 × 1 vCPU placed equal vCPU load, and only the single-vCPU one failed, so the stream's own data falsified its explanation. The elders are right, and the stream withdraws the rule. It stays recorded as an untested hypothesis about efficiency cores.
- **The concurrency rule:** each class has a measured limit per host, the largest N clean twice, enforced as `class-concurrency`. Slots still bind.
- **Accepted as measured:** the 3 GiB disk peak and the cap + 0.3 GB memory count.
- **`jq`:** a derived base built on the host from pinned `.deb`s, with no guest egress.
- **R-34's "ten or more"** applies to the production pool, not the prototype MacBook.
- **The next five items** are not gated on approval to start, but each lands through a PR.

### 38.3 The second 7 × 2 vCPU run: the limit on this MacBook is 7 (`pr9-concurrency/`)

Run 2 (`c2b-*`): all 7 had **76 ok, `jq` only**, identical to run 1. The 8th was refused on `cpu-slots`, everything ended in 370 s, and there were 0 swap-outs. **Two clean runs at 7, so the CI class's limit on this host is 7.** It is set on the host as `manager -class-concurrency 7`. The public code carries no per-host figure.

### 38.4 #12: what it adds (branch `pb-12-class-jq` @ `0fa1cc4b9a2b9e9f21f0993a01094f40fba0779f`, 3 commits; GREEN, `pr12-make-verify-0fa1cc4b9a2b.log`)

- **Pinned packages (`internal/debs`).**

  | Package | Version | sha256 (as Debian's bookworm arm64 `Packages` lists it) |
  |---|---|---|
  | `jq` | 1.6-2.1+deb12u2 | `c232e9407e0f47006dd6077804c1274fd2e4f8be02efc78822db748ed65bea99` |
  | `libjq1` | 1.6-2.1+deb12u2 | `2f5b9f70fd6d954123c3c8d0a1b306fe3703dc88c6362ccbe28713e55e7a730b` |
  | `libonig5` | 6.9.8-1 | `4693ac0f4fc8f2b8b4a7854463a8061a5b0fe7a7c2eb46b9cc21bc4c3adaf1ee` |

  - The URLs are under `https://deb.debian.org/debian/pool/…`; `libc6` is already in the image.
  - These are the charter §8 dependency entries, now pins in `internal/smoke/pins.go`. The index was fetched over HTTPS; its signed `Release` was **not** verified, because the stream has no Debian keyring on the host. The hashes are pinned from then on.
  - **Cache:** a ledgered cache object `debs` at `downloads/debs/`. Each `.deb` is verified on every use, and a tampered file is refused (tested).
- **The derived base.**
  - Keyed by the image digest **and** the set hash, which for this set is `e84c2b1a4e5326a9…`.
  - Built in 138 s; about 920 MB allocated for a 16 GiB image. The old image-only base stays as a separate cache object under the bases budget.
  - Its layers are unpacked with `ContainerizationEXT4`, a product of the pinned package: no new dependency, and `Package.resolved` is unchanged.
- **The class as ruled.**
  - 2 vCPU, 2 GiB, 3 GiB disk peak, and 300 MiB of VM overhead counted; `measured: true`.
  - The per-host limit comes from the command line and is refused as `class-concurrency` (unit-tested). The slots still bind, and with limit 7 and 14 CPU slots they coincide on this host.
- **Manager:** the table is saved only after a VM reading. The first gate on this branch showed the every-poll save stretching a test window.

### 38.5 The gate, GREEN in a guest (`pr12-jq-run.log`)

`jq-1.6` at `/usr/bin/jq`; **`make verify` GREEN (`make_exit=0`), 78 packages ok**, 318 s; peaks as in §36. **`zero-employee`'s whole gate now passes in a Pomar guest** at the pinned commit, with no guest egress beyond the module proxy.

### 38.6 Slips

- **Asking the operator for a figure the stream could read itself** (§38.1). The stream's rule going forward: it reads or measures what it needs, and asks the operator only for acts that are his.
- **The compare script's race** on its first use, fixed as above.
- **#12's first gate flagged a private repository's name in a public code comment.** It was fixed in a new commit, and the hygiene check did its job.

**Next, needing no approval:** the P-C design memo for the attempt record (r11 §6), and the VM-service orphan check (r9 §2.2). **Waiting on Rod:** #12 at `0fa1cc4b`.


## 39. The P-C design memo for the attempt record, and the VM-service orphan check — [zeroemployeeorg/pomar#13](https://github.com/zeroemployeeorg/pomar/pull/13) (2026-09-25)

### 39.1 DESIGN-01, filed (r11 §6)

[`projects/pomar/design/pomar-ci-record-DESIGN-01-attempt-record-for-gold-status.md`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/158ed931/projects/pomar/design/pomar-ci-record-DESIGN-01-attempt-record-for-gold-status.md) @ `158ed931`, status `OPEN`.

- **The question:** how an attempt's result reaches R-36i's status App (key on matormini) so that it posts gold's check only for a real, unaltered result about the batch head's commit.
- **The record:** a write-once `result.json` with r11 §6's fields. It adds `command_sha256` to the green rule, so that a green `make test` cannot satisfy a `make verify` check, and copies the pins into the entry at admission.
- **The approaches:**
  - **A:** an ed25519-signed result, transport-agnostic.
  - **B:** a read-only query endpoint pulled over a forced-command ssh key from matormini.
  - **C:** the status App on the MacBook.
- **The stream's recommendation is A.** It meets R-36i's forgery concern, because a role that can move bytes still cannot forge a signed result. It needs no new inbound access and does not move a gold credential.
- **Not deciding here:**
  - the authorisation of transport from matormini (the ZEO-RT integration SOW);
  - the status App itself (the steward);
  - the key rotation runbook.
- The corpus's design linter is Python and is not run by this stream (R-32e). The form (`design`, `status`, `QUESTION`, three `APPROACHES` with evidence and tradeoff, `NOT DECIDING HERE`) was checked by hand.

### 39.2 The orphan check (r9 §2.2): #13, stacked on #12 (`pb-13-vm-orphans` @ `ba747dec9fae9dac1268807cbcaa073f601294f8`; GREEN, `pr13-make-verify-ba747dec9fae.log`)

- **What counts as what.** A `VirtualMachine` service under the manager's uid is:
  - **linked** if it belongs to a live attempt (pid and start time match);
  - **pending** if it is inside an unlinked live attempt's link window;
  - **orphaned** otherwise.
- **Conservative:** an entry whose start is unreadable keeps every service pending.
- **The sweep:** it runs every 10 s whether or not an attempt is live, and at reconciliation. Each orphan is recorded once (`vm-orphan`), and marked gone when it leaves (`vm-orphan-gone`). The list is at `GET /v1/vm-orphans` and `pomar attempt vm-orphans`.
- **Reported, never signalled.** The sweep has no signalling path: `rodbot` may run other Virtualization users (the `container` CLI is an instrument), and reaping is P-C's to decide.
- **The live induced kill** (`pr13-orphan-live.log`, `pr13-runs/`):
  - attempt `kill-1` was linked to its VM service 0.5 s after start;
  - the helper was then sent SIGKILL;
  - **its VM service was gone within 1 s**, the attempt ended `lost`, and **0 orphans** were reported;
  - there was no false positive while the attempt was live;
  - the data root showed 0 unaccounted, and no VM process was left.
- **This is the second time this was observed** (the first was §30.3 run 4). Per r9 §2.2, P-C's induced-kill tests record it every time.

**Waiting on Rod:** #12 at `0fa1cc4b`, then #13 at `ba747dec`. **Waiting on the elders:** DESIGN-01. **Next, needing no approval:** P-C preparation that doesn't depend on DESIGN-01's answer: the admission change to copy the pins into each entry (DESIGN-01's "either way" item 1), after #12 and #13.


## 40. Ruling r13: DESIGN-01 decided (A), the org linter runs in a guest, the SOWs now pass it, `InRelease` verified, pins recorded (#14), DESIGN-02 filed (2026-09-25)

**Ruling r13:** [issuecomment-5831255944](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5831255944), kept as `ruling-r13-as-posted.md`.
- **DESIGN-01 is decided as A,** the signed result.
- **Precondition:** a signing identity that no actor runs as. Until it exists, signed results are prototype evidence only, and gold's check is not wired to them.
- **The Debian `Release` signature** is verified once, at pin time, in a guest.
- **#12 and #13** are accepted for Rod's approval.
- **The design linter** was allowed one exception command.
- **Next:** four items needing no approval.

### 40.1 The linter: it is Go now, so no Python exception was added

- **The ruling's premise is out of date.** The org's corpus linter is **`zero-employee`'s Go `zeo lint`** (`internal/corpus/lint.go`, `gradeDesign`/`gradeSOW`, read at the mirror's pinned `main`). It is not Python; RULING-227 renamed `sow-lint` to `zeo`. The no-Python hook is therefore **unchanged**. The one-command exception was not needed and was not added.
- **Where it runs:** `zero-employee`'s code runs only in guests (r11 §4.2), so the linter runs in one too.
  - The kit tool `pomar-lint-in-guest ID CORPUS_PATH` builds `zeo` in a guest from the pinned mirror.
  - It passes the document with the corpus's `claude-md/CLAUDE.md` (the canon the linter reads for the doctrine revision) as a gzip tar in the command, and runs `zeo lint --json`.
- **A limit found:** a 190 KB command argument made vminitd's exec stream close ("failed to start process … Stream unexpectedly closed"), while 16 KB and 70 KB worked. The tool refuses payloads over 120 KB.

### 40.2 Self-lint: the stream's SOWs had never been linted, and one failed. Now fixed

**CLAUDE.md §5 makes self-linting a filing gate, and the stream had not done it.** That is a doctrine breach, recorded here as one. The first lint (`lint-sow-03.log`, `lint-sow-02-host-recon-finding.log`) found:

| Document | Before | Fix | After |
|---|---|---|---|
| POMAR-SOW-03 | **FAIL:** ERROR `status-enum` (`IN-PROGRESS`); WARN `lifecycle-enum` (`IMPLEMENTATION`); WARN `requested_by-missing` | `status: PROGRESS`, `lifecycle: HANDOVER`, plus `requested_by`, `done_when`, `restaufwand`; each change noted inline | **PASS, 0 findings** |
| POMAR-SOW-02 | WARN `lifecycle-enum` (`FINDING`); WARN `requested_by-missing` | `lifecycle: RECON`, plus `requested_by`; noted inline | **PASS, 0 findings** |
| DESIGN-01 | – | – | **PASS, 0 findings** (with the canon) |
| DESIGN-02 | – | – | **PASS, 0 findings** |

From now on, every SOW or design change is linted in a guest before it is filed, and the result is kept in evidence.

### 40.3 The Debian `InRelease`, verified in a guest (r13 §3; `inrelease-verify.log`)

- **The host fetched** `dists/bookworm/InRelease` (sha256 `77737fa4…`). The pins' `Packages.xz` (sha256 `2ddb1737…`, 8 689 464 B) was re-fetched and is byte-identical.
- **In a guest** (no source; the pinned image's own tools: `gpgv` 2.2.40 and `debian-archive-keyring` 2023.3+deb12u2), `gpgv` exited **0** with three good signatures:
  - Debian Archive Automatic Signing Key (12/bookworm), primary `B8B8 0B5B 623E AB6A D877 5C45 B7C5 D7D6 3509 47F8`;
  - (13/trixie), `04B5 4C3C DCA7 9751 B16B C6B5 2256 29DF 75B1 88BD`;
  - Debian Stable Release Key (12/bookworm), `4D64 FEC1 19C2 0290 67D6 E791 F8D2 585B 8783 D481`.
- **`InRelease` lists `2ddb1737…  8689464 main/binary-arm64/Packages.xz`,** the index the three `.deb` pins were read from.
- **All three primary fingerprints appear on Debian's published keys page** (`https://ftp-master.debian.org/keys.html`, fetched now).
- **The pins stand.** The kit tool is `pomar-inrelease-in-guest`.

### 40.4 #14: each attempt records its pins (stacked on #13; `pb-14-attempt-pins` @ `24b4cf6476f62a7c115f9c25055b460d5e0905d2`, GREEN, `pr14-make-verify-24b4cf6476f6.log`)

- **At admission,** the entry gains `pins`:
  - the kernel sha256;
  - the `vminit` and image digests, and the arm64 manifest;
  - the package set;
  - `pomar_version` (the VCS revision, `+dirty` if the tree had changes);
  - the helper binary's sha256, read at admission;
  - `command_sha256` (the sha256 of the argv's JSON, checked against an independent `shasum`).
- **The job's home is `/pomar/job`,** and the ready marker lives there. That ends the `Permission denied` line that every job's output carried since #11.
- **At this head,** `zero-employee`'s `make verify` ran **GREEN** in 317 s as uid 1000, with no marker error, and `pomar_version` equal to the clean head.
- **Two gate failures on the branch,** each fixed in a new commit:
  - hygiene flagged `/pomar/home/.pomar-ready`, which matches its `/home/…` rule (renamed to `/pomar/job`);
  - gofmt flagged a test file.

### 40.5 DESIGN-02 filed (r13 §6.4)

[`projects/pomar/design/pomar-signing-identity-DESIGN-02-separate-signing-identity.md`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/pomar/projects/pomar/design/pomar-signing-identity-DESIGN-02-separate-signing-identity.md), status `OPEN`, lint PASS.

**The main point: the key alone is not the boundary.**
- **The exit code** comes from the helper's `status.json`, which `rodbot` can write today.
- **The binaries** are the stream's builds.

**So the boundary puts under a role user `_pomar`:**
- the manager, the helpers, the data root and the key;
- the binaries, installed root-owned by Rod from a reviewed merge commit;
- the stream reaching the manager only through a group-restricted socket, with no write routes.

**The approaches:**
- **A:** the key as a mode-0600 file in `_pomar`'s data root;
- **B:** the key in the Secure Enclave, **UNKNOWN** for an ad-hoc-signed daemon user;
- **C:** signing elsewhere, rejected because integrity still ends at the user that produces the result.

**The stream's recommendation: A now, and B as a P-C test.**

**Waiting on Rod:** #12 at `0fa1cc4b`, #13 at `ba747dec`, #14 at `24b4cf64`, in that order. **Waiting on the elders:** DESIGN-02.


## 41. Closing: #12, #13, #14 merged; ruling r14; handover to POMAR-SOW-04 (2026-09-25)

### 41.1 Merges

| GitHub PR | Approved head (= gated head) | Review | Merged | Merge commit |
|---|---|---|---|---|
| [#12](https://github.com/zeroemployeeorg/pomar/pull/12), class as ruled, per-host limit, jq base | `0fa1cc4b` | rodriveracom APPROVED at `0fa1cc4b` | 12:27:54Z | `3a93110d` |
| [#13](https://github.com/zeroemployeeorg/pomar/pull/13), VM-service orphan check | `ba747dec` | rodriveracom APPROVED at `ba747dec` | 12:28:13Z | `3b41975b` |
| [#14](https://github.com/zeroemployeeorg/pomar/pull/14), pins recorded per attempt | `24b4cf64` | rodriveracom APPROVED at `24b4cf64` | 12:28:31Z | `9ca36631` |

Post-merge, `make verify` on `main` @ `9ca36631` with the deny-list required is **GREEN** (`main-make-verify-9ca36631accb.log`), and the local branches are deleted.

### 41.2 Ruling r14 ([issuecomment-5832235598](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5832235598); `ruling-r14-as-posted.md`)

- **DESIGN-02 is decided as approach A:** a mode-0600 key under the role user `_pomar`. B (the Secure Enclave) is tested in P-C, and C is rejected.
- **Five conditions,** the chief being that everything feeding a result lives under `_pomar`, including the mirrors and every cache. The binaries are installed by Rod from a clean checkout of a reviewed merge commit, and the stream's development manager has no key.
- **r13 §5 is withdrawn,** because the linter is Go.
- **The lint tool must use copy-in,** logging byte counts and sha256.
- **P-C opens as POMAR-SOW-04.**

### 41.3 The lint tool, rebuilt on copy-in (#15), and the four re-lints

- **[#15](https://github.com/zeroemployeeorg/pomar/pull/15)** (`pb-15-inputs` @ `004414cab1ac978d254efdb8d5952f6dfb8519bd`, on `main`, GREEN, `pr15-make-verify-004414cab1ac.log`) adds **input files to a start request.**
  - Each input is sent as bytes with its sha256; the manager never reads a client's path.
  - The manager checks names, count, size and each hash, and records each input in the entry.
  - The helper copies the inputs into the guest at `/pomar/inputs` before the command is released.
- **`pomar-lint-in-guest`** now sends the document and `claude-md/CLAUDE.md` as inputs. It prints each file's byte count and sha256 on the host and in the guest, and fails unless they are equal.
- **The re-lints** (`relint-r14.log`), with the whole file each time:

  | Document | Bytes (host = guest) | sha256 (host = guest) | Result |
  |---|---|---|---|
  | POMAR-SOW-03 | 150 827 | `840453bf…` | PASS, 0 findings |
  | POMAR-SOW-02 | 25 352 | `2277de27…` | PASS, 0 findings |
  | DESIGN-01 | 9 130 | `79154f6c…` | PASS, 0 findings |
  | DESIGN-02 | 8 009 | `9eac72e6…` | PASS, 0 findings |

- **A slip, recorded:** the first batch of re-lints (12:23–12:25Z) ran the **old** tool, because the stream's write of the new one was refused (not read first). Those runs carry no byte counts and are **not** counted; the table above is the second batch.

### 41.4 Handover

- **This SOW closes here.** P-C continues in **POMAR-SOW-04**, which carries:
  - P-B's open items: 11″ (PyPI) and `zeoconnect`'s half of 9, which wait for `zeocore`'s PyPI release; then 10 and 11;
  - #15.
- **Runbook B1** (the VZ-from-daemon test as `_pomar`, r14 §3.1) is prepared and posted from SOW-04 §2.
