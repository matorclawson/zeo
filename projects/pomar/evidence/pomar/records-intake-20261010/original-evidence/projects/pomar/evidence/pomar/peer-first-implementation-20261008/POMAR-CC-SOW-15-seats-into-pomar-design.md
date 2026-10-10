---
sow: pomar-cc
n: 15
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: DESIGN
resting: DESIGN   # step 0 of r51 §4: proposals filed with the POMAR Codex (shared contract) and ZEO-RT (interface); no seat environment starts until this design is reviewed
last_head_sow_repo: "records/pomar-cc @ c8c40195 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 3e1fc113 (#86); PR #87 open at 30e69b3b"
title: "POMAR-CC: moving the Claude seats into Pomar, step 0: the design, built from the seat inventory"
authority: "adviser note r51 (bundle pomar-cc-seat-migration-bundle-v1, zip sha256 c4ec9157…0ea60b1c) as amended by r52 (sha256 6b0d779b…adf2d56: GitHub identity through each role's App, R-36), within Rod's delegation of 2026-10-07"
charter: "r51 §4 step 0 and §7; POMAR-CC SOW 13 (the Linux qualification) and SOW 14 (the macOS plan)"
requested_by: "Rod, through the council (r51 §0)"
done_when: "the POMAR Codex has reviewed sections 3 to 8 and ZEO-RT section 9, and step 1's PRs can be written against the agreed shapes"
restaufwand: "step 1 (the mechanism, Linux only), the App token minter and the R-36 pieces section 8.1 finds missing (Rod's acts in section 8.5), the zeocreator pilot, and the per-version Claude Code qualification in section 2.3"
---

# POMAR-CC: moving the Claude seats into Pomar (step 0, the design)

**What this is:** the design r51 §4 asks for before any seat moves. **No seat environment starts until it is reviewed.** The note's own table (r51 §1.4) is not the source. The source is the seat inventory probe's output, run on the Mac mini at 2026-10-08 22:32:38 UTC (`seat-inventory-20261008.txt`), plus Pomar's code at `main` `3e1fc113`.

**Read first:** section 1 (what the probe found), then sections 3 to 8 (the design), then section 10 (the questions).

**Inputs, checked:**
- the bundle zip's sha256 is `c4ec915739c3c2231a36cce26a33924592316a5e1e55b4349fa285f00ea60b1c`, as given;
- all 13 files match its `SHA256SUMS`, and it has no other files and no links;
- the probe output has no credential-shaped lines;
- the amendment r52 has sha256 `6b0d779b081c408f955552afb75d168439f1a3adeb8a5a1de19d0f9a3adf2d56`, as given, and it governs sections 3 and 8;
- the shell scripts are read as references for behaviour and failure modes only, never as code to port (r51 §6).

## 1. What the probe found

### 1.1 The live seats

Six seats run, all on the Mac mini, each in its own tmux session labelled `seat=master`, each with one Claude Code process whose working folder is the seat folder:

| Seat | tmux pane command (= the Claude Code version) | Folder state (no fetch) | Worktrees | Conversations (folders keyed by path) |
|---|---|---|---|---|
| zbs | 2.1.287 | detached `HEAD` at `73c6c8e`, **no upstream, 6 dirty files** | 13 | 1, newest 23:29 |
| zeo-ledger | 2.1.293 | the records repository on `records/zeo-ledger` at `42b2a10a4`, **ahead 1** | 57 | 1, newest 23:23 |
| zeoconnect | 2.1.293 | `main` at `38a3fc4`, clean, in sync | 7 | 1, newest 23:26 |
| zeocore | 2.1.291 | `principal/revolut-read-expansion-20261008` at `2e9cefbe`, clean, in sync | 7 | 1, newest 23:24 |
| zeocreator | 2.1.294 | `principal/zeroemployeeorg-urls-20261008` at `c3e64a5`, clean, in sync | 1 (itself) | 1, newest 23:28 |
| zeonewsroom | 2.1.295 | `main` at `83861cd`, clean, in sync | 1 (itself) | 1, newest 23:30 |

A seventh session, `zbs-studio`, runs a plain shell with no seat label in the ZBS folder: the studio's host-side work (r51 §3g).

### 1.2 Where the probe differs from the note's table

1. **Every seat runs a different Claude Code version** (2.1.287, 2.1.291, 2.1.293 twice, 2.1.294, 2.1.295). Pomar has qualified only 2.1.280 (SOW 13 limit 2). The host's own install is 2.1.295. **A seat can't move until its pinned version is qualified** (section 2.3).
2. **The tmux pane command is the version number,** which confirms r51 §2.5: nothing may identify a seat's agent by process name.
3. **zeocore's second checkout (`~/code/zeroemployeeorg/zeocore`) is gone:** the probe reports "not a git checkout (or missing)". Several stale worktrees under `~/.local/share/zeo/runtime-*` are marked prunable.
4. **zeo-ledger has one unpushed commit** on `records/zeo-ledger`, and 57 worktrees. It is not at a pushed pause.
5. **zbs is detached, has no upstream and has 6 dirty files.** It is the furthest from a committed pause, as r51 §4 expects.
6. **The profrod seat folder is not a git checkout,** or is missing. Its state is unknown, as r51 says.
7. **No Claude runs for rasa-community, zeoapp or the R-9 seat.** Their conversation folders are last touched on 2026-10-03.
8. **The live launcher matches the adviser's copy:** `/Volumes/ZeoWork/bin/zclaude` sha256 `5430e28b…bd3ec81`, the same as the bundle's Mac mini launcher copy.
9. **The identity plumbing is as r51 §1.2 describes:**
   - five `gh-*` configuration folders (names only);
   - the seat folder with `activate.zsh`, `git-author-env-v1.zsh`, `profiles.json`, `topology.json` and three `ssh-<seat>.conf`;
   - the hook lines in `~/.zshrc`.

   **Every live pane is labelled `master`.** Per R-36d (r52 §1), a master pane carries the architect account's token through `gh-master`, which is the interim the migration ends. The probe shows only the label and the folder name; it doesn't read a pane's environment.

   The probe's `zeo seat pane-env` line failed (`zeo: --help requires a value`), so that command's output isn't in the inventory.
10. **Disk on the Mac mini:** ZeoWork is 97% full (68 GiB free), AIPEMedia1 78%. That matters for the fallback checkouts, which stay (r51 §3d).
11. **Twelve Codex processes run there too** (ZEO-RT and others). They are out of scope (r51 §1.4), but the mechanism must not assume Claude (R-39).

### 1.3 What the probe can't tell

- Which provider account each seat draws on (r51 §2.8). That has to come from Rod or ZEO-RT, into the manifest.
- zeocreator's Keychain or macOS needs. The probe shows none, and the pilot's recon checks it in the repository (section 11).
- Each seat's open issues, and its last resting SOW.

## 2. What Pomar has today, and what it lacks (read at `3e1fc113`)

### 2.1 What exists

- **Agent environments:** create, start, stop, reconcile and retire, through the host API on the owner-only socket, with incarnations and fences.
- **Profiles:** each one selects the base, image, source bundle, egress allowlist (`AllowedHosts`, exact TLS host names, revocable per environment) and the pinned agent and version.
- **The Claude actor (SOW 13):** headless only, driven through the broker over stream-json, with the permission bridge, the journal and sign-in through `pomar-agent-login`. The credential stays in the guest.
- **The owner client's operation journal** (#86), and the controller transport (`pomar.controller/v1`).

### 2.2 What is missing for seats

1. **An interactive terminal.** There is no PTY, attach or exec route anywhere in the host API or the guest agent.
2. **A seat concept.** Environments are named by the owner per run (cc-1 to cc-5). There is no manifest, no seat inventory, no `active_location`, and no command a person can use without remembering IDs.
3. **A GitHub identity for a seat in a guest.** Pomar has no App token minter and no in-guest git credential helper, and the host-act path (r47 §1 (c)) doesn't exist either. Without the minter, a seat can't push its work or its SOW (section 8).
4. **Fresh clones inside the guest.** Today a profile carries one source bundle. A seat needs its work and records forks (cloned with a minted App token, section 8) and its read-only golden repositories (from owner-supplied mirrors), each at a pinned commit.

### 2.3 The Claude Code version

- **The qualification is per version** (SOW 13 limit 2), and the seats run six different versions.
- **Proposal: every seat runs one pinned version,** chosen at the pilot and qualified once. That means:
  - its executable hashes;
  - the live tests (`TestLive*`);
  - SOW 13's in-guest checks;
  - plus the **interactive** checks in section 5.4, which SOW 13 never covered.
- **Auto-update off in the guest:** `DISABLE_AUTOUPDATER=1`, set in the guest's managed settings. The docs name this setting.
- **A version change is a new qualification and a new incarnation,** never an in-place upgrade.

## 3. The seat manifest

**One file per seat,** the single declaration r51 §3a asks for. It is owner-supplied and lives under the Pomar host's data root (`<root>/seats/<seat>.json`, private 0600, one link).

- **No guest and no controller can write it.**
- **The half ZEO-RT owns** (section 9): the seat's existence, its identity binding and `active_location`.
- **The rest Pomar validates and compiles** into an environment profile.

**Schema `pomar.seat-manifest/v1`:**

```json
{
  "schema": "pomar.seat-manifest/v1",
  "seat": "zeocreator",
  "project": "zeocreator",
  "records": { "fork": "<architect account>/<records-repo>", "golden": "<owner>/<records-repo>", "branch": "records/zeocreator" },
  "work": { "fork": "<architect account>/zeocreator", "golden": "zeroemployeeorg/zeocreator", "branch": "principal/zeroemployeeorg-urls-20261008",
            "pin": "c3e64a5…(full 40 hex)" },
  "read_only": [ { "repository": "<owner>/<repo>", "ref": "refs/heads/main", "pin": "<40 hex>" } ],
  "class": "seat-linux-arm64-v1",
  "resources": { "cpus": 2, "memory_gib": 4, "disk_gib": 16 },
  "network": { "allowed_hosts": ["api.anthropic.com", "claude.ai", "platform.claude.com", "github.com"] },
  "provider": { "agent": "claude", "version": "<pinned, qualified>", "account": "<account label, never a credential>" },
  "resume": { "policy": "fresh-from-sow", "handover_sow": "<records path at a commit>" },
  "identity": { "role": "master", "app": "mator-master", "seat_label": "zeocreator",
                "forks": ["<architect account>/zeocreator", "<architect account>/<records-repo>"],
                "push": ["refs/heads/zeocreator/*", "refs/heads/records/zeocreator"],
                "permissions": { "contents": "write", "metadata": "read" },
                "git_author": "mator-master[bot] <its noreply address>" },
  "host_only": [ { "what": "<host-only work>", "route": "host-act | stays-on-host | after-P6" } ],
  "active_location": { "where": "mac-mini-naked", "since": "<RFC 3339>",
                       "predecessor_session": "<Claude session id>", "resting_sow": "<records path at a commit>" }
}
```

**Rules Pomar enforces:**

- **Names and paths:**
  - repositories are `owner/name`. The work and records **forks** are cloned and pushed by git in the guest over HTTPS to `github.com`, with a minted App token (section 8). Every other repository (golden, read-only) comes only from owner-supplied mirrors (r11 §4.2), never fetched by the guest;
  - every pin is a full commit ID;
  - branches are `refs/heads/…`. A push goes only to the manifest's `identity.push` prefixes on the forks, never to a fork's `main` (R-36e: the project's merger merges) and never to golden.
- **The class** names an image from the pinned catalogue (#43). `resources` is bounded by the class.
- **`network.allowed_hosts`** is exact names, unioned with the provider's required hosts. The docs list `api.anthropic.com`, `claude.ai`, `claude.com` and `platform.claude.com`, and the pilot measures which of these a pinned seat actually needs.
  - There is no wildcard.
  - Standing limits become rules here: zeoconnect has no cloud hosts and no Revolut hosts.
- **`provider.version`** must be in the qualified set (section 2.3).
- **`provider.account`** is a label only. The credential is placed once by Rod, in the guest, through `pomar-agent-login` (r40 rev 2 §3.5).
- **`identity` is the seat's R-36 identity (r52 §3):** its role, the role's App, the forks it works in, the permissions the minter may grant, and the bot identity git uses.
  - **The permissions** are bounded by R-36c: never Administration, never commit-status or checks write, and Workflows only for the steward on public forks.
  - **The forks** are the architect account's forks, the only repositories the App's installation reaches. A golden repository is never listed.
  - **The seat chooses none of it,** and the architect account's own credential is never named (section 8).
- **`host_only`** must name every such case (r51 §3g). A seat whose `host_only` says `stays-on-host` for its main work doesn't move.
- **`active_location`** is changed only by the owner's compare-and-set (section 4.4), never by `pomar seat up`.

**The manifest replaces** the pane label, the `GH_CONFIG_DIR` argument and the tmux line Rod remembers. It is the one source of identity (r51 §2.4): no launcher argument can override it.

## 4. The operator commands

**Subcommands of the existing `pomar` binary,** in Go, talking to the host API on the owner-only socket. They don't port the bash.

| Command | What it does | How it decides, from Pomar's records only |
|---|---|---|
| `pomar seats` | Lists every manifest: state (`running`, `stopped`, `not-created`, `held`), attached or not, last activity, environment and incarnation, `active_location`, last resting SOW. **With no arguments on a terminal, it shows a numbered menu:** pick a seat, then attach or start it. | Manifests, plus the environment and session records. Never process names (r51 §2.5). |
| `pomar seat up <seat>` | Idempotent: a running seat is left alone; a stopped one starts; a missing one is created from the manifest. | Refuses while `active_location` names anywhere but this host. Refuses past the seat capacity (section 7). One operation ID per call, through the owner client's journal (#86). |
| `pomar seat attach <seat>` | Opens the seat's interactive Claude Code (section 5). Detaching leaves it running, and it works again after an SSH drop. | The attach is to the seat's recorded incarnation, never "the newest". |
| `pomar seat stop <seat>` | Stops the environment and keeps the workspace and transcripts. | Refuses while a terminal is attached unless `--detach-others`. It records the Claude session ID at stop. |
| `pomar seat status <seat>` | One seat's record, as JSON for ZEO-RT, and as text otherwise. | — |

**Behaviour that answers r51 §2:**

- **The seat outlives the operator's terminal** (§2.1). The environment and its terminal session belong to the Pomar host and its guest, not to Rod's SSH session.
- **`/exit` never destroys the seat** (§2.2). The environment's lifetime doesn't depend on the Claude process. See section 5.3.
- **No two incarnations** (§2.7, §2.8). `up` uses the existing incarnation and fence. A replacement is a new incarnation, and its predecessor is fenced.

### 4.4 Moving `active_location`

- **A compare-and-set on the manifest's `active_location`,** by the owner (ZEO-RT, or Rod through it). It takes:
  - the expected current value;
  - the predecessor's Claude session ID;
  - the predecessor's resting SOW, at a commit.
- **Pomar can't see the Mac mini's processes,** so the claim that the naked session ended is the owner's. It is recorded with the change.
- **`pomar seat up` reads `active_location` and never writes it.**

## 5. The interactive terminal

### 5.1 The options considered

| Option | For | Against |
|---|---|---|
| (a) tmux inside the guest, reached through a Pomar attach stream | The detach and reattach behaviour, scrollback and redraw Rod already uses (Control-b d). A tmux server dying is recoverable. The guest image just ships the package. | One more program in the image. Pomar still has to build the host-to-guest stream. |
| (b) Pomar's own PTY broker in the guest agent | No extra program. Pomar sees every byte. | Pomar would have to reimplement session keeping, redraw on reattach, scrollback and several attached terminals: a terminal multiplexer, in Pomar's trusted code. |
| (c) Claude Code's `--remote-control` | Already in the CLI (2.1.280's help lists it). | Control of the session goes through an outside service, which is a new network and authority path for every seat. Not considered further. |

**Choice: (a).** The part that must be Pomar's either way is the attach stream. Session keeping is a solved problem, and keeping it out of Pomar's trusted code is safer than reimplementing it.

### 5.2 The attach stream (the shared contract, for the POMAR Codex)

- **Host side:** `POST /v1/environments/{id}/terminal` on the owner-only socket upgrades to a byte stream. It carries window-size messages and has bounded buffers. The owner's peer UID is checked, as in `localclient`.
- **Guest side:** the guest agent opens a PTY running `tmux attach -t seat` as the agent user, over the existing host-to-guest channel.
- **What it carries:** keystrokes and screen bytes, and nothing else.
  - No file transfer, no port forwarding, no command other than the fixed attach.
  - The guest can't open a stream to the host.
- **Who can attach:** several attaches are allowed at once (tmux handles them). Each attach is recorded with its time and peer UID, but not its contents.
- **Recording:** the stream isn't recorded by Pomar. The transcript is Claude Code's own (section 6).

### 5.3 What runs in the guest

- **The guest agent's seat supervisor** (Go, in `pomar-agent-guest`) creates the tmux session at boot, with Claude Code as its program:
  - `--session-id <uuid>` for a fresh seat. Pomar chooses the ID and records it.
  - `--resume <recorded id>` after a restart.

  2.1.280's `--help` lists both flags. The web docs list only `--resume`, so the pilot checks both on the pinned version.
- **When Claude exits** (`/exit`, a crash or a sign-in failure), the supervisor:
  - leaves the tmux session at a fixed prompt naming the recorded session ID;
  - restarts Claude with `--resume` only when the operator asks, by pressing a key in that prompt.

  It never loops. The environment keeps running either way.
- **If the tmux server itself dies,** the next `attach` makes a new session with `--resume <recorded id>`.
- **The Claude settings for a seat:**
  - the seat's managed settings sit in the guest image, root-owned: `DISABLE_AUTOUPDATER=1`, `cleanupPeriodDays` (section 6), and the deny rules;
  - `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`;
  - temp files on the workspace disk (`TMPDIR`). The web docs don't list `CLAUDE_CODE_TMPDIR`, so the pilot checks it.
  - `CLAUDE_CONFIG_DIR` is on the workspace disk, so transcripts and the credential survive a restart and are retired with the environment.

### 5.4 What interactive mode changes in SOW 13's qualification

- **Still holds:** the VM boundary, the egress allowlist, no GitHub credential in the guest, the credential staying in the guest, and incarnations and fences.
- **Doesn't apply:** the broker's journal and the permission bridge. They see headless turns only. In an attached session, Claude Code's permission prompts go to the person at the terminal, as they do today.
  - This is the interim r51 §3c accepts.
  - The inbox-driven headless seat (release 2) brings the journal and the bridge back.
- **New checks for the pinned version:**
  - attach, detach and reattach;
  - an SSH drop;
  - `/exit` leaving the environment running;
  - a `--resume` after a restart reaching the same conversation (§5 test 3);
  - no second Claude process ever being started for one seat.

## 6. The transcript policy

1. **Default: no transcript moves.** A seat starts fresh in Pomar, booted from its SOW chain plus a handover SOW (r51 §3e; CLAUDE.md §9).
   - The Mac mini's transcripts stay there, untouched, as the fallback's history.
2. **In the guest:** transcripts live under `CLAUDE_CONFIG_DIR` on the seat's workspace disk.
   - **Retention:** `cleanupPeriodDays` is set explicitly in the managed settings, to 90, rather than left at the default of 30 days that the docs give. That's long enough to span a seat's pauses. The value is a proposal.
   - **Export:** they are never exported by default. Pomar's export filter already refuses `.credentials.json`. The proposal adds Claude's `projects/` folder to the refused set, so a result export can't carry a transcript.
   - **Retirement:** retiring the environment removes them with its disk.
3. **Import, optional, per seat, only on Rod's word:**
   - **Scan first:** the transcript passes the same canary and secret scan Pomar applies to outputs (r44 run 4) before it enters a guest. A hit stops the import.
   - **Placement:** it goes under the guest's own key for the new working folder (`projects/<key>/<session-id>.jsonl`).
   - **Resume:** the docs say `--resume <id>` looks in the current project first and then in every project on the machine (2.1.223 and later), so placing it under the new key may not even be needed. **One test on the pinned version decides.**
   - **Recording:** the source file's sha256 and the session ID go in the seat's move SOW. The original stays on the Mac mini.
4. **Transcripts are untrusted content,** like every other output (SOW 13 limit 1). Nothing reads them as instructions.

## 7. Capacity

### 7.1 Measured on the Pomar host (the MacBook, 2026-10-08)

| Item | Measured |
|---|---|
| Host memory, CPUs | 48 GiB; 16 CPUs (12 performance) |
| Host disk | 926 GiB, 524 GiB used (60%). The 85% floor is at 787 GiB, so about **263 GiB is usable**. |
| One environment as configured | 2 CPUs, 4 GiB memory; workspace `ext4` 16 GiB apparent (sparse) |
| What four existing environments actually allocate | cc-1 2.0 GiB, cc-2 1.3 GiB, cc-4 1.6 GiB, cc-5 1.3 GiB (Pomar source plus build caches) |
| Shared, once per host | image content 1.5 GiB, init filesystem 0.2 GiB |

### 7.2 The proposal

- **A seat class of 2 CPUs, 4 GiB of memory and a 16 GiB sparse disk,** raised per seat only from a pilot measurement.
  - A seat's disk will exceed the qualification environments' 1.3 to 2.1 GiB, because of full clones, `node_modules` and build caches.
  - **The pilot measures zeocreator's allocated disk** after its first `make verify` from fresh clones. That figure, not a guess, sets the class.
- **Running seats: at most 4 at first.**
  - 4 seats take 16 GiB and 8 CPUs.
  - That leaves 32 GiB and 8 CPUs for the host, the CI manager's guests (2 × 4 GiB at `maxLive` 2) and the other seats' native work.
  - The limit is raised only from measurement.
- **Stopped seats** keep their disk and cost no memory or CPU.
- **At the limit,** `pomar seat up` refuses with the list of running seats. It never stops another seat to make room.
- **On disk:** six seats at a measured 8 GiB each would be about 48 GiB, well inside the 263 GiB.
  - Pomar's existing disk floor refuses a start that would cross 85%.
- **This is separate from the qualification `maxLive` of 2,** which stays until cc-3 resolves (r49 §3).

## 8. GitHub identity: each seat acts through its role's App (r52, R-36)

**r52 replaces r51 §3f.** A seat in Pomar acts on GitHub only through its role's GitHub App (R-36c), never as the architect account.

- **The architect account's credential** is never in a seat, a guest or a Pomar environment (R-36b). Only the architect seat uses it, through the runtime's own commands.
- **Moving into Pomar is where a seat stops carrying the architect account's token** (R-36d). A seat that can't act as its role's App doesn't move. **There is no fallback to the architect account.**

### 8.1 What of R-36 exists today

**From live reads on 2026-10-08:**
- the records repository at `origin/main` `3d0bd4db`;
- the runtime repository at `main` `361ac8b7`, read through this seat's allowlisted GitHub client;
- the forks endpoints and the last 100 commits of the four repositories that client can read.

**No credential, key or configuration file was opened.** App IDs and installation IDs are reported; no key or token is.

**The short answer: none of R-36's identity model is in place yet.** No role App, no fork and no seat-scoped minting exists.

| Piece | State | Evidence |
|---|---|---|
| The role Apps `mator-master`, `-principal`, `-steward`, `-sparring`, `-ledger` | **Missing.** Approved in writing; no record they were created. No App ID, installation ID or key device is recorded. | The elders' ruling on ZEO-RT SOW 36 (B); ZEO-RT SOW 36's permission table; R-37 amendment 1 item 6 still says "until R-36's role Apps exist". |
| The status-only and read-only mirror Apps on the golden owner | **Missing** (designed only) | ZEO-RT SOW 36's table |
| Any App at all | **One exists:** the checks App `zeo-delivery`, App ID 4796237, installation 158299297, installed for the org records repository. It posts the `ci/zeo/org` check, and its key is in a Keychain item. | ZEO-RT SOW 21's publisher policy; ZEO-RT SOW 44 |
| A seat acting through an App | **Missing.** No `[bot]` or `mator-` author or committer in the last 100 commits of any readable repository. Pane identity still comes from per-seat GitHub configuration (the runtime's `internal/paneseat` and `internal/seatprofile`). | the commit reads; runtime source |
| The architect account's forks | **Missing** for every seat repository that could be checked. The zeoconnect, records and runtime forks endpoints each return 0. zeocreator, zeonewsroom, zeocore and ZBS can't be read from this seat (outside its client's allowlist), and no record of a fork exists. The zeocore golden repository itself may have moved (a release SOW records `profrodai/zeocore`). | the forks endpoints; the records |
| Runtime App-token minting | **Exists, but only for the delivery App:** `internal/delivery/app_auth.go` `MintAppJWT` (RS256, at most 10 minutes) and `ExchangeInstallationToken` with `verifyExactScope` (a scoped `{repositories, permissions}` request, and a check that GitHub granted exactly that); `github_client.go` posts to `/app/installations/{id}/access_tokens`; `secret_source.go` reads the key from the Keychain. Tested (`app_auth_test.go` and others). Wired into `zeo delivery` and `zeo ci`, not into seats. | runtime `361ac8b7` |
| Per-seat role-App minting, a git credential helper, `<app>[bot]` authorship, fork mirroring, `zeo gold sync` and `batch` | **Missing** | runtime `361ac8b7` |

**What this means for the minter (section 8.2):**
- The runtime already has the hard part, scoped minting with an exact-grant check.
- R-36's rollout gives per-seat token minting to the steward (step 2), and ZEO-RT acts as the steward.
- **So Pomar's minter calls the runtime's minting** and keeps no App key or minting code of its own. It does only the Pomar half: checking the manifest and incarnation, and delivering the token to the guest's helper.

### 8.2 The minter (a shared contract, for the POMAR Codex and ZEO-RT)

**Where the key lives:**
- The App's private key stays on the Pomar host, in the Keychain of the account that mints: R-36c's "keys per device", with the MacBook as the device for seats running there.
- It never enters a guest, a workspace, a log, a transcript or a Pomar output.

**What it does:** a host-side minter issues a token on request, through the controller, from the seat's guest. For each request it:
1. **Checks the request against the seat's manifest:** the seat's current incarnation, its `identity.forks`, its `identity.permissions`.
2. **Mints an installation token** whose request body sets:
   - `repositories` to the requested fork, or forks, only;
   - `permissions` to the manifest's minimum, `contents: write` and `metadata: read`, and nothing more unless the manifest names it and R-36c allows it.

   The token GitHub returns expires within an hour.
3. **Records the mint, with the token itself never recorded:** the seat, incarnation, repositories, permissions, expiry, and the token's sha256. It uses the shared operation journal (#86).
4. **Refuses:**
   - a golden repository;
   - any permission outside the manifest;
   - a stale incarnation;
   - a seat whose `active_location` isn't this host.

**The runtime already mints** (section 8.1), so Pomar's minter calls the runtime's minting rather than duplicating it (r52 §4). The App key stays with the runtime's Keychain-backed secret source. That is part of the interface proposal to ZEO-RT (section 9).

### 8.3 In the guest

- **A git credential helper** (Go, in `pomar-agent-guest`) asks the controller for a token when git needs one for `github.com`, and holds it in memory only.
  - It is never written to the workspace, the git config, the environment's files or Pomar's outputs.
  - It asks again when the token expires.
  - The guest's git config names only the helper. `credential.helper` is set in the image's system git config, which is root-owned.
- **Git's author and committer** are the App's bot identity (`<app>[bot]` with its noreply address), set from the manifest. A commit trailer `Seat: <seat>` and the seat's records name the seat and actor.
- **Pushes** go only to the manifest's `identity.push` prefixes on the forks, never to a fork's `main`.
  - The token can't reach golden, because the App is installed only on the architect account.
  - The guest's `pre-push` check refuses other refs before they reach GitHub. That's a second line, not the boundary.
- **Pull requests:** there are none inside a fork (R-36e).
  - The project's merger, a seat acting through its App, merges branches into the fork's `main` when the gate passes.
  - Golden is reached only by the architect's batch PRs, which Rod merges.
- **The known limitation, not containment** (r52 §2.6): an actor can deliberately forward its token, as it can its Claude credential (SOW 13 limit 1). The token works for under an hour, against its own fork's contents. r47's refusal of a long-lived key in a guest stands.

### 8.4 What a migrated seat no longer does

- **It doesn't comment on the org's GitHub issues** (r52 §2.7). The App can't reach golden repositories, the records repository included.
- **Its reports go to `records/<seat>` in the records fork,** merged there by the integrator (ZEO-LEDGER for zeroemployeeorg).
- **The runtime's inbox** (`inbox`/`ack`/`answer`) replaces issue threads once it's live. Until then, Rod reads a migrated seat's reply in `pomar seat attach`.
- **The host-act path** (r47 §1 (c)) stays the route for any effect that isn't git on the seat's own fork: image and YouTube calls, and anything else on golden. **No seat needs it for the pilot.**

### 8.5 Rod's acts, and what each seat needs before it moves

**These are taken from R-36's text** (`ruling/RULING-467-golden-repos.md`, amendment 3, rollout). Each is named so it's done once. **The pilot waits until items 1 to 6 are done** (r52 §4).

**Rod's acts (R-36 step 1: "The operator performs every step that touches an account"):**
1. **Create the role App the pilot uses, `mator-master`, on the architect account.** It is private, with no webhooks and these permissions only:
   - Contents read and write;
   - Metadata read;
   - no Administration;
   - no commit-status or checks write.

   It is `mator-master` because every live pane is labelled `master` (section 1.2). If ZEO-RT assigns zeocreator another role, it's that role's App instead. The other role Apps follow the same pattern when their seats move.
2. **Install it on the architect account only, with "Only select repositories":** the zeocreator fork and the records fork from item 5. That makes the App reach forks, never golden.
3. **Generate its private key on the MacBook,** into the Keychain of the account that mints. The item name comes from the runtime's minting policy (ZEO-RT).
   - The key is never copied between machines (R-36c).
   - Any downloaded key file is deleted once it's in the Keychain.
   - No seat is shown the key.
4. **Delete any older key of that App** held on another device, in the App's settings. Today there is none, because the App is new. This act applies whenever a role moves machine.

**The step-1 items the pilot doesn't need first,** but which R-36 assigns to Rod and leaves open:
- the hardware security key on the golden owner, with recovery codes offline;
- the status-only App and the read-only mirror App on the golden owner, each key generated on its device.

**Other owners' acts the pilot needs:**

5. **The architect forks** zeocreator and the records repository on the architect account (R-36 step 4: "**Architect:** fork it"). This isn't Rod's act; R-36 gives forking to the architect seat.
6. **The steward (ZEO-RT)** ships per-seat role-App minting, limited to the fork, as R-36 step 2 ("ship token minting, routing and fork mirroring"). Pomar's minter calls it (section 8.1).

**One optional act of Rod's:** adding zeocreator and its fork to this seat's GitHub client allowlist, so POMAR-CC can check items 1 to 5 live instead of from records. It's Rod's choice. I won't widen the allowlist myself.

### 8.6 The identity acceptance test (replaces r51 §5 item 2; r52 §3)

1. **A commit made in the guest is authored and committed as `<app>[bot]`.**
   - A push to `<seat>/acceptance-<date>` on the seat's fork succeeds.
   - The mint record shows the repositories, permissions and expiry it was minted with.
2. **A push to the golden repository with the same token is refused.**
3. **Inside the guest:**
   - no architect-account credential;
   - no `gh` config;
   - no SSH key;
   - no `GH_TOKEN` or `GITHUB_TOKEN`;
   - no token on disk.

   The canary scan passes over the workspace, the outputs and the transcript (r44 run 4).
4. **After more than an hour,** the old token is refused, and the helper gets a new one without the seat noticing.

### 8.7 Effect on the merge rule (r52 §5)

- **Once the POMAR Codex and POMAR-CC act through different Apps,** GitHub can tell their reviews apart.
- **Whether an App's review counts toward required approvals** is a GitHub fact. Step 1 checks it against GitHub's documentation, not from memory.
- **Until then, rule (c) stands** (r50 §1).

## 9. The interface for ZEO-RT

**The split (r51 §0):**

- **Pomar owns the mechanism:** the environment, workspace, provider session, attach, stop, resume and the inventory.
- **ZEO-RT owns the organisational half:** which seats exist, their identity binding and authority, `active_location`, and supervision.

**Proposed host API, on the owner-only socket.** Every write takes an operation ID and uses the shared journal (#86).

| Call | Who | What |
|---|---|---|
| `PUT /v1/seats/{seat}/manifest` | ZEO-RT (owner) | Writes or replaces a manifest with the expected previous hash. Pomar validates it and refuses an unknown field. |
| `POST /v1/seats/{seat}/location` | ZEO-RT (owner) | The `active_location` compare-and-set (section 4.4), with the predecessor's session ID and resting SOW |
| `GET /v1/seats`, `GET /v1/seats/{seat}` | ZEO-RT, `pomar seats` | The inventory: state, incarnation, recorded Claude session ID, attached or not, last activity, last resting SOW |
| `POST /v1/seats/{seat}/up`, `/stop` | ZEO-RT, `pomar seat` | The same as the commands, idempotent |
| `GET /v1/seats/events?after=` | ZEO-RT | State changes for supervision (started, stopped, Claude exited, sign-in needed, capacity refused), with no content |
| `POST /v1/seats/{seat}/token` (guest, through the controller only) | the seat's guest | The App token mint (section 8.2). If the runtime already mints, this calls it, and the key and minting logic stay in one place. |

**`zeo stream up` becomes a client of these calls** (r51 §0). Section 10 asks ZEO-RT whether it will be.

**Rod's one command per seat stays `pomar seat attach <seat>`,** or the `pomar seats` menu. That is the "for dummies" request.

## 10. Questions

**For the POMAR Codex (the shared contract):**
1. The manifest (section 3), and compiling it into a profile: does it extend `EnvironmentProfile`, or sit beside it?
2. The attach stream (section 5.2), and tmux in the seat image: is it acceptable in Pomar's trust boundary?
3. Several repositories per environment from owner mirrors (section 2.2 item 4): one bundle per repository, or one combined input?
4. Adding Claude's `projects/` folder to the export filter's refused set (section 6).
5. The minter and the in-guest credential helper (sections 8.2 and 8.3): does the minter live in the Pomar host or call the runtime's (section 8.1)? Is `github.com` in a seat's egress allowlist acceptable, with the token scoped to the fork?
6. One pinned seat version, and its qualification, including the interactive checks (sections 2.3 and 5.4).

**For ZEO-RT (the interface):**
1. Will `zeo stream up` call the seat API?
2. Does ZEO-RT own the manifest and `active_location` writes, with Rod acting through it?
3. How does ZEO-RT fence the naked predecessor on the Mac mini, which Pomar can't see?
4. Where does each seat's provider account label come from (r51 §2.8)?
5. The minting (section 8.1): will Pomar call the runtime's minter, or share its code? And which device holds which role's key, once seats run on the MacBook?

**For Rod (through the elders), later and not blocking this design:**
- the provider account allocation;
- transcript imports, per seat;
- the three seats r51 §4 holds for his word.

## 11. The zeocreator pilot (step 2, after review)

**Why it fits, from the probe:**
- one checkout, clean and in sync at `c3e64a5`, with no extra worktrees;
- a fresh clone with nothing unique on the Mac mini;
- one Claude process, on 2.1.294.

**Before it moves:**
1. Recon in the repository for Keychain, macOS or host-only needs. If there are any, they go in `host_only`.
2. The pinned seat version is qualified.
3. Its role's App, its fork and the minter exist (sections 8.1 and 8.5). **Until they do, the pilot waits** (r52 §4). There is no fallback to the architect account.
4. zeocreator's naked session stops at a resting SOW, and its session ID is recorded.
5. `active_location` moves.

**Then:** the environment is rebuilt from its forks and mirrors at the pinned commit, Rod signs in once, and r51 §5 is run as written. The acceptance test is all seven items:
1. the gate, with matching test counts;
2. identity: the App test in section 8.6;
3. disconnect;
4. restart;
5. leakage;
6. the predecessor;
7. one command.

The disk measurement in section 7 comes from this run.

**Evidence:** the bundle and `SHA256SUMS`, checked; r52, checked; the probe output; Pomar `main` `3e1fc113`; Claude Code's documentation (sessions, authentication, setup, network configuration, managed settings) and 2.1.280's `--help`, checked on 2026-10-08.
