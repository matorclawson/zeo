---
sow: state-fence-hardening
project: zero-employee
rev: 2
n: 2
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 1
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "charter constraint (spawn message, this stream's own SOW-1): 'Do NOT commit, tag, or push — Master handles git operations for this stream.' Work is complete and verified on disk in work_repo at git log -1 -> a52c2b7 (unchanged HEAD, all 4 files are UNCOMMITTED working-tree edits) — the gate is not broken, it is deliberately not this seat's to open."
restaufwand: 1
done_when: "Master commits src/zero_employee/{cli,core,hooks}.py + tests/test_state_fence_hardening.py in zero-employee, then a closeout rev here cites that commit SHA in ledger[]"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_work_repo: a52c2b7
ledger: []
next_three_acts: ["Master: cd /Users/rodbot/code/zeroemployeeorg/zero-employee && git add src/zero_employee/cli.py src/zero_employee/core.py src/zero_employee/hooks.py tests/test_state_fence_hardening.py && git commit", "Master or a resuming seat: file state-fence-hardening-SOW-3 status:CLOSEOUT citing the landed commit SHA in ledger[] with check: 'make verify -> green' as the keystone", "no further design work needed — restaufwand is exactly the commit act"]
---

# state-fence-hardening — SOW-2 — work complete on disk, held on Master's commit gate

## What is true right now (all VERIFIED, none of it committed)

`work_repo` (`zero-employee`) HEAD is still `a52c2b7` (`release: v0.4.0`) — nothing has
landed. The four files below are uncommitted working-tree edits, `git status --short`:
```
 M src/zero_employee/cli.py
 M src/zero_employee/core.py
 M src/zero_employee/hooks.py
?? tests/test_state_fence_hardening.py
```
`git diff --stat`: `cli.py +52/-6 · core.py +28/-1 · hooks.py +23/-2` (94 insertions, 9
deletions total across the three modified files).

`uv run pytest -q` — baseline was **809 passed** (recorded before any edit). Final: **822
passed** (13 new tests, zero regressions, zero skips). `make verify` (format-check + lint
+ tests) is **GREEN** — ran clean after one `ruff format` auto-fix on the new test file's
line-wrapping (no logic change).

## The four changes, where they landed, and why

1. **hooks.py `_regen_local_boards()` (~187-213):** captures `--board`'s return code
   (`rc = cli.main([...])`) and prints a one-line warning to real stderr when `rc == 2`
   — `_board()`'s ONLY non-zero exit, and it is exactly the malformed-fence FATAL case,
   confirmed by reading every `return` in `_board()`. No `ValueError` ever escapes
   `_board()` to this caller (it is caught internally), so catching it here would have
   been a no-op; checking the return code is the correct hook point. The generic
   `except Exception: pass` around both `--board` and `--stream-index` calls is
   untouched — verified by `test_hook_still_silently_swallows_other_exceptions`, which
   monkeypatches `cli.main` to raise `RuntimeError` and asserts total silence.

2. **cli.py `_board()` (~508-582):** gained a `repair: bool = False` parameter. On the
   `ValueError` branch, `repair=False` (the default) is byte-identical to before except
   the message text (see 3) — same `FATAL:`/exit 2/no-write. `repair=True` calls the new
   `salvage_state_prefix()` (core.py) on the existing text, re-splices with a fresh zone,
   prints `REPAIRED: {e}` to stderr, and writes.

3. **core.py `salvage_state_prefix()` (new, next to `splice_state_zone`):** keeps
   everything before **whichever fence marker appears first BY POSITION** in the text —
   not "open takes priority", which was my first draft and was WRONG (caught by my own
   `test_repair_salvages_roadmap_and_produces_well_formed_fence`, which failed until
   fixed): an inverted fence has CLOSE before OPEN, so "prefer open" would have kept the
   close marker and the entire broken zone as "salvaged" content. `min(indices)` of
   whichever markers are actually found is the only position-independent correct rule.
   `splice_state_zone`'s `ValueError` message now names the fix directly: `` run `zeo
   board --repair` (or `zeo --board --repair`) to salvage and rebuild it `` — replacing
   "fix the fence by hand". `test_malformed_fence_fails_loud` in `tests/test_board.py`
   passes UNMODIFIED (it only asserts `ValueError` is raised, never asserted on message
   text, so no update was needed there).

4. **cli.py `_atomic_write_text()` (new, beside `_board`):** `tempfile.mkstemp` in the
   same directory as the target, write + `flush` + `fsync`, `os.replace()` over the
   target, `finally`-block cleanup of the temp file on any failure path. This is the
   same technique as the codebase's existing `migrate.atomic_replace()`
   (`src/zero_employee/migrate.py:418`) minus its compare-and-swap precondition — that
   precondition exists there to guard against a concurrent migration racing the read;
   STATE.md is regenerated whole on every run with no such race to guard against, only a
   partial write to prevent, so the lighter form was the right match rather than
   reusing `atomic_replace` verbatim with an unneeded `expected=` argument.
   `_board()`'s `target.write_text(out, ...)` now calls this instead.
   **Note on the task's cited line numbers** (cli.py:1961/2147): those turned out to
   point at the `EDITOR`-invocation tempfile pattern inside `_cmd_intake`, not an
   atomic-write-then-replace pattern — line drift from an earlier draft of the
   background brief, not a wrong lead once traced. The actual existing atomic-write
   precedent in this codebase is `migrate.atomic_replace()`, found by grepping for
   `os.replace` across `src/zero_employee/*.py` (exactly one hit outside the new code).
   Followed that pattern's shape (mkstemp beside target, fsync, os.replace, cleanup in
   finally) rather than inventing a new one, per the constraint.

## Dual-path threading (both forms work, verified live, not just under pytest)

`zeo board` → `_typer_board` (pure `**_PASSTHROUGH`) → `main(["board", *ctx.args])` →
`_cmd_board_alias` (dispatch at cli.py:2548, unchanged) → now reads `"--repair" in argv`.
`zeo --board` → the legacy argv loop (~cli.py:2603) → now also recognizes a standalone
`--repair` token (order-independent: tried gating it on `board` being already-true
first, which breaks on `--repair --board` token order — fixed to an ungated flag, dead
elsewhere, exactly the shape `apply_flag` already uses for `--promote --apply`).
Manually ran, not just asserted in tests, against a real malformed STATE.md in
`/private/tmp/.../scratchpad/fence-demo{,2}`:
- `zeo --board <dir>` → `FATAL: ... run \`zeo board --repair\` ...` exit 2, no write.
- `zeo --board <dir> --repair` → `REPAIRED: ...`, roadmap salvaged, clean fence, exit 0.
- `zeo board <dir>` (Typer, no flag) → same FATAL, exit 2.
- `zeo board <dir> --repair` (Typer) → same REPAIRED/salvage/exit 0.
Both forms produce identical STATE.md output for the same input (Typer is a pure
argv passthrough into the same `main()`, so this was expected, not coincidental).

## New tests — `tests/test_state_fence_hardening.py`, 13 tests, all passing

Covers every point in the charter's test list: (a) hook warns-but-does-not-block +
other-exceptions-still-swallowed (3 tests); (b) `--repair` salvage + both invocation
forms + the position-based marker rule + the no-markers-at-all edge (4 tests); (c)
`--repair` on an already-well-formed file matches a normal run byte-for-byte, and is
idempotent (2 tests); (d) atomic write — spies on `os.replace` to confirm a distinct
temp file is used, and simulates an `os.replace` failure to confirm the ORIGINAL file
survives untouched and the temp file is cleaned up, not left behind (2 tests); (e) the
FATAL message contains `--repair`, both via the CLI path and directly on
`splice_state_zone` (2 tests).

## Carry-forward / resume pointer

Nothing left to design or build — `restaufwand: 1`, and that one unit is purely the
commit act this stream is charter-barred from doing itself. `next_three_acts` above are
literal: Master commits the four files by explicit pathspec (not `-A`/`.`, matching this
corpus's own git-safety doctrine), then either Master or a resuming seat files SOW-3 as
`CLOSEOUT` citing that SHA with `check: "make verify → green"` — at that point this
chain reaches its terminal RESTING state and this SOW-2 HANDOVER closes.

**Channel audit:** all decisions this session are filed in this SOW chain: yes — no
side-channel escalations, no chat-only rulings. No inbox items existed to answer
(`--inbox state-fence-hardening` returned empty at spawn).

- state-fence-hardening, 2026-08-19
