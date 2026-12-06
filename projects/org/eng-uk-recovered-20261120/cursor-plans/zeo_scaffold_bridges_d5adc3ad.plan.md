---
name: zeo scaffold bridges
overview: Add a self-contained scaffolding + IDE-bridge subsystem under `zero_employee` (`zeo init` / `zeo scaffold` / `zeo bridges`) with opt-in tool bridges, unified `zeo-{architect,claimant,verifier}` personas, and local `@import` resolution for CLAUDE.md — without touching the package rename surface or existing doctrine `--resync-*` machinery.
todos:
  - id: scaffold-module
    content: Add scaffold.py + scaffold_templates/ (init, stream, modular bridges, import resolver)
    status: completed
  - id: packaging-cli
    content: Wire pyproject force-includes + cli.py early dispatch for init/scaffold/bridges + _USAGE
    status: completed
  - id: import-hook
    content: Hook resolve_imports into doctrine Rev/read path without rewriting core resync
    status: completed
  - id: tests
    content: Add unit + cli.main smoke tests for init/scaffold/bridges/@import
    status: completed
  - id: docs
    content: Update getting-started.md and README for new commands; document persona name mapping
    status: completed
isProject: false
---

# Zeo Scaffold, Bridges, and CLAUDE.md `@import`

## Constraints (collision avoidance)

Another agent owns the **rename/unify** surface (`sow-lint` → `zeo` / `zero-employee`). This work stays self-contained:

- **Touch only** new code under [`src/zero_employee/`](src/zero_employee/) plus thin CLI dispatch + docs/tests.
- **Do not** edit [`src/sow_lint/`](src/sow_lint/), remove the `sow-lint` entry point, rename package strings en masse, or rewrite existing CLI banners.
- **Do not** change [`--resync-check` / `--resync-apply`](src/zero_employee/core.py) (doctrine SHA sync). Bridge install gets a distinct verb: **`zeo bridges`**.
- **Do not** rename this tool-repo’s Cursor Task seats (`zeo-master` / `zeo-sparring` / `zeo-stream` in [`.agents/profiles/`](.agents/profiles/)) — those names are product-wired. Scaffolded **corpus personas** use the unified names below.

## Chosen design

### Commands (early subcommand dispatch, same pattern as `hooks install`)

| Command | Default (no flags) | With tool flags |
| --- | --- | --- |
| `zeo init [path]` | Corpus skeleton only | + selected bridges |
| `zeo scaffold <project> <stream> [n] [title]` | `projects/<p>/CLAUDE.md` + Rev-17 SOW under `sow/<stream>/` | + bridges under that project dir |
| `zeo bridges [path]` | No-op with usage hint | Install/refresh selected bridges |

Opt-in flags (shared): `--cursor` | `--gemini` | `--claude` | `--agents` | `--all`

### Corpus / CLAUDE.md layout (compatibility, not either/or)

Keep the existing discovery marker; add IDE entrypoints:

```
<corpus>/
├── claude-md/CLAUDE.md          # corpus marker (unchanged discovery)
├── CLAUDE.md                    # IDE SSOT entrypoint: @import "claude-md/CLAUDE.md"
├── projects/<name>/CLAUDE.md    # project entrypoint: @import "../../claude-md/CLAUDE.md"
└── …                            # ruling/, projects/, optional bridges
```

- `.cursorrules` → `CLAUDE.md` (symlink; file fallback)
- `GEMINI.md` → `CLAUDE.md` (symlink; file fallback)
- `.cursor/rules/000-governance.mdc` alwaysApply bridge pointing at `@CLAUDE.md`
- `.claude/settings.json` minimal permissions stub
- `.agents/` personas: **`zeo-architect.md`**, **`zeo-claimant.md`**, **`zeo-verifier.md`**

### `@import` support (local only, airgap-safe)

Add a small resolver used whenever doctrine text is read for Rev / lint context:

- Directive form: a line `@import "relative/path"` (optional leading whitespace)
- Resolve relative to the importing file; cycle-detect; depth cap
- **No HTTP fetches in v1** (aligns with airgap doctrine / `test_ruling218_*`)
- Wire into `find_canonical_claude_md` consumers that need expanded text (at minimum `parse_current_rev` path and any init-time validation). Root `CLAUDE.md` remains a thin import for IDEs that follow `@` refs; expanded resolution is for `zeo`.

### Role harmonization (scaffold templates only)

| Persona file | Owns |
| --- | --- |
| `zeo-architect.md` | Schema / topology / ruling authority |
| `zeo-claimant.md` | Draft SOWs, reconstruction, candidate frontmatter |
| `zeo-verifier.md` | Gates: `make verify` / `zeo` / tests |

Map in template prose to existing doctrine seats where useful (architect ↔ master-like authority; claimant ↔ stream execution drafting; verifier ↔ gate/sparring-style check) without renaming product seats.

### SOW stub

Reuse the same Rev-17 field set as [`reserve_sow_stub`](src/zero_employee/core.py) (prefer calling it or sharing one builder) so mint and scaffold do not diverge. Prefer `projects/<project>/sow/<stream>/` when `projects/` exists.

---

## Implementation shape

```mermaid
flowchart TD
  cli["cli.py early dispatch"] --> scaf["scaffold.py"]
  scaf --> tmpl["scaffold_templates/"]
  scaf --> imp["resolve_imports()"]
  scaf --> mint["reserve_sow_stub / shared stub builder"]
  cli --> bridges["bridges install path"]
  bridges --> tmpl
```

1. **New module** [`src/zero_employee/scaffold.py`](src/zero_employee/scaffold.py)
   - `init_corpus(root, tools=...)`
   - `scaffold_project_stream(root, project, stream, n=, title=, tools=...)`
   - `install_bridges(root, tools=...)` — modular; never writes bridges unless requested
   - `resolve_imports(path) -> str` (+ helpers)
2. **Templates dir** `src/zero_employee/scaffold_templates/` (parallel to `hooks_templates/`)
   - Minimal `claude-md/CLAUDE.md`, root/project `CLAUDE.md` snippets, `000-governance.mdc`, three persona markdown files, optional `.claude/settings.json`
3. **Packaging** — force-include new templates in [`pyproject.toml`](pyproject.toml) (same hatch pattern as hooks)
4. **CLI** — in [`cli.py`](src/zero_employee/cli.py), early dispatch before flag loop (mirror `hooks install` ~849):
   - `init`, `scaffold`, `bridges`
   - Update `_USAGE` with the new verbs only (no global rename pass)
5. **Doctrine read path** — minimal hook in [`core.py`](src/zero_employee/core.py) so Rev parsing uses import-expanded text when reading `claude-md/CLAUDE.md` (or a shared `read_doctrine(path)` helper living in `scaffold.py` / thin `doctrine_io.py` imported by core — prefer **not** dumping scaffold into the giant `core.py` if avoidable; core calls `resolve_imports` only)
6. **Tests** (new files only):
   - `tests/test_scaffold_init.py` — core dirs + marker; no bridges by default
   - `tests/test_scaffold_bridges.py` — each flag and `--all`; idempotent / no overwrite of existing personas
   - `tests/test_scaffold_stream.py` — SOW path + project CLAUDE.md
   - `tests/test_claude_import.py` — relative import, cycle, missing file, depth
   - `tests/test_cli_scaffold.py` — `main(["init", ...])` / `main(["scaffold", ...])` / `main(["bridges", ...])` smoke (NameError guard pattern from `test_cli_promote_resync.py`)
7. **Docs** — update [`docs/getting-started.md`](docs/getting-started.md) §2 (today: “does not ship a sample org tree”) and a short README subsection for `init` / `scaffold` / `bridges`. No org/ tree mutation in this repo.

---

## Explicit non-goals

- Applying scaffolds to an external `org/` checkout
- Relay bus / `TOPOLOGY.md` / fleet harmonization scripts
- Changing `--resync-*` semantics or adding `--resync-bridges`
- Renaming `zeo-master` / `zeo-sparring` / `zeo-stream` in this tool repo
- Shipping a full Makefile/`pyproject` for every target (optional later; not default clutter)

---

## Verify

`make format && make verify` in this repo after implementation.
