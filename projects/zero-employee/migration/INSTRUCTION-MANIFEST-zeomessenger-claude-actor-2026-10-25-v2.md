**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING` · supersedes INSTRUCTION-MANIFEST-zeomessenger-claude-actor-2026-10-25.md (commit b79bfbec), after the external council's review of 25 Oct

# Instruction manifest v2: the zeomessenger seat's Claude actor

**What this is:** the first worked example of the per-seat instruction manifest. The council's verdict: **not yet a migration acceptance result.** It describes a newly started actor, and the stale mail skill is still offered to it.

**What changed from v1:**
- two checkpoints instead of one;
- the launch settings recorded;
- one handover entry point;
- conclusions scoped to this actor;
- full identities and hashes;
- preserved evidence, with a reproduction step for each "loaded" claim.

**Author:** the Architect.
**Evidence cutoff:** 2026-10-25T15:48:23Z. The session log then had 190 lines, sha256 `44b4f740a66bcb0c39e08a58224b1a76335a4504383f75cc83ec537fd98d3c64`.

## 1. Identity

| Field | Value |
|---|---|
| Seat | `zeomessenger` (mailbox `zeomessenger`, tmux session `zeomessenger-maintainer`) |
| Host | Mac mini, user `rodbot` |
| Harness | Claude Code 2.1.310 |
| Actor | pid 41321, started 2026-10-25T15:20:04Z by the operator |
| Session | `573ea388-9dac-4afd-86b0-03f224f43aa1` |
| Session log | `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeomessenger/573ea388-9dac-4afd-86b0-03f224f43aa1.jsonl` |
| Checkout | `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger`, `main` at `9d9f0e5149b36e7077df34fbcf1c449c5bd9d020`, with preserved uncommitted changes |
| Account | the host's one shared Claude Code login (`~/.claude`), inferred, not verified per process |

## 2. Launch configuration

- **Command, as `ps` shows it:** `claude --permission-mode auto --settings {"disableAllHooks":true}`, followed by a prompt to read HANDOVER-v3. Evidence: `actor-41321-process-1549Z.txt`.
- **Authority and reason:**
  - the council's recovery direction says "Disable mail-related hooks for this actor, while retaining unrelated required controls";
  - the operator's 15:12Z direction says "mail hooks isolated as already directed".
  - The reason is containment: two earlier Claude actors on this seat grew to 28 GB and 51 GB, and hooks ran just before the stall. That implicates the hook path but does not prove it.
- **What was disabled:** the 7 user-level hooks in `~/.claude/settings.json`, all of them mail hooks (`user-hooks-disabled-by-launch.json`):

| Event | Command | Function lost |
|---|---|---|
| SessionStart | `zmsg notify --hook SessionStart --tmux` | mail banner at start |
| SessionStart | `zmsg wake --interval 60` | mail wake watcher |
| Stop | `zmsg wake --interval 60` | wake when idle with mail |
| Stop | Messenger `hooks/launcher wake` | same, through the deployed launcher |
| UserPromptSubmit | Messenger `hooks/launcher notify` | mail digest injected at each prompt |
| FileChanged (`.zeo-doorbell`) | Messenger `hooks/launcher doorbell` | doorbell wake |
| Notification (`idle_prompt`) | Messenger `hooks/launcher doorbell --idle` | idle-prompt wake |

  There are no project or managed hook settings. `disableAllHooks` would also remove plugin hooks; none were observed. A test launch with this setting registered 0 hooks (15:15Z).
- **How the necessary function is supplied now:**
  - mail awareness comes from the actor polling `zmsg pending --json` itself;
  - HANDOVER-v4 section 5 makes that explicit (at the start, about every 30 minutes, at each stop).
  - **Gap found:** HANDOVER-v3's reading list skipped the older sections that said this. The actor polled twice anyway (log lines 84 and 95, 15:30Z), but no instruction told it to. v4 closes the gap.
- **Zero hook events is an observation, not a conclusion.** It shows that no hook ran. It does not show that the hooks' functions are unnecessary.
- **Condition for restoring or replacing them:**
  1. Messenger's digest cap and bounded prompt-hook cache are reviewed;
  2. zeo-rt deploys them;
  3. the council's matched hook measurements pass (small, large and unavailable-backend inputs; output bytes, duration, memory, surviving children).

  The Architect then decides whether to relaunch the seat with hooks.

## 3. Required instructions: offered, loaded, read

| Instruction | Canonical source (full hash) | Installed location (full hash) | Match | Received | Evidence |
|---|---|---|---|---|---|
| Handover | `HANDOVER-v3.md` at launch. Now `HANDOVER-v4.md`, the single entry point; v1 to v3 are history | Architect evidence folder | — | **Read** (Read tool), 15:19 to 15:20Z | session log; v4 not yet read at cutoff |
| Repository instructions | `AGENTS.md` at `9d9f0e5149b36e7077df34fbcf1c449c5bd9d020`, sha256 `7dc26dc76bf9df964baa030d8226d13d1ab25ec1d8b00799a813901ab20af779` | the checkout | yes | **Loaded automatically** as project instructions, 15:20:04.686Z | `line-13-instructions-AGENTS.json`: the embedded content plus one trailing newline hashes to `7dc26dc7…` |
| Mail skill | `deploy/skills/zeo-messenger/SKILL.md` at zeomessenger `015491d06af3f897dbaf28be792f0dc6deb01735`, sha256 `38146d9ef8073434c41892abac624c31a53c71c7f41339f360f77262a619b3ba` | `~/.claude/skills/zeo-mailbox/SKILL.md`, sha256 `978e2eeb2ccef4399c8952924688a150d954ec9e0ae379778eeacb419a4d2b4e` (9 Oct hand copy) | **no** | **Offered**, not loaded (no Skill call at cutoff) | `line-10-skill_listing.json`; semantic diff in `MAIL-SKILL-SEMANTIC-DIFF-2026-10-25.md` |
| Other skills | vendor-managed (Anthropic built-ins and Claude Code bundled skills) | user and plugin locations | — | **Offered**: 33 entries, 1 organisation-owned; none loaded | `line-10-skill_listing.json` |
| Mail hooks | — | user settings | — | **Disabled** by launch setting | section 2 |

**To reproduce:** the evidence is in `/Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/manifest-evidence/`. The sha256 of its `SHA256SUMS` is `e587e4cfdc701b72ff4dc44c82a1b0367392ed2cddc4725de1394c1a26a8720f`.
- **AGENTS.md:** load `line-13-instructions-AGENTS.json`, take `attachment.files[0].content`, append `\n` and hash it.
- **The skills offered:** list the `- name:` lines in `line-10-skill_listing.json`.
- **The full log:** `session-573ea388-lines-1-190-at-1548Z.jsonl` is the log at the cutoff (same hash as above).

## 4. What this shows (scoped to this actor)

1. **This actor took its operating instructions from the handover and AGENTS.md, not from the mail skill.** AGENTS.md says "p2 expects no answer: never reply to one"; the skill it was offered lacks that rule. Had it loaded the skill, it would have received conflicting instructions. The wording of that rule is itself under review: see the semantic diff, section 3.
2. **Under this launch, in this repository, this actor was offered one organisation-owned skill** (the stale user-level mail skill). This is not a general rule about discovery in other harnesses or repositories.
3. **The handover chain was a defect:** three files were apparently current, and the newest skipped a binding rule. It is now one file.

## 5. Template for every migrated seat (to zeo-rt-seats and zeo-rt)

**Checkpoint A, before activation. Nothing starts until it passes:**
- **the seat's required set,** small and based on its responsibilities: the handover, the repository instructions, the mail skill, and only the organisation skills its duties need (not every skill everywhere);
- for each required item: the canonical source with revision and full hash, the installed location with full hash, match or mismatch, and the discovery path under the actual launch settings;
- **the launch settings:** command, hooks on or off, the authority and reason, the functions disabled, how they are supplied now, and the condition to restore them;
- **one current handover,** with history linked;
- **conflicts:** any consequential conflict between instructions is resolved before activation. A source and installed hash mismatch on a required item blocks activation.

**Checkpoint B, after the first bounded task:**
- what the actor actually loaded or read, from its own session log, with "offered", "loaded" and "read" kept separate;
- whether it followed the required workflow;
- the evidence cutoff, the full actor and session identity, and preserved log excerpts.

The first hour's observation may supplement A and B; it is not the first acceptance check.

**Acceptance facts are kept separate:**
1. process started;
2. instructions received;
3. exclusive ownership of the seat;
4. message routing works;
5. one useful task completed.

## 6. This actor's status against the template

| Fact | Status at cutoff |
|---|---|
| Process started | yes, 15:20:04Z |
| Instructions received | handover v3 read; AGENTS.md loaded; mail skill **mismatched and offered**, so the instructions do not pass |
| Exclusive ownership | the Codex actor 96808 ended at 15:15:50Z and is not on the waker's list; no other actor for the seat observed |
| Message routing | outbound only: zmsg works as `zeomessenger`; inbound is by polling, hooks off |
| Useful task | in progress: `make verify` running; its first mail to the Architect has not arrived |

**Next proof (council):** a Codex replacement with the corrected instruction set, exclusive ownership of the seat, working message routing and one useful completed task.
