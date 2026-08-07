---
sow: ds-6
n: 12
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 11
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "intake/ is walked by --resync-check without a code edit naming it by hand (it now sits in the explicit floor, closing the measured gap); a genuinely new upstream genre a future ruling adds is surfaced by an UNWATCHED line rather than silent invisibility; a naive full-discovery design that swept in projects/ruling/learnings/tools (1100 files where 23 was correct) is rejected and pinned as a regression test, not shipped"
restaufwand: 0
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 7c16195
last_head_work_repo: 4175a38
ledger:
  - claim: intake-joins-the-doctrine-floor-closing-the-measured-gap
    state: SHIPPED
    commit: "sow-lint@d0b2748"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_resync_check.py -> 13 passed (up from 6), including test_intake_is_now_covered_and_graded_SKIP_without_a_marker and test_intake_with_a_real_marker_is_graded_CURRENT_or_STALE_like_any_other. Reproduced against the real org corpus: uv run sow-lint --resync-check /Users/rodbot/code/sovereignagents/org /Users/rodbot/code/sovereignagents/org -> 'RESYNC-CHECK: 29 doctrine files, 0 STALE' (up from the installed 0.33.0's 23, the +6 being intake/'s files, now visible where they were previously unwalked entirely)"
  - claim: unwatched-genres-advisory-without-grading-false-positives
    state: SHIPPED
    commit: "sow-lint@d0b2748"
    check: "test_unwatched_genres_accepts_a_custom_floor_for_testing_the_boundary pins the regression directly: a SOW file and a stream-instruments file under upstream projects/ and tools/ must be named by unwatched_genres but NEVER walked by resync_check even with a fake marker planted. Reproduced against the real org corpus: uv run sow-lint --resync-check <org> <org> -> 'UNWATCHED (...): _legacy, learnings, projects, relay, ruling, tools' printed as a separate, non-counted line, exit code and STALE count unaffected by its presence"
  - claim: naive-full-discovery-rejected-and-pinned-as-a-named-regression
    state: SHIPPED
    commit: "sow-lint@d0b2748"
    check: "the FIRST implementation of this fix (dynamic doctrine-dir discovery from every upstream top-level dir holding a .md file) was run against the real org corpus BEFORE being shipped and measured 1100 files reported where 23 was correct - projects/, ruling/, learnings/, tools/ all swept in as false-positive 'doctrine'. That measurement is preserved in the shipped code's own comments and in test_unwatched_genres_accepts_a_custom_floor_for_testing_the_boundary's docstring, naming the exact regression rather than silently discarding the failed attempt"
  - claim: gate-green-full-depth
    state: SHIPPED
    commit: "sow-lint@d0b2748"
    check: "cd sow-lint && make verify -> 336 passed, zero red. Version 0.34.0 on branch ds-6/resync-check-directory-aware, a SIBLING of ds-6/ruling-214-index-and-receipts (branched from 4175a38, the same base SOW-08 used) - both branches carry an independent 0.34.0 version bump; reconciling that at merge is Master's call, named here rather than silently left for Master to discover"
---

# ds-6-SOW-12 — `--resync-check` sees `intake/`, and names what it still does not walk

## 0 — THE MEASUREMENT THAT KILLED MY FIRST DESIGN

DS6-CHARTER-03 item 6's own text: *"`--resync-check` reports CURRENT while an entire GENRE is
missing... The fix is directory-aware, not another name added to a list."* I read that as
license to discover doctrine directories dynamically from upstream's structure — any top-level
dir upstream holding a `.md` file becomes a candidate to walk downstream. **I ran it against the
real org corpus before shipping it, and it was wrong**: `projects/`, `ruling/`, `learnings/`, and
`tools/` all qualify under that rule too (they hold plenty of `.md` files), and the report jumped
from 23 correct doctrine files to **1100**, almost all false positives — trading total blindness
for a flood, which is not strictly better, just a different way of failing to see clearly.

**Shipped instead:** `intake` joins the explicit floor (closing the ONE concretely-measured gap
plainly, the thing "another name added to a list" actually warns against doing INSTEAD of real
directory-awareness — but a correctly-scoped name addition is not the same failure as an
unbounded one). A separate function, `unwatched_genres`, gives the directory-awareness the
charter asked for **as an advisory, never a grader**: it names every upstream top-level dir with
`.md` content that the walk does not cover, so a clean `0 STALE` run can no longer be mistaken for
"everything upstream is accounted for" — the reader sees `UNWATCHED: _legacy, learnings, projects,
relay, ruling, tools` and can judge for themselves whether any of those names a REAL gap. A content
genre showing up there is correct, not a defect.

## 1 — WHY THIS IS A SEPARATE SOW AND A SEPARATE BRANCH FROM SOW-09

This item is unrelated to RULING-208/RULING-214 (SOW-09's scope) — different function region,
different defect, different charter register item. I branched `ds-6/resync-check-directory-aware`
from `sow-lint@4175a38` (the same clean base SOW-08 used) rather than stacking it on my
`ds-6/ruling-214-index-and-receipts` branch, so Master can review and merge the two independently.

## 2 — WHAT IS NOT DONE

Both `sow-lint` branches from this session (`ds-6/ruling-214-index-and-receipts` at `785c56e`, and
this one at `d0b2748`) bumped `pyproject.toml` to `0.34.0` independently, from the same `0.33.0`
base. **Neither is pushed; neither is merged.** Reconciling the version number is a two-line fix
at merge time — named here so it is not a surprise, not treated as urgent enough to block filing.

---
TOOLSMITH, 2026-08-07. Execution model: **AGENT** (RULING-206).
