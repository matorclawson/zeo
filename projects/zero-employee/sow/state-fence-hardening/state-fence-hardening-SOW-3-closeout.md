---
sow: state-fence-hardening
project: zero-employee
rev: 3
n: 3
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 2
status: CLOSEOUT
lifecycle: RESTING
issue_first: true
done_when: "Master commits src/zero_employee/{cli,core,hooks}.py + tests/test_state_fence_hardening.py in zero-employee, then a closeout rev here cites that commit SHA in ledger[]"
check: "make verify -> green"
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_work_repo: d628b51
ledger:
  - claim: state-fence-hardening
    state: SHIPPED
    commit: d628b51
    check: "uv run pytest -q -> 822 passed (809 baseline + 13 new, zero regressions); make verify green; live smoke test of --board/board x plain/--repair against a real malformed fence, all four shapes correct"
    gate: "make verify (format-check + lint + tests), independently re-run by Master before and after commit; repo's own pre-push hook re-ran the full suite a third time before allowing the push"
next_three_acts: []
---

# state-fence-hardening — SOW-3 — CLOSEOUT

## Landed

`work_repo` (`zero-employee`) `main` moved `a52c2b7` → **`d628b51`**, pushed to
`origin/main`. Commit message carries the full root-cause chain and fix summary;
not repeated here — see `git show d628b51` in `zero-employee`.

## Master's independent verification before committing (not just the stream's own report)

- Read every changed line in `cli.py`, `core.py`, `hooks.py` directly (not summary-only).
  Confirmed `salvage_state_prefix()`'s `min(indices)` position-based rule is provably
  marker-free in its output — the re-splice on `--repair` cannot re-hit the fatal branch.
- Confirmed `_board()` has exactly two return paths (`0`, `2`) — the hook's `rc == 2`
  check is exhaustive, not a guess.
- `uv run pytest -q` run independently: **822 passed**, matches the stream's own count.
- `make verify` run independently: **GREEN**.
- Live smoke test (not just pytest) of a real malformed `STATE.md` (inverted fence,
  hand-authored `## ROADMAP` content above it) through all four invocation shapes:
  - `zeo --board <dir>` → `FATAL: ... run \`zeo board --repair\` ...`, exit 2, file
    untouched.
  - `zeo board <dir> --repair` (Typer verb form) → `REPAIRED: ...`, roadmap salvaged,
    stale zone discarded, clean fence, exit 0.
  - Confirmed the hook path (`_regen_local_boards`) prints the visible warning to
    stderr and leaves the file untouched — fail-open held.
- Reviewed the governance record itself (SOW-1, SOW-2) for accuracy against the diff —
  SOW-2's account matched what was actually on disk, including its own honestly-disclosed
  self-correction (the "open takes priority" draft bug, caught by its own test before
  handover).

## Gate discipline

Committed by explicit pathspec (`git add src/zero_employee/cli.py
src/zero_employee/core.py src/zero_employee/hooks.py
tests/test_state_fence_hardening.py`), not `-A`/`.`. Gated on `main` before commit
(pre-existing green) and after (`make verify` green, then the repo's own pre-push hook
independently re-ran all 822 tests before allowing the push through). No worktree was
needed — small, contained, single-branch change per the stream's own scoping.

## Chain state

Terminal. `restaufwand: 0`, no `next_three_acts`. The peer Master field report that
opened this stream ("STATE.md's auto-fence is malformed and sow-lint --board refuses to
write") is closed: the fail-loud default is unchanged and still tested
(`test_malformed_fence_fails_loud` passes unmodified), but the failure is no longer
silent in normal operation, and a one-command recovery path (`--repair`) now exists
where previously there was none.

- state-fence-hardening, 2026-08-19
