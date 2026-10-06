---
sow: pomar-cc
n: 1
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: OPEN
lifecycle: BUILDING
resting: OPEN   # read and designed; the adapter is next, in ~/zeo/code/pomar-cc on feat/claude-code-adapter; no live runs
last_head_sow_repo: "records/pomar-cc @ 2a0bcbf3 (org main), base of this commit; a fresh clone at ~/zeo/code/org-pomar-cc"
last_head_work_repo: "zeroemployeeorg/pomar main @ 2cadf31847b43921dc328e5542d810ffd6bd227d (merge of #51); a fresh clone at ~/zeo/code/pomar-cc"
title: "POMAR-CC: Claude Code as a Pomar actor, under the Codex owner's stream: what is built, and how the Claude adapter plugs in"
authority: "Rod's adoption of option 3 (2026-10-06), on the external adviser's note r40 rev 2 (#728 6019896157)"
charter: "the adviser's paste-ready message in r40 rev 2 §5, adopted by Rod"
requested_by: "Rod, 2026-10-06: 'yes, do this, we need that urgently'"
done_when: "the Claude adapter drives Claude Code through the shared environment, submission, inspection, event and controller-request machinery, with focused tests, on a reviewable branch; shared-contract changes are proposals to the Codex owner"
restaufwand: "the adapter and its tests; the Codex owner's answers on the proposals in §5; Rod's answers in §6; any live run waits on Rod's go"
ledger:
  - claim: "the agent environment's credential, network and adapter boundary, read at 2cadf318 and recorded with files and lines"
    state: RECORDED
    commit: none
    check: "§3"
  - claim: "the driving mechanism for Claude Code, chosen with reasons"
    state: DECIDED
    commit: none
    check: "§4"
---

# POMAR-CC SOW 01: Claude Code as a Pomar actor: what is built, and how the adapter plugs in

## 1. Ownership and scope

**Rod adopted option 3 on 2026-10-06** (the adviser's note r40 rev 2, #728 6019896157).
- **Codex keeps the POMAR stream:** its checkout, the development data root and the daemon.
- **This session is POMAR-CC:** Claude capacity to make Claude Code a supported Pomar actor alongside Codex, under Codex's ownership of the stream.
  - Its record is this SOW chain.
  - It never posts as the POMAR owner and runs no scheduled jobs.
  - **It starts no live environment or attempt until Rod says so.**
  - It never reads, prints or copies a credential.

**The work tree:** `~/zeo/code/pomar-cc`, branch `feat/claude-code-adapter`, from `origin/main` `2cadf31847b43921dc328e5542d810ffd6bd227d` (the merge of #51). The base hash was confirmed before branching.
- **It's a fresh clone of the public repository,** not a worktree of `~/zeo/code/pomar`.
- **Why:** the note's own command fetches into `~/zeo/code/pomar`, and the same note says never to fetch into it. That checkout is also the Codex owner's preserved original (#764). A fresh clone satisfies both rules.

**The records:** a fresh clone of the org repository at `~/zeo/code/org-pomar-cc`, branch `records/pomar-cc` from org `main` `2a0bcbf3`. It stays clear of Codex's `records/pomar` lane.

## 2. What was read

- **Pomar at `2cadf318`:**
  - `docs/agent-environments.md`, `docs/agent-controller.md`;
  - `internal/agentenv/*.go`;
  - `cmd/pomar-agent-guest`, `cmd/pomar-agent-host`, `cmd/pomar-shim`;
  - `host/Sources/PomarHostCore/AgentEnvironment.swift`.
- **The adviser's note r40 rev 2** (#728 6019896157), and the #764 handover and rulings.
- **Claude Code's documentation** (code.claude.com: headless, sessions, cli-reference, mcp, authentication, network-config).
- **The flags of the Claude Code installed on this Mac** (2.1.280, Rod's Homebrew cask), checked against its `--help` output. No credential was read.

## 3. Findings, with files and lines

### 3.1 The credential, as built: sign-in inside the guest, nothing copied in

- **Nobody places a Codex credential.** The coding agent signs in inside the guest with a device code:
  - `POST /v1/login` journals a control operation and calls `account/login/start` with `type=chatgptDeviceCode` (`internal/agentenv/broker.go:293-335`, the call at `:325`);
  - the device code goes back to the HTTP caller only, and isn't journaled (`broker.go:334`; `docs/agent-environments.md:45`).
- **Where it lives:** Codex's own file store, `CODEX_HOME=/pomar/job/.codex`, selected with `-c cli_auth_credentials_store="file"` (`cmd/pomar-agent-guest/main.go:58,60`).
  - That directory is mode 0700 and owned by uid 1000, the coding user (`AgentEnvironment.swift:77,79`);
  - it persists across restarts on the retained root filesystem (`AgentEnvironment.swift:64-65,106`).
- **Nothing is copied, mounted or relayed:** "Device-code sign-in occurs inside the guest; host credential caches are never copied into it" (`docs/agent-environments.md:24-25`).
  - The host starts the helper with an explicit minimal environment: "no host credential environment inheritance" (`internal/agentenv/host.go:424-425`);
  - `ReadHostConfig never creates or reads a credential store` (`host.go:745`).

### 3.2 The network, as built: no interface, and egress limited to exact hosts on 443

- **"There is no guest network interface"** (`docs/agent-environments.md:20`). The VM is made with `network: nil` and `networking: false`, `config.interfaces = []`, and an empty resolver (`AgentEnvironment.swift:101-102,113,118`).
- **The only way out** is a loopback-to-vsock relay to a **host CONNECT proxy**. `internal/agentenv/egress.go:52-60` refuses unless the method is CONNECT, the port is 443, the host is in the allowlist, the lease isn't revoked, and fewer than 64 connections are open.
  - It resolves on the host and refuses any non-public address (`egress.go:63-73`);
  - `Revoke()` closes every live tunnel (`egress.go:43-50`).
  - **The allowlist** is the owner's `allowedHosts`, in the host config or a named profile (`host.go:47,63,78`), and it's checked at startup (`host.go:170-172`).
- **The coding process is pointed at it** with `HTTPS_PROXY=http://127.0.0.1:7072` and the same for `HTTP_PROXY` and `ALL_PROXY` (`main.go:60`).
- **On the adviser's §3.5 item 2,** "worth knowing which one Codex built": **the built egress is limited, not open.** A leaked token could reach only the owner's listed hosts on 443. That is the containment the adviser called the strongest improvement, and it's already in place.

### 3.3 A discrepancy, for Rod

**The note's premise differs from the code at `2cadf318`.** The note says the same Claude tokens are used inside Pomar as outside, that the credentials live inside the environment, and that the environment has its own network rather than a path through the Mac. The code instead shows:
- sign-in inside the guest, with no token placed;
- no guest interface, with egress through the Mac's own CONNECT proxy.

**Either a deployment differs from the merged code, or the premise needs correcting.** §6 asks.

### 3.4 Paths a credential could still leave by (the adviser's §3.5 item 1)

**What the code already protects:**
- **The credential file is outside the workspace:** `/pomar/job/.codex` against `/work`.
- **`GET /v1/result` exports only** `git diff HEAD` and the untracked files under `/work`. Absolute paths, `../` and symlinks are refused (`broker.go:520-568`, `:536`, `:541`).
- **The journal drops authentication messages** (`broker.go:81,86-88`) and keeps only the numeric RPC error code (`rpc.go:21-27`).
- **Codex's stderr isn't exported** (`main.go:70`).

**What it doesn't protect:**
- **The agent can read its own credential.** It runs as the uid that owns the store, with `"sandbox": "danger-full-access"` (`broker.go:165,222`). The note accepts this.
- **`Store.Observe` journals `item/*` params verbatim, with no redaction** (`state.go:502-569`; the filter is at `broker.go:93-95`), and `GET /v1/result` returns the session snapshot, events included (`broker.go:569`).
- **A file the agent copies into `/work`** reaches the diff or the untracked export.

**The only leak test is synthetic:** an `account/updated` observation must not enter the snapshot (`broker_test.go:166-172`). **No canary test covers events, the diff, the untracked export or `vm.log`.**

### 3.5 The adapter boundary

**The one plug-in point is `Actor`** (`broker.go:23-28`):

```go
type Actor interface {
	Call(context.Context, string, any) (json.RawMessage, error)
	Notify(string, any) error
	Answer(json.RawMessage, any) error
	Done() <-chan struct{}
}
```

**`*RPC` implements it** over newline-delimited JSON-RPC (`rpc.go:31-150`). The broker feeds every inbound message to `Broker.Observe` (`broker.go:83`).

**Codex's method names live in `Broker` itself:**
- `initialize`, then `initialized`;
- `account/read`, `account/login/start`;
- `thread/start` (with `approvalPolicy: on-request` and optional `dynamicTools`), `turn/start`, `thread/resume`, `turn/interrupt` (`broker.go:50-71,116,165-184,222,492`);
- the server requests `item/commandExecution/requestApproval` and `item/fileChange/requestApproval`, answered with `{"decision":accept|decline|cancel}` (`broker.go:98,437,451`);
- `item/tool/call` for the controller bridge (`broker.go:90-91`).

**Payload parsing** reads `threadId`, `turn.id` and `turn.status`, and `thread.turns[]` for recovery (`state.go:54-103,400-458,519-565`).

**What's hardcoded for Codex:**
- the adapter metadata, `"provider":"openai","name":"codex-app-server","version":"0.160.0"` and `pomar.codex-capabilities/v1` (`broker.go:291`);
- the guest launch (`main.go:34,58-61`);
- the `CodexArchive` host fields (`host.go:42-43`).

**There's no provider abstraction beyond `Actor`.**

### 3.6 The controller bridge (#51)

**It's specific to Codex app-server 0.160.0:**
- `thread/start` registers `pomar_controller_request` through `dynamicTools` (`controller.go:59-64`; `broker.go:166-174`);
- the native call arrives as `item/tool/call` (`controller.go:171-251`);
- the reply is written with `Actor.Answer` as `{"contentItems":[{"type":"inputText","text":…}],"success":…}` (`controller.go:255-333`).

**The doc says it "requires requalification before supporting another adapter/version"** (`docs/agent-controller.md:11-17`).

### 3.7 Claude Code: the facts the adapter uses

**Verified in `claude --help` (2.1.280):**
- `-p` with `--input-format stream-json` and `--output-format stream-json` (with `--verbose`), for a bidirectional session on stdio;
- `--session-id <uuid>` and `--resume`;
- `--permission-prompt-tool <mcp tool>`;
- `--mcp-config` with `--strict-mcp-config`;
- `--bare`, `--settings` and `--setting-sources`, to skip user configuration and hooks;
- `--allowedTools` and `--disallowedTools`.

**Documented** (code.claude.com):
- the output events `system/init`, `assistant`, `user` and `result`;
- transcripts under `CLAUDE_CONFIG_DIR`, and a resume that works after a kill;
- `HTTPS_PROXY` support;
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`, `DISABLE_TELEMETRY` and `DISABLE_ERROR_REPORTING`;
- `CLAUDE_CODE_OAUTH_TOKEN`, from `claude setup-token`;
- the hosts needed: `api.anthropic.com`, and for sign-in `claude.ai` and `platform.claude.com`.

**Not in the public docs:**
- the stdin message shapes of `--input-format stream-json`;
- an in-band interrupt;
- the exact reply schema of a `--permission-prompt-tool`.

**The consequence:** like Codex's experimental app-server API, **the Claude adapter must pin one Claude Code version and qualify those shapes against that exact binary.**

## 4. The decision: how the adapter drives Claude Code

**Chosen: a guest-side translation actor that implements the existing `Actor` interface.**
- **The process:** it runs one persistent `claude -p --input-format stream-json --output-format stream-json --verbose` process per incarnation, with:
  - `--session-id` for the first thread, and `--resume` after a replacement;
  - `--bare --strict-mcp-config --mcp-config <Pomar's MCP server>`;
  - `--permission-prompt-tool mcp__pomar__permission`.
- **The translation:** it maps the `Broker`'s calls and notifications onto Claude Code's messages.
- **The tool:** a small stdio MCP server, part of the adapter, carries `pomar_controller_request` and the permission tool.

| What the `Broker` does (Codex vocabulary) | What the Claude actor does |
|---|---|
| `initialize`, `initialized` | starts the process; returns a `userAgent` naming the pinned Claude Code version |
| `account/read` | reports `authenticated` from the configured credential being present, never its value (§6 Q1) |
| `thread/start` | allocates a session UUID and starts with `--session-id`; returns `{thread:{id}}` |
| `thread/resume` | restarts with `--resume <id>`; returns the thread |
| `turn/start` | writes one stream-json user message and returns a turn ID; emits `turn/started` |
| assistant and tool messages | emitted as `item/*` notifications, so the existing journal, events and limits apply |
| `result` message | emits `turn/completed`, with `status` `completed`, or `failed` when `is_error` |
| `turn/interrupt` | interrupts the turn (SIGINT to the process group, or the control message, whichever qualification shows) and reports `interrupted` |
| a permission-tool call | emits `item/commandExecution/requestApproval` (or the file-change form); the broker's `Answer` becomes the tool's allow or deny |
| a `pomar_controller_request` tool call | emits `item/tool/call` with the exact parameters `controller.go` checks; `Answer` becomes the tool's result |

**Why this mechanism:**
1. **Nothing in the shared contract changes:** not `Broker`, `Store`, the journal, fencing, continuations, the controller bridge or `pomar.agent/v1`. The adviser's rule is that Claude uses the same arrangement and machinery, and shared-contract changes go to the Codex owner as proposals. This builds within that.
2. **Everything provider-neutral is reused unchanged,** and it's tested where it already is: operation IDs, `acceptance_unknown`, inspection without replay, events with a cursor, stale-incarnation refusal, and the scope fences.
3. **The Go guest broker drives a CLI over stdio,** as it does Codex. The rule that Pomar is Go plus its Swift helper holds.
4. **It's testable without a live run or a credential:** a fake `claude` executable replays recorded stream-json, so unit tests need no network, account or VM.

**Rejected:**
- **Refactoring `Broker` into a provider interface.** It's the cleaner end state, but it changes the shared contract, which is the Codex owner's to decide. Proposal P1.
- **The Claude Agent SDK** (TypeScript or Python in the guest). It adds a second language runtime to Pomar's code, and it rests on the same undocumented stream-json protocol anyway.
- **Driving the interactive TUI through a pty.** That's screen-scraping, so it's fragile, and it has no structured events.

**The cost, stated:**
- **Codex vocabulary becomes the internal protocol.** The `userAgent` check, `pomar.codex-capabilities/v1` and the adapter metadata at `broker.go:291` will still say Codex until P1 or P2 lands.
- **The controller bridge's 0.160.0 `userAgent` gate** (`broker.go:63-64`) means `controllerCapabilities` stay off for Claude until P2.

## 5. Proposals to the Codex owner (shared contract, not edited here)

- **P1, a provider-neutral seam:** a `Provider` interface (initialize, auth status, start or resume a thread, start a turn, interrupt, answer a permission, register tools), with the Codex methods moved behind it. The translation actor can then become a direct implementation.
- **P2, provider metadata from the actor:** let the actor supply `provider`, `name`, `version` and the capabilities version, instead of the constant at `broker.go:291`, and gate the controller bridge on the actor's declared qualification, not on Codex's `userAgent`.
- **P3, a canary leak test:** an attempt with a canary credential, asserting it appears in none of events, the session snapshot, `/v1/result`'s diff and untracked export, or `vm.log` (the adviser's §3.5 item 1). Today only the journal's `account/updated` case is tested.
- **P4, the Claude credential's placement:** an owner-side way to place one token file for the coding user. The candidates are `CLAUDE_CODE_OAUTH_TOKEN` from a 0600 file read by the actor at launch, or Claude's own `CLAUDE_CONFIG_DIR/.credentials.json`.
  - **Why it's needed:** Codex's in-guest device-code login has no stream-json equivalent in Claude Code. `setup-token` and `/login` are interactive, terminal-based flows.
  - **The placing itself is Rod's act** (the note's §3.5 item 5).
- **P5, a `CodexArchive` generalisation:** an `agentArchive` and `agentArchiveSHA256`, plus the guest launch's binary path, so a Claude Code archive installs the same way.

## 6. Questions for Rod

1. **The discrepancy in §3.3:** in the environment you mean, is the Claude credential placed as a token, and does the environment have its own network? Or is it the merged code's in-guest sign-in, with egress only through the Mac's allowlisted proxy?
2. **Which token** (the note's §3.5 item 3): the seats' own token, or a separate one from `claude setup-token` that can be revoked without touching the seats? **Placing it is your act;** I won't read, print or copy it.
3. **The allowlist for a Claude profile:** `api.anthropic.com`, plus `claude.ai` and `platform.claude.com` only if sign-in happens inside. Do you want any package sources added?

## 7. Plan, and what is not done yet

**Next, in `feat/claude-code-adapter`:**
1. the translation actor;
2. its MCP tool server;
3. the guest launch option, as an alternative to the Codex launch, behind a flag, leaving Codex's default unchanged;
4. focused tests against a fake `claude` that replays stream-json: a start, a turn, an interrupt, a permission request and its answer, a controller request and reply, resume after a replacement, and a stale incarnation.

**Not done:**
- **no live environment or attempt,** until Rod's go;
- **no qualification against a real Claude Code binary,** which needs a live run;
- **no guest lint of this SOW:** `pomar-lint-in-guest` runs a guest on the development data root, which is the Codex owner's and closed to POMAR-CC. This SOW is unlinted until a lint path is agreed.
