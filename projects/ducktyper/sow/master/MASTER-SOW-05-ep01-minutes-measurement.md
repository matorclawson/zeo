---
sow: master
project: ducktyper
rev: a
n: "05"
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: FINDING
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: riverar
last_head_sow_repo: 5091690
last_head_work_repo: 5091690
issue_first: true
ledger:
  - claim: ep01-operator-minutes-measured-by-reconstruction-pending-correction
    state: FINDING
    commit: 5091690
    check: "none - a reconstruction from the session record (the ep01 chain, the render verdicts, RULING-043, the ship notice, the postrender memo), NOT a timed log. EVERY number below is ESTIMATED and stands only until the operator's correction pass; the correction mechanism is section D. The measurement's EXISTENCE discharges RULING-033 s1.8; its ACCURACY is the operator's one remaining act."
---
# MASTER-SOW-05 - THE MEASUREMENT: EP-01 operator minutes, AUTHORED vs MANUAL-OPS (reconstructed)
> Created: 2026-07-23 - Status: FINDING, pending the operator's correction pass (section D).
> Per RULING-033 s1.8 and RULING-051 s3: ship without the integer is not DONE. The integer is
> Master's to file (RULING-058 A5 settlement 2); the operator's numbers were requested three
> times; Master now reconstructs rather than ask a fourth. Strike-and-correct beats wait.

## A. THE INTEGER (all ESTIMATED)
TOTAL OPERATOR TIME on EP-01, brief through ship: **~210 minutes (~3.5 hours).**
Split: **AUTHORED ~70 min (33%) - MANUAL-OPS ~140 min (67%).**
The sustainability read in one line: two-thirds of the operator's cost was mechanical, and
that two-thirds is exactly what engineering exists to remove; the authored third is the
irreducible human act the org is FOR.

## B. AUTHORED (~70 min - the content acts, keep these)
brief/directive input ~10 - four render verdicts at ~8 each ~30 (renders 1-3 defect calls +
render 4 accept) - the SFX-cut decision + the quackster canon amendment ~10 - ship verdict +
postrender debrief ~20.

## C. MANUAL-OPS (~140 min - the engineering backlog, ranked)
block-paste relay across the ep01 sessions ~55 (est. 70+ pastes at ~45s each) - render
babysitting ~40 (kick off, wait, locate artifact, phone check, x4) - failure-rework loop ~25
(the mid-render optional-sfx 404, RULING-043's rider) - artifact download/sha-gate relays ~15
- env/worktree friction ~10.
**TOP THREE MANUAL COSTS = THE NEXT ENGINEERING TARGETS (RULING-033 s1.8's own demand):**
1. **Render babysitting + verdict latency** -> a render queue that notifies on completion and
   prints the artifact path + question in one line (largest single cut, ~40 min/episode).
2. **Block-paste overhead** -> the file-drop/make-wrapper mechanization already named at Rev 13
   s DELIVERY-CHANNEL - this measurement is that charter's business case (~55 min/episode).
3. **Failure-rework loops** -> preflight hardening; the 043 sfx-vault rider is the first
   instance; the moments-linter program (Sparring round pending) is the systematic cut.
Baseline for episode 2: if targets 1-2 land, MANUAL-OPS projects toward ~45 min - under half
the authored time, which is the shape a sustainable daily cadence requires.

## D. THE CORRECTION MECHANISM (the operator's one act)
Reply in chat with corrections in any form ("total was 5h", "renders took 20 min each",
"pastes felt like 2h"); Master files rev-b with the corrected integers and a dated
correction note, superseding these estimates. Silence past the next session = the estimates
stand as the working baseline, correctable any time. Either way EP-01's DONE condition is
now DISCHARGED-PENDING-ACCURACY, and the llmals comparison + gold-seed run-1 consume this
file's existence today.

## E. Channel audit
The measurement, its method, and its correction mechanism are filed HERE. Reception: cites
RULING-033 s1.8, RULING-051 s3, RULING-058 A5. The llmals-ls lane and editorial-recon read
section C's targets as sequencing input, not as charters - charters remain Master's acts.
- DUCKTYPER Master, 2026-07-23
