---
name: PyPI Trusted Publishing
overview: Add OIDC publish workflows and GitHub Environments (`testpypi`, `pypi`) on sovereignagents/zero-employee so TestPyPI and production PyPI pending trusted publishers work without API tokens in the repo.
todos:
  - id: publish-workflow
    content: Add .github/workflows/publish.yml (build + OIDC publish to testpypi/pypi)
    status: completed
  - id: gh-environments
    content: Create GitHub Environments testpypi and pypi on sovereignagents/zero-employee via gh
    status: completed
  - id: docs-releasing
    content: Update docs/releasing.md with trusted-publisher form values and Actions flow
    status: completed
  - id: push-public
    content: Push workflow+docs to public zero-employee main (and private mirror if used)
    status: completed
isProject: false
---

# PyPI trusted publishing (Test + Production)

## Locked publisher form values

Use these on **both** TestPyPI and PyPI pending-publisher pages (after the workflow exists):

| Field | TestPyPI | PyPI (production) |
| --- | --- | --- |
| Project Name | `zero-employee` | `zero-employee` |
| Owner | `sovereignagents` | `sovereignagents` |
| Repository | `zero-employee` | `zero-employee` |
| Workflow name | `publish.yml` | `publish.yml` |
| Environment | `testpypi` | `pypi` |

Same workflow file, different Environments — that is the trusted-publishing model.

## What to add in the public repo

Target: [sovereignagents/zero-employee](https://github.com/sovereignagents/zero-employee) (also mirror into private `sow-lint` if that tree is still the edit source).

### 1. [`.github/workflows/publish.yml`](.github/workflows/publish.yml)

One workflow, two publish jobs (OIDC, no tokens in secrets):

```mermaid
flowchart LR
  trigger[tag_v_or_dispatch] --> build[build_sdist_wheel]
  build --> testJob[publish_testpypi env_testpypi]
  build --> prodJob[publish_pypi env_pypi]
```

- **Triggers**
  - `workflow_dispatch` with input `target`: `testpypi` | `pypi` | `both`
  - `push` of tags matching `v*` → production only (`pypi`)
- **Permissions:** `contents: read`, `id-token: write` on publish jobs
- **Build job:** checkout, `astral-sh/setup-uv`, `uv build`, upload `dist/` artifact
- **`publish-testpypi` job:** `environment: testpypi`, download artifact, `pypa/gh-action-pypi-publish@release/v1` with `repository-url: https://test.pypi.org/legacy/`
- **`publish-pypi` job:** `environment: pypi`, download artifact, `pypa/gh-action-pypi-publish@release/v1` (default PyPI)
- Gate jobs with `if:` on `inputs.target` / `startsWith(github.ref, 'refs/tags/v')`
- Run tests (`uv sync --group dev` + pytest) before build so a bad tag cannot publish

### 2. GitHub Environments (repo settings / `gh`)

Environments are **not** created by committing YAML; create them on the repo:

```bash
gh api -X PUT repos/sovereignagents/zero-employee/environments/testpypi
gh api -X PUT repos/sovereignagents/zero-employee/environments/pypi
```

Configure (via UI or API):

- **`testpypi`:** no required reviewers (fast rehearsal); optional wait timer 0
- **`pypi`:** required reviewer = you (or release owners); deployment branch restriction = tagged releases / `main` only

Document that Environment names must stay exactly `testpypi` / `pypi` to match the pending publishers.

### 3. Docs update — [`docs/releasing.md`](docs/releasing.md)

Replace token/`uv publish` local steps with trusted-publishing flow:

1. Register pending publishers (forms above) once
2. Ensure Environments exist
3. For TestPyPI: Actions → Publish → Run workflow → `target=testpypi`
4. Clean-machine DoD from TestPyPI
5. For production: tag `vX.Y.Z` and push, **or** dispatch `target=pypi`
6. Clean-machine DoD from PyPI

Keep leak-scan / changelog / version bump checklist.

### 4. Optional harden CI

Keep [`.github/workflows/ci.yml`](.github/workflows/ci.yml) as PR/main tests. Publish workflow re-runs tests so publish does not depend on a prior CI green alone.

## Operator steps after code lands (you do these once)

1. Save **TestPyPI** pending publisher with the table above
2. Save **PyPI** pending publisher with the same table (Environment `pypi`)
3. Confirm Environments exist under repo Settings
4. Run `publish.yml` with `testpypi` to create the project on TestPyPI
5. After DoD, push tag / dispatch `pypi` for production

## Out of scope

- Storing PyPI API tokens in GitHub Secrets (OIDC replaces them)
- Publishing from the private `sow-lint` repo (publisher is bound to `sovereignagents/zero-employee`)
