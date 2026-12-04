---
name: Clean Branch Fix CI
overview: Remove the fully merged integration branch locally and from origin, then deliver a focused PR that installs the PEP 735 dev dependency group so both failing CI jobs can find Ruff and pytest.
todos:
  - id: cleanup-branch
    content: Delete the fully merged integration branch locally and remotely
    status: completed
  - id: fix-workflow
    content: Install the PEP 735 dev group in both affected CI jobs
    status: completed
  - id: verify-fix
    content: Run exact clean-environment install, lint, and test checks
    status: completed
  - id: open-pr
    content: Commit, push, open the focused PR, and verify CI
    status: completed
isProject: false
---

# Clean merged branch and fix CI

1. Confirm `main` is clean/up to date and the integration tip is an ancestor of `main`, then delete `integration/v0.3-execution-harness` locally and `origin/integration/v0.3-execution-harness` remotely. (The checkout is already on `main`; the observed branch is fully merged with `0` unique commits.)
2. Create `fix/ci-dev-dependency-group` from `main` and update [`.github/workflows/ci.yml`](.github/workflows/ci.yml):
   - Replace the invalid `.[dev]` extra installation in `Tests (Python 3.12)` with editable package installation plus the PEP 735 `dev` group from [`pyproject.toml`](pyproject.toml).
   - Install that same `dev` group in `v0.2 example scenarios`, where the final integration-test step requires `pytest`.
   - Keep dependency ownership in `[dependency-groups].dev`; do not add a user-facing `[dev]` package extra.
3. Reproduce the workflow installation in a clean disposable Python 3.12 environment, then run Ruff, the full pytest suite, and the v0.2 example integration test to verify tool discovery and behavior.
4. Commit the focused workflow change, push the fix branch, open a PR with the failure evidence and test results, and confirm its CI checks complete successfully.