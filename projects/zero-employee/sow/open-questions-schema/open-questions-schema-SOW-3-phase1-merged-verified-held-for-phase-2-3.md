---
sow: open-questions-schema
project: zero-employee
n: 3
rev: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7fceb30
done_when: "Phase 2 (the SOW-25/34/259 fixture-chain proof) and Phase 3 (one live pilot SOW revision), per CHARTER-open-questions-schema.md's own remaining scope -- not started, no predicate owed by this filing"
restaufwand: 2
carry_forward:
  - "Phase 2: fixture version of the real SOW-25/34/259 chain shape, proving --inbox reports PARTIAL(2/3) then RESOLVED(3/3) correctly, read-only against the real landed files -- charter's own Phase 2, untouched"
  - "Phase 3: one live pilot SOW revision using open_questions: on a genuinely multi-question stream, forward-only, no backfill -- charter's own Phase 3, untouched"
  - "make setup's dev-dependency install silently no-ops on this repo ([dependency-groups] vs [project.optional-dependencies] mismatch swallowed by a Makefile || fallback) -- noted by the implementing stream, not fixed, outside its write-set. Worth a small follow-up fix, not chartered here."
ledger:
  - claim: ruling268-phase1-landed-on-trunk-independently-reverified
    state: SHIPPED
    commit: zero-employee@7fceb30
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify -> 652 passed,
      0 failed. Re-ran independently on the stream's branch BEFORE merging (651 passed,
      1 pre-existing skip, matched the stream's own report) and AGAIN on main after
      --no-ff merge (652 passed) and a third time by the pre-push hook on the actual
      push -- three independent gate runs, not one trusted report. Spot-read
      schemas/sow.py's open_questions_messages() (exactly OPEN/RESOLVED, missing-id and
      duplicate-id both ERROR not silent-skip) and core.py's check_resolves() (fail-closed
      on ghost stream#n and ghost question-id, enforces RULING-268 s1's lands-together
      closure rule) against RULING-268 s1's exact text before merging, not merely
      trusting the stream's own summary.
    gate: "make verify (zero-employee's own doctrine gate, three independent runs across branch/main/push)"
---

# open-questions-schema-SOW-3 — Phase 1 merged to trunk, verified independently, HELD for Phase 2/3

## 0 — what this records

A `zeo-stream` seat (spawned this session, isolated worktree) built RULING-268's
Phase 1 per `CHARTER-open-questions-schema.md` and filed its own account in SOW-2.
This filing is the Master act that follows: independent re-verification and the
actual trunk landing, which is a Master duty (`BOOT-MASTER`'s merge ritual — rebase
onto origin/main, gate on the branch, merge `--no-ff`, gate again on main, then
push), not something the stream's own report substitutes for.

## 1 — the merge ritual, followed and recorded

- Confirmed the branch (`worktree-agent-a5122878287cc918c` @ `c257b95`) already
  contained current `origin/main` (`865d7f3`) — no rebase needed, built fresh off it.
- Gated on the branch: `make verify` → 651 passed, 1 pre-existing skip. Matched the
  stream's own reported figure exactly — not assumed from the report, independently run.
- Spot-read the two most load-bearing pieces of the diff (`open_questions_messages()`
  in `schemas/sow.py`, `check_resolves()` in `core.py`) against `RULING-268` §1's own
  text before merging — the shape gate (exactly two statuses, no third state, missing/
  duplicate id both ERROR) and the addressing logic (fail-closed on ghost citations,
  the lands-together rule) both match the ruling precisely.
- Merged `--no-ff` onto `main`: `7fceb30`.
- Gated again, post-merge: `make verify` → 652 passed (one more than the branch gate —
  consistent with the merge commit itself, not a discrepancy).
- Pushed. The pre-push hook ran the suite a third time: 652 passed.
- Reinstalled the tool (`uv tool install --reinstall --editable .`) so the new
  `open_questions:`/`resolves:` support is live for this and future sessions.
- Cleaned up the merged worktree and its now-fully-merged branch.

## 2 — what shipped (Phase 1, per the charter's own item list)

- `open_questions:` accepted as an optional SOW frontmatter field: `{id, claim,
  status, resolved_by}`, `status` exactly `OPEN` or `RESOLVED`. Missing `id:`,
  unknown `status:`, or a duplicate `id:` within one file is a lint ERROR, not a
  silent skip — matches `RULING-268` §1's own exactness requirement.
- `check_resolves()`: the `<stream>#<n>#<question-id>` addressing, extending
  `RULING-214`'s already-ruled `<stream>#<n>` one level finer. A bare `<stream>#<n>`
  citation (no question-id suffix) still resolves every open question the file
  carries — the backward-compat rule, untouched. Ghost stream#n and ghost
  question-id both fail closed. The lands-together rule (a `resolves:` citation
  naming a question whose own row isn't `status: RESOLVED` yet) is flagged.
- `--inbox <stream>`: a file with a mix of OPEN/RESOLVED rows now reports
  `PARTIAL (n/m)`.
- **The load-bearing regression proof**: a dedicated byte-identical test suite
  (`tests/test_open_questions_byte_identical.py`) proves every existing check's
  output is unchanged for a SOW carrying no `open_questions:` field — the
  additive-only guarantee `RULING-268` §2's no-backfill rule depends on.

## 3 — what remains, unstarted, correctly not attempted this session

Phase 2 (the fixture-chain proof against the real SOW-25/34/259 shape, read-only)
and Phase 3 (one live pilot SOW revision) are both explicitly deferred — the
spawning instruction told the implementing stream to prioritize a complete,
fully-tested Phase 1 over a rushed three-phase attempt, and it did exactly that.
Both remain named in `restaufwand` above, unchanged from the charter's own scope.

No fork requiring escalation arose. The implementing stream noted (not fixed, per
its own write-set boundary) that `make setup`'s dev-dependency install silently
no-ops on this repo due to a `[dependency-groups]`/`[project.optional-dependencies]`
mismatch swallowed by a Makefile `||` fallback — worth a small, separate follow-up,
not chartered here.

## CHANNEL AUDIT

The merge decision and its independent re-verification are recorded here, not left
implicit in a task notification or chat. `status: HELD` — a chosen wait for Phase
2/3, not a WORKING status left dangling at a committed pause (CLAUDE.md §5
TERMINAL-STATE rule).

— Master (AGENT, RULING-206), 2026-08-17
