**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

# Sovereign Agent 1.3.0 release handover

## Authority and purpose

This is a Principal continuity record written while the org's Master and
Sparring workflows are paused by the Operator. It records executed release
preparation and the remaining irreversible sequence. It is not a review,
merge authorization, tag, GitHub release, or PyPI publication receipt.

## Candidate

- Repository: `profrodai/sovereign-agent`
- Release PR: `#83`
- Base: `a118dd90eda4c93fb5a3639f3e7a4809d2e5de9d`
- Exact candidate head: `5b102c048203b1cf9bb077a873878bcc1e5ee280`
- Proposed package version and tag: `1.3.0` / `v1.3.0`
- Previous public PyPI version at preparation time: `1.2.0`
- Full PR filing: `/private/tmp/sovereign-agent-1.3.0-release-pr.md`

The minor-version decision is additive and backward compatible. The package
gained six public teaching mechanisms and a new `mechanisms` CLI command while
retaining the 1.x educational API and its single runtime dependency.

## Exact change set

The release packet updates every canonical version field:

1. `pyproject.toml`
2. `src/sovereign_agent/__init__.py`
3. `tests/test_cli.py`
4. `tests/test_clean_import.py`
5. the root package entry in `uv.lock`

It closes the accumulated `CHANGELOG.md` Unreleased section as `1.3.0` dated
2026-09-05 and adds `docs/release-notes/1.3.0.md`. Historical references to
`1.2.0`, database migration versions, and third-party lockfile package versions
were deliberately not rewritten.

The release contents cover all changes since `v1.2.0`: manuscript front
matter and summaries, course-derived technical deepening, the exact-commit
profrod-site bridge and 90+ per-chapter editorial instrument, six executable
advanced mechanisms, and the hostile-PATH onboarding proof. The editorial
score is explicitly not represented as publisher acceptance.

## Verification at candidate head

- `uv lock --check`: PASS
- focused release tests before commit: `24 passed`
- separately built wheel and sdist:
  `sovereign_agent-1.3.0-py3-none-any.whl` and
  `sovereign_agent-1.3.0.tar.gz`
- fresh venv installed from that wheel outside the source tree:
  `sovereign-agent 1.3.0`, `doctor` PASS, `mechanisms` PASS
- committed-head `make verify`: PASS
- pytest: `468 passed, 10 deselected`
- clean Git-archive onboarding installed the candidate as `1.3.0`:
  `463 passed, 5 skipped, 10 deselected`, hostile PATH PASS
- runtime dependencies: exactly `pydantic`
- source budget: `35/40` modules, `7202/7250` nonblank lines,
  `7/30` root exports
- curriculum: 13 chapters and 13 exercises
- snippets: 102 Python blocks and 92 byte-matched outputs
- labs: 13/13 deterministic twice
- exact-head six-stage release candidate gate: PASS; installed-wheel package
  resolution was proven outside the source tree and all chapter exercises ran
  against it

## Gate defect found and repaired

The first two six-stage attempts aborted while Python 3.14 bootstrapped pip in
the Stage 2 virtual environment. A retry reproduced the same `SIGABRT`, which
falsified the transient-failure hypothesis. Raising the file-descriptor limit
also reproduced it, falsifying descriptor exhaustion. A standalone venv using
the same interpreter succeeded.

The remaining differentiator was inherited process state: Stage 1 imports and
executes every chapter in the release-gate interpreter before
`venv.EnvBuilder` launches `ensurepip`. The repair invokes the same standard
library venv mechanism through a fresh `python -m venv` subprocess, captures a
bootstrap failure as a named gate finding, and preserves the stage order. A
focused regression test pins the fresh-process boundary. The real six-stage
gate then passed twice, including once at the committed head.

## Held publication sequence

No tag or external publication exists for `1.3.0` at this filing. Continue in
this order only:

1. Obtain exact-head review and merge PR #83.
2. From a fresh clone, verify the merged `main` commit and confirm the five
   canonical version surfaces all read `1.3.0`.
3. Run `make verify` and `scripts/verify_release_candidate.py` on that merged
   commit.
4. Create annotated tag `v1.3.0` on that exact merged commit.
5. Create the GitHub release using `docs/release-notes/1.3.0.md`.
6. Observe the existing trusted-publishing workflow through build and the PyPI
   environment gate; do not infer publication from the tag.
7. Verify PyPI JSON reports `1.3.0`, download the published wheel and source
   distribution, install each in separate clean Python 3.14 environments, and
   run version, doctor, and mechanisms checks.
8. File a closing receipt containing the tag target, workflow run, PyPI JSON,
   artifact digests, and both installation results.

## Resume point

Resume at PR #83. Re-read its current exact head and checks before acting. If
the head differs from `5b102c048203b1cf9bb077a873878bcc1e5ee280`, none of the
evidence in this brief transfers automatically; repeat the affected gates and
bind a new record. Do not rotate, contact, or infer approval from paused Master
or Sparring seats.
