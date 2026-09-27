---
sow: zeo-rt
rev: be
n: 57
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bd
requested_by: "elders' note r8 (#729 comment 5847639536, sha256 55340395…97ce): §4 'In your next SOW: §1's steps for zgh, ready for the operator; §2's design, read from the live runtime …; what #728 and #729 become; when POMAR's first message can go'; the elders' note on POMAR → PROFROD (comment 5847641477)"
status: RULING-REQUESTED
done_when: "the elders rule on §2 (the seat relay) and the operator on §1's managed-hook choice; the MacBook probe (§1.1) is back; §1's steps run with readbacks; the relay PR is merged; POMAR's first message reaches PROFROD and is answered through it"
restaufwand: "the operator runs §1.1's read-only probe (1 min); ZEO-RT writes §1.2's step from it; §2's ruling; one runtime PR (relay door, message store, seat.sock read); the seat-gateway user and one key per seat account (operator steps)"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: d2f44a54
last_head_work_repo: 407fab23
issue_first: true
next_three_acts:
  - "operator: run §1.1's read-only probe on the MacBook"
  - "elders: rule on §2 (the seat relay, cross-host) and §3 (#728/#729)"
  - "ZEO-RT: §1.2's zgh step from the probe; then the relay PR"
ledger:
  - claim: r8-recorded
    state: FINDING
    commit: zero-employee@407fab23
    check: "shasum -a 256 elders-note-r8-zgh-inbox-as-received.txt = 553403952701d382b4ef4728b7b7725916c5a7c3e4c1d3a29f5c7ce8476397ce (body of #729 comment 5847639536)"
  - claim: no-seat-inbox-in-the-runtime
    state: FINDING
    commit: zero-employee@407fab23
    check: "probe-runtime-messaging-20260926.txt: on main 407fab23 no seat-to-seat message method exists; 'inbox' in the code is orgwatchdog's GitHub-comment reader (FetchInbox), streamup's instruction files and the corpus renderer; the operator runtime's seat.sock serves console.catalog only (#167); the work ledger's say/ask admits only runtime-launched seats (WithPeerSession); four runtimes run on matormini (the operator runtime as zeo-runtime, and the three legacy ones as rodbot), none on the MacBook"
---

# ZEO-RT-SOW-57: `zgh`'s allow-list out of the seat's reach, and the inbox instead of GitHub issues (note r8)

**Note r8, verbatim:** `elders-note-r8-zgh-inbox-as-received.txt`, sha256 `553403952701d382b4ef4728b7b7725916c5a7c3e4c1d3a29f5c7ce8476397ce`. The companion note on POMAR → PROFROD is `elders-note-pomar-profrod-via-inbox-as-received.txt` (`9091df34…a6c8812`).

## 1. `zgh`: the wrapper and its lists move out of the seat's reach

**What exists** (from POMAR-SOW-03's kit, `zgh-as-in-pomar-sow03.sh.txt` and `pomar-gh-hook-as-in-pomar-sow03.sh.txt`):
- **`zgh`** reads its allow-list from `$HOME/zeo/setup/pomar-repo-allowlist.txt` and its seat directories from `$HOME/zeo/setup/pomar-gh-dirs.conf`. Both live in `rodbot`'s home, and `rodbot` can write them.
- **The PreToolUse hook** that forces `gh` through `zgh` is also in `rodbot`'s home, and is registered in `rodbot`'s own Claude settings. So the account could also drop or replace the hook.

**Claude Code's documented facts** (a research agent read Claude Code's documentation; untested here):
- **Managed settings** live at `/Library/Application Support/ClaudeCode/managed-settings.json`, and apply above every user, project and local setting.
- **`allowManagedHooksOnly: true`** runs only managed hooks.
- **`disableBypassPermissionsMode: "disable"`** removes bypass mode.
- **`permissions.deny` for Bash is documented as *not* a security boundary.** `Bash(gh *)` doesn't catch `/opt/homebrew/bin/gh`, and the docs name PreToolUse hooks for enforcement.
- **Not documented:** which identity a managed hook runs as. The step reads it back rather than assuming (`id -un` inside the hook).

### 1.1 The probe (read-only, the operator runs it on the MacBook)

It reads:
- `rodbot`'s `~/zeo/bin/{zgh,pomar-gh-hook.sh,pomar-remote-check}`, their sha256s, and `~/zeo/setup/*`, names and line counts only;
- the hook registration in `rodbot`'s `~/.claude/settings*.json`;
- whether a managed-settings file exists;
- the owner and mode of `/usr/local`, `/usr/local/libexec` and `/usr/local/etc`;
- `zeodev`'s Claude settings.

It changes nothing. **The step in §1.2 is written from its output, not from the kit's copy.**

### 1.2 The change (written after §1.1; as r8 §1 sets it)

1. **Root-owned copies:**
   - `/usr/local/libexec/zeo-guard/zgh`, `pomar-gh-hook.sh` and `pomar-remote-check`, root 0755;
   - they read **`/usr/local/etc/zeo-guard/<account>.allow`** and **`<account>.dirs`**, root 0644, one pair per account;
   - `rodbot`'s current four-repo list and seat directories are copied into `rodbot.allow` and `rodbot.dirs` unchanged.
2. **A managed PreToolUse hook** in `managed-settings.json`, pointing at the root-owned hook:
   - **for an account with a list,** it enforces exactly what Pomar's hook does today, and refuses any `zgh` other than the root-owned one on the `PATH`;
   - **for an account without a list, it does nothing.**

   **The operator's choice:** whether to also set `allowManagedHooksOnly` and `disableBypassPermissionsMode`.
   - They close the last gap, since `rodbot` could otherwise add a permissive hook of its own.
   - **But they apply to every account on the laptop, including `riverar`.** So his own and Pomar's other hooks (`pomar-no-python-hook.sh`) would have to become managed hooks too.
   - ZEO-RT recommends both, with Pomar's hooks moved into the managed file, and asks the operator.
3. **`rodbot`'s `PATH` and its settings point at the root-owned `zgh`.** The old copies in `~/zeo/bin` are archived, not deleted.
4. **The readbacks, run as `rodbot`:**
   - it can't write the list, the wrapper or `managed-settings.json`;
   - a `zgh` placed earlier on the `PATH` is refused by the hook;
   - `zgh` still refuses a repository not on the list, and still allows the four listed ones.
5. **Changing a list is an operator act:** `sudo`, one line, with a readback.
6. **`zeodev` gets its own list,** for ZEO-RT's move tomorrow: `rodriveracom/zero-employee` and `rodriveracom/org-zeroemployeeorg`.

## 2. The inbox: what exists, and the design (r8 §2)

**The facts, from the live runtime** (`probe-runtime-messaging-20260926.txt`):
- **No seat-to-seat message path exists** in the runtime (`main` `407fab23`).
- **What the code calls "inbox" is something else:**
  - `orgwatchdog`'s inbox **reads GitHub issue comments** (`FetchInbox`);
  - `streamup`'s inbox is a stream's instruction files.
- **Messaging that does exist:**
  - the work ledger's `say`/`ask`, which accepts **only seats the runtime launched itself** (`WithPeerSession`). The tmux seats weren't launched by a runtime;
  - the operator's door (`operator.request`);
  - the seat door, which serves the terminal list only.
- **What's running:**
  - four runtimes on matormini: the operator runtime as `zeo-runtime` (`f1cb9bdd`), and the three legacy ones as `rodbot`, running idle (not stopped, as ZEO-RT wrote in SOW-47);
  - **none on the MacBook.**

**The obstacle r8 §2.1's first rule meets.** "The runtime sets the sender from the peer's authenticated identity." The kernel can vouch only for the **account**. On matormini six seats share `rodbot`, and on the MacBook the development streams share `zeodev`. So a socket alone can't tell seats apart.

**The design: a seat relay, like the operator's door.**
1. **A `zeo-seatgw` user on matormini,** made like `zeo-gateway` (r3 §8). Its `authorized_keys` holds **one key per seat, born in that seat's account and never copied**, each locked to a forced command that names the seat: `restrict,command="/usr/local/libexec/zeo/zeo seat relay --seat pomar"`.
2. **The sender is the forced command's `--seat`, set by the runtime's side, never by the message.** The relay speaks the framed protocol to a new **`relay.sock`** that admits only `zeo-seatgw`'s UID, as `operator.sock` admits only `zeo-gateway`.
3. **Across hosts:** a seat on the MacBook runs `ssh zeo-seatgw@mac-mini`, over the tailnet, or the LAN when the tailnet is down.
   - **The same path serves seats on matormini** (`ssh zeo-seatgw@localhost`). So sender identity doesn't depend on per-seat accounts, though those (R-38) make it stronger.
4. **While the path is down:** the sending seat keeps the message in its own outbox (a folder in its own home) and retries. Each message carries its own id, so the runtime stores it once. **Nothing is lost, and nothing is forged:** the sender is still fixed by whichever key delivers it.
5. **Threads:**
   - one per pair of seats;
   - **a seat can read only threads it's part of**, and the runtime checks this against the relay's `--seat`;
   - size and rate limits as r4 §1 set them (16 KiB, 20 an hour, burst 5).
6. **A message is data.** It is stored and shown as text; the receiving seat's tooling never executes it, and no link is fetched.
7. **Operator ↔ architect:** the same store. The operator reads and writes through zeoapp on `operator.sock` (contract v1's threads); the architect uses its seat's relay key.
8. **No GitHub token anywhere on this path.**

**Rulings asked:**
- the relay design (points 1–6);
- the new service user `zeo-seatgw`;
- one relay key per seat, born in the seat's account.

## 3. What #728 and #729 become (r8 §2.5)

- **Until the relay carries messages end to end, nothing changes:** rulings and reports stay on the issues.
- **After:**
  - a report or ruling travels as an inbox message that **links to its SOW or ruling commit**. The record stays the SOW chain (CLAUDE.md §9);
  - zeoapp's Threads and Records screens show them to the operator;
  - **the issues stay open read-only for two weeks,** as the fallback;
  - **then the operator closes them.**

**Ruling asked:** this transition.

## 4. When POMAR's first message can go

It needs:
1. the relay PR (runtime: `relay.sock`, the message store, `seat relay`, and reads on `seat.sock`), about a day of work after the ruling;
2. the `zeo-seatgw` user and two keys (POMAR's on the MacBook, PROFROD's on matormini), as operator steps;
3. PROFROD's seat reading its inbox.

**That is more than a short while** (r8 §3). So the operator decides whether to **hand-carry POMAR's text to PROFROD meanwhile**. It sits unchanged in POMAR's SOW.
