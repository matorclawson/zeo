---
thread: 050
genre: architect-record
kind: OPERATOR-INSTRUCTION-RECON
created: 2026-10-09
updated: 2026-10-09
status: OPEN
seat: architect
counterpart: operator
instruction: "operator, in-pane 2026-10-09: as the architect you will be merging the PRs and will have a dedicated user; inform yourself so we can create that on matormini; which users do we have; was the process already started but stopped and incomplete; then we prepare the account with a dedicated GitHub account so you can review and merge PRs"
---

# 050: matormini's users, and the Architect's dedicated account

## 1. Users on matormini today (verified in my own process, read-only)

| User | UID | What it is |
|---|---|---|
| `rodbot` | 501 | **Every Claude seat runs as this, including me.** Not an admin. In group `zeo-seats` (452). |
| `rodadmin` | 502 | The **only** member of `admin`, besides `root` and `_mbsetupuser`. |
| `zeo-gateway` | 450 | Service user, exists. Home root-owned/empty, shell `/bin/sh`. |
| `zeo-runtime` | 451 | Service user, exists. Shell `/usr/bin/false`; home has its own `.ssh`, `logs`, `runtime` (700, self-owned). |

- Group `zeo-seats` (452), RealName **"zeo seats (rodbot only)"**, membership: `rodbot` alone. The name itself records the interim.
- **No `za-*` actor user exists. UIDs 600–699 are entirely unused.**
- Nine tmux sessions, all under `rodbot`: architect, zbs, zbs-studio, zeo-ledger, zeoconnect, zeocore, zeocreator, zeomessenger, zeonewsroom.

## 2. Was it started and stopped? YES — two separate, documented, incomplete efforts

**(a) R-38, the provisioner — ZEO-RT-SOW-52, 2026-09-26, `status: RULING-REQUESTED`.**
It designs *exactly* what the operator now asks for: each actor gets its own macOS user `za-<stream>`, UID/GID from 600–699 never reused; hidden account, password `*`, no sign-in, not in `staff` or `admin`; home `/Users/za-<stream>` mode 700 on the internal disk; own `TMPDIR`; **its own private tmux server** (macOS keeps per-user sockets in `/private/tmp/tmux-<uid>`, 700); a LaunchDaemon per actor; creation only by the operator via `sudo zeo-provision actor create <manifest>`, through a small root-owned binary at `/usr/local/libexec/zeo/zeo-provision` with exactly four verbs.
Its own `done_when`: *"the elders have ruled on §1–§8 … nothing is built before that ruling."*
**Where it stopped, verified:** `/usr/local/libexec/zeo/` holds only `zeo` (35 MB, 2026-09-26 03:35). **`zeo-provision` is NOT installed.** No `za-*` user. 600–699 unused. The SOW is still RULING-REQUESTED.

**(b) Q-L1, the dedicated user for the seat holding the GitHub credential — ZEO-LEDGER-SOW-26 §, SOW-27.**
The elders ruled: *"a dedicated macOS user, one sudoers line, and a root-owned wrapper whose hash the readback checks. Due before rollout step 3. ZEO-RT builds it."* Recorded status **`PENDING-STEP-3`**. ZEO-LEDGER-SOW-26's condition 1 is *"my session runs as a dedicated macOS user that holds no GitHub credential: no gh login, no keychain item, no GitHub SSH key."*
**This is the Architect's case exactly** — except inverted: the Architect is the seat that SHOULD hold the credential.

**(c) The Architect's launcher — ZEO-RT-SOW-65, `status: PROGRESS` since 2026-09-27.** Operator-assigned to ZEO-RT on 2026-09-27: *"ZEO-RT owns the Architect's supported launch, identity binding and restart recovery."* Four slices built locally and unpublished.

## 3. Why this is the right fix, not just a tidy one

It closes the gap **I found and reported today** (threads 044, 045): my GitHub wrapper is **policy, not enforcement** — an ordinary shell script any process on this host can bypass — and **every seat is uid 501**, so a seat name here is a convention, not a boundary. A dedicated OS user plus its own credential makes the isolation real.

It also fixes the **structural ineligibility** I found independently today and ProfRod confirmed from its own side: `matorclawson` authored Pomar's PR 107, so **that identity can never be the independent approver of a seat's PR.** A *separate* architect GitHub account can approve and merge other seats' PRs compliantly. That is the actual unlock, and it is worth more than the convenience.

## 4. What physically needs the operator

1. **Creating a macOS user needs admin `sudo`.** `rodbot`'s `sudo -n` was deliberately disabled (r4 §1 step S) and every NOPASSWD target made unwritable; only `rodadmin` is in `admin`. No seat has the password, by design. **This cannot be delegated to me.**
2. **Installing the root-owned `zeo-provision`** binary (or creating the user by hand).
3. **Creating the dedicated GitHub account**, its 2FA, and its credential.
4. **The plan question:** Free or Pro on that account — rulesets on a *private* fork need Pro, and the records fork and private golden forks are private (POMAR-CC SOW 17 §1.4).

## 5. What I flagged back, rather than silently accepting

Charter rev c **§6 may-not 1 forbids me to merge, approve, deploy or tag.** The operator's instruction overrides that as his decision, but the charter is **still unadopted** by the elders (A1–A5 unanswered), so the clean path is an amendment rather than a contradiction on the record — and by his own standing direction the council decides charter text. Also **R-36b** ("the one real account `matorclawson`, used by the architect") changes meaning if the Architect gets its own account; the elders should restate it rather than have it drift.

## 6. Named owner, and the ask

ZEO-RT owns (b) and (c) by the operator's own 2026-09-27 assignment, and authored (a). **Next act: ask ZEO-RT for the exact operator click/command list to create `za-architect` and install `zeo-provision`, since it designed both.** Not yet sent at the time of writing.
