---
name: Zero-friction student hooks
overview: "Make beginner adoption foolproof in `zero-employee` only: stop treating generated boards as git artifacts, and move hook behavior into the Python package behind thin installed stubs so upgrades update students automatically."
todos:
  - id: board-gitignore
    content: Add GENERATED_BOARD_FILES helpers; call from zeo init and zeo hooks install
    status: completed
  - id: python-runners
    content: Implement zeo hooks pre-commit/session-start/stop/pretooluse-git runners in Python
    status: completed
  - id: thin-stubs
    content: Replace hooks_templates with thin exec stubs; keep hooks_install copy + git hook install
    status: completed
  - id: docs-version
    content: Update getting-started/README/USAGE/CHANGELOG; bump to 0.1.3
    status: completed
  - id: tests
    content: Cover gitignore injection, stub wiring, unstage boards, and gate still blocks bad SOWs
    status: completed
isProject: false
---

# Zero-friction boards and Python thin-wrapper hooks

## Decisions (locked)

- **Library only** — no `org/` corpus changes in this work.
- **Boards are local views** — `STATE.md` and `stream-index.md` must not be committed; conflicts disappear because the files are not shared via git.
- **Hooks are thin wrappers** — install once; logic lives in the installed `zero-employee` package so `uv tool upgrade zero-employee` / `pip install -U` updates behavior without re-copying gate logic.
- **No custom merge drivers** — unnecessary once boards are untracked.

## Target student flow

```mermaid
flowchart TD
  clone[Clone or zeo init corpus]
  install[Install zero-employee]
  hooks[zeo hooks install]
  work[Edit sow/ruling and commit]
  local[Local STATE.md / stream-index.md]
  clone --> install --> hooks
  hooks -->|gitignore + thin stubs| work
  work -->|pre-commit calls zeo hooks pre-commit| local
  local -->|never staged / never pushed| work
```

1. Install `zero-employee`.
2. `zeo init` (new) or `zeo hooks install` (existing) ensures `.gitignore` ignores board files and installs thin hooks.
3. Students pull/push/merge normally — no `STATE.md` conflicts.
4. Board stays fresh locally via hook / `zeo --board`; GitHub no longer hosts the board as a shared artifact (corpus owners migrate separately later).

## 1. Shared generated-file policy

Add a small helper (likely in [`src/zero_employee/hooks.py`](src/zero_employee/hooks.py) or a tiny sibling module) with:

- `GENERATED_BOARD_FILES = ("STATE.md", "stream-index.md")`
- `ensure_board_gitignore(corpus_root) -> bool` — append missing entries to `.gitignore` (idempotent; preserve existing content/comments)
- `unstage_generated_boards(corpus_root) -> list[str]` — `git rm --cached --ignore-unmatch` / `git reset HEAD --` for those paths if staged
- Optional warning when files are still **tracked** in the index: print a one-line beginner hint (`git rm --cached STATE.md stream-index.md`) without mutating history

Call `ensure_board_gitignore` from:

- [`init_corpus()`](src/zero_employee/scaffold.py) — new corpora start clean
- [`hooks_install()`](src/zero_employee/hooks.py) — existing corpora get the ignore on first hooks install

## 2. Python hook runners + CLI dispatch

Extend the existing `zeo hooks …` surface in [`cli.py`](src/zero_employee/cli.py) beyond `hooks install`:

| Subcommand | Behavior |
| --- | --- |
| `zeo hooks install [path]` | Write thin stubs + gitignore + `.git/hooks/pre-commit` (existing flow, upgraded) |
| `zeo hooks pre-commit` | Fail-closed lint gate (moved from bash) + unstage boards + regenerate local boards fail-open |
| `zeo hooks session-start` | Current SessionStart orientation (moved from bash), fail-open; regenerate local board/index fail-open |
| `zeo hooks stop` | Current session-cost Stop behavior |
| `zeo hooks pretooluse-git` | Current PreToolUse advisory |

Implement runners in [`hooks.py`](src/zero_employee/hooks.py) (or `hooks_runtime.py` if `hooks.py` gets crowded). Reuse existing CLI/core entry points (`--commit-check`, `--commit-check-corpus`, `--triage`, `--session-cost`, `_board`, `_stream_index_cmd`) rather than duplicating grading logic.

**`pre-commit` runner order (beginner-safe):**

1. Resolve `zeo`/corpus context (fail-closed if zeo missing — same as today).
2. Unstage `STATE.md` / `stream-index.md` if present in the index; print a short note.
3. Fail-open: `zeo --board` and `zeo --stream-index` for local freshness (do **not** `git add` them).
4. Existing staged `sow/` + `ruling/` `.md` checks; corpus ruling-number check when needed.
5. Exit non-zero only on real gate failures.

## 3. Replace hook templates with thin stubs

Rewrite files under [`src/zero_employee/hooks_templates/`](src/zero_employee/hooks_templates/) to be ~15-line bash finders that only locate `zeo` and `exec` the matching subcommand:

- `pre-commit` → `zeo hooks pre-commit`
- `cc-session-start.sh` → `zeo hooks session-start`
- `cc-stop.sh` → `zeo hooks stop`
- `cc-pretooluse-git.sh` → `zeo hooks pretooluse-git`
- `install.sh` → prefer `zeo hooks install` (keep as a tiny re-install helper)

Keep the same zeo PATH search order already used in the bash templates (`command -v`, `~/.local/bin`, uv tool paths). Fail-closed only for `pre-commit`; Claude Code hooks stay fail-open when zeo is missing.

`hooks_install()` stays copy-to-`tools/hooks/` + install `.git/hooks/pre-commit`, and additionally runs `ensure_board_gitignore`.

## 4. Docs + messaging (library)

Update beginner-facing docs so the mental model matches:

- [`docs/getting-started.md`](docs/getting-started.md) — boards are local; hooks install is the recommended student step; no “commit STATE.md”
- [`README.md`](README.md) / CLI `_USAGE` — document `zeo hooks <subcommand>` and that generated boards are gitignored
- [`CHANGELOG.md`](CHANGELOG.md) — `0.1.3` notes: thin-wrapper hooks; untracked boards; migration hint for corpora that still track them

Bump version in [`pyproject.toml`](pyproject.toml) and [`src/zero_employee/__init__.py`](src/zero_employee/__init__.py) to **0.1.3**.

## 5. Tests

Extend [`tests/test_hooks_install.py`](tests/test_hooks_install.py) and add focused coverage:

- `hooks install` / `zeo init` write/append `.gitignore` entries for both board files (idempotent)
- Installed `pre-commit` stub contains `hooks pre-commit` (not inlined lint logic)
- `zeo hooks pre-commit` unstages a deliberately staged `STATE.md` and still passes an empty/no-sow commit case
- Existing commit-check failure behavior still blocks when a bad SOW is staged
- Session-start/stop runners return 0 when zeo/corpus context is available (smoke)

## Out of scope

- Committing `.gitattributes` or untracking boards inside `org/` (operator/corpus follow-up)
- Merge-driver injection (`merge.zeo-auto` / `driver=true`)
- Publishing/releasing to PyPI (unless you ask after the patch)
- CI that publishes a board to GitHub Pages/Checks (possible later; not required for zero-friction local adoption)
