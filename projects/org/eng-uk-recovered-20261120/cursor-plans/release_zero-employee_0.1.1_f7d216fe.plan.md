---
name: Release zero-employee 0.1.1
overview: Confirm sow-lint branch parity (already integrated), ship a clean 0.1.1 patch with fixed README + PyPI metadata, document scaffold/OIDC in CHANGELOG, then full release via push + annotated tag.
todos:
  - id: parity-confirm
    content: Reconfirm sow-lint branch parity at execute time (committed HEAD vs zero-employee); skip obsolete PUBLISH_OPERATOR.md
    status: completed
  - id: readme-fix
    content: Fix README diagram fences, fake Google links, clone URL, discovery wording
    status: completed
  - id: pyproject-011
    content: Keep project metadata; historical ruff select; bump version to 0.1.1
    status: completed
  - id: changelog-init
    content: Add CHANGELOG 0.1.1; sync __init__.__version__; fix releasing.md org to zeroemployeeorg
    status: completed
  - id: verify
    content: Run make verify (+ scaffold tests); add tests only if gaps appear
    status: completed
  - id: release
    content: Commit, push main, annotated tag v0.1.1, push tag; monitor publish workflow / PyPI
    status: completed
isProject: false
---

# Release zero-employee 0.1.1

## Parity finding (no code merge)

Committed trees are already aligned. On sow-lint:

- `cursor/resync-apply-hooks-install` and `cursor/session-cost-subsystem` are ancestors of `main` and of `cursor/zero-employee-public-release` (nothing left to port).
- `scaffold.py`, `cli.py`, `core.py`, all `scaffold_templates/`, Makefile, workflows, docs (except obsolete `docs/PUBLISH_OPERATOR.md`), and all 5 scaffold test modules are **byte-identical** to [zero-employee](file:///Users/riverar/repos/profrodai/zeroemployeeorg/zero-employee) `main`.
- The 9 uncommitted sow-lint diffs are **formatting-only** (line wrapping / quote style); committed HEADs match.
- Sole sow-lint-only file: `docs/PUBLISH_OPERATOR.md` — stale token-publish checklist superseded by OIDC [`docs/releasing.md`](docs/releasing.md). **Do not copy** (wrong org + token flow).

**No functional source merge is required.** Work is release packaging + docs honesty.

```mermaid
flowchart LR
  sowMain[sow-lint main]
  sowPub[cursor/zero-employee-public-release]
  zeoMain[zero-employee main]
  sowMain --> sowPub
  sowPub -->|"already synced"| zeoMain
  zeoMain --> v011[v0.1.1 tag / PyPI]
```

## README cleanup (WIP kept, made correct)

Keep the rebranded README content; fix release blockers:

- Repair the broken architecture diagram (extra empty ``` fences around lines 23–42).
- Replace Google-search placeholder links with real targets:
  - `docs/getting-started.md`, `docs/releasing.md`, `CONTRIBUTING.md`, `LICENSE`
  - mailto for maintainer email
  - plain `git clone https://github.com/zeroemployeeorg/zero-employee.git` (no markdown-wrapped URL)
- Keep discovery wording accurate: corpus marker is `claude-md/CLAUDE.md` (drop incorrect `.claude/` as discovery root if still present).
- Keep command reference covering `init` / `scaffold` / `bridges`.

## pyproject.toml metadata (keep; constrain lint risk)

Retain WIP **project metadata**: authors, maintainers, keywords, classifiers, `[project.urls]`, dependency version pins, sdist includes, pytest/coverage, ruff as a dev dep.

**Ruff lint select:** keep the historical gate `E4`/`E7`/`E9`/`F` (current committed verify contract). Broader `I`/`UP`/`B` is tooling scope, not metadata, and likely breaks `make verify` across the tree. Still allow `src = ["src", "tests"]` and isort `known-first-party` if present without expanding select.

Bump `version = "0.1.1"`.

## Version + CHANGELOG

1. [`pyproject.toml`](pyproject.toml) → `0.1.1`
2. [`src/zero_employee/__init__.py`](src/zero_employee/__init__.py) → `__version__ = "0.1.1"`
3. [`CHANGELOG.md`](CHANGELOG.md) — new `[0.1.1] — 2026-08-09` section documenting:
   - **Added (docs note):** `zeo init` / `zeo scaffold` / `zeo bridges`, local `@import` doctrine expansion (`read_doctrine`), packaged scaffold templates + personas — present since 0.1.0 surface but omitted from prior notes
   - **Added:** OIDC trusted-publishing workflow / release docs
   - **Changed:** README rebrand + PyPI metadata (authors/classifiers/URLs)

Also fix stale `sovereignagents` → `zeroemployeeorg` in [`docs/releasing.md`](docs/releasing.md) (Owner table + push path) so the release checklist matches the real remote.

## Tests

Scaffold coverage already exists (19 tests). Plan:

- Run `make verify` (format-check + lint + pytest).
- Run focused scaffold suite if needed: `uv run pytest -q tests/test_scaffold_*.py tests/test_cli_scaffold.py tests/test_claude_import.py`
- **Add tests only if verify exposes a gap** (none expected given parity).

## Full release sequence

1. Single commit on `main` with the above files (user-requested release).
2. `git push origin main`
3. Annotated tag: `git tag -a v0.1.1 -m "zero-employee 0.1.1"` then `git push origin v0.1.1`
4. Tag push triggers [`.github/workflows/publish.yml`](.github/workflows/publish.yml) (`on.push.tags: v*`) → test → build → PyPI (OIDC). Monitor with `gh run list` / `gh run watch` if auth allows.
5. Confirm PyPI has `0.1.1` (today PyPI only has `0.1.0`).

If publish fails for environment/OIDC misconfig (docs still mention `sovereignagents` on PyPI pending publisher), report the failure and the exact publisher form fields that need updating — do not invent tokens.