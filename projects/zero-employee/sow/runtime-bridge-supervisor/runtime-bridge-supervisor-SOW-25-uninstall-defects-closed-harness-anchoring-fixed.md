---
sow: runtime-bridge-supervisor
rev: y
n: 25
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 14b7ed4c
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 24
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): root ran v3 plus the guest harness (request c9277f37, full log 8333 bytes SHA256 9dbad811215f43bbb8629fedfb754810947aef834e63821b0ac2974dc4b1b4fe) and found both of root's own unchanged counterexamples pass against v3, and harness scenarios A, B and C pass -- the run's only FAIL was scenario D, and it was the harness's own defect, not v3's: an unanchored, case-insensitive grep for confirmed absent matched both the real success record and the production refusal's own text (is not confirmed absent), so v3's correct refusal (incarnation_gone=0, nonzero exit) was reported by the harness as a failure. Explicit instruction: do not weaken the production refusal to satisfy a broken matcher; anchor the match instead"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 0817e0f4374004a387661ffd97dcad4eb2fddedc
last_head_work_repo: f3a2e590e127dd632a59b52e255f76229efb95e3
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged since SOW-17. No new information this rev."
  - id: q20-scripts-not-yet-proven-by-real-launchd
    status: OPEN
    text: "Carried from SOW-24. v3's real control flow is now confirmed correct by root's own execution against both original counterexamples and against three of four harness scenarios, plus the fourth once the harness's own matcher is fixed this rev -- but nothing has run against a real launchd domain, a real HOME, or a real installed plist. Still not this stream's call alone."
ledger:
  - claim: uninstall-v3-production-logic-confirmed-correct-by-root-execution
    state: FINDING
    commit: "none -- a recon finding recording root's own executed result, not a code landing (v3.sh itself is unchanged this rev, confirmed by git diff showing zero touches to bridgewatch-uninstall-v3.sh in this rev's own commit)"
    check: "none -- root's own request c9277f37 (full log 8333 bytes, SHA256 9dbad811215f43bbb8629fedfb754810947aef834e63821b0ac2974dc4b1b4fe) ran v3 against both original executed counterexamples (Operation not permitted, dangling symlink) plus the three-of-four passing guest-harness scenarios, and reported v3's own refusal on the live-fixture scenario as CORRECT (incarnation_gone=0, nonzero exit) -- the harness's own instrument was what read that correct refusal wrong. This stream did not run that review; recorded as relayed and read by Master, not independently re-verified by this stream against the raw log."
  - claim: harness-scenario-d-false-red-fixed-by-anchoring-never-by-weakening-production
    state: SHIPPED
    commit: work_repo f3a2e59
    check: "bash -n (parse-only) exits 0. git diff work_repo f3a2e59 touches exactly bridgewatch-uninstall-v3-guest-harness-test.sh -- bridgewatch-uninstall-v3.sh itself is byte-identical to its own SOW-24 commit, confirmed live this session, so the production refusal's logic and wording were not touched to make this fix. The prior unanchored, case-insensitive grep -qi \"confirmed absent\" (used identically across all four scenario assertions, not only D) is replaced by a single is_confirmed_absent() helper anchored to grep -q '^CONFIRMED ABSENT:' -- the exact, full-line success record v3.sh's own final echo prints, which the failure path's own text (FAIL: ... is not confirmed absent -- ...) never begins a line with, since it begins with FAIL:. All four scenario call sites (A, B, C, D) now call this one helper rather than repeating the unanchored pattern, closing the same class of bug everywhere it appeared, not only where root's run happened to expose it."
    gate: "none -- static parse-only check and a direct diff confirming v3.sh itself is untouched; the harness was not executed by this stream, root re-runs it"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-25 — uninstall defects closed; the harness's own false red fixed by anchoring, not by weakening production

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 25`, supersedes `n: 24`.
Same scope: supervisor commissioning. `bridgewatch-uninstall-v3.sh` itself is **unchanged**
this rev — only its guest harness is corrected.

## 1 — What root found: production correct, instrument wrong

Root ran `v3` against both original executed counterexamples (`Operation not permitted`,
the dangling symlink) — both now pass. Root also ran the guest harness from `SOW-24`:
scenarios A, B, and C passed; **scenario D failed, and the failure was in the harness, not
in `v3`.** `v3` did exactly the right thing on the live-fixture scenario — refused,
`incarnation_gone=0`, nonzero exit — and the harness's own assertion reported that correct
refusal as a test failure.

## 2 — The exact mechanism, named precisely by Master

The prior `grep -qi "confirmed absent"` check is an **unanchored, case-insensitive
substring** test. `v3`'s own success record begins `CONFIRMED ABSENT: ...`; its own
production refusal, on any failure path, reads `FAIL: ${PLIST_LABEL} is not confirmed
absent -- ...`. Both strings contain the substring `confirmed absent`. **A claim and its
own denial matched the same pattern.** This is, as Master named it, the identical
discipline this stream applied to `v3` itself one layer earlier (distinguish a positive
from an unknown/negative, never let one collapse into the other by an insufficiently
specific check) — now applied to the test instrument checking that same script.

## 3 — The fix: anchor the match, never loosen the thing being matched

A single `is_confirmed_absent()` helper replaces every one of the four scenario call
sites' own copy of the unanchored pattern (this bug was not scenario-D-specific in the
code — it was the same check reused four times, and only scenario D's real assertion
direction happened to expose it as a *false red* rather than a *lucky pass*). The helper
anchors to `grep -q '^CONFIRMED ABSENT:'` — the exact, full-line prefix `v3.sh`'s own final
success `echo` prints, which the `FAIL:`-prefixed refusal text can never satisfy.
**`bridgewatch-uninstall-v3.sh` itself was not touched** — confirmed by a direct `git diff`
against `SOW-24`'s own commit, byte-identical — because the cheapest fix (rewording the
production refusal until the old grep stopped matching it) would have meant editing
correct, safety-critical output to satisfy a broken instrument, which was the exact trap
named and refused.

## 4 — Verification performed this rev, and its limit

`bash -n` is clean. The claim that `v3.sh` is unchanged this rev is itself verified, not
merely stated: `git diff` against the `SOW-24` commit for that specific file. **This
stream did not execute the harness itself, this rev or any prior one** — root's own
execution (`c9277f37…`) is the review this rev responds to, read and relayed by Master,
not independently re-verified against the raw log by this stream.

## 5 — Resume pointer

Holding. With this fix, all three required repairs from `SOW-24`'s own charter (tri-state
status, `lexists`, pid+birth incarnation identity) have now been confirmed correct by
root's own direct execution against real counterexamples — the harness's own
instrumentation was the only remaining defect, and it is fixed without touching the
production logic it exists to prove. `ProgramArguments`/`EnvironmentVariables` remain
untouched (`SOW-22`'s `open_questions#q21`). The work_repo commit this rev (`f3a2e59`)
touched exactly the one intended path and nothing else, verified by `git diff --cached
--name-only` before the commit and `git status --short` after. `git commit -F <file> --
<path>` used throughout.
