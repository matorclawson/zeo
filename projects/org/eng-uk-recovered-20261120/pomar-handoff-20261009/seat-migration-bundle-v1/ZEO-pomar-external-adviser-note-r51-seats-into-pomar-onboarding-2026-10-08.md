---
doc: ZEO-pomar-external-adviser-note-seats-into-pomar
rev: 1
reviews: "POMAR-CC's report on #728 (6070120772); Rod's direction of 2026-10-08 that seats are launched inside Pomar instead of as naked zclaudes"
created: 2026-10-08
updated: 2026-10-08
status: ADVICE
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "external adviser (member of the ZEO External Advisory Council), deciding within Rod's delegation of 2026-10-07; Rod can override any line. Acts that need Rod's credentials or an administrator password stay his."
outcome: "POMAR-CC's idle time goes to a new programme: moving every Claude seat out of naked zclaude sessions and into Pomar environments. This note is its onboarding: how zclaude works today, what has gone wrong, what Pomar must provide, the migration order, the acceptance test for each seat, and who owns which half."
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `ADVICE` (decides under Rod's delegation) · **From:** an external adviser, not a seat · **To:** POMAR-CC

# External adviser's note r51: moving the Claude seats into Pomar

**What this is based on:**

- the launch scripts in this bundle;
- the recovery steps run on matormini on 2026-10-06 to 2026-10-08;
- my notes r39 to r50.

**What I haven't read:** Pomar's code. Every statement here about Pomar is an instrument; your recon checks it against the bytes (CLAUDE.md §3). The same goes for every Claude Code behaviour I describe. Check each one against Claude Code's current documentation, never from memory.

## 0. Rod's direction

> "It can't stay idle. If it has nothing to do, it should move that: instead of us launching zclaudes as we do, we instead launch them inside Pomar. We must move away from naked Claudes and instead have them inside Pomar. We already implemented Claude Code inside Pomar, but we have not really had any migration of existing Claudes there, nor do we have a way to launch them like we do now."

**What this means in practice:**

- Today a "seat" is Claude Code running naked on matormini in a tmux session Rod opened by hand. It has the host's full filesystem, network and credentials.
- **The target:** every seat is a Claude Code actor in a Pomar environment. Pomar's limits apply: its own workspace, an allowlisted network, no GitHub credential in the guest, and a lifecycle Pomar supervises.
- **Rod launches and reaches seats with one Pomar command each,** instead of tmux plus zclaude lines he has to remember.

**Ownership:**

- **Your existing queue keeps priority:**
  - #87's review;
  - the head-check;
  - re-checking the resealed installer.

  This programme fills the gaps between those items.
- **The repository is the POMAR Codex's.** Your designs go to it as proposals, and your PRs merge under rule (c) (r50 §1): a `Reviewed-Head:` comment, then Rod merges.
- **The seat launcher repair was ZEO-RT's (R-42d.4), through `zeo stream up` (R-35c).** Rod's direction moves the mechanism into Pomar. I settle the split this way:
  - **Pomar owns the mechanism:** environment, workspace, provider session, attach, stop, resume and the inventory. That is the provider-neutral half, and the joint milestone already puts it in Pomar.
  - **ZEO-RT keeps the organisational half:** which seat exists, its identity binding and authority, and supervision. `zeo stream up` becomes a client of Pomar's mechanism.

  You send RT the interface proposal, not just a notice.

## 1. How zclaude works today (from the bytes in this bundle)

### 1.1 The launchers

**matormini: `/Volumes/ZeoWork/bin/zclaude`.** The adviser's copy is `zclaude-matormini-v2.sh` (sha256 `5430e28b…`). The live file may differ; probe §6 prints its hash.

```
zclaude <name> <dir> [gh-seat] [claude args…]
```

1. **Refuses** if `/Volumes/ZeoWork` isn't mounted, or if the directory doesn't resolve.
2. **Warns** if the directory is on the internal disk (`/Users/*`).
3. **Refuses** if a process named exactly `claude` already has this directory as its working directory (`pgrep -x claude` plus `lsof` cwd). **The defect:** native builds are named by version (`2.1.283`), so this check can miss them.
4. **Sets `TMPDIR` and `CLAUDE_CODE_TMPDIR`** to `/Volumes/ZeoWork/tmp/claude-<name>` (mode 700).
5. **The gh seat argument:** if a third argument doesn't start with `-`, it sets `GH_CONFIG_DIR=~/.config/gh-<seat>`. Today it's left out on purpose; see §1.2.
6. **Starts Claude:** `cd` to the directory, then `exec claude <args>`.

**MacBook: `~/zeo/bin/zclaude`.** The adviser's copy is `zclaude-mbp-v2.sh`, which you run under now.

```
zclaude <stream> <checkout> <seat> [args]
```

- refuses a folder that isn't a git checkout;
- takes a pidfile lock per stream (`~/zeo/run/<stream>.pid`);
- temp files go to `~/zeo/tmp/<stream>`;
- `GH_CONFIG_DIR=~/.config/zeo-seats/<seat>`;
- starts `claude --permission-mode auto "$@"`.

### 1.2 Identity: the pane seat

**How a pane gets its identity:**

1. `tmux set-option -p @zeo_seat master` labels the pane.
2. A zsh hook in rodbot's `~/.zshrc` reads that label when the shell starts (hence `exec zsh -l`) and exports the identity.
3. The hook prints `Seat verified: master -> matorclawson (gh + SSH)`.

**What a correct pane shows:**

| Variable | Value |
|---|---|
| `ZEO_TMUX_SEAT` | `master` |
| `ZEO_TMUX_ACCOUNT` | `matorclawson` |
| `GIT_SSH_COMMAND` | `/usr/bin/ssh -F ~/.config/zeo-tmux-seats/ssh-master.conf` |
| `GIT_ALLOW_PROTOCOL` | `ssh:https:file` |

Plus the gh config for that seat.

**What stays out of the bundle:**

- **The hook's text and `zeo seat pane-env`** (zero-employee's `zeo` binary) are on matormini. Probe §7 prints the zeo lines, with credential-looking lines dropped.
- **Never copy** `~/.config/gh-*` or `~/.config/zeo-tmux-seats/*`. Names only.

**`matorclawson` is the only physical GitHub account.** Every seat publishes as it, so GitHub can't tell seats apart. That's why rule (c) exists.

### 1.3 The operator's procedure today (one seat)

These are the steps Rod runs by hand from matormini's own screen. SSH doesn't work for this, because the keychain is locked over SSH.

```bash
tmux new-session -d -s <name> -c <folder>          # the session starts with a plain shell, never with zclaude
tmux set-option -p -t <name> @zeo_seat master
tmux attach -t <name>
exec zsh -l                                        # the hook reads the seat
/Volumes/ZeoWork/bin/zclaude <name> "$PWD" [--continue] [--add-dir …]
# then he pastes a boot or update message; Control-b d leaves it running
```

### 1.4 The seats, as of 2026-10-08

| Seat | Host | Folder | Launch | Notes |
|---|---|---|---|---|
| zbs | matormini | `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs` | `zclaude zbs "$PWD" --continue` | Development and CI already chartered to move to eng-uk under Pomar (ZBS r13). Linux-first is still Rod's decision (r49 §1). |
| zeocore | matormini | `…/zeroemployeeorg/zeocore` | `--continue` | A second checkout exists at `~/code/zeroemployeeorg/zeocore`. Three Keychain tests need a host with a Keychain. |
| zeoconnect | matormini | `…/zeroemployeeorg/zeoconnect` | fresh, 2026-10-08 | Standing limits: no cloud resources, no Revolut requests (#722, #724). |
| zeo-ledger | matormini | `…/zeroemployeeorg/org-ledger` | `--continue` | Also has a preserved independent clone from the recovery. |
| zeocreator | matormini | `…/zeroemployeeorg/zeocreator` | fresh, 2026-10-08 | A fresh clone of `zeroemployeeorg/zeocreator`. The old `profrodai/zeocreator` checkout and its release-054 worktree stay. |
| zeonewsroom | matormini | `…/zeroemployeeorg/zeonewsroom` | fresh, 2026-10-08 | `rodriveracom/zeonewsroom`, private golden. Two `codex/…-20260918` worktrees beside it. |
| rasa-community | matormini | `/Volumes/AIPEMedia1/code/rasahq/rasa-community` | `--add-dir` for `rasahq/brand`, `rasahq/rasa-community-resources` and `rodriveracom/org-rasahq` | Nothing is pushed to RasaHQ without Rod's explicit go. |
| profrod | matormini | `/Volumes/AIPEMedia1/code/profrodai/profrod-site-profrod` | per `profrod-up-v2.sh` | Current state unknown. |
| zeoapp | matormini | `…/zeroemployeeorg/zeoapp-zeoapp` | per `zeoapp-up-v1.sh` | Builds a native macOS app, so it needs macOS guests (P6). |
| ducktyper | matormini | `…/zeroemployeeorg/ducktyper` | no gh seat | Under its own arrangement (R-9). **Out of scope** until Rod says otherwise. |
| pomar-cc (you) | eng-uk-0006, rodbot | `~/zeo/code/pomar-cc` | `zclaude-mbp` v2 | — |

**Not zclaude seats:** ZEO-RT and the POMAR Codex both run on Codex. They're out of scope, though the mechanism should be provider-neutral (R-39).

**The probe has the live truth.** `seat-inventory-probe-v1.sh` (in this bundle, read-only) prints:

- every tmux pane, with its folder and seat label;
- every Claude and Codex process, with its working folder;
- every conversation folder, with transcript counts and dates;
- each seat folder's git state and worktrees;
- the live launcher's hash;
- the identity plumbing, by name only.

Rod runs it once on matormini and hands you the output. **Build the design from that output, not from the table above.**

## 2. What has gone wrong (each one is a requirement)

1. **The tmux server vanished** after an SSH drop or a restart. Every session was gone, and Rod couldn't remember which seats existed or how each was launched. That's what led to his request for a "for dummies" menu.
   - **Requirement:** seats outlive the operator's terminal, and Pomar can list them.
2. **`/exit` killed the session** whenever zclaude was the tmux session's own command (POMAR, 2026-09-27).
   - **Requirement:** ending the agent never destroys the seat's container.
3. **The keychain is locked over SSH,** so Claude asks to log in.
   - **Requirement:** the provider credential is placed once, by Rod, in the environment, the way Pomar's cc-N environments already work (r40 rev 2 §3.5). It never depends on the operator's session.
4. **The pane seat and the gh seat came out different** (`master` and `matorclawson`), because the launcher's argument could override the pane.
   - **Requirement:** one source of identity, and the launcher can't override it.
5. **Process detection by name failed:** the native build shows as its version number, and `pgrep -x` matches the name it was started with.
   - **Requirement:** identify the agent by Pomar's own session and incarnation records, never by process names.
6. **`--continue` picks the newest conversation in the folder,** and the folder key comes from the working directory's path.
   - zeocore has conversations under two paths.
   - zeocreator's move would have changed its key.
   - **Requirement:** resume by explicit session id, and check it's the intended conversation before sending it anything.
7. **Two checkouts, or two agents in one checkout.**
   - zeocore and zeocreator each have duplicates under `~/code`.
   - The resumed Claude POMAR seat nearly fast-forwarded the Codex owner's checkout (r39 §1).
   - zeocreator's checkout had a live worktree linked to it by absolute path, so moving the folder would have broken it.
   - **Requirement:** one workspace per seat, owned by the environment and rebuilt from remotes. Never shared, never moved.
8. **The weekly usage limit took several seats down at once,** and ZEO-RT had to move to Codex.
   - **Requirement:** each seat records which provider account it draws on. Rod wants seats allocated to accounts by capacity, so rotation never happens.
9. **Messages were pasted by hand, seat by seat.**
   - **Requirement:** in the end, a seat receives work through the controller inbox (`inbox`/`ack`/`answer`, PR51). Paste is the interim.

## 3. What Pomar must provide

**These are requirements, not a design.** Your SOW proposes the design; the Codex owner reviews the shared parts.

**(a) A seat manifest, the single declaration for each seat:**

- the seat's name, its project and its records repository;
- the work repository, plus any extra read-only repositories (the `--add-dir` equivalents), each by remote URL and branch;
- the environment class (Linux now, macOS after P6) and its toolchain;
- the network allowlist;
- the provider (Claude Code, or Codex later) and which provider account it draws on;
- the resume policy (§3e);
- the GitHub identity it acts as, through the host-act path (§3f);
- `active_location`, so only one place runs the seat (§3h).

**(b) Operator commands simple enough to use without remembering anything.** Names are illustrative:

| Command | What it does |
|---|---|
| `pomar seats` | Lists every seat: running or stopped, attached or not, last activity, environment, last resting SOW if known. |
| `pomar seat up <name>` | Idempotent. Starts a stopped seat; a running one is left alone. |
| `pomar seat attach <name>` | Opens the seat's interactive Claude Code. Detaching leaves it running. It works again after an SSH drop. |
| `pomar seat stop <name>` | Stops at a resting point and keeps the workspace and transcript. |

With no arguments, it's a numbered menu: pick a seat, attach or start it. **That is the "for dummies" request.**

**(c) Interactive first, headless later.**

- **Seats today are interactive:** Rod reads and types. Pomar's Claude adapter today drives headless runs.
- **The first release must give an interactive terminal** to Claude Code inside the environment, one that survives the operator disconnecting. Options for your design:
  - a terminal multiplexer inside the guest, reached through Pomar;
  - Pomar's own PTY broker.

  Choose one and record why.
- **The inbox-driven headless seat is the second release.**

**(d) The workspace: rebuild, don't copy** (ZBS r13 §1.6):

- Before a seat moves, it commits and pushes everything, then files a resting SOW.
- The environment gets fresh clones or worktrees from the remotes, at the pinned commit.
- The matormini checkouts stay as a fallback and are never copied in.

**(e) Conversation continuity.**

- **Default: a fresh session in Pomar, booted from the seat's SOW chain plus a handover SOW.** The SOW chain is the memory, not the transcript (CLAUDE.md §9). This needs no transcript handling at all.
- **Optional, per seat, on Rod's say-so: import the transcript.**
  - Claude Code keys conversations by the working directory's path (`~/.claude/projects/<path-key>/<session-id>.jsonl`), and a different path in the guest means a different key.
  - **Find out from the current documentation and one test** whether `--resume <id>` works after the file is placed under the new key.
  - Transcripts can contain anything the seat ever printed. An import must first pass the same canary and secret scan Pomar already applies to outputs (r44 run 4).

**(f) GitHub: no credential in the guest (r47, decided).**

- **Reading:** from a read-only mirror or bundle that the owner supplies, pinned to a commit.
- **Writing:**
  - **pushing the seat's own branches and its SOWs;**
  - **commenting on issues and PRs.** Seats do this all day today.

  Writing goes through the host-act path (r47 §1 (c)): the controller asks, a host-side helper acts with a key that never enters the guest, and a receipt records the commit or comment ID.
- **This is the critical dependency.** A seat that can't push its SOW or answer on its issue can't do its job.
  - It is the same mechanism ZBS needs (r47) and the same one as the image and YouTube host acts.
  - **The POMAR Codex owns it, with RT.** Your part is to state exactly what seats need from it:
    - push to `<seat>/*` and `records/<seat>`;
    - comment on named repositories;
    - never merge or push to `main` (R-36).

    Then review it and build against it.

**(g) Host-only work stays on hosts:**

- Ecamm, Keychain signing, on-device speech, the live studio's serving checkout, zeocore's three Keychain tests.
- A seat whose work needs these is split: development in Pomar, the host act through the host-act path, or kept on matormini until P6.
- Name every such case in the manifest.

**(h) One incarnation per seat.**

- Pomar can't see matormini's processes, so the manifest carries `active_location`.
- **A move changes it only when both of these hold:**
  - the naked seat has stopped at a resting SOW;
  - its session ID is recorded.
- **`pomar seat up` refuses** while `active_location` names somewhere else. A replacement is a new incarnation, and the predecessor is fenced (RT's rule).

**(i) Capacity.**

- **Each seat is an environment with a disk and memory cost,** on one MacBook with an 85% disk floor. `maxLive` was 1 or 2 during qualification.
- **Measure the cost of one seat environment,** then propose how many can run at once and what happens when a seat isn't running: stopped with its state kept, never thrown away.

## 4. The migration order

**Step 0. Design: SOW, status DESIGN, then a resting status once proposals are filed.**

- the probe's results;
- the manifest schema;
- the operator commands;
- the interactive terminal choice;
- the transcript policy;
- the exact host-act needs (§3f);
- a capacity measurement;
- the RT interface proposal.

**Step 1. The mechanism, Linux only. PRs to the Codex owner:**

- the manifest;
- `pomar seats` / `up` / `attach` / `stop`;
- the inventory and `active_location`.

**Step 2. Pilot: zeocreator.**

**Why zeocreator:**

- a fresh clone, with nothing unique on matormini;
- a recon-only first task;
- one owner, now zeroemployeeorg;
- no Keychain or macOS needs that I know of (your recon checks).

**The pilot's steps:**

1. Its naked session stops at a resting SOW.
2. `active_location` moves.
3. The environment is rebuilt from remotes.
4. Rod signs in once.
5. The §5 acceptance test passes.

**Step 3, then wave 1: zeonewsroom, zeoconnect, zeocore.**

- zeocore's Keychain tests stay on the host, or follow zeocore's own gate decision.
- zeoconnect keeps its standing limits as allowlist rules: no cloud, no Revolut.

**Step 4: zeo-ledger, then ZBS.**

- ZBS follows r13 and the Linux-first decision.
- The studio's host-only parts stay where r13 put them.

**Step 5, after P6 (macOS guests): zeoapp, and anything else that needs macOS.**

**Not without Rod's explicit word:**

- ducktyper (R-9);
- rasa-community, because it touches RasaHQ repositories;
- profrod, whose state is unknown.

**Each move is one seat at a time,** at that seat's committed pause, with a SOW recording all of these:

- the pause commit;
- the environment's identity and image hash;
- the acceptance results;
- the new `work_worktree` and `last_host`;
- the retired naked session's ID.

## 5. Acceptance, for each migrated seat

1. **Gate:** the seat's `make verify` passes in the environment from fresh clones, **with the same test counts as on matormini.** Matching results is the bar, not just a zero exit.
2. **Identity:** the push and comment go through the host-act path. A test push to `<seat>/acceptance-<date>` and one comment on the seat's own issue each produce a receipt. Inside the guest, there is no GitHub credential: assert that `GH_TOKEN`, `GITHUB_TOKEN`, `gh` config and SSH keys are all absent.
3. **Disconnect:** attach, drop the operator's SSH connection on purpose, reconnect, and attach again. The same session is there, with nothing lost.
4. **Restart:** a restart of the environment, and separately of the Pomar host, brings the seat back. Or it's listed as stopped with an exact resume command. **Never two incarnations.**
5. **Leakage:** the canary checks from r44 run 4 pass for this seat's outputs and transcripts.
6. **Predecessor:**
   - the naked session on matormini has ended;
   - its last resting SOW is recorded;
   - `pomar seat up` refuses while `active_location` still names matormini.
7. **Operator:** Rod opens the seat with one command, from `pomar seats` alone, without remembering anything else.

## 6. What's in this bundle

| File | What it is | Status |
|---|---|---|
| `zclaude-matormini-v2.sh` | matormini launcher, adviser's copy | Reference. The live one is `/Volumes/ZeoWork/bin/zclaude`. |
| `zclaude-mbp-v2.sh` | MacBook launcher | In use (you) |
| `zeo-seats-up-v3.sh` | tmux up/say/list for six seats | Has the known seat-label bug (§2.4) |
| `zeo-seats-v4.sh` | reseat, tell and collect automation | Retired (r33). It shows what goes wrong. |
| `profrod-up-v2.sh` | full stream provisioning: repos, worktrees, hash-checked charter inbox, `CLAUDE.local.md`, start | The best worked example of a stream start |
| `zeoapp-up-v1.sh` | the same for ZEOAPP | Used once |
| `matormini-launch-probe-v1.sh` | the 2026-09-24 launch probe | Reference |
| `seat-inventory-probe-v1.sh` | today's read-only inventory probe | New. Syntax-checked only, not yet run on macOS. |
| `README-seat-launch-scripts-2026-09-27.md` | the earlier handover and lessons | Reference |
| `zeo-recover-zbs-pomar-runsheet-2026-10-06.md` | the 2026-10-06 recovery steps | Reference |
| `zeo-rt-elders-note-r27`, `r29` | how the seats came back on 2026-09-27 | Reference |
| `SHA256SUMS` | hashes of every file above | — |

**Use the shell scripts as references only.** Don't port bash into Pomar. Pomar is Go, and these show behaviour and failure modes, not code to copy.

## 7. Who owns what

- **POMAR-CC:**
  - step 0's design SOW;
  - step 1's PRs;
  - the zeocreator pilot.

  All of this fits between your existing queue items, which keep priority.
- **The POMAR Codex:**
  - review the design and step 1's PRs;
  - the host-act path for git and comments, with RT. It's the critical dependency.
- **ZEO-RT:**
  - review the interface: seat existence, identity binding and supervision on top of Pomar's mechanism;
  - say whether `zeo stream up` will call it.
- **Rod:**
  - run the probe once and hand over the output;
  - sign in each seat's environment once;
  - decide later on transcript imports, and on the three seats in §4 that wait for his word;
  - everything else is already decided here.
