---
sow: pomar
n: 8
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Codex development-seat recovery and the bounded guest toolchain check"
requested_by: "operator directive 2026-10-03"
supersedes: POMAR-SOW-07-council-rulings-ci-handoff-and-npm-proof.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/pomar
branch: pc-node-full
records_branch: records/pomar
last_host: ENG-UK-0006
last_head_sow_repo: a02a7a483becd43301c18ad85ffc040ef20ff574
last_head_work_repo: f592f549a42b93d8b97b5c402016eabf8017300f
issue_first: true
execution_model: AGENT
owner: Codex as rodbot on ENG-UK-0006
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Native acceptance awaits ZEO-RT's published named-source fixture; permanent-service clearance awaits substantive review in org issue 764. Bounded recovery and toolchain qualification are complete."
next_three_acts:
  - "git -C /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/pomar status --short; recheck the recorded development-manager PID and owner before another attempt"
  - "/Users/rodbot/zeo/bin/zgh api repos/rodriveracom/zero-employee/contents/testdata; locate ZEO-RT's published native fixture and its reviewed exact commit before attempting acceptance"
  - "/Users/rodbot/zeo/bin/zgh issue view 764 --repo rodriveracom/org-zeroemployeeorg; obtain substantive review of the three full files before v11, CI-1 v5, CI-4 v4 and publication"
ledger:
  - claim: "Complete private preservation and independent continuation checkout"
    state: RECOVERED
    commit: "pomar@f592f549a42b93d8b97b5c402016eabf8017300f"
    check: "HANDOVER.txt; sealed verification.json: 19,282 files and seven symlinks verified, primary and auxiliary Git object closures pass fsck, dirty-file coverage checked against stable originals"
  - claim: "Compiler, make, guest Python version and matching local Node headers"
    state: PASSED
    commit: "pomar@f592f549a42b93d8b97b5c402016eabf8017300f"
    check: "codex-toolchain-20261003-v2 exited 0 at 13:04:52 UTC; make compiled C and C++20, both binaries ran, compiled Node 24.21.0 / ABI 137 equals runtime; result-bound log sha256 337c25d056f57c3f823b6dc387790bd5d2301b2c116235fab856d3df8d2bd0c6"
  - claim: "Native-addon acceptance"
    state: HELD
    commit: none
    check: "Fixture publication by ZEO-RT remains outstanding; no npm lifecycle install, addon load or database operation is claimed"
  - claim: "Permanent service upgrade and first real CI publication"
    state: HELD
    commit: none
    check: "Substantive review -> opP v11 at 72f4b4fe -> CI-1 v5 -> CI-4 v4 -> first real publication; no permanent-service action in this continuation"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-08: recovered Codex seat and guest toolchain qualification

This is a new recovery-time continuation, authored by Codex as rodbot on
ENG-UK-0006. It does not reconstruct a contemporaneous SOW-07 section 69.
SOW-07 and all preceding records retain their original bytes and timestamps.
ZEO-LEDGER owns integration; this recovered records branch is not pushed or
merged. The operator's phase-one restrictions remain in force outside the
subsequently authorized bounded development continuation.

## 1. What the predecessor was doing

The interrupted Claude session was `2185ac6b-7050-45f6-bd53-77f42fb7d72d`,
launched by `zclaude pomar ~/zeo/code/pomar matorclawson --continue` in tmux
`pomar`. Its final work followed the council's October 3 native-addon request,
alongside the held permanent-CI sequence.

These timestamps are **predecessor evidence**, recovered from original local
records and the transcript, not observations made during recovery:

- 02:36:01 UTC: commit `f592f549a42b93d8b97b5c402016eabf8017300f` pins
  `node24-full`, official Node 24.21.0 full Bookworm, arm64 manifest
  `sha256:91882e0e5959240d4413fc42c180022bbdd09c5491e00e75faa6c100d8d7751b`.
  The predecessor's `make verify` was GREEN on this committed tree.
- 02:38:28 UTC: the development manager was deliberately stopped after
  admission exclusion and a terminal-attempt check, before changing its image.
- 02:43:22 UTC: the new base build completed with exit 0.
- 02:43:23 UTC: the connection hit its usage limit. Guest compiler/make/header
  qualification and native-fixture acceptance had not been completed.

The original source remains clean on `pc-node-full` at `f592f549`; original
`main` and its cached remote tracking head are `2fee1f08`. The linked
`wt-main-verify` worktree is clean and detached at `968e3831`. The original
records checkout is clean at `a02a7a48`, with no unpublished tracked changes.
The work commit remains unpublished. Two dropped stash objects were preserved;
one complete stash patch matches already published `fcdffb76`. There is no
active stash to restore. Full inventories are in `HANDOVER.txt`.

## 2. Preservation and ownership

The private backup is
`/Users/rodbot/zeo/code/pomar-recovery-20261003/backup-20261003T1232Z`.
The snapshot ran 12:35:22–12:35:38 UTC; the stable-original comparison completed
at 12:41:26 UTC. It retains full Git objects, refs, reflogs, indexes, worktree
metadata, dirty/untracked coverage, conversation evidence and unfinished local
records. Primary and auxiliary object closures pass `git fsck`; 19,282 files
and seven symlinks were verified. The supplemental public certificate is
separately sealed. Credentials and reproducible guest images/build caches were
excluded. The sealed backup has not been modified during continuation.

Independent source, records and linked-worktree copies are under
`/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/`. Their Git objects
are independent; linked metadata is repaired in these copies only. Push URLs
remain disabled. New build/temp output is under `continuation/tmp`, using the
MacBook's existing storage conventions, not assumed matormini volume paths.

The **recovery observations** at 13:00:47 UTC and the subsequent saved recheck
found no Claude, zclaude, tmux, development manager or writing helper. The
development lock had no holder; the owner socket was absent. Its 107 records
were terminal: 106 exited and one historical lost attempt. No predecessor
release action was needed before Codex took development ownership.

The permanent `_pomar` LaunchDaemon remains distinct, PID 601, installed at
`968e3831`; its read-only inspection found no live workloads or VM orphans.
No account, group, permission, permanent socket, installed binary, signing key,
launchd service or runtime actor was changed. CI was not activated. rodbot,
the proposed `zeo-ci` build account and the administrator remain separate.

## 3. Bounded development continuation

The operator's adviser-directed continuation permitted rechecking ownership,
recording the recovered state, and checking the guest toolchain. The initial
record is `recovery-20261003/recovered-state.txt`, written before these checks.

The preserved Go binary's build information identifies clean commit `f592f549`
and Go 1.27.0. It, the signed Swift helper and the static guest shim were copied
under the continuation's temporary directory. Their hashes are recorded;
the copied helper's signature and virtualization entitlement were verified.
The original source checkout was neither rebuilt nor modified.

A new rodbot development manager used the intended `~/zeo/pomar-data` root and
mode-0600 owner socket `manager/manager.sock`. It selected `node24-full`,
unsigned prototype results, and no group control socket or result signer.
One guest ran at a time, within the existing host budget of 14 vCPU / 40 GiB.
The API inherits the existing `ci` caps and measured flag; this single probe
does **not** qualify the new image's concurrency or capacity.

The API refused the initial input-only request because inputs require a source;
no attempt was admitted. The probes therefore used the previously approved
named source `zero-employee` at
`c8623fd048d5b93b0d73eca9e9666adbed3157ee`, reachable from the existing local
mirror's `main`. The source was read-only. No mirror or source fetch was needed.

The first admitted probe, `codex-toolchain-20261003-1312`, exited 2: my probe
used C++17, while the installed V8 headers explicitly require C++20 or later.
The original script, failure log and result remain preserved. A separately
named v2 script changed only that compiler standard.

`codex-toolchain-20261003-v2` ran 13:04:50–13:04:52 UTC and exited 0:

| Component | Actual guest observation |
|---|---|
| Guest architecture / job user | Linux arm64; uid/gid 1000, node |
| Node / npm | 24.21.0 / 11.19.0 |
| C / C++ compiler | Debian GCC/G++ 12.2.0-14+deb12u1 |
| Make | GNU Make 4.3; Debian package 4.3-4.1 |
| Python | 3.11.2; Debian package 3.11.2-1+b1 |
| Headers | `/usr/local/include/node`; compiled version 24.21.0 and ABI 137 match runtime |
| Behavioral check | Make builds C and C++20 programs; both execute; header/runtime equality succeeds |
| Network | Only loopback was exposed; the script makes no downloads |

The result-bound successful output log has SHA256
`337c25d056f57c3f823b6dc387790bd5d2301b2c116235fab856d3df8d2bd0c6`.
It is unsigned development evidence. It is not a permanent-daemon check or
native-addon acceptance result. The script did not install locked dependencies,
enable fixture lifecycle scripts, load an addon or perform a database operation.

After both attempts ended, live count and VM-orphan count were zero. Only the
newly created Codex-owned Node manager was stopped. A Codex-owned development
manager then selected the existing Go CI image, with the previous development
class's concurrency 7, to perform the required Go guest document lint.
Its binary/helper/shim paths point into this recovery workspace. Its PID and
log are in `continuation/tmp/continuation-20261003/`; no old Claude is relaunched.

## 4. Exact Python authority and remaining acceptance

Charter rev3's R-32e language says: **“No Python anywhere.”** The later binding
council ruling r25, [#728 comment 5843279196](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5843279196),
section 2.2(5), expressly limits the rule to what Pomar is built from and what
the stream runs on the host. It treats Python inside a guest running another
project's pinned code as that project's workload. The exact full ruling was
read back and preserved as `recovery-20261003/r25-readback.json`. Thus there is
no express guest prohibition requiring interpretation away. This continuation
writes no Python and executes no Python on the host.

ZEO-RT retains the native fixture and its commands. Its previously reported
local fixture uses better-sqlite3 12.11.1 and 38 SHA512-locked tarballs; its
publication is still required before acceptance. Pomar must then record the
approved named source and exact commit, locked dependencies, enabled lifecycle
scripts, compilation with matching local headers and no external downloads,
successful addon loading, the database operation, and Python/toolchain versions.
The successful Node base build alone satisfies none of those acceptance checks.

## 5. Full review files, council and permanent hold

[Private council ticket 764](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764)
contains the full recovery handover and council questions. The three review
files were posted as full literal bytes in comments, reconstructed and verified
against the originals. Direct full-file copies now also exist in
`/Users/rodbot/zeo/code/pomar-recovery-20261003/council-attachments/` so the
operator can provide the actual files to the external adviser:

| File | Bytes | SHA256 |
|---|---:|---|
| review-packet-20261002.md | 132084 | 6c104ba8a70350182ffadaedd1e444ce4773f3d7239f19317d911f4ad155886c |
| zci1-account-v5.sh | 10597 | ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64 |
| gateway-packet-20261002.md | 35163 | fb4b3c1903c1467274e132e9fe0be96e97ca3014aa0a89f89302578cd5d698b7 |

These files are review material, not run authorization. The separate gateway
packet's latest version remains authoritative over older embedded material.
Permanent sequence stays **substantive review -> v11 targeting 72f4b4fe ->
CI-1 v5 -> CI-4 v4 -> first real publication**. Recovery and prototype checks
provide no permanent-service clearance.

## 6. Handoff and boundaries

Resume in the recovered checkout, retaining originals and backup. Recheck the
current owner and processes before submitting another development attempt.
No new wake mechanism is needed for the next bounded check. Any future checker
must recognize Codex's ownership and continuation checkout and must never
relaunch Claude on the original tree. Per-host capacity and account separation
remain as planned; ZEO-RT's independent matormini recovery is not taken over.

Existing October 6–7 or 8–9 estimates remain historical conditional forecasts.
Review and actual host results must support any new forecast. The October 11
bridge decision stays with the operator; recovery does not restore old delivery
confidence.

Linux rendering qualification is permitted only for DuckTyper's intended Pomar
environment and its stated prerequisites. No production rendering migration was
performed. A standalone product and first-class Claude Code/Codex support remain
strategic advice. Recovering this host development seat does not demonstrate
Codex running inside a Pomar guest.

**Channel audit:** all decisions/ruling-requests this session are filed in this
continuation: yes. Local filing and ticket evidence are submitted for
ZEO-LEDGER integration; no push or merge is performed under recovery authority.
