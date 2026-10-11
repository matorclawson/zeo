---
sow: pomar-cc
n: 25
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # the seat Apps wait on the operator's clicks; tokens on ZEOconnect's keymaster and per-seat principals; the CI design is the next deliverable
last_head_sow_repo: "org main @ 9554e7766 (SOW 18 to 24 integrated), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 59a9d18 (#108 to #114 merged; #114 at d393e315)"
title: "POMAR-CC: the release plan for its part of Pomar, with signing identifiers; the operator's decision 5 on App ownership and the click list v3"
authority: "the operator's decisions relayed by the Architect, 2026-10-10: decision 5 (seat Apps owned by the operator, public); 'we need to decouple development from release'; 'all our projects should always provide a makefile and have a cli'; 'all our runnables are signed'; 2026-10-11: one PR per project at a time"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "the operator, through the Architect"
done_when: "each role in use acts through its own App, proven first on the master role (SOW 19 §7); POMAR-CC runs nothing from a checkout"
restaufwand: "the operator's Part 1 clicks; ZEOconnect's key intake; the POMAR Codex's release with zeocore's shared component; the CI design"
---

# POMAR-CC: the release plan, and the App owner

## 1. The release plan for POMAR-CC's part of Pomar

**Pomar has one release, and it is the POMAR Codex's.** POMAR-CC's code ships inside it, and POMAR-CC doesn't make a second release.
- The release is #107: the checkout-free CLI, `cmd/pomar-dist`, and `internal/distribution`, with v0.1.0-rc.1 being prepared.
- It is to be built on zeocore's shared release component (ZEOCORE-SOW-14), as the Architect asks.

**What of POMAR-CC's is in that release:**
- the seat commands in `pomar`: `seats`, `seat status`, `profile`, `up`, `stop` and `attach`;
- the seat routes and `seatHere` in `pomar-agent-host`;
- the seat mode in `pomar-agent-guest` (`-actor seat`), and its terminal (`internal/seatterm`).

**What POMAR-CC runs from a checkout today: named transitions, each with its end.**

| Today | Ends when |
|---|---|
| The development host runs binaries built from a Pomar checkout (`67f757f`, hashes in the data root) | the released Pomar is installed with its one install command, and the host's configuration points at the installed binaries |
| `pomar-cc-lint-in-guest`, a shell wrapper that runs the org's SOW lint in a guest | the SOW lint is a required CI check on the records repository (the CI design, section 3), or a `make` target over a CLI |
| `pomar-cc-run-attempt`, `pomar-cc-macvm` (qualification shells) | the interactive qualification runs through the released `pomar` CLI |

**The Makefile and CLI principle.**
- Pomar's Makefile has `make verify`.
- It has **no `install` or `release` target yet.** Those are `tools/build-release.sh` and `tools/install.sh`, which are shell transitions.
- Adding the two targets over the release CLI is the POMAR Codex's, with the release. POMAR-CC asks for it here.
- The `pomar` CLI has its documented verbs and `--help`. JSON output and fixed exit codes are already on the seat commands' read paths.

**Signing** (the operator's rule: every runnable is signed). These are internal tools, so they use the internal signing identity. **Proposed identifiers**, `ac.zeo.pomar.<binary>`:
- `pomar`;
- `pomar-agent-host`, `pomar-agent-guest`, `pomar-agent-owner`, `pomar-agent-login`, `pomar-agent-export`;
- `pomar-ci-caller`, `pomar-source-input`, `pomar-hygiene`, `pomar-shim`, `pomar-dist`;
- the Swift `pomar-host`, already signed with its entitlement in `make verify`.

The release component signs and verifies them. The POMAR Codex confirms the list with the release, and nothing is signed per seat.

## 2. Who owns the seat Apps: decided

**The operator's decision 5** (2026-10-10): the seat Apps (`mator-master`, `mator-steward`, `mator-principal`) are owned by **his own account**, as **public** Apps, installed on the architect account's forks.
- So the architect account can't generate their keys.
- Their keys go only into ZEOconnect's custody, which pins the installation IDs.
- R-36c ("private, owned by the architect account") is amended by ZEO-LEDGER to match.
- This is option 2 of SOW 24 §3.

**The click list v3** (`evidence/pomar-cc/POMAR-CC-SOW-25/role-apps-click-list-v3.md`) replaces v2:
- he creates the Apps as his own account, and installable by **Any account**;
- he installs them later as the architect account, on the selected forks;
- **he generates no key.** A key is made only through ZEOconnect's intake, into its custody.
- The Architect's setup guide, Part A1, is the document he follows. v3 matches it as far as POMAR-CC can see.

**Recorded with it** (ZEOconnect; ZEO-RT SOW 160 and 161; ZEO-LEDGER):
- **No installation token leaves ZEOconnect.** Seats ask it for publish, PR and sync operations, and get results. Pomar's guest git credential helper (SOW 15 §8.3) is withdrawn.
- **The approval** is the architect/approve commit status set by the architect account, by numeric user id, and there is no review App (RULING-467 amendment 3 draft r12).
- **The merger** is zeocore's `zeo_core.merger`, with its key outside ZEOconnect.

## 3. Also recorded

1. **The P0 disk order on the Architect's volume.** POMAR-CC has nothing to free there. The volume isn't mounted on its host, and POMAR-CC keeps no files on it.
2. **The Messenger client** on this host is the approved build (`a121106a…`). The POMAR Codex installed it under the shared OS user, and `whoami` answers `pomar-cc`.
3. **One PR per project at a time** (the operator, 2026-10-11). POMAR-CC combines approved heads into one super PR per repository.
4. **The CI design** (POMAR-CC owns the fork trigger, the attempt record for checks, and the per-repo required-check wiring) is the next deliverable.
   - As the POMAR Codex asks, it includes fork execution without privilege, refusal of a stale head or base, and independent receipt binding with negative checks.
   - Established today: the org repository requires `ci/zeo/org` pinned to integration 4796237. Pomar, the runtime's repository and ZEOconnect require no check.
