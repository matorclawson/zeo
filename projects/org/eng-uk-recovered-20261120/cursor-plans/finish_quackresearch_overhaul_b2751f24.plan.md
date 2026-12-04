---
name: Finish QuackResearch Overhaul
overview: Turn the uncommitted rebuild into a clean, beginner-friendly Typer application, verify it, fast-forward it onto `main`, purge the leaked credential and generated artifacts from history, then push the rewritten feature and main branches.
todos:
  - id: clean-secure
    content: Clean tracked artifacts, secure legacy source, add archive/license/governance files
    status: completed
  - id: typer-cli
    content: Migrate the CLI to Typer and add doctor, JSON output, safeguards, and clear errors
    status: completed
  - id: docs-config
    content: Harden setup/configuration and rewrite the README for beginners
    status: completed
  - id: tests-ci
    content: Add CLI/config tests and CI, then run the complete verification gate
    status: completed
  - id: history-land
    content: Commit, fast-forward to main, purge history, force-push both rewritten branches, and verify remote state
    status: in_progress
isProject: false
---

# Finish and Land the QuackResearch Overhaul

## 1. Secure and clean the repository
- Preserve the current uncommitted rebuild on `cursor/quarantine-legacy-scripts`; remove tracked `.DS_Store`, `__pycache__`, `.pyc`, and log artifacts while keeping useful old source under [`_legacy/`](_legacy/).
- Finish the environment-variable fix in [`_legacy/anthropic-daily-show-processor/anthropic_daily_show_processor.py`](_legacy/anthropic-daily-show-processor/anthropic_daily_show_processor.py), strengthen [`.gitignore`](.gitignore), and add [`_legacy/README.md`](_legacy/README.md) explaining that archived tools are unsupported and outside the active package.
- Add the missing MIT [`LICENSE`](LICENSE) and align the governance gate by providing `make verify` in [`Makefile`](Makefile).
- After the clean tip is committed, use `git-filter-repo` to remove the exposed Anthropic key and generated artifacts from every reachable commit. Re-scan all refs before pushing. The exposed credential must still be revoked/rotated in Anthropic because history rewriting cannot invalidate it.

## 2. Replace Click with a robust Typer CLI
- Migrate [`quackresearch/cli.py`](quackresearch/cli.py) to Typer and update [`pyproject.toml`](pyproject.toml) to install Typer rather than direct Click usage while retaining the `quackresearch` entry point.
- Preserve the pipeline commands (`init`, `ingest`, `compress`, `analyze`, `plan`, `review`, `publish`, `packs`, `run daily`) and expose the useful request parameters already supported by the tool models.
- Add beginner and operational affordances: `--version`, useful examples in help, shell completion support, consistent Rich success/error output, validation errors with actionable next steps, stable nonzero exit codes, and optional machine-readable JSON output.
- Add a `doctor` command that checks config validity, writable data directories, Pandoc, Ollama/model availability, and credential presence without printing secret values. Make `init` idempotently create only the user config/data layout and clearly tell the user what to do next.
- Make live publishing require an explicit confirmation, keep dry-run as the default, and make `run daily` report failed/skipped stages accurately instead of silently treating failures as success.

## 3. Harden configuration and setup
- Update [`quackresearch/config.py`](quackresearch/config.py) and [`config/default.example.yaml`](config/default.example.yaml) so invalid/unknown configuration is rejected clearly, relative paths resolve predictably, defaults remain safe, and user config generation is deterministic.
- Make [`Makefile`](Makefile) consistently use the project virtual environment for setup, lint, tests, formatting, and verification so the documented commands work from a fresh shell.
- Add a small GitHub Actions workflow under [`.github/workflows/`](.github/workflows/) that installs the package and runs the same verification gate used locally.

## 4. Make the README beginner-first and complete
- Rewrite [`README.md`](README.md) around a copy/paste quick start: clone, install prerequisites on macOS/Linux, create the venv, install, initialize, run `doctor`, and execute a safe offline first run.
- Document Gmail OAuth setup, Reddit/X/LinkedIn environment variables, Ollama installation/model pull, Pandoc, the config file, generated `data/` layout, and how dry-run versus live publishing behaves.
- Include a command-by-command Typer reference with examples, the complete daily workflow, troubleshooting for common Gmail/Ollama/Pandoc/config failures, shell completion, development/verification commands, and the status of `_legacy/`.

## 5. Test and verify the user experience
- Add [`tests/test_cli.py`](tests/test_cli.py) using Typer’s `CliRunner` for help/version, init/doctor, invalid input, JSON output, safe publish confirmation, and offline daily-run behavior.
- Extend [`tests/test_config.py`](tests/test_config.py) and [`tests/test_pipeline.py`](tests/test_pipeline.py) for strict config validation and accurate pipeline exit/failure behavior; keep network and Ollama calls mocked or disabled.
- Run formatting, lint, the full test suite, package installation, CLI help/doctor/offline smoke tests, `make verify`, and a tracked-artifact/secret scan.

## 6. Commit, integrate, rewrite, and push
- Create focused commits on `cursor/quarantine-legacy-scripts` for repository/security cleanup and for the Typer application/docs/tests; inspect each commit before integration.
- Fast-forward local `main` to the verified feature branch, rewrite all local refs to purge the credential and generated artifacts, and confirm `main` and `cursor/quarantine-legacy-scripts` still contain the intended clean tree.
- Force-push the rewritten `main` and feature branch with `--force-with-lease`, verify GitHub’s default branch and remote refs, and leave the worktree on clean `main`.