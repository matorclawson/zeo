---
sow: comic-slides-bubbles
project: ducktyper
n: 11
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 10
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 79291091
requested_by: "comic-slides-bubbles-SOW-10's own merge-readiness section"
resolved_by: "self: this filing"
done_when: "RULING-310 s4 step 3 merged, gated, pushed; RULING-312's
  own two rulings (S3 near-lane accepted, DPP widening deferred) both
  landed as the binding record. Steps 4-5 (effect-text folding,
  preference-GP session) remain future, unstarted, unchanged."
restaufwand: 0
ledger:
  - claim: independent-re-verification-before-merge
    state: FINDING
    commit: N/A (verification)
    check: "Did not merge on the SOW's word alone. Re-ran the full
      layout test suite myself (108/108 green, matching the SOW's own
      count). Read the real commit diff for the claimed dead-field bug
      fix (archetypePreferredScale) and confirmed it matches the SOW's
      description precisely. Found the SOW's own cited render evidence
      was STALE -- the only 974-fixture render on disk predated the
      archetype code's last edit by ~2 hours -- and re-rendered fresh
      myself before trusting any visual claim. Viewed all four fresh
      PNGs directly: S1/S2/S4 confirmed correct (bubble-over/mid,
      two-shot unchanged, cta/mid); S3 confirmed visually correct
      (bubble fully placed, zero head overlap, CHALK! legible) at near
      lane, matching the stream's own honest escalation rather than the
      literal far/mid wording RULING-310's worked example used."
    gate: "vitest re-run + direct PNG viewing of a FRESH render, both
      performed by Master"
  - claim: two-item-ruling-filed-before-merge
    state: SHIPPED
    commit: "org@e475356 (RULING-312)"
    check: "S3's near-lane resolution ruled ACCEPTED as correct solver
      behavior (the already-merged step-2 cost formula's own honest
      argmin on real, longer dialogue text -- not an authored
      exception, which would have reintroduced the 'position field'
      anti-pattern RULING-310 itself exists to make impossible). The
      carousel DPP feature-vector widening ruled DEFERRED as real,
      separately-scoped future work -- confirmed no DPP/variety-gate
      module exists anywhere in comic-slides today."
    gate: "RULING-312, filed and pushed to org main before any merge
      action taken on the code"
  - claim: branch-merged-gate-green-both-sides-pushed
    state: SHIPPED
    commit: ducktyper@79291091
    check: "Rebase picked up REAL, SUBSTANTIAL upstream movement Master
      had not yet pulled locally: chiptune (RULING-305, previously
      HELD) and HUD-shorts-v2 (RULING-306, previously HELD) both landed
      on main by other activity during this dispatch, plus a dt CLI
      coverage/worktree-provision commit -- confirmed via git log
      main..origin/main before merging, not assumed. This caused a
      real, transient typecheck failure (stale node_modules relative to
      the new @sa/chiptune workspace package) -- root-caused correctly
      as an install-staleness symptom, not a code defect, by comparing
      against a freshly-pulled main's own clean typecheck, then fixed
      via npm install in both worktrees. Full 4-gate ritual (hygiene-
      check/typecheck/lint-ci/test) run twice by Master (branch, then
      merged main), zero real failures either time. Merged --no-ff
      clean, 9 files, matching the branch's own real diff exactly.
      Pushed: 90f44bd9..79291091 main -> main, confirmed via git log
      on origin/main directly."
    gate: "make hygiene-check && npm run typecheck && make lint-ci &&
      make test, run twice by Master (branch, then merged main)"
---

# SOW — comic-slides-bubbles, Rev 11 (CLOSEOUT: 1:1 archetype table merged)

## What this filing does

Closes `comic-slides-bubbles-SOW-10`'s own charter. The six-archetype
table, the solver wiring, and a real pre-existing dead-field bug fix
(`archetypePreferredScale`) are merged to main. Both of the stream's own
honestly-escalated findings were ruled on (`RULING-312`) before any merge
action: S3's near-lane resolution accepted as correct, the DPP
feature-vector widening deferred as real future work.

## The real proof, seen directly (not trusted from the SOW alone)

The SOW's own cited render evidence was stale — predating the actual
archetype code by roughly two hours, a real gap Master caught before
merging rather than after. Re-rendered `974-fixture-profrod-one-register-slides`
fresh and viewed all four PNGs personally: S1/S4 correctly resolve
bubble-over/mid with the bubble fully in the upper band and a real tail
reaching the mouth; S2 (two-shot) shows zero regression, correct reading
order; S3 resolves to `near` lane with a visually correct, well-composed
result — bubble fully placed upper-left, `CHALK!` legible, zero head
overlap — differing from `RULING-310`'s own far/mid worked example but
not from its actual binding rule (the solver's own cost-based argmin as
sole producer of placement).

## A real, unrelated discovery made during merge prep

While rebasing, found `origin/main` had moved substantially beyond
Master's own local knowledge: `chiptune` and `hud-shorts-v2` — both
explicitly HELD earlier this session per the operator's own instruction
— have been built and merged to main by other activity, alongside a `dt`
CLI coverage commit. This caused a real, if transient, typecheck failure
in this dispatch's own branch (stale `node_modules` relative to the new
`@sa/chiptune` workspace package) — correctly root-caused as an install
issue, not a code defect, by comparing against a freshly-pulled main's
own clean typecheck before assuming otherwise. Fixed via `npm install`,
unrelated to and not blocking this merge.

## What remains, unchanged

Steps 4 (effect-text/thought-bubble folding into the same solver) and 5
(the preference-GP session) remain real, chartered, future work per
`RULING-310`'s own sequencing — not started, not owed by this filing.
The DPP feature-vector item, deferred by `RULING-312`, needs its own
fresh charter before any future dispatch builds it.

## Channel audit

The independent re-verification (fresh render, direct PNG viewing, test
re-run), the ruling, the upstream-movement discovery, and the merge are
all filed here in full.
