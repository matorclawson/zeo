---
name: Codex Relay Layer
overview: Add a first-class seat-instance addressing layer (registry + durable message ledger + operator-started Codex supervisor) so Master and Sparring communicate without spawning replacement agents, then extract Codex-native entrypoints, skills, MCP tools, and worktree isolation on top of the existing A1–A6 vocabulary.
todos:
  - id: r1-vocab
    content: Narrow-reopen R1 with a ruling copy; extend CONTEXT.md (relay message, registry, supervisor) without collapsing R2/R4
    status: completed
  - id: relay-core
    content: Implement relay registry + message ledger (atomic writes, ack, idempotency, dead-letter) and zeo relay CLI
    status: completed
  - id: constructor-rule
    content: Encode names-are-constructors + resolve-before-spawn in AGENTS/personas and policy tests
    status: completed
  - id: supervisor
    content: Codex runtime adapter + operator-started zeo relay start with FakeCodexRuntime tests and optional live canary
    status: completed
  - id: doctor-canary
    content: zeo doctor --codex and zeo test-runtime codex scenarios (CI uses fake runtime)
    status: completed
  - id: codex-native-docs
    content: GOVERNANCE.md split, compact AGENTS.md, shortened TOMLs, skills, .codex/config.toml, rewrite docs/codex-swap.md
    status: completed
  - id: workspace-authority
    content: zeo workspace worktree lifecycle, branch naming, commit trailers, Sparring read-only + filing path
    status: completed
  - id: mcp-server
    content: zeo mcp-server wrapping the same library; wire mcp_servers.zeo in Codex templates
    status: completed
isProject: false
---

# Persistent seats, relay ledger, Codex supervisor

The failure at `e51bc74` is addressing, not prompting. `zeo-sparring` is a **seat type** (constructor). Codex native multi-agent is hierarchical spawn. Zero Employee needs **Model B**: independent Master and Sparring threads, addressed as **seat instances**, delivered by a ZEO-owned bus.

This workstream covers all three phases you listed. It builds on the uncommitted A1–A6 execution-contracts seam ([CONTEXT.md](CONTEXT.md), [execution_receipt.py](src/zero_employee/schemas/execution_receipt.py), [dispatch.py](src/zero_employee/dispatch.py)) and does **not** replace `zeo --inbox` (artifact relay) or `zeo seat` (GitHub identity).

```mermaid
flowchart TD
    op[Operator starts zeo_relay_start]
    led[Relay ledger and instance registry]
    master[Master Codex thread]
    sparring[Sparring Codex thread]
    inbox[SOW and ruling inbox]
    op --> master
    op --> sparring
    op --> led
    master -->|"zeo relay send"| led
    op -->|"follow-up into dest thread"| sparring
    sparring -->|"verdict send"| led
    op -->|"follow-up into dest thread"| master
    sparring -->|"file ruling bytes"| inbox
    master -->|"cite and bind"| inbox
```

## Constraints to keep

- **R2 / R4 stay closed.** Registry stores opaque `runtime_address` (Codex thread/session id). Do not ingest provider session directories.
- **R1 is reopened narrowly** (you chose in-package supervisor). Rewrite [docs/non-goals/R1-no-embedded-harness.md](docs/non-goals/R1-no-embedded-harness.md) so core still must not copy Sandcastle (containers, prompt expansion, terminal UI). Allowed: operator-started `zeo relay start`, git `worktree` wrappers, follow-up delivery by opaque thread id. Land a package-side ruling copy under [docs/rulings/](docs/rulings/) plus the usual org-corpus landing later.
- **RULING-351 preserved in spirit:** no silent resident daemon. `zeo relay start` is a foreground operator process; when the human stops it, delivery stops.
- **Do not overload `zeo seat`.** Keep GitHub-account switching. New verbs are `zeo relay` and `zeo workspace`.
- **Keep both inboxes.** Relay messages coordinate live instances; SOWs/rulings remain organizational truth.
- **CI must not require a logged-in Codex.** Live canaries are skippable; fake-runtime tests always run.

## Phase 1 — Stop false communication

### Terminology and doctrine (no new prompt theater)

Extend [CONTEXT.md](CONTEXT.md) with **relay message**, **instance registry**, and **supervisor** entries. Tighten the existing seat-type / seat-instance / runtime-address Avoid lists: a custom-agent name is a constructor, not a delivery address.

Install the same rule in:

- New concise [AGENTS.md](src/zero_employee/scaffold_templates/) (Phase 3 will make it Codex-native; Phase 1 can land the constructor warning in current templates)
- [zeo-master.toml](src/zero_employee/scaffold_templates/codex-agents/zeo-master.toml) / [zeo-sparring.toml](src/zero_employee/scaffold_templates/codex-agents/zeo-sparring.toml) / [zeo-stream.toml](src/zero_employee/scaffold_templates/codex-agents/zeo-stream.toml)
- Matching Claude markdown personas under [scaffold_templates/agents/](src/zero_employee/scaffold_templates/agents/)

Master procedure: `zeo relay resolve --seat sparring --json` → send if active → spawn only when none exists **and** the task explicitly requires creating one.

Sparring procedure: never spawn Master; resolve; reply via relay; otherwise file undeliverable and stop.

### Relay library and CLI

New module [src/zero_employee/relay.py](src/zero_employee/relay.py) plus schemas (Pydantic, extra=forbid, same style as receipts).

On-disk layout under the **corpus** (discovered like `--inbox`, still keyed on `claude-md/CLAUDE.md` until Phase 3 dual-discovery):

- `executions/relay/instances/<instance-id>.json` — seat type, instance id, runtime, opaque thread id, worktree, branch, base SHA, current SOW/round, heartbeat, write authority, status
- `executions/relay/messages/<message-id>.json` — envelope
- `executions/relay/dead-letter/` — after N failed deliveries
- Atomic write: temp file in the same directory + `os.replace`
- Unique ids: `msg_` + ulid/uuid; reject duplicate `message_id` (idempotent redelivery)

Envelope fields match your spec: `message_id`, `conversation_id`, `from_instance`, `to_instance`, `kind`, `created_at`, `reply_to`, `requires_ack`, `artifact_refs`, `body`, plus `state` (`queued` | `delivered` | `acked` | `dead`). Bodies stay small; large content is an artifact ref.

CLI (Typer verb `relay`, registered in [cli.py](src/zero_employee/cli.py) `_VERB_NAMES` and `main()` like `execution`/`dispatch`):

- `register --seat --instance --runtime --thread-id` (optional `--worktree --branch`)
- `resolve --seat|--instance --json`
- `whoami --json` (from `ZEO_INSTANCE_ID` / `--instance`)
- `send --from --to --kind [--body-file|--body] [--conversation-id] [--reply-to] [--artifact-ref]`
- `receive --instance [--json]` (pending only)
- `ack --message`
- `status [--json]`
- `retire --instance` (later used by workspace retire)

`resolve` returns at most one **active** instance per seat type for Master/Sparring (fail closed if two claim active). Streams may have many instances keyed by stream+instance.

### Tests that prove the constructor bug is gone (without live Codex)

[tests/test_relay.py](tests/test_relay.py):

- Atomic register/send/receive/ack; duplicate send is idempotent
- `resolve --seat sparring` returns the registered instance
- Policy helper `should_spawn(seat, registry)` is false when an active instance exists — this is the acceptance check for “do not spawn by destination name”
- Dead-letter after retry budget
- Artifact refs stored, not file copies
- No confusion with `zeo --inbox` SOW questions

Update [tests/test_scaffold_bridges.py](tests/test_scaffold_bridges.py) so personas contain the constructor rule, not the old “personas never load under exec” freeze.

## Phase 2 — Genuine communication (Model B supervisor)

### Codex runtime adapter, not a Sandcastle clone

New [src/zero_employee/runtimes/codex.py](src/zero_employee/runtimes/codex.py) behind a small protocol:

- `attach_or_start(seat_type, cwd) -> thread_id`
- `deliver(thread_id, text) -> None` (continuation / follow-up)
- `probe() -> CodexCapabilities`

Implementation strategy: capability-detect the **installed** Codex (`codex --version`, `codex mcp-server`, app-server / exec resume flags). Prefer documented continuation surfaces (MCP `codex-reply` / thread resume / app-server follow-up). Wrap subprocess or MCP client in this adapter only. Tests inject a `FakeCodexRuntime`.

Do not bake brew-vs-standalone or “exec never loads personas” as eternal law; `probe()` reports what this binary actually does.

### `zeo relay start`

```bash
zeo relay start --master zeo-master --sparring zeo-sparring [--project NAME]
```

Foreground loop:

1. Create or attach one Master thread and one Sparring thread in **separate worktrees** (Phase 3 command; Phase 2 may call the same git helper)
2. `register` both with thread ids
3. Poll outbound queued messages for those instances
4. Deliver into the destination thread as follow-up input (never by spawning `zeo-sparring` as a subagent of Master)
5. Record delivered + ack when the peer `zeo relay ack`s (or when the adapter reports accept)
6. On thread death: resume by stored `runtime_address`; if resume fails, mark instance `faulted`, dead-letter undelivered mail, do not silently mint a second Sparring

Set `ZEO_INSTANCE_ID` in each child environment so `whoami` works.

### Canary

`zeo test-runtime codex --scenario master-sparring-relay` (and siblings: `persona-load`, `no-duplicate-sparring`, `resume-thread`, `permission-boundary`):

- Default CI: run against `FakeCodexRuntime` (always)
- If `ZEO_CODEX_CANARY=1` and `codex` is authenticated: live canary
- Pass criteria: existing Sparring thread answers; thread-id set size for sparring remains 1; reply returns to original Master thread; ledger has send + ack

`zeo doctor --codex` reports version, install method if detectable, auth mode, agent file discovery, subagent/MCP/app-server capability, config files, supervisor running?, registry, worktree overlap, last canary result. Extend existing `zeo doctor` rather than a parallel diagnostic product.

## Phase 3 — Codex-native packaging

### Entrypoints without breaking corpus discovery

Today every walk-up keys on `claude-md/CLAUDE.md` ([cli.py](src/zero_employee/cli.py) `_discover_root`, [core.py](src/zero_employee/core.py) `find_canonical_claude_md`). Do **not** delete that marker.

Scaffold change:

- New [src/zero_employee/scaffold_templates/governance/GOVERNANCE.md](src/zero_employee/scaffold_templates/governance/GOVERNANCE.md) — tool-neutral doctrine extracted from [claude-md/CLAUDE.md](src/zero_employee/scaffold_templates/claude-md/CLAUDE.md)
- `claude-md/CLAUDE.md` becomes a thin import of governance (keeps discovery and existing corpora)
- Root `AGENTS.md` is a **real compact Codex file**, not a symlink to Claude (first command, repo map, relay vs spawn, verify, worktrees, done-when, pointer to GOVERNANCE.md, constructor warning)
- Root `CLAUDE.md` / `GEMINI.md` stay compact entrypoints
- Update `install_bridges()`: stop `_symlink_or_fallback(AGENTS.md, CLAUDE.md)`

Keep `AGENTS.md` short (Codex concatenates and has a byte ceiling).

### Short personas + skills

Rewrite the three TOML files to identity, authority, first act (`orient` + `relay whoami` + `receive`), allowed/forbidden, relay, exit, verification. Move RULING-351/353 history, brew findings, and trigger-class essays into [docs/codex-swap.md](docs/codex-swap.md).

Default Sparring `sandbox_mode = "read-only"`. Filing goes through a narrow command (existing `zeo sow`/`ruling` paths or a small `zeo relay file-verdict` that only writes `ruling/`-shaped paths). Do not rely on prose for the write fence.

Install Codex skills (SKILL.md packages, one workflow each) from `src/zero_employee/scaffold_templates/skills/` into `.codex/skills/` (and Claude `.claude/skills/` if the same files apply):

`zeo-orient`, `zeo-stream-work`, `zeo-ruling-authoring`, `zeo-sparring-review`, `zeo-merge-ritual`, `zeo-relay`, `zeo-cold-start`, `zeo-intake-promote`

Personas say **when** to use a skill; skills hold procedure.

### `.codex/config.toml`

New template: `[agents] enabled = true`, `interrupt_message = true`, conservative `max_concurrent_threads_per_session`. **Do not pin model ids** in distributable templates (SOW-10 already burned this). Optional commented examples for effort by seat. Per-agent effort (`model_reasoning_effort`) may live on shortened TOMLs if the schema supports it without a model pin.

### `zeo workspace`

Wrap `git worktree add/list/remove`:

- `create --seat --instance [--stream] [--host-repo]`
- Branch: `zeo/<seat>/<instance>/<round>`
- `list` / `retire --instance` (remove worktree, set instance retired, do not delete the relay audit)

Registry records repo, worktree, branch, base SHA, thread id, write authority. Refuse two active write-heavy instances on the same worktree.

Hooks: if `ZEO_SEAT` / `ZEO_INSTANCE_ID` / `ZEO_CONVERSATION` are set, require commit trailers (`ZEO-Seat`, `ZEO-Instance`, `ZEO-Conversation`). Optional pre-commit: Sparring instance cannot stage non-ruling paths.

### ZEO as MCP server

`zeo mcp-server` (stdio). Tools wrap the same library as CLI: `zeo_orient`, `zeo_triage`, `zeo_inbox`, `zeo_relay_resolve|send|receive|ack|status`, `zeo_sow_create`/`update` (existing authoring, no hand YAML), `zeo_doctor`, `zeo_verify`. Add an optional extra in [pyproject.toml](pyproject.toml) if an MCP SDK is needed; keep the library importable without Codex.

Persona / config.toml:

```toml
[mcp_servers.zeo]
command = "zeo"
args = ["mcp-server"]
```

Supervisor uses the same relay API in-process (not a second protocol).

### Docs

Rewrite [docs/codex-swap.md](docs/codex-swap.md): custom persona loads only when Codex actually spawns that custom-agent thread; top-level `codex exec` does not become that persona; behavior is whatever `zeo doctor --codex` reports for this binary. Document Model B, constructor rule, both inboxes, and that `zeo relay start` is the preferred dual-seat UX.

CHANGELOG + `.release/` fragment (minor: new CLI surface).

## Suggested commit sequence (one workstream, reviewable diffs)

1. R1 amendment + CONTEXT vocabulary + relay schemas/CLI + unit tests
2. Persona/AGENTS constructor rule (Claude + Codex templates)
3. Codex runtime adapter + `relay start` + fake canary
4. doctor --codex + test-runtime CLI
5. GOVERNANCE/AGENTS split + shortened TOMLs + skills + config.toml
6. workspace + trailers + Sparring read-only filing path
7. MCP server + docs/codex-swap rewrite

## Out of scope

- Importing Codex/Claude session folders into the corpus
- Making the root Codex orchestrator the highest **organizational** authority (Model A)
- Replacing `--inbox` or execution receipts
- Pinning GPT model strings in shipped templates
- Autonomous background daemon after the operator leaves
