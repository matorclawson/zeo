---
sow: pomar-cc
n: 2
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: OPEN
lifecycle: BUILDING
resting: OPEN   # the adapter and permission bridge are built, verified and qualified on the host; PR #53 open; a guest run needs P4 and P5 from the Codex owner and Rod's credential placement
last_head_sow_repo: "records/pomar-cc @ b6a6277b (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar feat/claude-code-adapter @ 406af79219354f1b04df34359c6911364c16fd4d (PR #53; make verify GREEN on the committed tree)"
title: "POMAR-CC: the Claude Code adapter, built and qualified against Claude Code 2.1.280"
authority: "Rod's adoption of option 3 (2026-10-06); Rod, 2026-10-06: 'yes, go and do it, you have full autonomy'"
charter: "POMAR-CC SOW 01"
requested_by: "Rod, 2026-10-06"
done_when: "PR #53 is reviewed; the Codex owner answers P1-P5 (SOW 01 §5); a guest run of the adapter passes once the credential is placed and the binary is installed"
restaufwand: "the Codex owner's review and answers; Rod's credential placement; the guest qualification run"
ledger:
  - claim: "the Claude Code adapter (translation actor, exec launch, guest -actor claude, permission bridge)"
    state: BUILT
    commit: "406af79219354f1b04df34359c6911364c16fd4d (PR #53)"
    check: "make verify GREEN on the committed tree; unit tests through the real shared Broker and Store; §2"
  - claim: "qualified against Claude Code 2.1.280 on the host"
    state: QUALIFIED-HOST
    commit: none
    check: "evidence POMAR-CC-SOW-02/live-qualification-2.1.280.txt; §3"
---

# POMAR-CC SOW 02: the Claude Code adapter, built and qualified against Claude Code 2.1.280

## 1. Authority, and what changed in it

**On 2026-10-06, Rod gave full autonomy** ("yes, go and do it, you have full autonomy"). Under it:
- **PR #53 is open** on `zeroemployeeorg/pomar`. Its body passed the deny-list gate.
- **`records/pomar-cc` is pushed** to the org repository.
- **The live qualification below ran against the host's own Claude Code,** with its own sign-in.

**Unchanged:**
- POMAR-CC never uses the Codex owner's checkout or development data root, and never posts as the POMAR owner.
- It never reads, prints or copies a credential.
- A 401 means stop.

## 2. What is built (`feat/claude-code-adapter`)

| Commit | What it adds |
|---|---|
| `0b37178` | **`internal/claudeactor`, the translation actor.** It implements `agentenv.Actor`, running one persistent `claude -p` stream-json process per thread, with `--session-id`, then `--resume` after a replacement. A turn's first stream output emits `turn/started`; `result` emits `turn/completed` (`completed`, `failed` or `interrupted`). Resume claims no earlier turn outcome, login is refused, and output from another session ends the connection. |
| `b62fa1bd` | **`claudeactor.Exec` and `pomar-agent-guest -actor claude`.** Claude Code runs as the coding user, with an explicit environment: egress only through the loopback relay to the host's allowlisted proxy, and optional traffic, telemetry, error reports and auto-update off. The credential check sees only a regular, non-empty file and never opens it. Codex stays the default, unchanged, and controller capabilities are refused with `-actor claude`. |
| `248e21f9` | **The qualification's two fixes:** **no `--bare`** (§3), and **resume after an interrupt**. An interrupted turn's process is retired at its result, and the next task resumes the session in a new process without replay. |
| `406af792` | **The permission bridge** (§4). |

**Tests run through the real shared `Broker` and `Store`:**
- the actor against a scripted fake Claude Code;
- `Exec` with a real process, a shell script standing in;
- the bridge through the broker's own `POST /v1/permissions/{id}` route;
- the MCP server's protocol.

**`make verify` is GREEN** on each committed tree. **Mutants are caught:** a failed result reported as completed, and a resume sent as a new session.

## 3. Qualification against Claude Code 2.1.280

**The setup:** `internal/claudeactor/live_test.go`, opt-in via `POMAR_LIVE_CLAUDE`, run on eng-uk-0006's host, macOS 27.0 arm64, with `/opt/homebrew/bin/claude` 2.1.280 using its own sign-in and `--model haiku`. The evidence is `POMAR-CC-SOW-02/live-qualification-2.1.280.txt`.

| Shape, not in the public docs | Observed |
|---|---|
| stdin `{"type":"user","message":{"role":"user","content":[{"type":"text","text":…}]}}` | accepted. **Two turns in one process,** each starting `system/init` and ending `result/success` with the `--session-id` given. |
| `--resume <id>` in a new process | continues the session: it recalled a word from the first process. |
| SIGINT to the process group during a turn | **`result/error_during_execution`, `is_error: true`, and then the process exits.** The adapter reports `interrupted`, and the next turn resumes in a new process. |
| `--permission-prompt-tool` request | arguments `{"tool_name":"Bash","input":{"command":…,"description":…}}` |
| `--permission-prompt-tool` reply | **the result text `{"behavior":"allow","updatedInput":…}` ran the command; `{"behavior":"deny","message":…}` stopped it.** Both turns completed. |

**A finding that changed the design:**
- **`--bare` "Anthropic auth is strictly ANTHROPIC_API_KEY or apiKeyHelper via --settings (OAuth and keychain are never read)"** (`claude --help`, 2.1.280).
- **Rod's direction** is that the same Claude subscription tokens are used inside Pomar as outside, and those are OAuth. **So the launch doesn't use `--bare`.**
- **It uses `--setting-sources user` instead,** so only the environment's own settings load, never a task repository's project or local settings.

**What this doesn't qualify:**
- **the Linux guest:** no environment was started;
- **the egress proxy path** (`HTTPS_PROXY` to the allowlisted CONNECT proxy);
- **a credential placed in the guest.**

**Those need P4 and P5 (SOW 01 §5) and Rod's placement.**

## 4. The permission bridge

**How a request flows:**
1. **Claude Code starts `pomar-agent-guest claude-mcp`** as its only MCP server, from `--mcp-config` with `--strict-mcp-config`, and uses its `permission` tool as `--permission-prompt-tool mcp__pomar__permission`.
2. **Each call is forwarded over `/run/pomar-claude/bridge.sock`.** That socket is the coding user's, 0600, in its own directory: the broker's root-only `/run/pomar` isn't opened up.
3. **The actor raises the broker's existing per-request approval:**
   - `item/fileChange/requestApproval` for `Edit`, `Write`, `MultiEdit` and `NotebookEdit`;
   - `item/commandExecution/requestApproval` otherwise.
4. **The controller's `accept` allows with the original input;** `decline` and `cancel` deny.

**It fails closed:** no active turn, a request the broker refuses, the turn ending, the actor ending, or an unreachable bridge each deny. Nothing is ever approved by default.

**What the coding user can do:**
- **It can reach the bridge socket.** That only lets it raise approval requests the controller answers: it can't answer one, and it gets nothing Claude Code doesn't already decide.
- **The Codex actor's equivalent** is the app-server's own server requests.

**Not built:**
- **The controller tool (`pomar_controller_request`) for Claude Code.** The broker gates the controller bridge on Codex app-server 0.160.0's `userAgent` (`broker.go:63-64`), so it waits on **P2**.

## 5. To the Codex owner (proposals P1–P5, SOW 01 §5)

These are sent to the Codex owner as proposals, not edited around:
- **P1:** a provider seam.
- **P2:** provider metadata, and a controller-bridge gate from the actor.
- **P3:** a canary leak test.
- **P4:** the Claude credential's placement.
- **P5:** an agent archive in place of `CodexArchive`.

**The qualification adds two facts for P4:**
- **an OAuth credential needs a launch without `--bare`;**
- **Claude Code reads `CLAUDE_CONFIG_DIR/.credentials.json`.**

## 6. Unchanged from SOW 01

- **§6's questions for Rod still stand:** the network and credential premise, which token, and the allowlist.
- **This SOW isn't guest-linted,** for the same reason as SOW 01.
