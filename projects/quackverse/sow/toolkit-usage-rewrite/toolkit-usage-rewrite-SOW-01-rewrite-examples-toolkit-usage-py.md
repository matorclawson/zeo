---
sow: toolkit-usage-rewrite
n: 1
schema_rev: 17
project: quackverse
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-17'
updated: '2026-08-17'
genre: sow
resolved_by: RULING-277
issue_first: true
requested_by: "Master, spawning this stream directly against RULING-277 SS4
  (examples/toolkit_usage.py's 9 mypy findings scoped out of
  quackverse-lint-mypy-backlog entirely as a rewrite-or-remove product
  decision, not a mechanical mypy-idiom fix) once RULING-277 SS3's four
  authorized bugs and round29-google-mail both landed on main
  (b464396d, mypy 9 -> 0 target). Master's own decision (not this
  stream's to re-litigate): rewrite, don't remove -- this is the only
  example demonstrating integration-enabled tool usage with Google
  Drive and is worth keeping current. This stream's charter was
  execution against the current Doctrine-v3 quack_core.tools API, not a
  design fork to re-rule on."
standdown_cause: RELIEVED
standdown_ground: "examples/toolkit_usage.py fully rewritten against the
  live quack_core.tools/contracts API, studied first-hand across
  tools/__init__.py, base.py, context.py, all four mixins,
  contracts/envelopes/result.py, the demo capability reference, and the
  test_tools suite (which itself documents, in test_imports.py's and
  conftest.py's own NOTEs, exactly which parts of the old shape were
  deliberately redesigned, not renamed). All four gates green on the
  branch. quackverse mypy-strict: 9 -> 0, repo-wide, 442 files -- the
  chain's own standing target reached. Standing down clean; Master lands
  it per this project's standing landing discipline."
next_three_acts: ["Master gates this branch independently before merging
  (fresh worktree or fresh checkout, not trusted from this stream's own
  citation), confirming lint/typecheck/test-fast/test all green and
  typecheck literally 0 repo-wide", "Master merges to quackverse main and
  gates again post-merge, per this project's standing two-gate
  discipline", "once merged, quackverse's mypy-strict backlog (the
  quackverse-lint-mypy-backlog chain) can be marked fully closed --
  RULING-277 S6's predicted floor of 9 (this file alone) is now 0, and
  no further round of that chain has any known remaining work"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/toolkit-usage-rewrite
branch: quackverse-toolkit-usage-rewrite
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c461304f
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/toolkit-usage-rewrite && \
  make lint 2>&1 | grep -q "All checks passed!" && \
  make typecheck 2>&1 | grep -q "Success: no issues found in 442 source files" && \
  make test-fast 2>&1 | grep -q "1995 passed, 4 skipped" && \
  make test 2>&1 | grep -q "Required test coverage of 90% reached" && \
  .venv/bin/python examples/toolkit_usage.py 2>&1 | grep -q "File processed: Processing completed" && \
  echo "DONE_WHEN: PASS -- rewrite complete, all four gates green,
  typecheck 0 repo-wide, example actually runs end to end. Landing is
  Master's own act, not this stream's."
restaufwand: |
  0 code changes remaining on this stream's own chartered scope (rewrite
  examples/toolkit_usage.py against the current API) -- rewritten,
  gated four ways, run for real against a live temp-file JSON fixture,
  committed (c461304f), NOT pushed (per instruction: do not push,
  Master lands it). What is LEFT: (1) Master's own landing/merge of this
  branch onto quackverse main, gated a second time post-merge; (2)
  quackverse-lint-mypy-backlog's own closeout SOW/ruling recording that
  its standing floor of 9 (this file) is now 0 and the chain has no
  further known scope -- this stream does not itself belong to that
  chain and does not file that closeout, but flags it here as the
  natural next act for whoever holds that chain.
ledger:
  - claim: current-api-studied-firsthand-against-live-source-not-assumed-from-old-example
    state: FINDING
    commit: b464396d
    gate: "own worktree (git worktree add off b464396d, confirmed via
      fresh git rev-parse origin/main before branching -- main had moved
      several times this session per the spawning message's own
      warning, so the stated SHA was independently reverified, not
      trusted), full read of tools/__init__.py, base.py, context.py, all
      four mixins (integration_enabled.py, lifecycle.py, env_init.py,
      output_handler.py), contracts/__init__.py,
      contracts/envelopes/result.py, the demo capability's models.py and
      _impl.py, and the full test_tools suite (mocks.py, test_imports.py,
      conftest.py, mixins/test_lifecycle.py,
      mixins/test_integration_enabled.py)"
    check: "Confirmed directly, not inferred: OutputFormatMixin is fully
      removed (output_handler.py's own module docstring: output
      persistence is now the runner's/Ring C's exclusive responsibility,
      not the tool's -- the file is intentionally left empty to document
      the removal). IntegrationEnabledMixin is a redesigned,
      non-generic shape: get_service(name, ctx, expected_type=None) /
      require_service(...), reading from ctx.services (runner-provided),
      no resolve_integration() or .integration property at all --
      test_integration_enabled.py's own NOTE (lines 8-24) confirms this
      is a deliberate redesign, not a rename. LifecycleMixin's
      pre_run/post_run/validate take (request, ctx)
      [post_run also takes result] and return CapabilityResult, not the
      old no-arg IntegrationResult-returning shape --
      mixins/test_lifecycle.py's own NOTE (lines 8-23) confirms the same.
      CapabilityResult.ok()/.fail_from_exc()/.skip() read in full from
      envelopes/result.py, including the status-invariant validators
      (error status requires machine_message starting QC_, success
      status forbids it). GoogleDriveService.upload_file confirmed still
      live at quack_core.integrations.google.drive.service:874, same
      file_path/remote_path/parent_folder_id/public signature shape
      (module-qualified export unchanged from the old example's own
      import path). quack-core/tests/test_tools/mocks.py confirmed to be
      genuinely dead/orphaned legacy scaffolding (imports
      BaseQuackToolPlugin as a mixin-composable class with
      resolve_integration/.integration, patches
      quack_core.workflow.runners.file_runner which tools/__init__.py's
      own docstring says doesn't exist anymore) -- grepped, nothing
      imports it, it defines no Test* classes so pytest never collects
      it; correctly NOT used as a reference pattern despite living under
      test_tools/, in favor of the mixin-level tests (test_lifecycle.py,
      test_integration_enabled.py) which exercise the live, currently
      passing API and say so explicitly in their own docstrings."
  - claim: rewrite-preserves-all-four-teaching-goals-except-one-explicitly-dropped-not-faked
    state: SHIPPED
    commit: c461304f
    gate: "python examples/toolkit_usage.py run directly against a real
      temp JSON fixture (behavioural, not just textual per CLAUDE.md's
      own distinction), plus a second direct exercise of
      process_content/_calculate_statistics against a hand-built nested
      dict to confirm the preserved business logic still computes
      correct num_keys/value_types/depth"
    check: "(1) JSON transform + stats: process_content/
      _calculate_statistics preserved near-verbatim (plain Python, no
      framework coupling, as predicted) -- directly exercised, produced
      correct output: {num_keys: 3, value_types: {int:1, dict:1,
      list:1}, depth: 3} against a 3-level nested fixture. (2) Google
      Drive integration: ExampleTool combines IntegrationEnabledMixin,
      resolves 'google_drive' via ctx.get_service(...,
      expected_type=GoogleDriveService) instead of the removed
      resolve_integration(); when absent (as in the shipped main(), which
      wires services={} deliberately to demonstrate the runner-owns-wiring
      contract), the tool logs and skips gracefully rather than erroring
      -- exercised live, produced 'Uploaded file id: None' with no
      exception. (3) Pre/post-run hooks: LifecycleMixin's pre_run/
      post_run implemented and wired into main()'s own call sequence
      (pre_run -> run -> post_run), matching the mixin's actual current
      contract (request+ctx args, CapabilityResult return) confirmed
      against test_lifecycle.py. (4) Runnable main(): builds a real
      ToolContext via get_fs_service()/get_logger() (the same factories
      the rest of this codebase uses, not mocks), writes a real temp
      JSON fixture, calls the tool end to end, writes a real output
      file -- confirmed by running it and inspecting the printed output
      path. DROPPED, explicitly and not faked: OutputFormatMixin /
      YAMLOutputWriter's own teaching goal (tool-owned output format
      selection) has no live equivalent under Doctrine v3 --
      output_handler.py's own docstring states persistence moved
      entirely to the runner (Ring C). The new example's run() returns
      structured data in CapabilityResult.data and main() (explicitly
      commented as 'playing the runner's role') persists it, which
      preserves the spirit (an example still shows data flowing to a
      file) without claiming a tool-owned output-format capability that
      no longer exists. This substitution is named in the file's own
      module docstring, not left implicit."
  - claim: all-four-gates-green-plus-behavioural-run-proof-not-just-textual-typecheck
    state: SHIPPED
    commit: c461304f
    gate: "make lint, make typecheck, make test-fast, make test -- all
      four, fresh on the branch after the rewrite, in this stream's own
      worktree (fresh make setup, no .venv carried by git worktree)"
    check: "lint: 'All checks passed!' (one ruff I001 import-order
      finding auto-fixed via --fix, re-verified clean after). typecheck:
      'Success: no issues found in 442 source files' -- quackverse
      mypy-strict is now genuinely 0, repo-wide, the actual target named
      in this stream's own charter (RULING-277 S6 predicted a floor of 9
      -- this file alone -- until this exact decision was made and
      acted on; that floor is now closed). test-fast: 1995 passed, 4
      skipped, 0 failed -- byte-identical to the SOW-67 baseline this
      stream branched from, confirming zero regressions (examples/ isn't
      under any existing test collection path, so this count could not
      and did not change). test (coverage): 90.24%, 'Required test
      coverage of 90% reached' -- identical to baseline, confirming
      examples/ was correctly left out of the coverage source set
      (pyproject.toml: source = ['quack_core'], omit = ['tests/*'] --
      examples/ was never measured and this rewrite doesn't change that
      convention). Confirmed, per this repo's own established
      convention: examples/ has NEVER had dedicated pytest coverage
      anywhere in this codebase (grepped quack-core/tests/ for any file
      importing from or referencing the top-level examples/ directory --
      none found; the handful of 'examples' string hits are unrelated,
      inside test_contracts/test_prompt files using the word generically).
      Per the task's own instruction to match existing convention rather
      than invent new test infrastructure, no smoke test was added --
      the file's own runnability (proven by actually executing it, see
      claim above) is the established bar for this directory, not unit
      tests. BEHAVIOURAL verification, not just textual: `python
      examples/toolkit_usage.py` executed directly from the branch's own
      fresh venv, printed 'Tool initialized', 'File processed:
      Processing completed', 'Uploaded file id: None' (graceful skip,
      not a crash), and 'Output written to: <real temp path>' -- the
      output file's actual JSON content was inspected and matches the
      expected processed+statistics shape."
  - claim: branch-state-committed-not-pushed-not-merged-per-instruction
    state: SHIPPED
    commit: c461304f
    gate: "git status / git diff --stat on the branch after commit"
    check: "Single commit c461304f on quackverse-toolkit-usage-rewrite,
      based at b464396d (origin/main's own tip, independently reverified
      via git rev-parse origin/main before branching -- the spawning
      message explicitly warned not to trust any cited SHA, main had
      moved several times this session; b464396d matched exactly).
      Diff: examples/toolkit_usage.py only, 266 insertions / 157
      deletions, single file. Per instruction: not pushed, not merged to
      quackverse main. Master lands it."
---

# SOW-01: rewrite examples/toolkit_usage.py against current Doctrine-v3 tools API, quackverse mypy-strict 9 to 0

## Problem

`examples/toolkit_usage.py` was the sole remaining source of quackverse's mypy-strict backlog
(9 findings, all in this one file) after `quackverse-lint-mypy-backlog` round 28-29's fan-out
drove the rest of the ~190-error surface to 0. RULING-277 SS4 correctly scoped this file OUT of
that mechanical mypy-idiom chain: it isn't a type-annotation gap, it imports an architecture
generation behind current doctrine (`OutputFormatMixin`, `QuackToolLifecycleMixin`,
`quack_core.workflow.output.YAMLOutputWriter` — none exist in the live API; `quack_core.tools`'s
own `__init__.py` docstring states explicitly *"NEVER import from: quack_core.workflow.* (doesn't
exist anymore)"*). Fixing this required a rewrite-or-remove product decision, outside a
mypy-backlog chain's own minimal-diff charter.

## Desired invariant

`examples/toolkit_usage.py` demonstrates a doctrine-compliant tool against the CURRENT
`quack_core.tools`/`quack_core.contracts` API — imports that actually resolve, a `run(request,
ctx)` implementation that actually executes, and it is provably runnable (not just
type-checkable) end to end. quackverse's mypy-strict count reaches 0, repo-wide, closing the
durable floor RULING-277 S6 predicted.

## Approach

Studied the live API first-hand before writing anything: `tools/__init__.py`'s own docstring and
canonical example, `base.py`'s `BaseQuackTool` (abstract `run(request, ctx)`, frozen
name/version identity), `context.py`'s `ToolContext` (immutable, `services`/`metadata` as
`MappingProxyType`, `get_service`/`require_service` accessors), all four mixins (confirming
`OutputFormatMixin` is fully retired — `output_handler.py`'s own docstring documents the
removal — while `IntegrationEnabledMixin` and `LifecycleMixin` are redesigned-not-renamed, per
`test_integration_enabled.py`'s and `test_lifecycle.py`'s own NOTEs), `CapabilityResult`'s
`.ok()`/`.fail_from_exc()`/`.skip()` constructors and status invariants, the `demo` capability's
real `echo_text`/`EchoRequest` shape as a live reference pattern, and confirmed
`GoogleDriveService.upload_file` is still live with a compatible signature. `mocks.py` under
`test_tools/` was checked and correctly excluded as a reference — confirmed dead/unimported
legacy scaffolding still coupled to the old, retired shape.

Rewrote `ExampleTool` to combine `IntegrationEnabledMixin` + `LifecycleMixin` + `BaseQuackTool`,
implementing `run(request, ctx)` per the current contract. Preserved three of the old example's
four teaching goals near-exactly (JSON transform + stats logic, Google Drive integration via the
new `ctx.services`-based lookup, pre/post-run hooks via the new `LifecycleMixin` shape) and
explicitly dropped the fourth (tool-owned output format selection) rather than faking it, since
`OutputFormatMixin` has no live equivalent — output persistence is now exclusively the runner's
job under Doctrine v3, and the new example's `main()` demonstrates that split directly.

## Done when

`make lint` green, `make typecheck` reports 0 errors repo-wide, `make test-fast` and `make test`
match the pre-existing baseline (no regressions), and `python examples/toolkit_usage.py` actually
runs to completion against a real JSON fixture without crashing — verified directly, see ledger.
