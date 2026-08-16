---
sow: quackverse-track-B
n: 5
predecessor: quackverse-track-B-SOW-4-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev4.md
project: quackverse
corpus: org
rev: 4
created: 2026-07-09
updated: 2026-07-10
supersedes: 3
status: SUPERSEDED             # terminal state (Rev 16 s5): closed by RULING-229 on stream-offline/terminal-state grounds, not by this SOW's own further work
resolved_by: "ruling: RULING-229"   # terminal-state closure (stream offline); RULING-229's own requested_by is prose (operator board audit), so this row's field-based citation is written here, on the SOW, to close the loop mechanically
lifecycle: ESCALATION          # document genre — a second, narrower fork handed up
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: 51c27ab      # Rev-3's commit in the sows repo (durability check owed on push)
last_head_work_repo: 4253ec39    # Item-1 commit; no work commits since (Item 2 unbuilt, awaiting ruling)
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "RATIFIED by Master via B-VERIFY-1 against 4253ec39: import quack_core.integrations.google.config → IMPORT_OK; _normalize_path.__module__ == quack_core.config.loader; _normalize_path('x/y') → 'x/y'; grep -c _normalize_path config/models.py → 0. Exactly one commit on top of base a0797158."
  - claim: quack-runner-packaged
    state: HELD
    commit: pending
    check: "HELD behind dep-declaration ruling (this rev). On ruling: author quack-runner/pyproject.toml (Option B, package-local path-pin) then — uv pip install -e quack-runner → exit 0; env -u PYTHONPATH python -c 'from quack_runner.workflow import ToolRunner' → exit 0 (no PYTHONPATH hack)."
---
# SOW — Track B: Forward-Fixes (Rev 4 — Item 1 ratified; Item 2 dep-declaration escalated)

**What changed from Rev 3:** (1) Item 1 was RATIFIED SHIPPED by Master — B-VERIFY-1 re-ran the behavioral check against `4253ec39` and passed all four assertions (import origin, single-arg call, negative models-grep, exactly-one-commit). (2) Master RULED Item 2 = **Option B, the package-local `[tool.uv.sources]` path-pin**, sanctioned explicitly as a *package-local precedent, NOT a repo-wide workspace mint*. (3) Authoring B surfaced a **second, narrower fork** — the runner directly imports two third-party packages in live code — which this rev escalates before writing the `dependencies` list.

## §1. Item 1 — RATIFIED SHIPPED (`gmail-import-forward`, `4253ec39`)
Master's B-VERIFY-1 confirmed against the commit: import resolves, `__module__ == quack_core.config.loader`, single-positional-arg call works, `config.models` does not define the symbol (grep 0), and exactly one commit sits on base `a0797158`. No further action on Item 1.

## §2. Item 2 — Master ruling received: Option B (package-local path-pin)
Ruling recorded verbatim in intent: author `quack-runner/pyproject.toml` with hatchling backend, `src/` layout mirroring `quack_core` (`packages = ["src/quack_runner"]`), `dependencies` including first-party `quack-core`, and `[tool.uv.sources] quack-core = { path = "../quack-core", editable = true }`. **Scoped package-local**: NO root `[tool.uv]` workspace config, NO edits to other packages' pyprojects. B was chosen over A because A's fresh-env `uv pip install` check is install-order-dependent (green-on-this-machine, potentially red on clean CI); B makes the dependency self-resolving, which is what the ledger check actually asserts. A future stream may cite this ruling; the repo-wide workspace decision stays unmade.

## §3. RULING REQUESTED — the runner's third-party dependency declaration
Recon (STEP-9/STEP-10) for authoring B's `dependencies` list found the runner **directly imports two third-party packages in LIVE workflow code** (not behind the deprecated `legacy.py` boundary):
- `pydantic` — `workflow/results.py:16` (`from pydantic import BaseModel, ConfigDict`), reachable from the `ToolRunner` export path.
- `yaml` (PyYAML) — `workflow/output/writers.py:42` (`import yaml`).

Both **already resolve in-env transitively via `quack-core`** (`pydantic 2.13.4`, `pyyaml 6.0.3`). `quack-core` declares them as `pydantic>=2.6.0`, `pyyaml>=6.0.1` (the sanctioned in-repo pin form).

**The fork.** A `quack-core`-only `dependencies` list works *today* purely by transitive luck — the runner would depend on pydantic/yaml without declaring them, and break silently the day `quack-core` drops either. Declaring them makes the manifest honest.
- **Option D1 — declare all three:** `dependencies = ["quack-core", "pydantic>=2.6.0", "pyyaml>=6.0.1"]`, mirroring quack-core's pins. Honest manifest; the runner declares what it imports.
- **Option D2 — quack-core only:** relies on transitive resolution. Smaller, but under-declared (the "green-that's-fragile" shape Master rejected for Option A).

**My lean: D1 (declare all three).** It is the same honesty principle that decided A-vs-B: a manifest should assert its real imports, not pass by luck. These are NOT new-to-env, NOT new-to-lockfile, and NOT hallucination/squatting risks (two of the highest-download PyPI packages, already declared upstream) — so this is *declare-what-is-already-imported*, not *introduce-a-new-dependency*. Per §8 the declaration is still Master's call, not a stream's unilateral act, which is why it escalates rather than ships.

**What I have NOT done:** not authored the pyproject, not run Item 2's check. Held on this ruling only. On confirmation (D1 or D2), Item 2 is a single author-and-verify block.

## §4. Recorded warts (RECORDED, not fixed — §7; Master concurred in Rev-3 ruling)
- Root `pyproject.toml` references nonexistent `quackster/` in its wheel `packages` — aspirational (operator: possibly → `quack-cli`, a quacktool layer on top of quackverse if it ships at all). Not this stream's scope.
- No first-party local-dep convention existed pre-ruling; Master's B ruling now establishes one (package-local, narrow).
- Overall pyproject health unverified ("a minefield" — operator). Item 2's check verifies *the runner installs + imports*; the broader audit is unchartered here. A *blocking* root-level break during authoring would be an escalation, not a self-fix.

## §5. Resume pointer (for a fresh Claude or the returning stream)
- Work repo: `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, Item-1 commit `4253ec39` on top (ratified). **Not pushed** (no push without Master).
- Item 1: DONE, ratified. Nothing further unless the commit moves for a merge.
- Item 2: blocked ONLY on §3's D1-vs-D2 dep-declaration ruling. On ruling → author `quack-runner/pyproject.toml`: hatchling, `build-backend = "hatchling.build"`, `requires-python = ">=3.10"`, `[tool.hatch.build.targets.wheel] packages = ["src/quack_runner"]`, the ruled `dependencies`, `[tool.uv.sources] quack-core = { path = "../quack-core", editable = true }`. Then `uv pip install -e quack-runner` + `env -u PYTHONPATH ./.venv/bin/python -c 'from quack_runner.workflow import ToolRunner'`, both exit 0. `workflow/__init__.py:34` exports `ToolRunner` (verified R12). One concern, one commit, no push without Master.
- **Durability owed:** Rev-3 (`51c27ab`) and this Rev-4 are committed to the sows repo; confirm `origin/main` contains them (the SOW-13 tripwire — sows repo showed `⇡2` unpushed). `last_head_sow_repo` set to `51c27ab` here; bump to Rev-4's own SHA on next rev.
