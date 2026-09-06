---
sow: cold-start-project-containment-repair
n: 1
schema_rev: 17
project: zero-employee
incarnation: 6dd2db2c
created: '2026-09-06'
updated: '2026-09-06'
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Runtime PR #78 exact head 92935d9cba2113b2070dc68663f0b9e7264227fb is locally green; hosted exact-head gates and independent adversarial QA remain open."
next_three_acts: ["wait for all runtime PR #78 hosted checks at exact head 92935d9cba2113b2070dc68663f0b9e7264227fb", "independent QA re-runs exact-head project path containment and zero-write probes", "Principal accepts or rejects only that exact head"]
restaufwand: "hosted exact-head completion; independent QA; Principal acceptance"
issue_first: true
genre: sow
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-cold-start-project-containment
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-cold-start-project-containment
branch: stream/cold-start-project-containment/runtime-01
last_host: matormini-01.local
last_head_sow_repo: 038981c217d6e06dd78695ac448f64392eb9c5d9
last_head_work_repo: 92935d9cba2113b2070dc68663f0b9e7264227fb
done_when: "runtime PR #78 exact head passes focused adversarial tests, make verify, hosted checks, and independent QA"
ledger:
  - claim: cold-start-project-identifiers-fail-closed-before-survey-or-write
    state: HELD
    commit: zero-employee@92935d9cba2113b2070dc68663f0b9e7264227fb
    check: "uv run pytest -q tests/test_cold_start.py -> 80 passed, including absolute, separator, dot, Unicode, invalid-derived, outside-root symlink, and same-root cross-project symlink cases with filesystem snapshots unchanged"
    gate: "independent exact-head QA pending"
  - claim: runtime-full-gate-green-locally
    state: HELD
    commit: zero-employee@92935d9cba2113b2070dc68663f0b9e7264227fb
    check: "make verify -> release-fragment patch covers 1 public path; 1144 passed and 1 documented unrelated skip; isolated wheel and sdist; all Go race packages green"
    gate: "hosted exact-head checks and independent QA pending"
---

# Cold-start project containment — SOW-01 implementation handover

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Grounded defect and contract

PR #75 shipped the append-only full-survey chain, but its explicit project value
flowed directly into `projects/<project>/sow/cold-start`. An absolute value,
separator-bearing value, traversal spelling, normalization alias, or project-path
symlink could therefore select a location outside or different from the canonical
project identity before the writer reached its transaction.

The live corpus project directories are lowercase kebab-case (`org`,
`zero-employee`, `sovereign-agent`). Runtime PR #78 preserves the existing default
behavior by slugifying a repository-derived name once, then subjects both derived
and explicit values to the same canonical validator. Explicit aliases are never
silently normalized into another project's name.

## 2. As-built path and order

At runtime head `92935d9cba2113b2070dc68663f0b9e7264227fb`,
`src/zero_employee/cold_start.py:619` defines the strict identifier and chain
path checks. The path is resolved under the canonical SOWS root; an outside-root
resolution refuses, and every existing descendant component is checked for a
symlink alias so an in-root link cannot map one project identity into another.

`src/zero_employee/cli.py:1758` distinguishes a missing or empty explicit
value from the default path and performs validation before existing-chain lookup
or survey. `src/zero_employee/cold_start.py:1275` repeats the validation in
the direct writer before `mkdir`. The redundant project-directory `mkdir` was
removed, leaving no cold-start directory creation before validation.

## 3. Adversarial evidence

`tests/test_cold_start.py:1005` covers empty, dot and dotdot, traversal,
POSIX and Windows separators, absolute POSIX and Windows paths, whitespace,
uppercase, underscore, repeated hyphen, spaces, non-ASCII input, an invalid
Unicode-only derived directory, missing `--project` value, direct-writer use,
an outside-root project symlink, and a same-root cross-project symlink. The CLI
tests replace the survey with a must-not-run function and compare before/after
filesystem snapshots. Focused result: 80 passed. Full `make verify`: 1144 passed,
one documented unrelated skip, Python distribution green, and all Go race packages
green. Push-hook result: the same 1144 passed and one skip.

## 4. Instrument discrepancy and closed effects

The first hosted run at superseded head `78d7bba55e1a6b6ed961b3d048b62586aa144811`
failed the release-fragment gate. Local `make verify` had misleadingly counted the
inherited PR #75 fragment and two inherited public paths because the implementation
branch began at PR #75's head while the local `main` ref was still pre-merge. Hosted
CI compared the actual merge diff and correctly saw `src/zero_employee/cli.py`
without a current-diff fragment. A fresh append-only
`.release/cold-start-project-containment.md` now makes the local checker report
`patch covers 1 public path`; only the new exact head is eligible for review.

No production, provider, service, registry, ruleset, merge, or canary effect was
performed. PR #78 remains unmerged. Hosted exact-head checks and independent QA
remain gates, so this record is HELD rather than an acceptance claim.

Resume at runtime PR #78 exact head
`92935d9cba2113b2070dc68663f0b9e7264227fb` and this SOW chain's first filing.

All decisions and ruling requests from this session are durably filed: yes.
