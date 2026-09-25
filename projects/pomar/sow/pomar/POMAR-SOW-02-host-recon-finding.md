---
sow: pomar
n: 2
rev: 1
created: 2026-09-23
updated: 2026-09-25
schema_rev: 17
genre: sow
project: pomar
status: FINDING
lifecycle: RECON   # was FINDING, not in the linter's lifecycle enum; corrected 2026-09-25 (SOW-03 §40)
resting: REVIEWED   # elders review r1 on #728 (issuecomment-5801655368); P-B continues in POMAR-SOW-03
requested_by: "operator Rod, 2026-09-23: the POMAR first message (pomar-first-message-v1) and the charter POMAR-SOW-01"
title: "POMAR P-A host recon: MacBook Pro readbacks, P-0 state, proposed pins, operator commands, P-B plan"
authority: "POMAR-SOW-01 rev 2 §5 (charter not yet landed; cited by file name and sha256 per R-32b)"
charter: "POMAR-SOW-01-prototype-charter-rev2-2026-09-23.md sha256 9b0e91066176e5e5d751af93e458f82a3a5cd2234670262d33bc7e2e1a9f72fa"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Users/rodbot/zeo/code/org-pomar
work_repo: zeroemployeeorg/pomar             # PUBLIC; operator correction of 2026-09-23, see §0
work_worktree: /Users/rodbot/zeo/code/pomar
branch: main
records_branch: records/pomar
records_path: projects/pomar/sow/pomar/
evidence_path: projects/pomar/evidence/pomar/POMAR-SOW-02/
tracking_issue: "rodriveracom/org-zeroemployeeorg#728 (the elders read and advise there; every SOW is mirrored to it)"
last_host: ENG-UK-0006
last_head_sow_repo: ae2f9108a472ee190606270b075850ccdedea4ed   # base of this commit
last_head_work_repo: 42a887d3c92c339d04dfb606e780eb6b0aa5fd61
ledger:
  - claim: P-0 host prepared, and the reboot procedure proven
    state: RUN-ONCE-AWAITING-ELDERS-ACCEPTANCE
    commit: none
    check: "power, SSH, update policy and rodbot account per the operator's logs (p0-setup-log-excerpt.txt); reboot test run 2026-09-24 by runbook 2 block 7, with FileVault unlocked over SSH ≈69 s after the reboot command and the rodbot GUI login not applicable (no password): POMAR-SOW-03 §22; MDM risk now concrete (macOS 27 offered, §22 finding 2)"
  - claim: P-A host recon
    state: DONE-PENDING-REVIEW
    commit: this commit
    check: "every §5 item below with a retained readback in the evidence directory; one item (rodbot ~/.ssh) UNKNOWN because the read was denied (§1.7)"
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `FINDING` · **Resting:** `REVIEWED`. The elders accepted this recon on #728 (review r1, issuecomment-5801655368). P-B continues in POMAR-SOW-03.

# POMAR-SOW-02: P-A host recon

All evidence files named below are in `projects/pomar/evidence/pomar/POMAR-SOW-02/`, and are covered by `SHA256SUMS`. Each `readback-*.txt` starts with the exact command and the UTC time it ran. Two IP addresses in `readback-15-session.txt` are redacted, and nothing else is.

## 0. Operator correction recorded (2026-09-23)

In the launch message, Rod corrected the work repo:

- **The work repo is `zeroemployeeorg/pomar`, and it is PUBLIC.** It is not `rodriveracom/pomar`, which is what charter rev 2's frontmatter and §3 name, and what the first message and `pomar-rodbot-setup-v1.sh` assume. A live readback confirms it: `readback-14-gh.txt:6` gives `"zeroemployeeorg/pomar","viewerPermission":"WRITE","visibility":"PUBLIC"`. The work checkout's origin is that repo (`readback-18-checkouts.txt:5`).
- **Nothing private goes into it:** no host names, IP addresses, account names, keys, internal paths or records.
- **Records stay in the org repo on `records/pomar`.** That repo is private (`readback-14-gh.txt:7`).

How the stream applies the correction:

- Every rule the charter and the first message state for `rodriveracom/pomar` applies to `zeroemployeeorg/pomar`. That includes merges only after Rod approves the exact head, with `make verify` passing on this Mac and its log kept as evidence in the SOW.
- `zero-employee` is a private repo (`readback-21-zero-employee.txt:3`). Its name, its commit SHAs, its paths and its job output therefore never enter the public repo:
  - attempt specs that name it live outside the repo, under the data root or a local config directory;
  - the public repo's test fixtures are synthetic.
- The public repo gets a hygiene gate inside `make verify` (P-B PR 1) that fails on host names, IP literals, home-directory paths, account names and private repo names in tracked files.
- `.claude/settings.local.json` in the work checkout is untracked. `.git/info/exclude:7` excludes it, and PR 1 also adds `.claude/` to `.gitignore`.
- Commits carry the seat's public GitHub noreply identity. That identity is already public, and nothing else about the seat goes in.
- **Drift for the elders:** charter rev 2 (frontmatter `work_repo` and §3 "Merges in `rodriveracom/pomar`", where the repo is described as private) and the kit's `pomar-rodbot-setup-v1.sh` (TODO at `p0-setup-log-excerpt.txt:316`) still name `rodriveracom/pomar`. They should be corrected in the next charter revision and kit version. The stream does not edit either.

## 1. Readbacks (charter §5)

### 1.1 Host

| Item | Value | Evidence |
|---|---|---|
| macOS | 26.4 (25E246) | `readback-01-sw_vers.txt:4-5` |
| arch | arm64, kernel 25.4.0 | `readback-02-uname.txt:3-4` |
| CPU / RAM | Apple M4 Max, 16 cores, 51539607552 B (48 GiB) | `readback-03-sysctl.txt:3-5` |
| LocalHostName / ComputerName / hostname | `ENG-UK-0006` (not renamed; `pomar-mbp` was optional and not applied) | `readback-04-hostnames.txt:3-5` |
| `id` | uid 503 `rodbot`, gid staff; **not** in admin; in `com.apple.access_ssh` | `readback-05-id.txt:3-4` |
| last boot | 2026-09-23 03:16:31 local, which is **before** P-0 (the operator's check ran at 18:14:56Z) | `readback-16-boot.txt:3`, `p0-setup-log-excerpt.txt:187` |
| session | started over SSH (Tailscale); no TTY | `readback-15-session.txt` |

### 1.2 P-0 state (operator logs re-read against live state)

Source logs: `/Users/Shared/zeo-prep/*.log` and the rodbot setup log. Their sha256 values are at `p0-setup-log-excerpt.txt:6-13`, and the excerpt holds their status lines. The comparison below is a report only; the stream fixed nothing.

| P-0 item (charter §4) | Operator log says | Live readback | Match |
|---|---|---|---|
| rodbot, Standard | created, standard (`p0-…:265`) | not admin (`readback-05-id.txt:4`) | ✅ |
| never sleep on AC / lid closed | `pmset -c`, `disablesleep 1` OK | AC `sleep 0`, `disksleep 0`, `SleepDisabled 1` (`readback-06-pmset.txt:29,31,35`) | ✅ on AC. On battery `sleep 1` (`:14`), so the machine must stay on AC. |
| restart after power loss | `pmset autorestart 1` OK (`p0-…:32`) | the key is not shown by `pmset -g` (`readback-24-extra.txt:23`) | **UNKNOWN**: the setting may not be supported on this MacBook |
| Remote Login | `setremotelogin on` OK | `*.22 LISTEN` tcp4 and tcp6 (`readback-07-port22.txt:3-4`) | ✅ |
| Screen Sharing (for the rodbot login after a reboot) | "Screen Sharing on" (`p0-…:268`) | `*.5900 LISTEN` (`readback-24-extra.txt:3-4`) | ✅ |
| no automatic macOS upgrades | `AutomaticallyInstallMacOSUpdates=0` (`p0-…:39`) | `=0` (`readback-08-swupdate.txt:7`); App Store `AutoUpdate=0` (`:88`) | ✅ locally. **The MDM overrides this; see §2.3.** |
| security data updates stay on | kept | `ConfigDataInstall=1`, `CriticalUpdateInstall=1` (`:8-9`) | ✅ |
| (not in P-0) automatic download | — | `AutomaticDownload=1` (`:6`); updates are downloaded but not installed | note |
| operator's iMac key authorized for rodbot | two keys were appended to **rodbot** across two runs: `SHA256:G/GAj+8L…z0U rodrivera@rodimac.local` (`p0-…:81`) and `SHA256:JAZpLUqi…nE`, **no comment** (`p0-…:125`) | UNKNOWN: the live read was denied (§1.7) | **mismatch with §3b** ("the operator's own key only"): a second key of unnamed purpose |
| wired Ethernet | default route on a USB 2.5G LAN adapter (in the operator's check log; network detail left out of the evidence) | — | ✅ per the log |
| DHCP reservation | not recorded | — | **UNKNOWN** |
| rodbot setup script | `RESULT NOT-READY items=2` (`p0-…:320`): (1) the login keychain could not be created (`p0-…:324`); (2) the TODO for `rodriveracom/pomar` (`p0-…:316`) | (1) `login.keychain-db` now exists (`readback-14-gh.txt:9`); (2) the work checkout exists on `zeroemployeeorg/pomar` (`readback-18-checkouts.txt:4-7`) | both resolved by later operator acts; the script was not re-run, and there is no second log |
| **reboot test (§4.4)** | not run | boot time precedes P-0 (`readback-16-boot.txt:3`) | **NOT DONE.** No result is recorded. |

### 1.3 Toolchains

| Tool | Readback | Evidence |
|---|---|---|
| Xcode | **absent**: only the Command Line Tools at `/Library/Developer/CommandLineTools` | `readback-09-toolchains.txt:3-4` |
| Swift | 6.2.1 (swiftlang-6.2.1.4.8), target arm64-apple-macosx26.0, from the CLT | `readback-09-toolchains.txt:5-6` |
| Go | go1.27.0 darwin/arm64, Homebrew (`go 1.27.0`) | `readback-09-toolchains.txt:7`, `readback-24-extra.txt:25` |
| `container` CLI | **absent** | `readback-09-toolchains.txt:10` |
| gh | 2.96.0 | `readback-14-gh.txt:4` |
| pending CLT updates | CLT 26.5 and CLT 26.6 are offered, not installed | `readback-08-swupdate.txt:67,79` |

### 1.4 Disk

`/System/Volumes/Data`: 926 GiB, 519 GiB used, 366 GiB available, **59%**, below the 85% refusal line. `~/zeo` uses 967 MiB. The data root `~/zeo/pomar-data` exists, is mode 700, and is empty. Evidence: `readback-10-disk.txt:4,7,13` and `readback-24-extra.txt:18-21`.

### 1.5 Security

- FileVault is on (`readback-11-security.txt:3`).
- The application firewall is enabled, with stealth mode on and block-all off. Built-in and downloaded signed software are both auto-allowed (`readback-11-security.txt:4-8`).
- What the firewall means for guest-to-host connections to the mirror and proxy is decided in P-B (PR 10), as the charter directs.

### 1.6 Virtualization and container tools already present (listed, not touched)

- **Docker Desktop is installed**: `/usr/local/bin/docker` is a symlink into `/Applications/Docker.app`, along with `docker-compose`, the `docker-credential-*` helpers and `kubectl.docker` (`readback-12-virt-tools.txt:3,7-12`).
  - It is **not running**: no Docker process was found (`readback-24-extra.txt:11-17`).
  - The stream never uses it, under the hard line.
- `com.apple.containermanagerd` processes are macOS's app-sandbox container manager, not Apple's `container` CLI (`readback-24-extra.txt:12-17`).
- Colima, Lima, QEMU, vfkit, tart, UTM, Podman and OrbStack: none found (`readback-12-virt-tools.txt`).

### 1.7 Keys

- **rodbot's `~/.ssh`: UNKNOWN from a live read.** The file-name listing was denied in this session (a Claude Code permission rule and the auto-mode classifier), and the stream did not retry. What *is* known comes from the operator's logs: two keys were appended to rodbot's `authorized_keys` (§1.2).
- The admin account's material, as recorded in the operator's own logs: its `authorized_keys` holds only `SHA256:G/GAj+8L…z0U` (the iMac), and one ed25519 key pair of its own. The stream has no further business with that account.
- **§3b wants a decision from Rod:** the `SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE` key, with no comment, on rodbot. If nobody can name its purpose, the charter says it is retired.

### 1.8 Does `gh` work for the seat in this session?

- **Yes.** `gh api user` returns `matorclawson` (`readback-14-gh.txt:5`), with `GH_CONFIG_DIR` pointing at the seat directory (`:3`). The seat has WRITE on both repos (`:6-7`). No `gh auth` subcommand was run.
- **The keychain question does not arise.** The setup log records that the token was stored as a **plain-text file** (mode 600) in the seat's config directory, not in the login keychain (`p0-setup-log-excerpt.txt:310`). So `gh` works over SSH whether or not the keychain is locked.
- This departs from charter §3b's wording ("its token is in the login keychain"). It is recorded for Rod's judgment and is not fixed here. The stream did not read the file.

## 2. Findings that bear on the plan

1. **The host name is `ENG-UK-0006`, and there is no `pomar-mbp`.** The §4 reboot procedure must use `ENG-UK-0006.local` or the reserved LAN address.
   - The FileVault unlock happens before Tailscale starts, so it needs SSH from the local network or someone at the machine (`p0-setup-log-excerpt.txt:216`).
   - The reboot is therefore an operator act, planned by Rod.
2. **The reboot test has not run.** P-0's ledger claim stays PARTIAL. The charter requires the test before P-C, not before P-B.
3. **The machine is MDM-managed (Kandji, enrolled through DEP), and the MDM can override the local "no automatic upgrades" setting.**
   - Evidence: `p0-setup-log-excerpt.txt:211-212`; `ManagedProductMarketingVersion = "27.0"` and `MaximumManagedDoItLaterDeferralCount = 0` (`readback-08-swupdate.txt:58-59`).
   - The records also show an install entry for 25G83 (macOS 26.6.2) dated 2026-09-13 (`:43`), while the machine still runs 26.4 (25E246) (`:45`, `readback-01-sw_vers.txt:5`). The machine last booted at 03:16 local on 2026-09-23 (`readback-16-boot.txt:3`). What caused either is **UNKNOWN**.
   - **Risk:** a forced update to 26.x or 27.0, or a forced restart, during a gate or the soak breaks charter §2 ("no version changes during a gate or the soak").
   - This needs Rod, or whoever administers the MDM, to state the policy and defer this device (§5 (b), item 1).
4. **Xcode is absent.** Containerization's README lists Xcode 26 as a build requirement (`readback-20-pins2.txt:18-25`).
   - The installed CLT Swift 6.2.1 meets Containerization 0.45.0's `swift-tools-version: 6.2` (`readback-25-swift-tools-0.45.0.txt:3`).
   - P-B PR 2 will try a CLT-only build first. The Xcode install is a **conditional** request, to spare Rod an approval if it isn't needed.
5. **The `container` CLI is absent.** It is needed only for comparison experiments.
   - **Open question for P-B:** whether `container system start` can keep all its data under `~/zeo/pomar-data`, as R-32d requires. Its default is under `~/Library/Application Support`.
   - If it cannot, the stream stops and asks before running it.
6. **The `zero-employee` CI step needs no Docker.** Its Woodpecker step asserts `test ! -e /var/run/docker.sock` (`readback-22-woodpecker.txt:7`) and runs `make verify`.
   - No §1.8 need is visible yet, but P-B confirms that by running the job.
   - Woodpecker's image is a local image ID, `sha256:195bad14…` (`:6`), so its base is **UNKNOWN** from here.
7. **Approval capacity (R-32c): UNKNOWN from this seat.** Other streams' queues can't be seen from here.
   - Nothing in this SOW is a push notification of a block. The operator acts in §5 (b) are filed for Rod after the elders' review.
   - Rod is notified once that this SOW is filed and the stream has stopped.

## 3. What the stream did not do

- No `gh auth` in any form.
- No read of the seat's config, of `~/.ssh` contents, of any key or of any token.
- No install, no change to any setting, and no VM or container object created.
- Nothing on matormini.
- Nothing in the public repo.

## 4. (a) Proposed pins

Each pin goes to the elders for approval. Items marked *elders* are outside the charter's pre-approval.

| Component | Proposed pin | Source | Why |
|---|---|---|---|
| macOS | **26.4 (25E246)**, frozen for the gates and the soak | installed (`readback-01-sw_vers.txt:4-5`) | what is on the host; any upgrade re-runs the gates. Depends on the MDM deferral (§2.3). |
| Swift toolchain | **Swift 6.2.1** (swiftlang-6.2.1.4.8), CLT for macOS 26 | installed (`readback-09-toolchains.txt:5`) | meets swift-tools 6.2 at 0.45.0 (`readback-25-swift-tools-0.45.0.txt:3`) |
| Xcode | **none**, unless PR 2 shows the CLT isn't enough; then **Xcode 26.x, exact build recorded at install** | https://developer.apple.com/download/applications/ | the README requires Xcode 26; the current 26.x build is not read here, so it is **UNKNOWN** |
| Go | **go1.27.0** | installed (`readback-09-toolchains.txt:7`); https://go.dev/dl/ (go1.27.1 is out, `readback-17-upstream.txt`) | matches `zero-employee`'s `toolchain go1.27.0` (`readback-21-zero-employee.txt:7`); no upgrade needed |
| Containerization | **0.45.0** (`9eacc197d7c3663eb29cbab6d51244ede6d1cd7d`), `exact:` in `Package.swift`, graph pinned by `Package.resolved` | https://github.com/apple/containerization/tree/0.45.0 (`readback-19-pins.txt:4`) | the same version `container` 1.4.1 pins (`readback-20-pins2.txt:10`), so the comparison experiments match. 0.46.0 is two days old (`readback-19-pins.txt:3`, `readback-20-pins2.txt:31`). |
| `container` CLI | **1.4.1** (`9a8917ca2da5cd6ba059b9ba5ca5a74892e9bb7d`), signed installer | https://github.com/apple/container/releases/tag/1.4.1 (`readback-19-pins.txt:12,18`) | the latest release; also the version of #2286, whose failure shape P-C tests |
| Kernel image | **Kata Containers 3.32.0 arm64 static**: `kata-static-3.32.0-arm64.tar.zst`, file `vmlinux-6.18.35-197-debug` as `container` 1.4.1 configures it. The tarball's sha256 is recorded on first download, before use. | https://github.com/kata-containers/kata-containers/releases/tag/3.32.0 (`readback-20-pins2.txt:5-6`) | *elders*. Containerization tests from kernel 6.14.9 (`readback-19-pins.txt`, README line 70). **Question for the elders:** the default path names a `-debug` build; the stream proposes checking whether the same tarball holds a non-debug `vmlinux.container` and pinning that instead. |
| First OCI base image | **`docker.io/library/golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452`** (index digest; the arm64 child digest is recorded at first pull) | https://hub.docker.com/_/golang (`readback-23-golang-digest.txt:3`) | *elders*. Same Go as the pin; Debian userland for `make`/git. Woodpecker's base is unknown (§2.6). |

## 5. (b) Exact commands for Rod

These run from the admin account over SSH, except where noted. Items marked "decision" need a choice, not a command.

1. **MDM freeze (the prerequisite for any gate).** Decision and action in the MDM console, or by whoever administers it:
   - defer or exclude this device from enforced macOS updates and restarts, from P-C through the soak;
   - tell the stream the policy, so it can be recorded.

   To read back afterwards: `sudo profiles show -type configuration | grep -iE "softwareupdate|deferral|enforce"`
2. **Install the `container` CLI 1.4.1:**
   ```sh
   cd /tmp && curl -fLO https://github.com/apple/container/releases/download/1.4.1/container-1.4.1-installer-signed.pkg
   pkgutil --check-signature container-1.4.1-installer-signed.pkg
   sudo installer -pkg container-1.4.1-installer-signed.pkg -target /
   container --version
   ```
   Do **not** run `container system start`. The stream does that itself, as rodbot, once it has confirmed the data root (§2.5).
3. **Keep Go at 1.27.0:** `brew pin go`, from whichever account owns `/opt/homebrew`.
4. **Keys (§3b), a decision:**
   - Name the purpose of rodbot's `SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE` key, or retire it:
     ```sh
     sudo ssh-keygen -lf /Users/rodbot/.ssh/authorized_keys   # note the line number of JAZp…
     sudo sed -i '' '<N>d' /Users/rodbot/.ssh/authorized_keys
     sudo ssh-keygen -lf /Users/rodbot/.ssh/authorized_keys   # readback: G/GAj… only
     ```
   - Then send the readback, plus `sudo ls /Users/rodbot/.ssh`, so that §1.7 can be closed. Alternatively, allow the stream to run `ssh-keygen -lf ~/.ssh/authorized_keys` and `ls ~/.ssh` (names and fingerprints only).
5. **Seat token storage, a decision:** accept the plain-text token file (mode 600, readable by rodbot only) as the §3b mechanism, or direct a change. The stream recommends accepting it and correcting §3b's wording, because a keychain-held token fails in SSH sessions while the keychain is locked.
6. **DHCP reservation, a decision:** confirm it exists for the wired adapter, or add it on the router.
7. **Docker Desktop, a decision:** leave it installed and not running, or remove it. Either way, keep it from starting at login during gates. The stream never uses it.
8. **The reboot test (§4.4), before P-C, planned by Rod on the LAN:**
   ```sh
   ssh <admin>@ENG-UK-0006.local 'sudo reboot'
   ssh <admin>@ENG-UK-0006.local        # enter the password: this unlocks FileVault; the drop that follows is expected
   ssh <admin>@ENG-UK-0006.local 'uptime; pmset -g | grep -E "^ sleep"; fdesetup status'
   # then Screen Sharing to ENG-UK-0006.local and log in as rodbot, so its launch agents start
   ```
   Record the time of each stage, whether it was done over Wi-Fi or wired, and whether Tailscale came back before the rodbot login.
9. **Name the second, non-Go CI repo (a decision, charter §3).**
10. **Conditional, only if P-B PR 2 reports that the CLT is not enough:** install Xcode 26.x from https://developer.apple.com/download/applications/, then `sudo xcode-select -s /Applications/Xcode.app` and `xcodebuild -version`.
11. **Do not install the pending CLT 26.5 or 26.6 updates** (`readback-08-swupdate.txt:67,79`) during P-B through P-D without a version-change request.

## 6. (c) P-B plan, cut into PRs (`zeroemployeeorg/pomar`, one concern each)

Every PR follows the same gate:

- `make verify` on this Mac at the PR's exact head, with the log retained in that step's SOW;
- Rod approves the exact head;
- then the stream merges.

Code is Go (standard library only), except the Swift host process.

| PR | Concern | Needs |
|---|---|---|
| 1 | **Skeleton and public hygiene.** Go module; `Makefile` with `verify` = gofmt-check, `go vet`, `go test`; a stdlib Go `hygiene` check that fails on host names, IP literals, `/Users/` paths, account and seat names, and private repo names in tracked files; `.claude/` in `.gitignore`. | nothing |
| 2 | **Swift host package.** Containerization `exact: "0.45.0"` with `Package.resolved`; `swift build` and `swift test` added to `verify`; ad-hoc codesign with `com.apple.security.virtualization` as part of the build. Reports whether the CLT is enough (§5 (b) 10). | pin approval |
| 3 | **Data root and cleanup ledger** (Go). Everything is under `~/zeo/pomar-data`; each ledger entry is written *before* its object is created; teardown removes the object with its data; heavy work is refused above 85% disk. | nothing |
| 4 | **Process shape** (r3 §1.7). The `pomar` coordinator CLI; the Swift manager; one VM-owning helper per attempt; the manager's ledger (attempt → helper → endpoints) reconciled against live processes on start. | 2, 3 |
| 5 | **First boot.** The pinned kernel and base image fetched into the data root with their digests verified; boot a guest, run `uname -a`, tear it down; startup time to the first command. | kernel and image approval |
| 6 | **Host-side source mirror** (Go). A bare mirror under the data root; attempts are pinned to a commit SHA at admission (§3a.2's foundation). Private-repo names live only in local config. | 3 |
| 7 | **Transfer mechanism A.** Copy-in of an input archive over vsock into the guest's own filesystem; cold and warm times, disk growth, cleanup cost. | 4, 5, 6 |
| 8 | **Transfer mechanism B.** A per-attempt block image (APFS clone), measured the same way; the comparison recorded in the SOW. | 7 |
| 9 | **`pomar run --spec <file>`** end to end: `zero-employee`'s `make verify` at a pinned `main` commit, from the mirror, in an ARM64 guest; output streams back; teardown. Record init, filesystem, network and process needs, and any §1.8 need (which is a stop); total time against Woodpecker's for the same commit. | 7 or 8 |
| 10 | **Network-shape probe.** Whether Containerization 0.45.0 on macOS 26.4 supports vsock-only cleanly, or an isolated vmnet with a host packet filter; whether the macOS firewall interferes with either. A finding only; enforcement is P-C. | 5 |
| 11 | **Go module caching proxy** (§3a.4). Host-side and persistent; reached by guests read-only through the chosen shape. | 10 |

Along the way, P-B also: compares the `container` CLI with Pomar's own path once the CLI is installed (§5 (b) 2 and §2.5), and notes whether a second environment type is needed (the answer so far is no, per §2.6).

## 7. Push record

This record was pushed to `records/pomar` on `rodriveracom/org-zeroemployeeorg` on 2026-09-23: commit `a76ace80`, creating the new remote branch (`* [new branch] records/pomar -> records/pomar`, exit 0). Nothing was refused.

## 8. Resting status

`HELD-FOR-ELDERS-REVIEW`. P-A is complete apart from the UNKNOWNs named above, and the stream has stopped. The next act is the elders' review of §4 and §6, then Rod's operator acts in §5 (b). No work continues until then, except reading.

## 9. Elders' channel

On 2026-09-23 the operator directed that findings go to issue [rodriveracom/org-zeroemployeeorg#728](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728) as well as to the SOWs, because that issue is where the elders read and advise. This SOW's findings, pins, operator acts, P-B plan and asks were posted there as [issuecomment-5801426918](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5801426918), linking this record at `968c2240`.

From now on, every POMAR SOW is also summarized on #728 when it is filed or changes status. The SOW remains the record, and the issue comment points to it.
