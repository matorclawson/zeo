---
sow: pomar
n: 4
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
resting: HELD   # runbook B1 (the VZ-from-daemon test as _pomar) with Rod; #15 awaits approval
title: "POMAR P-C: the permanent daemon under a signing identity no actor runs as"
authority: "POMAR-SOW-01 rev 3 (P-C), as ruled by the elders in r14 (DESIGN-02 approach A) and r6 §1, §3"
charter: "POMAR-SOW-01 rev 3 as posted on #728 (issuecomment-5807472116), with addendum 4 (§3b)"
requested_by: "elders' ruling r14 §3 (issuecomment-5832235598): P-C opens as POMAR-SOW-04"
done_when: "the manager runs as the LaunchDaemon under _pomar from root-owned binaries built from a reviewed merge commit, with the data root, mirrors, caches and signing key under _pomar; the stream reaches it only through the group socket with no write routes; the reboot test on macOS 27 passes with no login; P-B's carried items are merged or re-ruled"
restaufwand: "B1 (VZ from a daemon as _pomar), B2 (Secure Enclave), the data-root migration under _pomar, the binary-install runbook, the permanent daemon, the reboot test; carried from P-B: #15, 11″ and zeoconnect's half of 9 (wait on zeocore on PyPI), 10, 11"
ledger:
  - claim: "#15: input files sent with an attempt, copied into its guest as files (r14 §1)"
    state: PR-OPEN-AWAITING-APPROVAL
    commit: "head 004414cab1ac978d254efdb8d5952f6dfb8519bd"
    check: "zeroemployeeorg/pomar#15; POMAR-SOW-03 evidence pr15-make-verify-004414cab1ac.log GREEN; relint-r14.log"
  - claim: "B1: VZ boots a guest from a LaunchDaemon running as _pomar (r14 §3.1)"
    state: RUNBOOK-POSTED
    commit: none
    check: "pomar-ops/opB1-vztest.sh sha256 488cf4f6…; result filed as a FINDING in this SOW"
  - claim: "B2, the data-root migration, the install runbook, the permanent daemon, the reboot test (r14 §3.2–§3.4)"
    state: PLANNED
    commit: none
    check: "after B1's finding"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Resting:** `HELD` (§2)

# POMAR-SOW-04 — P-C: the permanent daemon under a signing identity no actor runs as

## 1. Where P-C starts

**From P-B** (POMAR-SOW-03, closed at §41): `zero-employee`'s `make verify` runs GREEN in a Pomar guest (318 s, against Woodpecker's 390 s). It runs:
- at the ruled class (2 vCPU · 2 GiB; limit 7 on the MacBook);
- on a base carrying the pinned `jq` packages, whose Debian `InRelease` signature was verified in a guest;
- with the module proxy as the only egress, as uid 1000, from a git bundle pinned by SHA.

Each attempt records the pins it ran with (#14). The VM-service orphan check reports and never signals (#13).

**The rulings P-C works under:**
- **r13:** DESIGN-01 approach A, the signed result, with gold's check not wired until a signing identity exists.
- **r14:** DESIGN-02 approach A, under five conditions:
  1. `_pomar` is a hidden system user with no password or login shell;
  2. everything that feeds a result lives under `_pomar`, including the mirrors and caches;
  3. the binaries are built and installed by Rod from a clean checkout of a reviewed merge commit;
  4. the stream reaches the manager only through a group socket with no write routes, and its development manager has no key;
  5. the key is generated on the MacBook and never copied.

**The order (r14 §3):**
1. **B1:** the VZ-from-daemon test as `_pomar`.
2. **B2:** the Secure Enclave test in the same context.
3. The data root, mirrors and caches moved under `_pomar`, with a ledgered migration.
4. The binary-install runbook, the permanent daemon, and the reboot test on macOS 27 with no login.

**Carried from P-B:**
- #15 (inputs);
- 11″ (PyPI) and `zeoconnect`'s half of 9, which wait for `zeocore`'s reviewed PyPI release (r10 §4c);
- 10 and 11.

## 2. Runbook B1: the VZ-from-daemon test as `_pomar` (for Rod)

**Placed scripts** (owner `rodbot`, mode 0644, run by hash):

| Script | sha256 |
|---|---|
| `pomar-ops/opB1-vztest.sh` | `488cf4f6aeb3d2ff7699fad1c11a0322e3389f4797d4115130d0daef5c6cf25e` |
| `pomar-ops/opB1-cleanup.sh` | `3d46196dd504f243607bdc5dfe471cf3774796d6909feb8399a12134a0a552f9` |

**What `opB1-vztest.sh` does, run with `sudo` by Rod:**
1. **Creates `_pomar` if it is absent:** the first free uid/gid from 410, shell `/usr/bin/false`, home `/var/empty`, hidden, password `*`, not an admin. An existing `_pomar` is left unchanged.
2. **Clones the public repository afresh** into `/private/var/tmp/pomar-build-<ts>` and checks out **`9ca36631`**, `main` after #14 with `make verify` GREEN. It checks that the tree is clean at that SHA.
3. **Builds and installs:** it builds `pomar` (Go, `GOTOOLCHAIN=local`) and `pomar-host` (Swift), signs `pomar-host` with the Virtualization entitlement, checks it, installs both into `/usr/local/libexec/pomar/` as `root:wheel 0755`, and logs their sha256.
4. **Runs the test daemon:** it creates a transient data root `/private/var/pomar-vztest` and home `/private/var/pomar-vztest-home`, both `_pomar` 0700. It loads the LaunchDaemon `org.zeroemployee.pomar.vztest` with `UserName=_pomar`, which initialises the data root, fetches the pinned kernel, and boots one smoke guest (`vztest-1`). It waits up to 25 minutes for `VZTEST-DONE`.
5. **Always tears down (trap):** it boots the daemon out, removes the plist, copies the daemon's log to `/Users/Shared/zeo-prep/`, and removes the test data, the build and the installed binaries. It keeps `_pomar`, then reads back that no daemon, plist, test directory or `_pomar` process is left.

**Nothing is permanent except `_pomar`.** The binaries are test-only here; the permanent install is the later runbook (r14 §3.4).

**The steps are in the #728 comment for this section,** as copy-paste blocks with the expected outputs, the fallbacks and the revert.

**What the stream reads back afterwards, from `/Users/Shared/zeo-prep/`** (no operator paste needed):
- the run log;
- the daemon's log: `whoami=_pomar`, the launchd session type, the fetch and boot lines, and `VZTEST-DONE exit=0`, or the refusal;
- the readback lines.

The result is filed here as a **FINDING** before anything permanent is built. **If Virtualization refuses under a daemon user with no GUI session, that finding decides the fallback, with no option pre-selected** (r14 §3.1).

## 3. Evidence

`POMAR-SOW-04/` holds the placed scripts and their checksums. The run's logs are added after Rod runs B1.
