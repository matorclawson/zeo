---
name: Beginner Documentation Overhaul
overview: Turn the repository itself into a beginner-first documentation experience, with a short README funnel, a copy-paste quickstart, a progressive learning path, curated reference material, and automated checks that keep links and runnable examples honest. Keep everything as GitHub-friendly Markdown; no documentation site or deployment stack.
todos:
  - id: readme-quickstart
    content: Rewrite the README and add the beginner quickstart/navigation path
    status: completed
  - id: curriculum-reference
    content: Create the core tutorials, concepts, glossary, and curated API reference
    status: completed
  - id: examples-catalog
    content: Catalog and clarify runnable examples for progressive learning
    status: completed
  - id: docs-validation
    content: Add link/example documentation tests and wire them into verification
    status: completed
  - id: end-to-end-review
    content: Run the full checks and walk the beginner journey from a clean environment
    status: completed
isProject: false
---

# Beginner-first ZeoCore documentation

## 1. Make the README a clear front door
- Rewrite [`README.md`](README.md) around the student journey: plain-language purpose, who ZeoCore is for, prerequisites, a short verified example with expected output, installation, core mental model, and explicit “learn / browse examples / integrate / contribute” paths.
- Move encyclopedic module and extras detail behind links so the first successful run is not buried.
- Clearly distinguish the recommended `@capability` path from legacy/class-based `BaseZeoTool`, and call out Python 3.13 and beta status before installation.

## 2. Add a copy-paste quickstart and learning hub
- Add [`QUICKSTART.md`](QUICKSTART.md) with platform-neutral Python-version checks, `venv` setup (including Windows activation), `pip install`, first capability, expected output, explanation of each ZeoCore concept used, and targeted troubleshooting.
- Rebuild [`docs/README.md`](docs/README.md) as the documentation home with a progressive reading order: quickstart → core tutorials → examples → how-to guides → reference → advanced integrations.
- Reframe [`GET-STARTED.md`](GET-STARTED.md) as the detailed user guide: add strong navigation and remove/reduce duplicated beginner setup in favor of the quickstart, while preserving its useful integration material.

## 3. Create a beginner curriculum and reference set
- Expand [`docs/tutorials/capability-authoring.md`](docs/tutorials/capability-authoring.md) into a true step-by-step first lesson based on [`examples/capability_authoring.py`](examples/capability_authoring.py), including goals, expected output, exercises, and next steps.
- Add focused tutorials for structured results/errors and for `ToolContext` + config/filesystem, reusing the runnable patterns in [`examples/error_handling.py`](examples/error_handling.py), [`examples/config_usage.py`](examples/config_usage.py), and [`examples/minimal_tool.py`](examples/minimal_tool.py).
- Add [`docs/concepts.md`](docs/concepts.md) for the capability lifecycle and ownership model, [`docs/glossary.md`](docs/glossary.md) for beginner-facing terminology, and [`docs/reference/api.md`](docs/reference/api.md) for curated canonical public imports, stability boundaries, result states, and optional extras.
- Preserve the existing MCP, Notion, and Calendar guides as advanced task-oriented tutorials and link them from the learning hub.

## 4. Turn examples into a discoverable learning library
- Add [`examples/README.md`](examples/README.md) cataloging every script by difficulty, prerequisite extra, credentials/external tools, what it teaches, run command, and expected behavior.
- Keep runnable `.py` files as the source of truth for tutorial code; only adjust beginner examples where needed for consistent comments/output and clearer `ToolContext` setup.
- Add missing small, offline-first examples only where a core tutorial cannot be explained cleanly from the existing scripts (especially config/path/filesystem flow), avoiding credential-dependent material in the beginner path.

## 5. Prevent documentation drift
- Add documentation tests under [`tests/test_docs/`](tests/test_docs/) that validate repository-relative Markdown links and execute the offline, no-credential beginner examples in subprocesses with expected success/output assertions.
- Add a `test-docs` target to [`Makefile`](Makefile) and include it in the existing verification flow used by [`.github/workflows/ci.yml`](.github/workflows/ci.yml), so README/tutorial links and core examples are checked on every PR.
- Update [`CONTRIBUTING.md`](CONTRIBUTING.md) with documentation conventions: canonical imports, runnable examples as source of truth, link validation, and how to run the docs checks.
- Update [`pyproject.toml`](pyproject.toml) documentation metadata to point to the new repository documentation home.

## Verification
- Run the new focused docs checks and all beginner examples in a clean Python 3.13 environment.
- Run formatting, lint, strict type checking, and the full existing `make verify` gate.
- Manually follow `README.md` → `QUICKSTART.md` from a fresh environment to verify commands, expected output, links, and Windows/macOS/Linux wording.