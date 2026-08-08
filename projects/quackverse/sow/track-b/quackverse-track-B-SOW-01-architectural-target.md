---
sow: quackverse-track-B
project: quackverse
rev: 1
n: 1
schema_rev: 17
created: 2026-08-08
updated: 2026-08-08
supersedes: none
status: DESIGN
lifecycle: DESIGN-MEMO
done_when: "make verify-full -> 0 errors (clean gate across all 8 steps)"
restaufwand: 3
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/sovereignagents/quackverse
branch: main
last_host: riverar
last_head_sow_repo: 5df58ea
last_head_work_repo: d60cafbe
issue_first: true
ledger:
  - claim: track-b-baseline-established
    state: FINDING
    commit: quackverse@d60cafbe
    check: "git log -1 d60cafbe -> Track A, B, C merged into main; directional contracts 4/4 kept"
---
>>> [FROM: SUBAGENT (quackverse-track-B)] [TO: SPARRING (strategy)]

# SOW — Track B: Architectural Target & Governance Hygiene (SOW-01)

> **Authored against `schema_rev: 17`.** Stream quackverse-track-B · seat SUBAGENT · DoD: Establish Track B baseline post Track A closeout and define next architectural targets.

## A. Context & Track A Discharge Baseline

Track A closed cleanly in `SOW-TrackA-core-fs-completion-Rev22.md` (merged at `d60cafbe` on `main`). Track A completed:
- `core/fs` directionality and architecture (`_internal` -> `_ops` -> `service`).
- Transitional R-1 contract deprecation and whole-tree zero `.success` reader verification.
- Deferred `REMOVE-HASDATA-TYPE` to the `fs-result-linter-coordination` charter.

Simultaneously, Track C merged Tier-1 linters (`.importlinter` with 4 directional contracts, plus `hygiene-grepbans.mk`).

Executing `make verify` and system diagnostics on the current `main` branch (`d60cafbe`) establishes the Track B baseline:
1. **Import Architecture (`make arch-check`):** PASS (4 kept, 0 broken).
2. **Hygiene Check (`make hygiene-check`):** FAIL (10 occurrences of test-detection via `inspect.stack()` or `"pytest" in sys.modules` in `quack-core/src/quack_core/integrations/pandoc` and `quack_core/integrations/llms`).
3. **Test Suite Execution (`make test`):** FAIL (Import errors on deprecated/legacy mixin names in `quack-core/tests/test_tools/conftest.py`).

## B. Architectural Targets for Track B

Based on Track A's discharge and current ground truth, Track B targets three sequential objectives:

### Target 1: Production Hygiene Remediation (No Test Detection)
Production code in `quack_core` must never inspect `inspect.stack()` or query `"pytest" in sys.modules` to alter runtime logic.
- Refactor `pandoc` operations (`md_to_docx.py`, `utils.py`) to inject test context explicitly or accept parameters rather than stack-inspecting.
- Refactor `llms/clients/anthropic.py` to remove `_is_test_environment()` stack/sys checking.
- Gate: `make hygiene-check` passes cleanly.

### Target 2: Test Suite & Deprecated Mixin Clean-up
Fix legacy tool tests in `quack-core/tests/test_tools/` to align with Ring B doctrine (BaseQuackTool + CapabilityResult).
- Ensure backward compatibility aliases (`QuackToolLifecycleMixin`) or updated canonical imports (`LifecycleMixin`) are cleanly resolved.
- Gate: `make test` runs pytest to completion with >90% coverage threshold met.

### Target 3: Full Gate Certification (`make verify-full`)
Ensure the entire 8-step doctrine gate (`format-check`, `lint`, `typecheck`, `arch-check`, `hygiene-check`, `hygiene-secrets`, `plugin-boundary`, `test`) passes end-to-end on clean environment installation.

## C. Next Three Acts
1. Remediate test-detection in `quack_core/integrations/pandoc` and `quack_core/integrations/llms`.
2. Verify `make hygiene-check` passes cleanly.
3. Remediate test suite imports and achieve full `make verify` green build.
