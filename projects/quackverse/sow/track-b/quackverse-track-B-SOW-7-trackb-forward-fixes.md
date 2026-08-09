---
sow: quackverse-track-B
n: 7
predecessor: quackverse-track-B-SOW-6-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev6.md
project: quackverse
corpus: org
rev: 6
created: 2026-07-09
updated: 2026-07-11
supersedes: 5
status: RULING-REQUESTED        # reopened; a real scope fork blocks "done" — where the work is
resolved_by: "ruling: RULING-070"   # §1 RULED ON THE MERITS: option S1, own-changes scope; runner debt routed to the quack-runner-hardening charter. Written by GOVERNANCE Master per RULING-020 §7 and RULING-214 §2. 2026-08-07
lifecycle: ESCALATION           # document genre — scope adjudication handed to Master
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: 21205e2      # Rev-5 commit, durable on origin
last_head_work_repo: 8ace0138    # unchanged — no new work commits; measurement only since Rev-5
ledger:
  - claim: gmail-import-forward
    state: DRAFT                 # downgraded per Master: check must include the gate, not just install+behavior
    commit: 4253ec39
    check: "Behavior verified (B-VERIFY-1). GATE-clean on MY file: ruff format --check on config.py → clean (not in H2 reformat list). Still OWED: a regression test asserting _normalize_path.__module__ == 'quack_core.config.loader' so the stale import can't silently return. NOT yet done."
  - claim: quack-runner-packaged
    state: DRAFT                 # downgraded per Master
    commit: 8ace0138
    check: "Install+import+honest-manifest verified (STEP-12). But packaging the runner as a real dist EXPOSES that the runner CODE is not gate-clean (see §B attribution). Whether bringing it to gate-standard is in Track B scope is the RULING requested below. NOT done until ruled + resolved."
---
# SOW — Track B: Forward-Fixes (Rev 6 — REOPENED: gate attribution + scope fork)

**What changed from Rev 5:** Master REJECTED Rev-5's CLOSEOUT (correctly — and the operator caught it): the ledger checks proved *install+import* (presence), not *the gate passes* (behavior) — the §14/SEAM trap. Both claims downgraded `SHIPPED → DRAFT`, status `SHIPPED → RULING-REQUESTED`. I re-measured with the real toolchain installed (`make install-dev`; ruff 0.15.21, mypy 2.2.0). The measurement surfaces a genuine scope fork this section escalates. **No work commits since `8ace0138`; this rev is measurement + escalation only.**

## §A. Instrument correction (why Rev-5's "gate" reading was itself unreliable)
B-GATE-1 reported the gate "dies at [1/5] format-check" — but that was `No module named ruff`: the dev toolchain was not installed in the worktree venv. format-check, ruff, and mypy did not run; they were **absent**, not red. `make install-dev` (the sanctioned target — installs the declared `dev` extra) fixed the instrument. Every number below is post-install and trustworthy. (Lesson: a missing instrument reads as neither pass nor fail — §6; I nearly reported a false-red foreign gate failure.)

## §B. Gate attribution — MINE vs PRE-EXISTING vs FOREIGN (the whole decision)
My two changes are `config.py:23` (Item 1 one-liner) and `quack-runner/pyproject.toml` (Item 2). Attribution of every red:

| Signal | Result | Attribution |
|---|---|---|
| ruff format --check, `config.py` | CLEAN | **mine — passes** |
| ruff format --check, `quack-runner/src` | 10 files would reformat | **pre-existing** (runner code I did not write/touch; base `a0797158`) |
| ruff check, `quack-runner/src` | 70 errors (C901 complexity, W292, getattr, …) | **pre-existing** (all in runner source, none in my 2 files) |
| mypy --strict, `quack-runner/src` | 23 errors / 5 files | **split:** ~10 are `import-untyped` = **quack-core ships no `py.typed`** (foreign, upstream packaging gap); ~13 are **pre-existing** runner type debt (`datetime.UTC`, abstract-class instantiation, no-any-return, unused-ignore) |
| runner tests collect? | 7 collection ERRORS | **pre-existing + BROKEN AT BASE:** tests import `from quack_core.workflow.results` — a module path that DOES NOT EXIST (code is `quack_runner.workflow.results`). Tests were written against an older pre-rename layout. |
| gate scope (`SRC`/`TESTS`) | `quack-core/src`, `quack-core/tests` | **`quack-runner/` is OUTSIDE `make verify` scope entirely** — the gate never looked at the runner, before me or after |

**Bottom line:** neither of my two changes introduces a single red. But **Item 2's packaging is what makes the runner's pre-existing non-gate-clean state visible and — if the gate scope grows to cover the runner — blocking.** I packaged a dist; the dist's code was never gate-held.

## §C. THE RULING REQUESTED — scope of "done" for Item 2
Master's corrected DoD says: ruff+mypy clean on `quack-runner/src`, a regression test per item, gate verified on scope with foreign-reds enumerated. The measurement shows "clean on `quack-runner/src`" is **not a small delta** — it's 10 format + 70 ruff + ~13 real-type + 7 broken-test-collection items, none authored by me. So the fork:

- **Option S1 — Track B scope = MY changes only.** "Forward-fixes" means the two fixes I made are gate-clean *for the files I touched* (config.py: clean ✓; pyproject.toml: valid ✓), plus the two regression tests (import-origin for Item 1; hack-free-import for Item 2) added in a NEW test file I author (not the broken pre-existing suite). The runner's pre-existing debt (format/ruff/mypy/broken-tests) is **enumerated and routed to Master** as a separate charter — it is not "forward-fixes," it is "bring the legacy runner up to gate standard," a much larger body. Gate scope stays as-is (runner remains uncovered) OR grows under that separate charter. **My lean.** Rationale: this keeps Track B to its charter, doesn't absorb ~90 foreign/pre-existing items into a "small build" stream (§7 SCOPE-REDUCTION / minefield discipline), and the two regression tests still lock my two fixes against regression.

- **Option S2 — Track B scope = make the runner gate-clean.** I bring `quack-runner/src` to ruff+mypy-strict-clean (autofix the 22 ruff-fixable, hand-fix complexity/type debt), fix the 7 broken test imports (`quack_core.workflow` → `quack_runner.workflow`), add the gate scope to include the runner, prove `make verify` green. This is correct-in-the-abstract but is **a large forward-port of legacy code**, well past "forward-fixes," into a repo whose packaging the operator calls a minefield. If ruled, it likely wants to be its own SOW/stream, not a Rev of this one.

- **Foreign items regardless of ruling** (route to Master, do NOT fix — §GATE-SCOPE / §7 circle-of-control):
  1. `quack-core` ships no `py.typed` marker → mypy can't read its types from any consumer. Upstream quack-core packaging fix.
  2. Root `pyproject.toml` `testpaths` references nonexistent `quackster/tests` (+ the `quackster/` wheel-listing wart from Rev-3). Root-packaging scope.
  3. (Carry) `examples/http_adapter_usage.py` parse error Master mentioned — foreign, in `examples/` which IS in gate scope.

## §D. What I recommend, concretely
Rule **S1**. Then Item 1 + Item 2 reach real done via: (a) a NEW test file `quack-runner/tests/test_forward_fixes.py` I author — one test asserting Item 1's import origin, one asserting Item 2's hack-free `ToolRunner` import — run in isolation (not via the broken pre-existing suite, which S1 leaves for the separate charter); (b) my two touched files proven gate-clean (config.py already is; pyproject valid); (c) the pre-existing runner debt filed as a separate findings doc for Master to charter. On S1 I can reach CLOSEOUT in one more work block. On S2 this becomes a multi-block forward-port and probably a new stream.

## §E. Resume pointer / state
- Work repo `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, two commits (`4253ec39` + `8ace0138`), clean tree, **not pushed**. No new commits this rev.
- Both ledger claims `DRAFT` pending the S1/S2 ruling + the tests.
- Blocked ONLY on the §C ruling. Foreign items (§C.1–3) enumerated, routed, NOT fixed.
- SOW chain Rev-1..Rev-6; Rev-5 (`21205e2`) durable on origin; Rev-6 pending its push (operator owns sows-repo pushes).
- Do NOT re-file CLOSEOUT until: ruling given, my-scope gate-clean proven, regression tests exist and pass.
