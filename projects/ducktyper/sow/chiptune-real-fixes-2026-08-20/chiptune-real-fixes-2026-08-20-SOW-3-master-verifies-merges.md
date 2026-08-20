---
sow: chiptune-real-fixes-2026-08-20
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: a820b81a
requested_by: "chiptune-real-fixes-2026-08-20-SOW-2's own next_three_acts:
  Master independently re-verifies (re-run the gate, re-derive the
  question@45s / teach@30s numbers personally, spot-check the
  brute-force-vs-solver comparison) and merges"
resolved_by: "ruling: 327"
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "RULING-327's own chartered scope is now fully shipped and merged
     (both items 1 and 2). Item 3 (per-mode differentiation) remains
     explicitly open, not chartered, per the ruling's own SS3/SS5 --
     unchanged by this filing, not queued as a next act"
  - "This closes both operator instructions this session's own final
     phase covered: 'merge everything into main, tag and archive the
     branches' (branch-cleanup-2026-08-20-SOW-1) and 'focus on chiptune
     v2' (this filing)"
  - "No further act owed by this filing itself -- closeout record"
ledger:
  - claim: octave-fix-and-tempo-solve-independently-reverified-by-master
    state: SHIPPED
    commit: "ducktyper@a820b81a"
    check: "BEHAVIORAL, not presence. Master read the real diff to
      humanize/index.ts and grammar/compose.ts directly before merging
      (not reused from the stream's own SOW-1 prose): confirmed the
      discrete octave-jump block (the old copy.midi += 12 GP-gated
      mutation) is fully removed from humanize/index.ts with no
      remaining copy.midi reassignment anywhere in that file, and
      confirmed its relocation into composeMelody as a real
      rng.uniform()-driven seeded discrete choice sourced from the same
      stream as every other decision that function makes. Ran the real
      chiptune package test suite directly from inside the package
      (not via a root-level path filter, which silently picks up the
      wrong vitest config and produced a false-negative timeout on
      Master's own first attempt -- corrected before drawing any
      conclusion): 35/35 green."
    gate: "direct diff read; npm test run from inside packages/chiptune
      (not root-level, which misconfigures timeouts)"
  - claim: master-independent-verification-found-a-real-bug-fed-back-fixed
    state: SHIPPED
    commit: "ducktyper@929d0f0e (folded into merge a820b81a)"
    check: "Master did not stop at reading the diff and re-running the
      stream's own cited numbers -- independently reproduced the
      exact-fit claim with FRESH seeds Master chose (not the stream's
      own cited episodeIds), which surfaced a real defect the stream's
      own two cited examples (teach@30s, win@30s) happened not to hit:
      fallbackTempoFit only ever searched the smallest cycle multiple
      (n=1), missing far-better range-clamped fits at larger n. Measured
      directly: question mood @ 45s target, real bakeBed (4-candidate
      DPP+PreferenceGP) path, 15 independent episodeIds, EVERY run
      missed by 10-19s pre-fix; independently brute-forced the true
      mathematical optimum (24 bars @ 120bpm = 48s, 3s error) to confirm
      this was a real solver defect, not a physical constraint. Sent
      back to the stream (not fixed by Master directly, per RULING-206)
      with the exact reproduction and root cause. Stream fixed
      fallbackTempoFit to sweep all cycle multiples with boundary-
      clamping (929d0f0e), added 3 regression tests confirmed
      FALSIFIABLE by temporarily reverting the fix and re-running (2/3
      failed against old code, matching Master's own measured errors).
      Master independently re-derived the post-fix distribution with
      Master's own fresh episodeIds (not reused from the stream's second
      report): question@45s max error dropped to 10.09s (from 18.82s
      measured pre-fix), confirmed the residual 10.09s cases are the
      real mathematical optimum for the 16-bar-cycle form draw (brute-
      forced independently), not a second instance of the same bug."
    gate: "Master's own standalone bakeBed reproduction scripts, run
      twice (pre-fix defect discovery, post-fix confirmation), each with
      independent brute-force optimum checks -- not reused from either
      of the stream's own two SOW filings"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: "ducktyper@a820b81a"
    check: "Rebased cleanly onto current main (374bc05c, 2-commit,
      9-file diff, zero conflicts). dt hygiene-check + npm run typecheck
      + dt lint-ci run directly by Master on the branch BEFORE merge.
      git merge --no-ff (exactly the branch's own diff, 9 files,
      544 insertions / 31 deletions). Full monorepo npm test re-run on
      MERGED main (not just the branch), captured to a log and grepped
      for FAIL/(cross-mark) markers directly rather than trusting the
      aggregate exit code alone -- exit 0, zero real failure markers
      (all stderr/negative-path noise identified as expected test-name
      output, e.g. 'fails when the router throws', plus one benign
      concurrent-process WebSocket port warning). git push origin main
      succeeded (374bc05c..a820b81a), pre-push hook's own full gate
      re-run also green. Worktree removed, all local branches (the
      stream's own branch, Master's merge-staging branch, and the
      stream's own leftover default worktree-agent-* branch) deleted --
      only main remains locally, matching this session's own standing
      branch-hygiene discipline."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main (full test suite, log-grepped not just exit-code-
      trusted), push"
---

# SOW — chiptune-real-fixes-2026-08-20, Rev 3 (Master independently re-verifies, catches a real defect, merges)

## What this filing does

Closes `chiptune-real-fixes-2026-08-20-SOW-2`: independent re-verification
of both RULING-327-chartered chiptune fixes, including a from-scratch
reproduction of the stream's own numeric claims with Master's own fresh
seeds (not the stream's cited examples) — which is what actually surfaced
the real `fallbackTempoFit` defect SOW-2 then fixed — a second round of
independent re-verification of that fix, and the full merge ritual.

## Why fresh seeds mattered

The stream's own SOW-1 cited `teach@30s` and `win@30s` as its numeric
proof, both of which land at an exact 30.000000s fit. Reusing those same
two examples to "independently confirm" the claim would have only proven
the claim was reproducible, not that it was representative. Master instead
picked a different (mood, targetSeconds) pair not cited anywhere in the
SOW (`question@45s`) specifically to broaden the check, and it failed
immediately and consistently — a real defect the original two examples
happened not to exercise. This is the same discipline this whole session
has run on for pixel-level and citation-level claims, applied here to a
numeric/behavioral claim: re-deriving evidence independently, not just
re-running the evidence already provided.

## The defect, and why it isn't a mark against the original work

`fallbackTempoFit`'s core architecture (search first, clamp-to-range-edge
fallback when no exact fit exists) was correct. The specific bug — only
ever checking the smallest cycle multiple's own range edges, instead of
sweeping the same multiple range the main search already walks — is a
narrow, mechanical gap in an otherwise sound design, the kind of thing
real testing against a wider input space catches and real testing against
only the examples already known to work does not. Named plainly in
SOW-2's own filing (`abweichung: DISCOVERED-WORK`, `lifecycle:
SELF-CORRECTION`) rather than folded silently into a clean-looking SOW-1.

## What shipped, net

Both of `RULING-327`'s chartered items:
1. The octave-jump discrete/continuous violation — fixed by relocating the
   decision into `grammar/compose.ts`'s own seeded discrete-choice-making.
2. The loop-bed exact-fit tempo solve — a real `(bars, bpm)` backward
   search from `targetSeconds`, with a now-correct fallback for the case
   where no exact in-range fit exists at any cycle multiple.

Item 3 (per-mode differentiation) remains explicitly open per the ruling's
own §3/§5 — not chartered, not built, not queued by this filing.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-327` is the origin charter; `chiptune-real-fixes-2026-08-20-SOW-1`
is the stream's own initial delivery; `SOW-2` is the stream's own
self-correction after Master's independent re-verification surfaced a real
defect; this filing is Master's own second independent re-verification and
the merge. This closes the operator's own two-part instruction for this
session's final phase: "merge everything into main, tag and archive the
branches" (`branch-cleanup-2026-08-20-SOW-1`) and "focus on chiptune v2"
(this filing).

— DUCKTYPER Master, 2026-08-20
