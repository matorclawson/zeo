---
name: ZEO Orientation OS
overview: Turn bare `zeo` into a shared orientation model for humans and agents, then layer `new`/`work`/`next`/progressive help on top of existing triage/board/intake projections—without breaking legacy flag verbs.
todos:
  - id: orient-model
    content: Add orient.py Orientation model + build_orientation from existing core projections; cwd/stream/repo context discovery
    status: completed
  - id: bare-zeo-help
    content: Bare zeo → human dashboard; zeo help / help --all / topic stubs; --help aliases help
    status: completed
  - id: orient-cmd
    content: zeo orient [--json]; refactor hooks session-start to shared builder
    status: completed
  - id: new-work
    content: zeo new creation router; zeo work [context]; triage/board subcommand aliases
    status: completed
  - id: next-aliases-bootstrap
    content: zeo next [--json]; flag→subcommand aliases; init footer + slim CLAUDE.md bootstrap; docs/getting-started
    status: completed
isProject: false
---

# ZEO Orientation Operating System

## Invariant

> Running `zeo` tells a human where they are and what to do next. Running `zeo orient --json` gives an agent enough structured context to operate without the CLI manual.

## Current state (what we build on)

- Entry: [`src/zero_employee/cli.py`](src/zero_employee/cli.py) `main()` — hand-rolled dispatch; bare `zeo` prints monolithic `_USAGE` to stderr and exits **2**.
- Closest existing orientation: [`hooks.run_session_start()`](src/zero_employee/hooks.py) composes `--triage` + `--progress` + `--restaufwand` + board regen (print-only, not structured).
- Projections already exist in [`core.py`](src/zero_employee/core.py): `board_rows`, `awaiting_ruling`, `needs_successor`, `intake_open_rows`, `git_ref_state`, `restaufwand`, `stream_progress`, `locate_stream`.
- Cwd → project/stream: [`sow_authoring.resolve_sow_target()`](src/zero_employee/sow_authoring.py) (authoring only today).
- Agent bootstrap templates are already short; still point at doctrine/`zeo` rather than `zeo orient --json`.

## Architecture

One shared model, two renderers:

```mermaid
flowchart TD
  discover[discover_context cwd]
  build[build_orientation]
  human[render_human]
  agent[render_json]
  bare[zeo]
  orient[zeo orient]
  nextCmd[zeo next]
  discover --> build
  build --> human
  build --> agent
  bare --> human
  orient --> human
  orient --> agent
  nextCmd --> buildNext[build_next_action]
  buildNext --> human
  buildNext --> agent
```

New module: [`src/zero_employee/orient.py`](src/zero_employee/orient.py) (keep `cli.py` as dispatch/render shell; put computation here).

```python
@dataclass
class Orientation:
    protocol_version: int  # 1
    corpus: CorpusInfo | None
    context: ActiveContext | None   # project/stream/SOW or implementation-repo
    governance: GovernanceInfo
    work: WorkSummary               # counts from triage buckets + intakes
    warnings: list[str]
    suggested_actions: list[SuggestedAction]
    rules: list[str]                # compact operating rules
    entrypoints: dict[str, str]     # canonical next commands
```

`WorkSummary` is derived from the same functions `_triage()` already uses—not by scraping stdout.

## Ship sequence

### 1. Shared orientation model + bare `zeo` dashboard

**Behavior change (breaking UX, intentional):**

| Invocation | Today | After |
|---|---|---|
| `zeo` | `_USAGE` → stderr, exit 2 | Human orientation → stdout, exit 0 |
| `zeo --help` / `-h` | Full `_USAGE` | Same as `zeo help` (progressive) |
| Outside corpus | N/A (usage dump) | Short “not oriented” + `zeo init` / `zeo help` |

Dashboard content (corpus root):

- Brand line + corpus path / branch / head / dirty / governance current / hooks present / tree clean (reuse `git_ref_state`, light filesystem checks for hooks).
- Work counts from triage buckets + `status_counts` / `intake_open_rows`.
- Five primary actions: `zeo new`, `zeo work`, `zeo triage`, `zeo intake new`, `zeo doctor`.
- Agent line: `zeo orient --json`.
- Footer: `zeo help`.

Contextual variants in the same builder:

- Inside `projects/<p>/sow/<s>/` → stream-scoped orientation (extend `resolve_sow_target` / path walk).
- Outside corpus but sibling/`work_repo` match possible → implementation-repo orientation (best-effort via SOW `work_repo` + `ZEO_WORK_ROOT` / parent-dir heuristic; if unknown, say so and still suggest `zeo orient --json` once corpus is set).

Wire in `main()`: empty `args` → `_cmd_orient([])` (human), **before** the lint-mode “print usage” fallthrough. Preserve `zeo <path>` lint.

### 2. Progressive help

- Add early subcommand `help` → `_cmd_help(args)`.
- Default `zeo help`: getting started + workflow topics + admin topics + `zeo help --all`.
- `zeo help --all`: move today’s `_USAGE` content here (stdout, exit 0).
- `zeo help <topic>` stubs for: `intake`, `sow`, `rulings`, `doctrine`, `corpus`, `hooks`, `cost` (short curated text; can start thin and expand).
- Keep `--help`/`-h` as alias of `zeo help` (not `--all`).

### 3. `zeo orient [--json]`

- Human: same Orientation render as bare `zeo` (optional `--stream` later; cwd context first).
- `--json`: `protocol_version: 1` payload matching your sketch (`corpus`, `governance`, `role`, `active_context`, `work`, `rules`, `entrypoints`).
- Exit 0 when oriented; outside corpus return structured `{ "oriented": false, ... }` with exit 0 for agents (fail-open, like session-start), human text explaining init.

Refactor [`run_session_start()`](src/zero_employee/hooks.py) to call `build_orientation` + human render (plus keep board regen), so SessionStart and bare `zeo` share truth.

### 4. `zeo new` — creation router

Interactive (TTY): numbered menu → intake / SOW / project+first SOW, then delegate to existing `intake new` / `sow new` / `scaffold` flows (prompt for missing project/stream/title).

Non-TTY / `--json`: print choice schema only (no interactive create); agents pick then call the concrete command.

Do **not** remove `zeo intake new` / `zeo sow new` / `zeo scaffold`.

### 5. `zeo work [context]`

- `zeo work`: ACTIVE / WAITING ON YOU / RECENTLY TOUCHED / OPEN INTAKES from board + triage + intake lists (+ mtime/git for “recent” when cheap).
- `zeo work <stream|.>`: stream orientation page (latest SOW, goal, status, restaufwand, ruling/open-q counts, next action, `zeo orient --stream … --json`).
- `--json` on both.

Canonical human forms for existing views: `zeo triage` (and `zeo board`) as **subcommand aliases** that call today’s `_triage` / `_board`—legacy `--triage` / `--board` stay forever.

### 6. `zeo next [--json]`

Priority policy (fixed, documented in code):

1. If inside a stream: next actionable step from latest SOW (`next_three_acts` / DESIGN acceptance / inbox OPEN) or “waiting on ruling”.
2. Else: highest triage priority (NEEDS MASTER → NEEDS SUCCESSOR → INTAKE → BLOCKED disclosure → DARK).
3. Else: suggest `zeo new`.

Same underlying “next action” object for human and JSON.

### 7. Hierarchical help polish + docs

- Flesh topic pages; update [`docs/getting-started.md`](docs/getting-started.md) and README Quick Start to: `zeo` / `zeo orient --json` / `zeo new`.
- `zeo init` success footer: Human → `zeo`; Agent → `zeo orient --json`; Try → `zeo new`.

### 8. Shrink agent bootstrap

Update [`scaffold_templates/claude-md/CLAUDE.md`](src/zero_employee/scaffold_templates/claude-md/CLAUDE.md) (and thin bridge snippets if needed) to prescribe:

```text
At session start: zeo orient --json
Follow the returned protocol.
```

Keep the four hard rules (inspect bytes, no hand-authored YAML, intake promote, doctor). Remove any temptation to grow CLI manuals in templates.

### 9. Flag → subcommand aliases (compatibility)

Add discoverable names without removing flags:

| Canonical | Legacy (kept) |
|---|---|
| `zeo board` | `--board` |
| `zeo triage` | `--triage` |
| `zeo digest` | `--digest` |
| `zeo index streams` | `--stream-index` |
| `zeo index rulings` | `--ruling-index` |
| `zeo mint ruling\|sow` | `--mint …` |

Help notes: “Legacy aliases remain supported.”

## Implementation notes

- **cli.py size:** Prefer thin `_cmd_*` in `cli.py` + logic in `orient.py` (and small helpers). Avoid growing the 2.9k-line monolith with business logic.
- **Tests:** New `tests/test_orient.py`, `test_work.py`, `test_next.py`, `test_help.py`, `test_new_router.py` — fixture corpora already used by triage/board tests; assert bare `zeo` exit 0 + key sections; JSON schema keys stable (`protocol_version`).
- **Compatibility:** Lint mode, all flag verbs, hooks stubs unchanged in contract except session-start text becoming orientation-shaped.
- **Non-goals for this workstream:** Rewriting cost/mint/resync UX beyond aliases; building a TUI; AGENTS.md/Codex-specific files (symlink/bridge pattern already covers multi-agent).

## Suggested PR slicing (same branch or stacked)

1. **PR A:** `orient.py` + bare `zeo` + `zeo orient [--json]` + `zeo help` / `--all` + session-start refactor + tests.
2. **PR B:** `zeo new` + `zeo work` + `zeo triage`/`board` subcommand aliases.
3. **PR C:** `zeo next` + hierarchical help topics + init footer + scaffold CLAUDE.md bootstrap + remaining flag aliases + docs.
