# Working Agreement — sovereign-agent v0.3 modules

This document is the contract between Rod and whichever Claude is building a
v0.3 module. It captures the patterns we converged on across Modules 1 and 2,
the bugs we learned from, and the non-negotiables that make the build-in-the-open
workflow tractable.

A fresh Claude reading this for the first time: **start here, then read the
specific module SOW**, then do the work. The carry-forwards aren't optional.
Every one of them is paid for in a bug we already hit.

---

## 1. Project context (read before designing anything)

`sovereign-agent` is **two things in one repo**: a production Python library
(`src/sovereign_agent/`) and a build-from-scratch curriculum (chapters/) that
reconstructs the library piece by piece. The two are kept in sync by
`tools/verify_chapter_drift.py`, enforced in CI.

Read [`README.md`](https://github.com/sovereignagents/sovereign-agent) before
designing. The "eight architectural decisions" listed there are the load-bearing
ideas. Each module either *deepens* one of them, *makes one more visible*, or
*dissolves a failure mode* without breaking the existing eight. Module design
that breaks the didactic arc gets rejected even if the code is good.

Specifically:

- **Decision 1 (sessions are directories):** the file system is the source of
  truth. `rm -rf sessions/sess_xxx/` must not break anything. New modules add
  new files inside the session dir; they do NOT add new global state.
- **Decision 8 (register tools explicitly):** prompts are advisory, registries
  are physics. Module 3 generalizes this — but the lesson stays the same.
- **Decision 2 (state is forward-only):** retries are new sessions, not edits
  of old ones. Modules don't add "go back" mechanisms.

Non-negotiable engineering constraints:

- **Standard library only** for runtime code, with the single exception of
  `duckdb` in Module 5 (and it's optional, gated behind an extras).
- **Python 3.12+.** Project sets `target-version = "py312"`. New code uses
  `UTC` (not `timezone.utc`), `X | None` (not `Optional[X]`), and PEP 695 type
  parameters where appropriate.
- **No new dependencies in `[project.dependencies]`** without explicit Rod
  approval. Optional features go in `[project.optional-dependencies]`.

---

## 2. Delivery format: one tarball per module

Every module ships as a single tarball Rod extracts at his repo root and runs:

```bash
tar -xzf sovereign-agent-v0.3-module<N>.tar.gz
cd sovereign-agent-v0.3-module<N>
./install.sh --dry-run    # plan
./install.sh              # apply
```

### Tarball layout (standardized)

```
sovereign-agent-v0.3-module<N>/
├── install.sh               # bash, idempotent, executable
├── patch_module<N>.py       # idempotent anchored patcher (see §4)
├── manifest.txt             # human-readable list of new + modified files
├── README.md                # what + why + how
└── files/
    ├── pkg/                 # new files for src/sovereign_agent/...
    │   └── <subpkg>/<file>.py
    └── tests/               # new files for tests/...
        └── test_*.py
```

The installer copies `files/pkg/*` into `src/sovereign_agent/` (or
`sovereign_agent/` if flat layout — auto-detected) and `files/tests/*` into
`tests/`. Then it runs the patcher to modify existing files. Then ruff. Then
pytest. Then prints diagnostics + a suggested commit message + PR description.

### What every install.sh must do (in this order)

1. `find_repo_root()` — walks up from $PWD looking for `pyproject.toml`
   AND `sovereign_agent/` or `src/sovereign_agent/`.
2. Detect layout (`flat` vs `src`) and set `PKG_ROOT` accordingly.
3. Verify the previous module landed (sentinel: a file/symbol that only
   exists post-N-1).
4. Refuse to proceed on a dirty tree, **but tolerate**:
   - Files this installer owns (idempotent re-runs are safe)
   - `__pycache__` directories
   - The tarball itself (`*.tar.gz`) sitting in the repo
   - The unpacked installer directory
5. Branch handling: create `feat/<branch-name>` from current HEAD. If we're
   already on it, recognize the re-run case and don't try to recreate.
6. `--dry-run` short-circuits before any writes; prints the plan only.
7. Copy new files. Run patcher. py_compile every touched file. Run
   `ruff format` + `ruff check --fix --target-version py312` on touched files.
8. Run pytest on the new test file (and any regression-suspect siblings).
9. Print diagnostics block: repo root, layout, branch, file counts (new/
   modified, LoC delta), test outcome, dissolved failure mode, **ready-to-
   paste Conventional Commit message**, **ready-to-paste PR description**.
10. Exit cleanly. Don't auto-commit. Tell Rod how to undo.

A reference `install.sh` from Module 1 lives in the M1 tarball; copy-and-modify
rather than write from scratch.

---

## 3. The carry-forwards (every single one is paid for in a bug)

### 3.1 ALWAYS request the actual target files before writing anchor strings

Three M1 anchor mismatches and one M2 mismatch ate hours. Chat whitespace
rendering is unreliable. Before designing a single patch, ask Rod for the
target files verbatim. Save them to `/tmp/user_files/` and verify all anchors
match exactly once before writing the patcher.

```python
# verification snippet — run BEFORE finalizing the patcher
for patch in ALL_PATCHES:
    text = open(REAL_FILE_FROM_USER).read()
    print(f"{patch.label}:")
    print(f"  anchor present: {patch.anchor in text}")
    print(f"  anchor count:   {text.count(patch.anchor)}")
    print(f"  marker present: {patch.marker in text}")
    # 'OK' means anchor present, count=1, marker absent
```

### 3.2 Mocks in the sandbox use the user's actual public function signatures

The M2 `create_session(task="t", sessions_dir=sd)` test failed because my mock
made `scenario` optional but the real signature required it positionally. When
the sandbox uses my fictional signatures, my tests can't catch bugs caused by
those same assumptions. **Signatures must be real; bodies can be stubbed.**

Practical rule: when the test file calls `foo(args)`, the sandbox's `foo` has
the exact signature copied from the user's actual source — including which
parameters are positional, keyword-only, or have defaults.

### 3.3 Patcher output must survive `ruff format` + `ruff check --fix`

Anchored string-replace doesn't know about blank-line conventions, trailing
commas, import order, or `UP017` (`timezone.utc` → `UTC`). The install.sh runs
both ruff steps on every touched file **before** pytest. This caught:

- `auto_approver` import landing in wrong alphabetical position
- Quoted `"ChannelAdapter"` annotations made unnecessary by `from __future__
  import annotations`
- `from datetime import timezone` after migration to `UTC`

When the patcher emits Python, it should already be in canonical form; ruff
catches what the patcher missed.

### 3.4 `__init__.py` re-exports use `X as X`, not bare names + `__all__`

```python
# do this
from sovereign_agent.channels import ChannelAdapter as ChannelAdapter

# NOT this
from sovereign_agent.channels import ChannelAdapter   # F401 flag, requires __all__ surgery
```

`X as X` is ruff's recognized re-export pattern. Avoids brittle `__all__`
edits (carry-forward #10 — every project formats `__all__` differently).

### 3.5 Idempotent fallback is "skip", not "fatal"

If a patch's `marker` is absent AND its `anchor` is also absent, the file is
either already correct (ruff auto-fixed it, hand edit, prior run) or has truly
drifted. We can't tell from the patcher. Reporting "skipped" is safer than
fataling — the post-install ruff check will catch real drift; false-fataling
on benign auto-fixes is worse.

```python
def apply(patch):
    text = patch.path.read_text(encoding="utf-8")
    if patch.marker in text:
        return "skipped"
    if patch.anchor not in text:
        return "skipped"  # NOT raise SystemExit
    if text.count(patch.anchor) != 1:
        raise SystemExit(f"FATAL: anchor not unique in {patch.path}")
    # ...apply
```

### 3.6 Skip `__all__` modifications

Brittle: every project formats them differently. The `X as X` pattern from §3.4
sidesteps this entirely. If you need to expose new names from a subpackage,
prefer module-level singletons (e.g. `CHANNEL_REGISTRY`) over `__all__`
surgery.

### 3.7 Pytest is stdlib + pytest only

No `pytest-asyncio`. Tests are sync functions calling `asyncio.run()` inside.
This matches the existing M1/M2 style and avoids a dep the project doesn't need.

Pytest fixtures used: `tmp_path`, `monkeypatch`, custom fixtures defined in the
test file itself. No `conftest.py` additions unless absolutely necessary
(adds review burden).

### 3.8 macOS AF_UNIX path limit

`pytest`'s `tmp_path` on macOS roots at `/private/var/folders/.../T/...` which
is ~80 chars before adding a filename. `AF_UNIX` `sun_path` is capped at ~104
bytes. Any test that binds a Unix socket needs a `sock_path` fixture that
routes through `/tmp` (or `tempfile.gettempdir()`) instead. M1's pattern:

```python
@pytest.fixture
def sock_path():
    base = "/tmp" if os.path.isdir("/tmp") else tempfile.gettempdir()
    d = tempfile.mkdtemp(prefix="sa_sock_", dir=base)
    try:
        yield Path(d) / "cli.sock"
    finally:
        shutil.rmtree(d, ignore_errors=True)
```

### 3.9 Layout detection (src vs flat)

The repo currently uses `src/sovereign_agent/`. Module 1's installer detects
both layouts via `find_repo_root()`. **Every installer copies the detection
logic** (or sources it from a shared snippet). Hardcoding `sovereign_agent/`
breaks instantly.

```bash
if [[ -d "$REPO_ROOT/src/sovereign_agent" ]]; then
  PKG_ROOT="src/sovereign_agent"
elif [[ -d "$REPO_ROOT/sovereign_agent" ]]; then
  PKG_ROOT="sovereign_agent"
fi
```

The patcher receives `SA_PKG_ROOT` as an env var and uses it everywhere
instead of hardcoding paths.

### 3.10 Pre-flight anchor table

Before writing any patch, print a table of every patch's PRESENT/UNIQUE/MARKER
status against the live user files. One pass catches all misalignments instead
of iterating one anchor at a time.

### 3.11 Conventional Commit + PR description ready-to-paste

The install.sh's diagnostics block includes a complete Conventional Commit
message and a PR description as heredocs. Rod literally copy-pastes them.
Don't make him write commit messages.

### 3.12 `make ci` is the acceptance test

A module isn't done until `make ci` passes in Rod's repo. `make ci` =
`format-check + lint + test + drift + test-examples`. Any module that breaks
drift (chapter ↔ library sync) is incomplete.

---

## 4. Patcher conventions

### Structure (mirror M1/M2)

```python
"""Module <N> — idempotent anchored patcher."""
from __future__ import annotations
import os, sys
from dataclasses import dataclass
from pathlib import Path

SRC = Path(os.environ.get("SA_PKG_ROOT") or "sovereign_agent")

@dataclass
class Patch:
    path: Path
    label: str
    marker: str   # presence = already applied → skip
    anchor: str   # unique substring to replace
    replacement: str

ALL_PATCHES = [
    Patch(...),
    ...
]

def apply(patch) -> str:  # returns "applied" | "skipped" | "absent"
    ...

def main() -> int:
    ...
```

### Anchor design rules

- **Include preceding context lines** to disambiguate. An anchor that's
  "`bare_mode: bool = False\n`" matches too many things; "`# Execution mode\n
  bare_mode: bool = False\n`" is unique.
- **Include blank lines if the user's source has them.** M1 broke v5 by
  removing them in the anchor string.
- **One marker per patch.** Marker is something the *replacement* contains
  that the *anchor* does not. The new function's `def name(...)` is a good
  marker; a comment is not (could be added by hand).
- **One anchor per patch.** No multi-match anchors. The patcher fatals if
  `text.count(anchor) != 1`.

### For variable-shape edits (imports, `__init__.py`, etc.)

Don't use `Patch`. Write a bespoke helper that uses `re` to find and rewrite
the block. Module 1's `_patch_package_init_imports` and lint-cleanup's
`_modernize_datetime_usage` are precedents.

### Forbidden modifications

- Don't edit `__all__` (see §3.6).
- Don't edit `pyproject.toml` from a patcher — write to a separate
  `pyproject_patches.toml` snippet that Rod merges by hand.
- Don't edit `.gitignore`, `Makefile`, `README.md` — those changes belong in
  Rod's hands; the module just provides instructions.

---

## 5. Sandbox protocol (the verification step before sending the tarball)

Before declaring a module ready:

1. Build a `/tmp/m<N>_repo/` that mirrors the user's post-M(N-1) state.
2. Use the user's **actual** files for everything the patcher touches.
3. For supporting code (modules imported but not touched), stub with the user's
   **actual public function signatures** (see §3.2). Bodies can be no-op.
4. Extract the tarball into the sandbox and run `install.sh`.
5. Verify: patcher exits 0, all files compile, ruff clean, all new tests pass.
6. Re-run `install.sh` to verify idempotency: 0 applied, N skipped.
7. Only then ship the tarball.

If the sandbox fails: fix the bug, re-build the tarball, re-run the sandbox.
Do NOT ship a tarball that hasn't passed its own sandbox.

---

## 6. Communication protocol with Rod

### When designing a module (before writing code)

1. Open the relevant SOW. Read the entire thing.
2. Ask for the verbatim contents of any files the patcher will touch.
3. Ask any clarifying questions about design choices that aren't locked in
   the SOW. Use the `ask_user_input_v0` tool — it's nicer on mobile.
4. Write back a **design memo**: what files get created, what patches get
   applied, what tests get added, what `make ci` line items it changes.
5. Wait for Rod to say "go."

### When delivering

1. Build the tarball.
2. Pass the sandbox (§5).
3. Present the tarball with `present_files`.
4. Include in the message:
   - **What to run** (verbatim commands)
   - **Expected output** (key numbers Rod can compare against)
   - **Known noise** (things Rod will see that aren't bugs)
   - **Next module pointer** (which SOW to read next)

### When stuck

If the design seems wrong, say so. The SOW is the starting point, not gospel.
Better to renegotiate scope than to ship a module that betrays the didactic arc.

---

## 7. Token budget hygiene

This document exists because the v0.3 work spans more context than a single
conversation comfortably holds. Patterns:

- **Read this document first.** Don't try to reconstruct it from M1/M2 history.
- **Read the specific module SOW second.** The SOWs are self-contained.
- **If you need M1/M2 history**, ask Rod for the specific code you need
  (e.g. "show me the current `Orchestrator.__init__`") instead of asking
  for a full conversation rewind.
- **Don't paste large files into your own messages unless asked.** Reference
  them by path. Rod has the repo open.

### Carry-over checklist (for a fresh Claude picking up mid-work)

If Rod hands you a module mid-work, ask for:

1. **Output of `git log --oneline -20`** — what's committed
2. **Output of `git status -s`** — what's in flight
3. **Output of `make ci`** — current health
4. **Contents of any file the SOW says you'll be touching**

Don't proceed until you have these.

---

## 8. Module dependency graph

```
M1 channels-adapter   ───┐
                         ├──► M3 plugin-registries ──┐
M2 engage-modes       ───┘                            ├──► M4a worker-backend
                                                      │
                                                      └──► M4b liveness-monitor
                                                                    │
                                                      M5 duckdb-observability
                                                                    │
                                                              chore/release
```

- **M1, M2 are done** (and lint-cleanup applied).
- **M3** generalizes M1's `ChannelRegistry` and v0.2's `ToolRegistry`.
- **M4a, M4b** can be developed in parallel after M3; they share no anchors.
- **M5** depends on observability being touched by neither M4a nor M4b in a
  way that breaks event schemas. Schemas live in `observability/events.py`
  (check before M5 starts).
- **release** is the final integration: version bump, CHANGELOG, RC tag.

---

End of working agreement.
