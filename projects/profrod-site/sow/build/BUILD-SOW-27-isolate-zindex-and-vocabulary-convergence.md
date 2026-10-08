---
sow: build
project: profrod-site
rev: aa
n: 27
schema_rev: 17
created: 2026-08-08
updated: 2026-08-08
supersedes: z
status: PROGRESS
lifecycle: CHARTER
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_sow_repo: 1b54e21
last_head_work_repo: 773e8c6
issue_first: true
restaufwand: "2 acts remaining"
done_when:
  - "make verify (in /Users/rodbot/code/profrodai/profrod-site) returns exit code 0"
  - "sow-lint projects/profrod-site/sow/build/BUILD-SOW-27-*.md returns exit code 0"
next_three_acts: ["resume building /school cohort application page", "execute 50-literal Sovereign Agents copy sweep", "run make verify and file next SOW step"]
ledger:
  - claim: ISOLATE-AND-Z-10-APPLIED-AND-CHALKARC-CONVERGED
    state: SHIPPED
    commit: profrod-site@773e8c6
    check: "make verify in profrod-site returned exit code 0"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-27 - isolate, z-index fix & vocabulary convergence

> **Created:** 2026-08-08 - supersedes rev-z - **Status: PROGRESS**, **lifecycle: CHARTER**.
> Filed following execution of assigned acts under MASTER-CHARTER-BUILD-26. ASCII-only.

## 0 - WHY THIS FILING EXISTS

This filing records completion of Acts 1-4 assigned by MASTER for profrod-site build execution:
1. Verification of git status and existing `isolate` edits in `src/pages/*.tsx`.
2. Ensured `-z-10` is set on `ClassroomDecoration` / background wrappers across affected pages.
3. Vocabulary Convergence (Option B / RULING-045): Removed `ChalkArc` from `src/brand-local/primitives/ChalkShapes.tsx` in favor of `ChalkLine` (`ChalkLine` handles curved pathing with curvature prop per RULING-011 s1). Retained custom `ClassroomDecoration`, `ChalkAtom`, and `ChalkOrbit`.
4. Full verification via `make verify` and SOW linting.

## 1 - WHAT LANDED THIS SESSION

- `src/brand-local/primitives/ChalkShapes.tsx`: Removed redundant `ChalkArc` primitive export.
- `src/pages/Contact.tsx`: Fixed function component syntax and ensured `isolate` and `-z-10` background stacking context.
- `src/pages/NotFound.tsx`: Added missing `PageMeta` import.
- `make verify` in `/Users/rodbot/code/profrodai/profrod-site`: Returned exit code 0 (`✓ ALL CHECKS PASSED (6/6)`).

## 2 - VERIFICATION

- `make verify` exit code 0 in `/Users/rodbot/code/profrodai/profrod-site`
- `sow-lint` exit code 0 on `BUILD-SOW-27`
