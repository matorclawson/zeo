---
sow: quackverse-track-B
n: 10
predecessor: quackverse-track-B-SOW-9-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev9.md
project: quackverse
corpus: org
rev: 9
created: 2026-07-09
updated: 2026-07-11
supersedes: 8
status: SHIPPED                 # RATIFIED by Master (not self-declared) — where the work is
lifecycle: CLOSEOUT-RECORD      # the ratified close; Master's mark is the authorization
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: f7a63d0      # Rev-7 durable; Rev-8 pending operator sows push
last_head_work_repo: 81527226    # RATIFIED tip; now durable on origin/feat/forward-fixes
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "RATIFIED (Master, B-RATIFY): base a0797158 config.py ruff → 2 errors (E501:6, C901:114) both predate change, line :23 neither; behavior B-VERIFY-1 green; regression test test_item1_* passing. Durable: origin/feat/forward-fixes contains 81527226."
  - claim: quack-runner-packaged
    state: SHIPPED
    commit: 8ace0138
    check: "RATIFIED (Master): install+import+honest-manifest (STEP-12); test_item2_toolrunner_imports_without_path_hack passes under env -u PYTHONPATH; pyproject.toml valid. Durable on origin."
  - claim: track-b-tests-added
    state: SHIPPED
    commit: 81527226
    check: "RATIFIED (Master, B-RATIFY): env -u PYTHONPATH pytest test_forward_fixes.py → 4 passed; file ruff+format clean. Durable: origin/feat/forward-fixes contains 81527226 (checked by SHA, not HEAD)."
  - claim: branch-durable-on-origin
    state: FINDING
    commit: 81527226
    check: "B-DURABLE-PUSH (Master-cleared): git push -u origin feat/forward-fixes → [new branch]; git branch -r --contains 81527226 → origin/feat/forward-fixes. Three commits recoverable from either desktop. (Note: landed via ducktyper-ai remote alias; canonical-remote naming flagged to Master/operator per §10.)"
---
# SOW — Track B: Forward-Fixes (Rev 9 — RATIFIED CLOSE: Master marked complete, branch durable)

**What changed from Rev 8:** Master returned B-RATIFY byte-green on all three legs and **marked Track B ratified complete** — "the hinge is proven on bytes, not prose. Track B is ratified complete. First stream done." Master authorized the ratified close ("my mark here is the authorization for it") and cleared the durability push. B-DURABLE-PUSH landed the three commits on origin. This rev is the ratified CLOSEOUT — `status: SHIPPED` written because Master marked it, NOT self-declared.

## A. Ratified (Master's mark, on bytes)
Track B's two forward-fixes + their regression tests, done on the gate the repo demands (scoped correctly), not install+import:
- Item 1 `4253ec39` — config.py import `config.models → config.loader`; my line introduces zero gate red (base ruff proved the 2 errors predate me).
- Item 2 `8ace0138` — quack-runner packaged as a real dist (Option B path-pin, D1 deps); hack-free import proven.
- Tests `81527226` — 4 regression tests, 2/item, pass hack-free; file gate-clean.
**Three commits on base a0797158, now durable on `origin/feat/forward-fixes` (contains 81527226, checked by SHA).**

## B. Merge state (Master owns; sequenced, not blocked)
B is **done, ratified, durable, and PARKED** — not blocked. Merge order A → B → C: `feat/7`'s base is red on pre-existing Track-A-domain debt (41 core/fs mypy, examples/ parse error); B is disjoint and introduces zero new red, but B cannot merge into an uncertifiable-red base. B integrates AFTER A lands the core/fs cleanup that makes `feat/7` greenable. Critical path = Track A (Master-unblocked). The merge (rebase onto greened feat/7, --no-ff, certify twice) is Master's to drive when A lands. Done ≠ merged.

## C. Banked doctrine lessons (from this stream's arc)
- **F9 → DOCS-SORT (Master-named):** a durability check tests the SPECIFIC record's SHA, not bare HEAD, when the branch tip may carry another stream's commit. (My Q4 false NOT-DURABLE fired on HEAD=69ad592, a foreign Track-A commit; my record f7a63d0 was durable throughout.) Applied correctly in B-DURABLE-PUSH (checked 81527226, not HEAD).
- **Presence ≠ behavior at the record layer:** Rev-5 claimed done on install+import (the SEAM lie); real done is the scoped gate + passing tests. Reject taken without a wasted cycle; real gate run; every red attributed mine/pre-existing/foreign.
- **No self-certification:** a stream files a closeout; the ratification mark is Master's. Status stayed RULING-REQUESTED through Rev-8 until Master marked it.

## D. Routings (all Master-accepted, none Stream B's to action)
- `quack-runner-hardening` charter: 70 ruff + 22 mypy + 7 broken-collection tests (dead `quack_core.workflow` imports) in pre-existing runner code.
- `examples/http_adapter_usage.py:50:9` parse error → dedicated micro-stream (NOT me); gates the final feat/7 green.
- `quack-core` no `py.typed` → quack-core packaging owner.
- Root pyproject warts (`quackster/` wheel-listing + missing `quackster/tests` testpath; dual pytest config) → root-packaging.
- Foreign unpushed sows commit `69ad592 "adding sows of track a"` → operator sows-repo push (Track A's record; not mine to push).
- Canonical-remote naming (§10): B pushed via `ducktyper-ai` remote alias; confirm canonical `sovereignagents` remote → Master/operator.

## E. Final state
- Work repo `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, three commits, clean tree, **durable on origin** (feature branch; not merged — merge is Master's, sequenced after A).
- All deliverable claims SHIPPED + RATIFIED; branch-durability a verified FINDING.
- **Stream B is COMPLETE and at rest.** No further build, no merge action, no onward charter picked up without an explicit new directive. The parse-error micro-fix, the hardening charter, and the foreign push are all routed elsewhere.
- SOW chain Rev-1..Rev-9; Rev-7 (`f7a63d0`) durable on origin; Rev-8 + Rev-9 pending operator sows push.
