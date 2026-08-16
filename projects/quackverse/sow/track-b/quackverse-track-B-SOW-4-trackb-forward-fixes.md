---
sow: quackverse-track-B
n: 4
predecessor: quackverse-track-B-SOW-3-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev3.md
project: quackverse
corpus: org
rev: 3
created: 2026-07-09
updated: 2026-07-10
supersedes: 2
status: SUPERSEDED             # terminal state (Rev 16 s5): closed by RULING-229 on stream-offline/terminal-state grounds, not by this SOW's own further work
resolved_by: "ruling: RULING-229"   # terminal-state closure (stream offline); RULING-229's own requested_by is prose (operator board audit), so this row's field-based citation is written here, on the SOW, to close the loop mechanically
lifecycle: ESCALATION          # document genre — the fork below is handed up to Master
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: pending      # set on commit of this SOW to the sows repo
last_head_work_repo: 4253ec39    # work_repo HEAD after Item 1 landed
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "with quack-core[gmail] installed: python -c 'import quack_core.integrations.google.config' → exit 0; _normalize_path.__module__ == 'quack_core.config.loader'; _normalize_path('x/y') → 'x/y' (single positional arg matches call site config.py:337). config.models does NOT define the symbol (grep empty); config.loader:117 does (base_dir default satisfies the single-arg call)."
  - claim: quack-runner-packaged
    state: HELD
    commit: pending
    check: "HELD behind ruling — will be: uv pip install -e quack-runner → exit 0; env -u PYTHONPATH python -c 'from quack_runner.workflow import ToolRunner' → exit 0 (no PYTHONPATH hack). Author of pyproject.toml awaits Master's ruling on the dependency-wiring form (see prose §2)."
---

# SOW — Track B: Forward-Fixes (Rev 3 — Item 1 shipped, Item 2 escalated)

**What changed from Rev 2:** Item 1 (`gmail-import-forward`) landed and is behaviorally verified — commit `4253ec39`, check passing verbatim in the ledger. Item 2 (`quack-runner-packaged`) hit a real fork that the Rev-2 premise did not anticipate ("grep for the sanctioned local-dep form and don't guess" resolves to *the sanctioned form does not exist in the repo*), so it is **held for a Master ruling** rather than built on a guessed convention. This rev is `status: RULING-REQUESTED / lifecycle: ESCALATION` — two distinct facts: Item 1's work is shipped, and the *document's* job right now is to escalate Item 2.

## §1. Item 1 — SHIPPED (`gmail-import-forward`)

`quack-core/src/quack_core/integrations/google/config.py:23` imported `_normalize_path` from `quack_core.config.models` — a module that **does not define the symbol** (grep empty; the import was stale/fragile). `config.loader:117` defines `def _normalize_path(value: str, base_dir: str = "./")`. The single call site at `:337` is `_normalize_path(v)` (one positional arg, a pydantic `field_validator`), satisfied by the loader signature's `base_dir` default.

Anchored, count-checked one-line edit (anchor matched exactly once; line count 337 → 337; no truncation). Behaviorally verified, not just grep-present:
- `python -c 'import quack_core.integrations.google.config'` → exit 0 (gmail extra installed).
- resolved `_normalize_path.__module__` == `quack_core.config.loader`.
- `_normalize_path('x/y')` → `'x/y'` — single-positional-arg call works, matching the `:337` call site.

Commit `4253ec39`, one concern, not pushed (no push without Master).

## §2. Item 2 — RULING REQUESTED (`quack-runner-packaged`)

**The fork.** `quack-runner/` has no `pyproject.toml`. The directive says author one declaring a first-party dependency on `quack_core`, copying "the sanctioned local-dep form used elsewhere in the monorepo; do not guess." Recon (R9/R10/R15/R16) shows **there is no such form to copy:**
- No `[tool.uv.sources]`, no `workspace = true`, no `[tool.uv]` anywhere in the monorepo (R10).
- The only other `quack_core` reference in a pyproject is the **root metapackage** listing it as its *own* built package (`packages = ["quack_core", "quackster"]`, R15) — a build listing, not a dependency wiring.
- That root listing is itself partly stale: **`quackster/` does not exist** (R16). Per operator: `quackster` was an aspirational agent-personality layer that may never ship, or may be renamed (`quack-cli`); if it exists it will be a quacktool *on top of* quackverse, not a sibling core package.

So whatever wires `quack-runner`'s `quack_core` dependency **sets a new precedent** — exactly what the directive forbids me to guess. The dependency is real and heavy (R13: dozens of `from quack_core.…` imports across the runner). The narrow decision:

- **Option A — bare `dependencies = ["quack-core"]`, no source pin.** Relies on `quack-core` already being installed editable in the venv (which `make install-quackcore` does; proven at boot). `uv pip install -e quack-runner` resolves against the pre-installed dist. *Risk:* `quack-core` is not on PyPI — if uv attempts an index lookup instead of using the pre-installed editable, install fails in a fresh env. Sets no new convention.
- **Option B — package-local `[tool.uv.sources]  quack-core = { path = "../quack-core", editable = true }`.** Self-contained: `uv pip install -e quack-runner` works even in a fresh env, no reliance on install order. This is *package-local*, not a repo-wide workspace, so it does not mint a monorepo convention — but it does introduce the first `[tool.uv.sources]` usage in the repo.

**My lean: Option B (package-local path-pin)** — for fresh-env robustness (the SOW's own check, `uv pip install -e quack-runner → exit 0`, is more reliably green when the dep is self-resolving rather than install-order-dependent). It is the smallest self-contained form and does not create a repo-wide workspace precedent. But since it touches "how first-party deps are wired" and the whole pyproject setup is unverified (operator: "a minefield… unsure if the pyproject.toml works properly"), **this is Master's call, not a unilateral mint** (§3 assumption-delta, §8 shared-contract shape).

**Recorded warts (RECORDED, not fixed — §7 circle-of-control):**
- Root `pyproject.toml` references nonexistent `quackster/` in its wheel `packages` list. Aspirational; possibly → `quack-cli`. Not my scope to fix.
- No first-party local-dep convention exists in the monorepo — this stream would be the first to establish one, which is why it escalates.
- The hatchling `src/` layout for `quack_core` vs the root flat `packages` listing is inconsistent; the overall pyproject health is unverified.

**What I have NOT done:** not authored the runner `pyproject.toml`, not run its install/import check. Held pending ruling. The moment Master picks A or B, the ledger check is a one-block build + verify.

## §3. Resume pointer (for a fresh Claude or the returning stream)
- Work repo: `quackverse-fixes` @ `feat/forward-fixes`, based on `a0797158`, Item-1 commit `4253ec39` on top. **Not pushed.**
- Item 1: done, verified, committed. Nothing further unless the commit needs to move for a merge.
- Item 2: blocked ONLY on the A-vs-B ruling above. On ruling: author `quack-runner/pyproject.toml` (hatchling, `src/` layout, `packages = quack_runner`, first-party `quack-core` dep per the chosen form), then `uv pip install -e quack-runner` + `env -u PYTHONPATH python -c 'from quack_runner.workflow import ToolRunner'` (workflow/__init__.py:34 exports ToolRunner — verified present, R12). One concern per commit, no push without Master.
- Durability tripwire: once this SOW is committed to the sows repo, set `last_head_sow_repo` and confirm `origin` contains it (the SOW-13 lesson).
