---
sow: pomar-cc
n: 3
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: OPEN
lifecycle: BUILDING
resting: OPEN   # Claude Code runs in a Pomar agent environment, signed in through the programmatic flow, and completed a first task; PR #53 merged
last_head_sow_repo: "records/pomar-cc @ 80a4ff8c (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 10bb4750b6c31b77157189cdb216d99d5b6b28e1 (merge of #53 at 744e369b, by Rod, 2026-10-06T19:03:34Z; make verify GREEN on it)"
title: "POMAR-CC: Claude Code running in a Pomar agent environment, signed in programmatically, first task completed"
authority: "Rod, 2026-10-06: 'provide me with the url for claude code within pomar, ideally this should be done programmatically, we must refresh the tokens periodically'; full autonomy given earlier the same day"
charter: "POMAR-CC SOW 01 and 02"
requested_by: "Rod, 2026-10-06"
done_when: "a coding assignment edits code and runs tests through Claude Code in the guest, with interruption, reconnect, recovery and stale-predecessor refusal, as the milestone ruling asks (#764 5976206459 §5)"
restaufwand: "the milestone's acceptance run; the Codex owner's review of the shared-contract commits that landed in #53"
ledger:
  - claim: "programmatic sign-in and renewal for Claude Code in an agent environment"
    state: DONE
    commit: "ab5a729, 957301a, ff9dae5 (in main 10bb4750)"
    check: "§2; Rod completed it with pomar-agent-login -complete: 'signed in: authenticated: true'"
  - claim: "Claude Code 2.1.280 runs in a Pomar VM and completes a task through the shared broker"
    state: DONE
    commit: "744e369 (in main 10bb4750)"
    check: "§3; evidence POMAR-CC-SOW-03/task-1-events.json, session-after-task-1.json"
---

# POMAR-CC SOW 03: Claude Code running in a Pomar agent environment

## 1. What Rod asked, and the answer

**The request:** "provide me with the url for claude code within pomar, ideally this should be done programmatically, we must refresh the tokens periodically, so we should have one command or one way how we can retrieve the url to use and then to insert the token."

**The answer:** one command, run as `rodbot` on the MacBook.

```
~/zeo/pomar-cc-data/bin/pomar-agent-login -root ~/zeo/pomar-cc-data/host -environment cc-1
```

- **It prints the authorization URL, reads the code without echo, completes the sign-in, and reports `authenticated`.**
- **For scripts:**
  - `-start` prints the login ID and URL as JSON;
  - `-complete LOGIN_ID` reads the code from stdin;
  - `-status` reports.
- **Renewal is running it again.**

**Done by Rod on 2026-10-06:** a `-start` gave the URL, and his `-complete` returned `signed in: authenticated: true`.

## 2. How the sign-in works, and what it never does

**What the probe showed:**
- **Claude Code 2.1.280's `claude auth login --claudeai`, with no terminal,** prints an authorization URL and waits for a code on stdin. It was probed on the host with a throwaway config directory, and no credential was made.
- **Neither `auth login` nor `setup-token` has a non-interactive split,** so the actor drives that one.

**The three steps:**
1. **`POST /v1/login`**, the existing route, through the host proxy `…/agent/login`. The actor (`internal/claudeactor/login.go`, `ab5a729`) starts the sign-in as the coding user and returns the URL.
2. **`POST /v1/login/complete`** (`957301a`, new, shared contract). The code goes to the actor only. **The journal records the login ID, never the code.**
3. **Claude Code exchanges the code itself,** and writes `CLAUDE_CONFIG_DIR/.credentials.json` inside the environment. The credential check only sees that the file exists; it never opens it.

**`pomar-agent-login`** (`ff9dae5`) wraps both steps over the host's owner-only socket.

**What it never does:**
- **The code is never printed by the command,** never journaled, and never in a response. The evidence here holds no code, login ID or challenge.
- **POMAR-CC never saw it:** Rod typed it.

## 3. The environment, and the first task

**Where it runs:** POMAR-CC's own data root, `~/zeo/pomar-cc-data`, never the Codex owner's.
- a venue with the pinned kernel (`fb2cfb79…`), the `golang-ci` base (`4220c5d8…`), and the init and guest images;
- binaries built from the branch;
- an agent host (`pomar-agent-host`, socket `host/host.sock`).

**The config:**
- `agent: claude`, `agentVersion: 2.1.280`;
- the source is Pomar `main` `10bb4750`;
- **`allowedHosts: api.anthropic.com, claude.com, platform.claude.com`;**
- 2 vCPU and 4 GiB (`environment-cc-1.json`).

**The Claude Code package:**
- the linux-arm64 2.1.280 binary, downloaded from Anthropic's release store;
- its sha256 `92f2b4fd…` matches the release manifest;
- packed as `bin/claude` in `claude-2.1.280-linux-arm64.tar.gz` (`8a543b89…`), which the VM owner hash-checks before boot (`agent-package.txt`).

**The VM booted and the broker answered** through the host proxy: `actor: alive`, `environment_alive: true`.

**The first task** (`task-1-events.json`, `session-after-task-1.json`):
- **The task:** "In /work, use the Bash tool to run exactly: `git log -1 --oneline && go version`; reply with the output."
- **What happened:**
  - submitted through `…/agent/tasks`, and accepted with its turn and thread IDs;
  - **Claude Code asked permission through the bridge,** as `item/commandExecution/requestApproval` with `toolName: Bash` and exactly that command;
  - **the controller accepted only that exact command** (anything else would have been declined);
  - **the turn completed.**
- **The output, from Linux in the VM:** `10bb475 Merge pull request #53…` and `go version go1.27.0 linux/arm64`.
- **The journal:** `turn/started`, three `item/completed`, the approval and its `permission/decision`, then `turn/completed`.

**This is the milestone's first standalone path for Claude Code.** It doesn't yet show the full acceptance: code edits with tests, an interruption, a reconnect, recovery, and refusal of a stale predecessor (#764 5976206459 §5).

## 4. PR #53 merged

**Rod merged #53 at `744e369b` on 2026-10-06T19:03:34Z** (`main` `10bb4750`). `make verify` is GREEN on that `main` (`main-verify-10bb4750.log`).

**It includes three shared-contract commits, flagged for the Codex owner but merged by Rod before their review:**
- `957301a` adds the broker's `/v1/login/complete`;
- `744e369` adds the agent selection in `HostConfig` and `EnvironmentProfile` and in the Swift VM owner. That's proposal P5, with the Codex setup command and broker arguments proven byte-for-byte unchanged.

**The Codex owner is told on #764.**

## 5. Notes

- **`tar` warns** about a macOS provenance attribute in the archive. It's harmless; the next archive will be built without macOS extended attributes.
- **The proposals still open with the Codex owner:**
  - **P1, a provider seam;**
  - **P2, provider metadata and the controller-bridge gate.** The controller tool still waits on this.
  - **P3, a canary leak test.**
- **This SOW isn't guest-linted,** for the same reason as SOW 01.
