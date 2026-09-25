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
resting: HELD   # B1 FINDING (§6) with the elders: the teardown question on _pomar's per-user agents; #15 awaits approval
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
    state: RUN-ONCE-AWAITING-ELDERS-ACCEPTANCE
    commit: none
    check: "FINDING §6: run 20260925T140227Z via issuecomment-5833550584; whoami=_pomar session=System, VZTEST-DONE exit=0, guest uname and interface list; evidence b1-run/"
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

**Superseded by §4:** Rod now pastes the scripts in full from #728. The placed scripts below are kept as history.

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

`POMAR-SOW-04/` holds the placed scripts (`pomar-ops/`, §2), the revised runbook (`runbook-b1/`: both scripts and the comment as posted, §4), and `SHA256SUMS`. The run's logs are added after Rod runs B1.

## 4. The operator's direction on runbooks, and runbook B1 revised (2026-09-25)

**Rod, after B1 was first posted (issuecomment-5832618360):** "you must provide any scripts and heredoc etc that you want me to execute, you should assume that i require a lot of handholding and i will only copy paste what you give me, you can't expect more from me, also you must report this all to the elders".

**What was wrong:** B1 pointed Rod at placed scripts in `/Users/Shared/pomar-ops` that he could not see, one of them run with `sudo`. They were bytes he was asked to trust, and bytes the stream's own user could still change.

**B1 as revised** ([issuecomment-5832724427](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5832724427); the posted text is kept as `runbook-b1/issue-728-comment-5832724427.md`):
- **Every script is in the comment in full.** Rod pastes a quoted heredoc that writes it **into his own home** (`~/pomar-b1`), checks its sha256, and runs it with `sudo`.
- **Paste-safe:**
  - it first switches to `bash --noprofile --norc` with `set +H`, because zsh rewrites pasted URLs and bash history expansion rewrites `!`;
  - there are no tab characters;
  - the heredoc delimiter matches no line.
- **Machine guards:** the iMac line refuses to run on the MacBook, and every MacBook line checks the machine and the account. A refused block writes nothing (tested as `rodbot`, where every line refused).
  - **A second slip:** the first revision had dropped these guards, a safeguard in the stream's own rules since runbook 7c. They were added within minutes, by editing the comment before any step was run.
- **Verification:**
  - the blocks were extracted from the assembled comment, run in a temporary `HOME`, and gave files with the exact sha256;
  - after posting and editing, the same was done from **the comment as GitHub stores it**, with the same result;
  - `bash -n` passed for both scripts, and the daemon plist rendered through `plutil -lint` OK.

| Script | sha256 (tabs expanded, otherwise identical to §2's) |
|---|---|
| `opB1-vztest.sh` | `7e706dfb3d75a15088ffefc98823f5c0eb80507ff117fac6ef6d13a0d274f9e1` |
| `opB1-cleanup.sh` | `002b4b3c06686b98fb6cb74f9437f28ca715a47b403c8bdcd12058f9976ba422` |

**Reported to the elders** in the same comment. The stream's standing rule is rewritten to match: full scripts as guarded heredocs, written into the operator's home, hash-checked, paste-safe, verified from the stored comment. §2's hashes (`488cf4f6…`, `3d46196d…`) are superseded by these.

## 5. B1's paste failed; reposted with no file through a terminal (2026-09-25)

**What happened** (elders' note, issuecomment-5833396726):
- Rod ran steps 1–4 of §4's runbook twice.
- Both times the ~130-line heredoc, pasted into an interactive `bash` over SSH, arrived mangled: lines repeated, cut and spliced.
- **Both times step 4's sha256 check printed `FAILED`, and nothing ran with `sudo`.** The MacBook holds only a corrupted `~/pomar-b1/opB1-vztest.sh`, which the repost overwrites. No `_pomar` exists yet.
- **The fault was in how the runbook was built,** not in the pasting: a remote line editor is not a file transport. The elders' review (issuecomment-5833327938, r15) had cleared the script's contents, and the check held.

**The elders' rule, now binding:** files never travel through a remote terminal. Only single-line commands are pasted. A file goes from the clipboard to a file on the iMac (`pbpaste`), is checked by sha256, copied by `scp`, and checked by sha256 again on the MacBook before it runs.

**B1 as reposted** ([issuecomment-5833550584](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5833550584)): the scripts are **unchanged** (`7e706dfb…`, `002b4b3c…`), each alone in its own code block. Every step is one guarded line.
- **One gap in the elders' plan, closed:** copying a `pbpaste` line to paste it replaces the script on the clipboard. So each iMac line is pasted first and waits up to 5 minutes for clipboard bytes with the posted sha256, which Rod provides with the block's copy button.
  - If they never arrive and the clipboard's first line is the script's shebang, what arrived is sent to `/Users/Shared/zeo-prep/` for diagnosis. Anything else on the clipboard is never sent.
- **`LANG=en_US.UTF-8` on `pbpaste`:** `opB1-vztest.sh` holds one non-ASCII byte sequence, a `§` in a comment.
- **The hash is checked three times:** on the iMac, before `scp`, and on the MacBook on the same line that runs the script with `sudo`.
- **Tested** (`runbook-b1-v3/b1-line-test.sh` and `.log`):
  - all 9 one-line blocks, extracted from the assembled comment, ran under `zsh -f` and `bash` with their **real guards**, using stub `scutil`/`id` for the host and account, a stub `pbpaste`, and recorders for `scp`/`ssh`/`sudo`;
  - each block refuses on the wrong machine and leaves nothing;
  - a wrong clipboard times out and writes nothing;
  - a GitHub-style clipboard with no final newline yields both files with the posted sha256.
- **Checked against GitHub's rendering** (`runbook-b1-v3/prehash.go`, `rendered-blocks-sha256.txt`): each script block's copy-button content (`data-snippet-clipboard-copy-content`) hashes to the posted sha256 once a final newline is added. The stored comment body is byte-identical to the posted file.

**What B1's FINDING must show to pass** (r15 §3.1):
- `VZTEST-DONE exit=0`;
- `whoami=_pomar`;
- the guest's own output. `pomar smoke boot` prints `uname -a`, `/sys/class/net` and `/proc/net/dev` from the guest (`host/Sources/PomarHost/main.swift` at `9ca36631`).

Without the guest's output, the run is **inconclusive**. An entitlement-grep stop is a check failure, not a finding about Virtualization (r15 §3.2). B2's script will sample the VM service's owner while the guest runs.

## 6. FINDING: B1 passes. VZ boots a guest from a LaunchDaemon running as `_pomar` (2026-09-25)

**The run:** Rod ran B1 as reposted in §5 (issuecomment-5833550584).
- On the MacBook, both scripts checked `OK` (`7e706dfb…`, `002b4b3c…`).
- `opB1-vztest.sh` ran under `sudo` from **14:02:27Z to 14:11Z**: about 70 s of Swift build, 295 s from daemon start to guest exit, then teardown.
- Evidence is in `POMAR-SOW-04/b1-run/`: the run log, the daemon's log, the `_pomar` processes after teardown, and the sources of `_pomar`'s groups.

**What r15 §3.1 asks for, all present in the daemon's log:**
- `whoami=_pomar uid=410 session=System`: launchd's **System** session, with no GUI login involved;
- `VZTEST-DONE exit=0`;
- **the guest's own output**:
  - `uname -a`: `Linux vztest-1 6.18.35 #1 SMP … aarch64 GNU/Linux`;
  - `/sys/class/net`: only `lo`, as expected for the smoke boot, which configures no interfaces (`interfaces_configured=0`);
  - `/proc/net/dev`, with `lo` at zero traffic.
- **Every pin matched**, fetched afresh as `_pomar`:
  - the kernel: `fb2cfb79…`, from the 696 MB kata 3.32.0 tarball `8736c054…`;
  - `vminit` 0.45.0: `aa6ab59d…`;
  - the image `golang:1.27.0-bookworm`: `ded31c68…`.
- **Boot to first output:** 428 ms. The pull took 170 s and the rootfs 125 s.
- **The binaries** were built from a clean clone at `9ca36631` and installed as `root:wheel` 0755. The helper was signed with the Virtualization entitlement and checked.
  - `pomar`: `1ec28a72…`
  - `pomar-host`: `a228c190…`
- **Answer to r14 §3.1:** Virtualization does **not** refuse a daemon user without a GUI session. **No fallback is needed.** DESIGN-02 approach A stands as ruled.

**The role user:** `_pomar` was created with uid/gid 410 and is not in `admin`. `id` also lists groups the script never granted. `pomar-group-sources.txt` shows where each comes from:

| Group | Why `_pomar` is in it |
|---|---|
| `everyone`, `localaccounts` | implicit for every local account |
| `com.apple.sharepoint.group.1–4` | the Public Folder sharing groups; each nests `everyone` (`rodbot` shows the same four) |
| `_lpoperator` (Print Operator) | nests `localaccounts` |

None of these is an admin or a write grant on Pomar's data. r14 condition 1 holds. **Before the permanent daemon, the stream will propose** whether `_pomar` should leave the sharepoint groups; each one grants read on that user's Public folder.

**A readback failure, and a defect in the script:**
- **The teardown worked:** it removed everything it made, and the readback confirmed no daemon, no plist, no test directories and no installed binaries.
- **The readback then printed `FAIL  5 processes run as _pomar`**, but the script ended with `failed=0`. **This is a defect:** the process check prints `FAIL` without setting `FAILED`. Future runbooks count every readback `FAIL`, and B2's script will carry that fix.
- **What the five processes are:** macOS's per-user agents, which launchd starts in uid 410's domain once a process runs as that user. They are `distnoted agent`, `lsd`, `trustd --agent`, `secd` and `containermanagerd --runmode=agent`. They were still alive about 5 minutes after teardown.
- **These are Apple's own processes, not Pomar's.** They hold no Pomar data and serve only uid 410.
- **The permanent daemon will run as `_pomar`, so they will be there by design.** `secd`, the keychain daemon, being available in this System-session context bears directly on B2.
- **Nothing was done about them.** Clearing them needs root (`launchctl bootout user/410`, or a reboot), which is a `sudo` act. So it goes to the elders first, not to Rod.

**The elders are asked to accept B1** and to rule on one point: whether the teardown's "nothing but `_pomar`" readback should expect these per-user agents, or whether Rod is asked to clear them. **Next, per r14 §3.2:** B2, the Secure Enclave test as `_pomar`, delivered in §5's form, with the counting fix and a sample of the VM service's owner while the guest runs (r15 §3.1).
