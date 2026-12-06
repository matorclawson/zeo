---
name: Zero-employee Public Release
overview: "Public-release zero-employee under a hard rename (import `zero_employee`, repo `zero-employee`, clean public history), with leak generalization, changelog/semver discipline, onboarding docs, TestPyPI→PyPI DoD — overriding the charter’s sow_lint-import fence while retaining the `sow-lint` CLI alias for corpus check: fields."
todos:
  - id: integrate-private
    content: Land cost + resync/hooks onto integration tip; full verify green
    status: completed
  - id: rename-zero-employee
    content: Rename src/sow_lint → src/zero_employee; update pyproject, Makefile, tests, entry points
    status: completed
  - id: leak-sanitize
    content: Redact Class-1, generalize Class-2, neuter grandfather_manifest; org-private wheel leak scan green
    status: completed
  - id: docs-changelog-semver
    content: README, CHANGELOG, docs/releasing.md, docs/getting-started.md, CONTRIBUTING; public version 0.1.0
    status: completed
  - id: no-corpus-dod
    content: Honest zeo --board failure without corpus; success with ZEO_SOWS_ROOT/path
    status: completed
  - id: public-repo-export
    content: Create public zero-employee repo with clean initial history from sanitized tree
    status: completed
  - id: testpypi-pypi-dod
    content: Operator TestPyPI then PyPI upload; clean-machine DoD for zeo and sow-lint
    status: completed
isProject: false
---

# Zero-employee public release

## Decisions locked (operator overrides)

| Topic | Decision |
| --- | --- |
| Import / package layout | **Hard override:** rename `sow_lint` → `zero_employee` (`src/zero_employee/`). PyPI name stays `zero-employee`. |
| CLIs | Primary: `zeo`. **Retain** `sow-lint` entry point forever (corpus `check:` fields). Both call `zero_employee.cli:main`. |
| Class-1 leaks | **Redact** (`riverar`, `rodbot`, `ENG-UK-0006`, any absolute host paths). |
| Class-2 leaks | **Generalize** before upload (ruling IDs → neutral “doctrine/ruling” wording; stream/project tokens → generic examples). |
| Class-3 | **Neuter in wheel:** empty/default `grandfather_manifest.toml` in package; load real corpus-local override from `$CORPUS/tools/...` or env when present; degrade gracefully if absent. |
| History | **New public repo** with clean history (curated initial commit of the sanitized tree). Do not force-push the private `sow-lint` history public. |
| First public version | **`0.1.0`** (reset public semver; private `0.34.0` lineage stays private). |
| Credentials | Operator-only for TestPyPI/PyPI; agent never holds/echoes tokens. |

Charter fence on import rename is explicitly overridden. Charter DoD, leak-scan-first, TestPyPI-first, and “no docs site/marketing” still bind.

## Current gaps (measured, re-verify on wheel)

- README is one line; **no CHANGELOG**, no release process; version `0.34.0` without discipline.
- Class-1 still in [`cli.py`](src/sow_lint/cli.py) (~line 108).
- ~190 `RULING-*` refs across `cli.py` / `core.py` / schemas; stream tokens in comments.
- [`grandfather_manifest.toml`](src/sow_lint/grandfather_manifest.toml) ships private area names and is wheel force-included.
- Deps already include `pydantic` + `tiktoken` (not “pyyaml only”) — document as intentional in release notes; no silent revert.
- Outstanding private branches (`cursor/session-cost-subsystem`, `cursor/resync-apply-hooks-install`) must land into the export set before sanitization.

## Target public shape

```mermaid
flowchart TD
  private[Private sow-lint worktree] --> integrate[Merge feature branches + verify]
  integrate --> rename[Rename sow_lint to zero_employee]
  rename --> sanitize[Redact and generalize + neuter manifest]
  sanitize --> docs[README CHANGELOG releasing docs]
  docs --> leakScan[Org-private leak scan on built wheel]
  leakScan --> publicRepo[New public zero-employee repo clean history]
  publicRepo --> testPyPI[TestPyPI install DoD]
  testPyPI --> pypi[PyPI 0.1.0 operator upload]
  pypi --> cleanDoD[Clean machine zeo and sow-lint DoD]
```

## Phase 0 — Integrate private work

1. Merge/rebase open release-relevant branches onto one private integration tip (`main` + cost + resync/hooks).
2. `make verify` / full pytest green on that tip.
3. Confirm PyPI name `zero-employee` still free (charter: 404 verified earlier; re-check before upload). Nearby name `zero-employee-orchestrator` is unrelated.

## Phase 1 — Rename to `zero_employee`

Mechanical, one PR/commit set in the private tree (or directly in the export staging tree):

- Move [`src/sow_lint/`](src/sow_lint/) → `src/zero_employee/`.
- Update [`pyproject.toml`](pyproject.toml): `packages`, entry points (`zeo` / `sow-lint` → `zero_employee.cli:main`), hatch force-includes under `zero_employee/...`.
- Rewrite all imports/tests/Makefile (`SRC`, `import zero_employee`, help text brand as **zero-employee / zeo** while noting `sow-lint` alias).
- Keep module purpose; only names and public-facing strings change.

## Phase 2 — Leak sanitize (gate before any upload)

Work against **built wheel** as ground truth (`uv build` → unpack → scan).

1. **Instrument (org-private only):** add `tools/stream-instruments/zeo-wheel-leak-scan.sh` (or `.py`) under the **org corpus**, with PROVES / PAID-FAILURE / `proven-at:` header. Never commit the scanner into the public package repo.
2. **Class-1:** remove/replace identity strings in source that would enter the wheel.
3. **Class-2:** generalize comments/docstrings — prefer short neutral provenance (“paid failure / doctrine gate”) over inventing fake ruling numbers; strip stream names or replace with `example-stream` / `example-project`.
4. **Class-3:** ship empty/minimal default manifest; change loader in migrate/core to prefer corpus-local path when discovered.
5. Re-run scan until Class-1 = 0 and Class-2/3 meet the generalization bar. **No upload until this is green.**

## Phase 3 — Docs, changelog, release discipline

Add to the public tree:

| File | Role |
| --- | --- |
| `README.md` | Install (`uv tool install zero-employee`), quickstart, point at a corpus (`ZEO_SOWS_ROOT` / path), `zeo --board` / `zeo --help`, alias note for `sow-lint`, link to CONTRIBUTING |
| `CHANGELOG.md` | Keep-a-Changelog; start with `## [0.1.0] — YYYY-MM-DD` first public release |
| `docs/releasing.md` | Semver rules, checklist: leak scan → bump → changelog → tag → TestPyPI → PyPI → clean-machine DoD |
| `docs/getting-started.md` | From-scratch: install → obtain/clone a corpus → set env → first board/triage/lint |
| `CONTRIBUTING.md` | Dev setup (`make setup`, `make verify`) |
| `LICENSE` | MIT (match pyproject) if missing |

**Semver policy (locked):**

- Public starts at **0.1.0**.
- PATCH: fixes/docs; MINOR: features; MAJOR: breaking CLI/import (rare while 0.x — breaking OK with clear changelog).
- Every release: version bump in `pyproject.toml` + `CHANGELOG` entry + git tag `vX.Y.Z`.
- Prefer `uv version` / single source of truth in `pyproject.toml` (drop stale `__version__` drift in package init or sync it from metadata).

## Phase 4 — No-corpus DoD fix (release blocker if needed)

Prove on a tree **without** `claude-md/CLAUDE.md`:

- `zeo --board` must exit non-zero with a **stranger-clear** message (mention marker + `ZEO_SOWS_ROOT` + positional). Today’s message is close; rewrite brand to `zeo:` and ensure no traceback / no exit 0 empty success.
- With corpus via env or path: `zeo --board` writes/boards successfully.
- Same for `sow-lint --board` after install.

## Phase 5 — Clean public repository

1. Stage a **sanitized export directory** (renamed + redacted + docs).
2. Create public GitHub repo `zero-employee` (org/account as operator chooses).
3. **Single initial commit** (or small curated history: “Initial public release 0.1.0”) — no private commit messages, no internal paths in history.
4. Keep private `sovereignagents/sow-lint` as archive/dev mirror; update remotes/docs to point public consumers at the new repo.
5. Optional: GitHub Action for CI (pytest + ruff) on the public repo only — no corpus secrets.

## Phase 6 — TestPyPI then PyPI

1. Bump to `0.1.0`, fill CHANGELOG.
2. `uv build`; leak-scan the wheel again.
3. Operator uploads to **TestPyPI**; on a clean venv/machine: `uv tool install --index-url https://test.pypi.org/simple/ zero-employee` (plus any needed extra index for deps).
4. Run both DoD halves + `sow-lint --help` / `--board` with corpus.
5. Operator uploads to **PyPI** (same version once — burned forever).
6. Final clean-machine DoD from real PyPI; record SHIPPED evidence in the **org** zeo-release SOW chain (not required inside the public repo beyond CHANGELOG).

## Explicitly out of scope (still)

- Docs site / marketing site
- Anything under `projects/zeo/` content lane
- Auto-commit inside resync
- Agent holding PyPI tokens

## Implementation order inside the coding agent (when approved)

1. Integrate private branches + verify  
2. Rename package tree + fix tests  
3. Sanitize + neuter manifest + improve no-corpus errors  
4. Write README/CHANGELOG/releasing/getting-started  
5. Export clean public repo + CI  
6. Stop for operator TestPyPI/PyPI credentials and upload  
7. Assist DoD verification scripts (no secrets)
