---
name: close-v03-harness-gaps
overview: Complete the remaining v0.3 obligations on the existing `v0.3/unit8-release` branch, beginning with the verified Windows CI failure, then close concrete conformance and documentation gaps without expanding intentional non-goals. Preserve the existing PR stack and untracked `u1`–`u8` files; do not tag, merge, delete branches, or change the remote URL.
todos:
  - id: fix-windows-ci
    content: Fix directory fsync portability and escaped SBPL assertions while retaining truthful Windows portable coverage
    status: completed
  - id: provider-contract-conformance
    content: Add capability-gated provider fork, opt-in live probes, observer tests, and schema-instance validation
    status: completed
  - id: lifecycle-e2e-coverage
    content: Complete lifecycle terminal-reason and governed CLI/E2E conformance coverage
    status: completed
  - id: release-truth
    content: Correct stale documentation and MkDocs unit navigation without creating a release tag
    status: completed
  - id: verify-release
    content: Run focused and full release gates, then report remaining external delivery actions
    status: completed
isProject: false
---

# Close remaining v0.3 harness gaps

## 1. Restore truthful cross-platform CI
- Keep Windows in the portable host matrix in [`.github/workflows/ci.yml`](.github/workflows/ci.yml), but do not claim Windows isolation.
- Centralize best-effort directory syncing in [`src/sovereign_agent/_internal/atomic.py`](src/sovereign_agent/_internal/atomic.py) and reuse it from [`registry/manager.py`](src/sovereign_agent/registry/manager.py), [`relay/manager.py`](src/sovereign_agent/relay/manager.py), and [`runtime/root.py`](src/sovereign_agent/runtime/root.py), preserving file fsync while tolerating platforms that cannot open directory handles.
- Correct [`tests/unit/test_isolation.py`](tests/unit/test_isolation.py) to assert the escaped SBPL path, then add focused directory-sync/relay portability regression tests.

## 2. Close explicit provider and contract conformance holes
- Extend provider capabilities and invocation intent to represent capability-gated session fork independently from resume in [`providers/models.py`](src/sovereign_agent/providers/models.py), [`providers/cli.py`](src/sovereign_agent/providers/cli.py), and the capability contracts/schemas. Implement Claude Code `--fork-session` only when live help proves it; leave Codex fork unavailable unless its probe proves a stable flag.
- Add fixture tests proving fork preserves the parent session, resume remains unchanged, unsupported fork refuses before invocation, malformed streams remain diagnosable, and observer failures do not disrupt parsing/activity tracking.
- Add opt-in, skipped-by-default CLI probe tests for installed providers. They will use `--version`/`--help` without credentials; any credentialed invocation remains explicitly opt-in with named credential and cost warning.
- Validate canonical request, receipt, and capability fixtures against bundled JSON schemas, including `unknown` evidence and superseding receipts.

## 3. Complete lifecycle and governed-execution verification
- Expand worker lifecycle tests so cancellation, idle timeout, completion timeout, lifecycle timeout, provider error, worker error, unavailable isolation, and bounded close each map to distinct outcomes.
- Expand [`tests/test_governed_execution.py`](tests/test_governed_execution.py) and CLI tests to cover the remaining receipt termination classes and a black-box request-file flow through seat registration, execution status, relay, and finalized receipt.
- Do not alter legacy `sessions_dir` compatibility, default structured-half escalation, Docker/voice/observability/memory stubs, or contract-level receipt supersession unless a failing conformance test proves those shipped behaviors violate the v0.3 wire contract.

## 4. Reconcile release truth
- Fix stale counts/context in [`README.md`](README.md) and [`docs/branch-consolidation-2026-08-22.md`](docs/branch-consolidation-2026-08-22.md) while preserving the latter’s historical `c139ad7` snapshot as explicitly historical.
- Add Units 1–6 to [`mkdocs.yml`](mkdocs.yml), document the opt-in provider probes and supported-host distinctions, and keep Docker/Sandcastle and release-tag statements truthful.
- Do not create `v0.3.0`; tagging is a post-acceptance release action.

## 5. Verify and update the existing delivery
- Run focused tests first, then Ruff, mypy over all touched runtime modules, full pytest, `make ready-to-ship`, and `git diff --check`.
- Recheck [PR #11](https://github.com/zeroemployeeorg/sovereign-agent/pull/11) after the implementation is committed/pushed only if the user separately authorizes commit/push. Do not create another branch or PR, replay Unit 0/1 branches, merge PRs #3–#11, or touch untracked `u1`–`u8`.