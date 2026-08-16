---
sow: quackverse-track-B
n: 9
predecessor: quackverse-track-B-SOW-8-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev8.md
project: quackverse
corpus: org
rev: 8
created: 2026-07-09
updated: 2026-07-11
supersedes: 7
status: SUPERSEDED              # terminal state (Rev 16 s5): closed by RULING-229 on stream-offline/terminal-state grounds, not by this SOW's own further work
resolved_by: "ruling: RULING-229"   # terminal-state closure (stream offline); RULING-229's own requested_by is prose (operator board audit), so this row's field-based citation is written here, on the SOW, to close the loop mechanically
lifecycle: DECISION-RECORD      # document genre — records the ratification hinge + evidence for Master's mark
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: f7a63d0      # Rev-7 commit, CONFIRMED durable on origin/main (V1/V5)
last_head_work_repo: 81527226    # three commits on base a0797158; unchanged since Rev-7
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "B-RATIFY byte-proven: ruff on BASE a0797158 config.py (git show a0797158:... → /tmp/base_config.py) → Found 2 errors (E501 :6, C901 _extract_config :114) — BOTH predate my change; my edited line :23 is neither. Behavior ratified B-VERIFY-1. Regression test test_item1_* → passing."
  - claim: quack-runner-packaged
    state: SHIPPED
    commit: 8ace0138
    check: "Install+import+honest-manifest (STEP-12); regression test test_item2_toolrunner_imports_without_path_hack passes under env -u PYTHONPATH. Touched file pyproject.toml valid (not a ruff target)."
  - claim: track-b-tests-added
    state: SHIPPED
    commit: 81527226
    check: "B-RATIFY: env -u PYTHONPATH pytest quack-runner/tests/test_forward_fixes.py → 4 passed, right now. File ruff+format clean."
  - claim: rev7-record-durable
    state: FINDING
    commit: f7a63d0
    check: "V1/V5: origin/main contains f7a63d0 (Rev-7 CLOSEOUT). V4: committed bytes IDENTICAL to intended file. The earlier Q4 'NOT DURABLE' was a diagnostic pointing at HEAD (=69ad592, a foreign Track-A commit), NOT my record — my record was durable throughout."
---
# SOW — Track B: Forward-Fixes (Rev 8 — RATIFICATION REQUESTED: B-RATIFY byte-evidence + durability correction)

**What changed from Rev 7:** Master set B-RATIFY as the explicit gate — "I ratify on bytes, not prose" — and correctly declined to mark Track B closed on Rev-7's *assertion* that config.py's 2 ruff errors predate my change. B-RATIFY ran. This rev records its raw result so Master ratifies on the bytes, corrects a false durability alarm, and flags one foreign item. **Status is `RULING-REQUESTED`, not `SHIPPED`-closed: filing a closeout is not self-ratification — that mark is Master's.** No work commits since `81527226`.

## §A. B-RATIFY — the hinge, byte-proven (all three legs hold)
1. **Base-version ruff (the pre-existing claim):** `git show a0797158:quack-core/src/quack_core/integrations/google/config.py` → ruff → **`Found 2 errors`** (E501 :6, C901 `_extract_config` :114). These are on the UNTOUCHED base file — they predate my change, and my edit at `:23` is neither. The Rev-7 hinge is confirmed on bytes, not prose.
2. **Three commits, exact order:** `4253ec39` (Item 1) → `8ace0138` (Item 2) → `81527226` (tests). Matches the claim.
3. **Tests pass hack-free NOW:** `env -u PYTHONPATH pytest quack-runner/tests/test_forward_fixes.py` → `4 passed`.

## §B. Durability correction — Rev-7 IS durable; the earlier alarm was mis-targeted
Rev-7's own Q4 printed `NOT DURABLE`. Investigated (STEP-24): that check tested whether `origin/main` contained **HEAD**, but HEAD had advanced to `69ad592 "adding sows of track a"` — a **foreign Track-A commit**, not mine. My Rev-7 record (`f7a63d0`) was already committed AND on `origin/main` (V1/V5), with committed bytes IDENTICAL to the intended file (V4). So the record was durable throughout; the tripwire fired on the wrong target (branch tip, not my record). Corrected here: **Rev-7 durable on origin as `f7a63d0`.** Lesson banked: a durability check must test the specific record's SHA, not bare HEAD, when the branch tip may carry another stream's commit.

## §C. Foreign — flagged, NOT mine to action (§7 circle-of-control)
The sows repo carries one **unpushed local commit: `69ad592 "adding sows of track a"`** — a Track A record sitting local on this machine (riverar), not on origin. Pushing another stream's commit is out of my lane; routing to Master/operator so Track A's record does not get stranded (the SOW-13 pattern). The operator owns sows-repo pushes.

## §D. What Master ratifies on (nothing further owed by me)
On B-RATIFY green (§A) + durability confirmed (§B), Track B is ready to be **marked ratified complete** by Master. All prior routings stand as ruled (Rev-7 §C/§D): `quack-runner-hardening` charter (70 ruff + 22 mypy + 7 broken-collection tests), `examples/http_adapter_usage.py` → dedicated micro-stream (NOT me), `py.typed` → quack-core packaging owner, config warts → root-packaging. Work repo stays clean-tree-unpushed; the merge is Master's sequencing (behind the parse-error micro-stream, ahead of C, gated on repo-wide green). Done ≠ merged.

## §E. Resume pointer / state
- Work repo `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, three commits (`4253ec39`, `8ace0138`, `81527226`), clean tree, NOT pushed.
- All three deliverable claims SHIPPED with scoped-gate + regression-test checks; the record-durability claim is a FINDING (verified observation, not a code landing).
- **Status is RULING-REQUESTED pending Master's ratification mark** — I do not self-close. On Master marking it, a final Rev may flip to `status: SHIPPED, lifecycle: CLOSEOUT-RECORD` as the ratified close, or Master's mark in his own record suffices.
- Open only on others: Master marks ratified + owns the merge; foreign Track-A push (§C) → operator; the four routings → their charters. None are Stream B's to action.
- SOW chain Rev-1..Rev-8; Rev-7 (`f7a63d0`) durable on origin; Rev-8 pending its push (operator owns sows-repo pushes).
