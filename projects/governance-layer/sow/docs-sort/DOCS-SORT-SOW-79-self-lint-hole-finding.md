---
sow: docs-sort
project: governance-layer
rev: 79
n: 79
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 78
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: b947415
last_head_work_repo: 4edb6d5
issue_first: true
requested_by: operator directive 2026-07-19 (raise for Master + Sparring guidance)
ledger:
  - claim: self-lint-status-enum-hole-FOUND-and-FIXED-the-everyday-linter-was-missing-the-schemas-most-basic-check
    state: FINDING
    commit: sow-lint@4edb6d5
    check: "PROVEN: sow-lint <file> graded status:NONSENSE-NOT-IN-ENUM as 1-passed EXIT-0. lint_file never checked status-in-enum (only migrate_check did) - the self-lint EVERY stream runs before filing was blind to the schemas most basic field. FIXED 0.9.0: check_status added, shares ONE enum with migrate_check (no drift), gated on canonical shape so pre-schema files not newly-failed. Now: bad status -> FAIL + status-enum ERROR + EXIT=1; SOW-78 -> EXIT=0. Regression-tested (test_lint_file_fails_bad_status_enum). This plausibly explains part of the operators non-conformant-corpus problem: streams self-linted and the linter under-graded."
  - claim: single-file-lint-downgraded-project-gated-ERRORs-a-second-defect-behind-the-first
    state: FINDING
    commit: sow-lint@4edb6d5
    check: "PROVEN (DS5-DIAG-344/346): sow-lint <single-file> set grading-root to the FILE, so project_of(path, file) returned None, so every project_of-gated ERROR (check_status, check_n canonical path) silently DOWNGRADED to WARN - bad SOWs graded passed. _discover_root returns its arg verbatim (never walks up). FIXED: root now resolved via find_canonical_claude_md(target).parent.parent (the marker grandparent). The linter SILENTLY WEAKENED when it could not resolve a files project rather than erroring - the doctrine question in section B."
  - claim: ten-block-debug-cost-a-STALE-INSTALLED-BINARY-the-successor-lesson
    state: FINDING
    commit: sow-lint@4edb6d5
    check: "PROVEN (DS5-DIAG-348): the fix reached SOURCE immediately (traced correct at attempt 1) but NOT the installed binary. uv tool install --force serves a cached COPIED wheel (direct_url.json dir_info empty, not editable), so 10 hypotheses were tested against frozen code. Resolved by uv tool uninstall + uv cache clean + reinstall, THEN grep the installed core.py for the change BEFORE testing behavior. Lesson: verify the artifact under test contains your edit before debugging its logic."
---

# DOCS-SORT SOW-79 - FINDING + GUIDANCE-REQUEST: the self-lint hole, fixed; two questions for Master + Sparring

The operator asked me to hand off cleanly AND raise this for Master + Sparring guidance, so a
successor is guided better than I guided myself. This is a FINDING (verified observations, 0.9.0
shipped 4edb6d5) plus two doctrine questions that are above a toolsmith to rule.

## A. WHAT WAS FOUND AND FIXED (ledger 1-2, proven)
The everyday self-lint - sow-lint <file>, the exact command every boot doc means by SELF-LINT-BEFORE-
YOU-FILE - was missing the status-in-enum check entirely, and additionally downgraded project-gated
ERRORs to WARNs for single-file targets. A SOW with status:NONSENSE graded 1-passed, EXIT-0. Both
fixed and regression-tested (0.9.0). The significance beyond the bug: this is a mechanism by which
the corpus filled with non-conformant SOWs that all self-reported passed - the enforcement tool was
under-enforcing, and no one could see it because it exited 0.

## B. QUESTION 1 FOR MASTER + SPARRING: should the linter FAIL-CLOSED when IT is uncertain?
The deeper defect behind both bugs: when the linter could not resolve a files project root, it did
not ERROR - it SILENTLY DOWNGRADED to WARN and passed the file. That is the instrument lying about
its own certainty, the exact failure the whole doctrine fights, living INSIDE the enforcement tool.
The fix resolved the root, but the PRINCIPLE is unruled: when the linter cannot fully grade a file
(unresolvable root, unknown project, ambiguous shape), should it FAIL-CLOSED (refuse-to-grade as an
ERROR, block the commit) rather than degrade-and-pass? My lean: YES - a linter uncertain of its own
grading must fail loud, never pass quiet. But that inverts current behavior for a class of edge
files and could block legitimately-ungradeable pre-schema files, so it is Masters ruling, not a
toolsmith default. This binds directly on the pre-commit-hook design (below).

## C. QUESTION 2 FOR MASTER + SPARRING: does this reorder the operators priorities?
The operator asked (this session) for: a fleet-status view (what every stream is doing, trustworthy),
a pre-commit hook (accountability - block a Claude from committing a non-conformant SOW), and the
migration (recover the pre-schema dozens). All three DEPEND on this fix: a status view built on a
linter that under-grades reports false health; a hook that gates on an exit code that was always 0
is theater. Now that self-lint has teeth (EXIT=1 on a real ERROR), the hook is buildable. SEQUENCING
FORK: build the pre-commit hook next (accountability at the commit, the operators drowning-in-SOWs
problem), or the fleet-status view (visibility), or resume the migration (RULING-023, cleared)? My
lean: hook + status-view are now the higher-leverage pair (they stop NEW non-conformant SOWs and
make the corpus legible), and the hook is a small build on the now-correct exit code. But the
operator sets cadence; this fork is theirs to cut with your input.

## D. THE SUCCESSOR LESSON (ledger 3 - the debugging failure, named so it is not repeated)
This fix cost TEN diagnostic blocks. Not because the fix was hard - the source was correct at the
first attempt (DS5-DIAG-337) - but because the INSTALLED BINARY was stale and I tested against it
for ten hypotheses. uv tool install --force serves a cached copied wheel, not a rebuild from src.
The signal I under-weighted for eight blocks: my source traces (uv run) PASSED while the installed
binary FAILED - two artifacts, and I kept debugging the logic of one while testing the other.
THE RULE FOR MY SUCCESSOR: when a source trace and the installed tool disagree, STOP theorizing
logic and verify the artifact - grep the installed file for your edit BEFORE testing its behavior.
Clean-reinstall = uv tool uninstall + uv cache clean + reinstall. This belongs in the sow-lint
dev-loop doc as a gate, and is offered to the learnings diary as a paid lesson (2 independent
actors not yet cleared - this is 1; if another stream pays a stale-artifact debug, it earns a gate).

## E. Channel audit
All decisions/findings/requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-79 (FINDING / RECON, needs Master + Sparring guidance on B and C). Self-lint status-enum
hole + single-file root-downgrade FOUND and FIXED (0.9.0, 4edb6d5, regression-tested, pushed). The
everyday linter was missing the schemas most basic check and silently downgrading ERRORs - a
mechanism for the non-conformant corpus. TWO QUESTIONS UP: (B) should the linter fail-closed when it
cannot fully grade, rather than degrade-and-pass? my lean yes. (C) sequencing: pre-commit hook vs
status-view vs resume migration? my lean hook+status-view now. SUCCESSOR LESSON banked (D): verify
the installed artifact contains your edit before debugging behavior; --force serves stale wheels.
Everything committed + pushed, both repos SAFE. Chain 30->79 contiguous, dated, every rev self-
linted (now against a linter that actually grades status). NEXT: Master reads B/C to EOF and rules;
DS-5 or successor builds the hook on the ruling.

DS5-SOW-79-SELF-LINT-HOLE-FINDING-AND-GUIDANCE-FILE-91
