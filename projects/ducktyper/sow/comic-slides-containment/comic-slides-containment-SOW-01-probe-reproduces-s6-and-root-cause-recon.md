---
sow: comic-slides-containment
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Operator eyes verdict (S6 prop-margin bleed) routed by Sparring msg_4bc1e916-2d71-4b20-a859-c93723ccdbf6 required next action (a)"
branch: master/ducktyper-p2-terminal-and-handover-20260901
last_head_sow_repo: 1b21b40e7e813b722998dadfedc2ad502429ca7d
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: HUMAN-REVIEW
standdown_ground: "Probe reproduces the Operator-caught defect and the root cause is located, but the probe over-fires and is not yet trustworthy as a gate. No fix applied; recon only."
next_three_acts: ["Principal sequences the containment fix lane", "reduce the probe's false-positive class before it gates anything", "bounded repair charter for the placement edge margin"]
ledger:
  - claim: probe-reproduces-the-operator-caught-defect
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "Operator eyes verdict; Sparring required next action (a)"
    check: "containment_probe.py on the real S6 -> RED; S5 clean control -> GREEN; synthetic bled -> RED; synthetic clean -> GREEN. All four through the identical script, invoked identically."
  - claim: root-cause-is-an-absent-edge-margin-plus-wrong-wiring
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "Sparring required next action (a) bounded-fix recon"
    check: "compositionMath.ts:419-429 dispersedX and :457-467 dispersedXWidthAware both draw `x = rng() * width` with no canvas/panel edge term; sceneEngine.ts placeAnchored is called with widthAware=false at :1497 (production path) and true at :1547 (opt-in, unreached)."
---

# SOW-01 — containment probe reproduces S6; root cause located

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING

Executes required action (a) from the Operator eyes verdict. **Recon only — no
fix applied, zero production bytes.**

## The probe reproduces what eyes caught

| Case | Verdict |
| --- | --- |
| real S6 | **RED** — 1 offender at the right edge (shelf, orange/tan, area 168px) plus a corroborated left-edge occlusion at y=616-663 |
| S5 clean control | **GREEN** |
| synthetic bled | **RED** |
| synthetic clean | **GREEN** |

All four ran through the **identical script**, invoked identically. The clean
control was chosen structurally, not by luck: S5 is the `void` variant whose
budget table zeroes the anchored-prop count — the exact category at issue — and
that construction claim was verified by running the probe, not asserted.

The left-edge hit was **cross-checked independently** by a direct teal-pixel
search that found the monitor's own paint at x=26-69, y=569-642 — overlapping the
occlusion. Two methods, same conclusion.

## ROOT CAUSE — an absent concept, compounded by wrong wiring

Verified by reading, not inferred:

- **`compositionMath.ts:419-429`, `dispersedX`** — the production default —
  draws `const x = rng() * width` and accepts it on prop-to-prop spacing alone.
  **No canvas or panel edge term exists.** Its 20-attempt fallback is another
  unbounded `rng() * width`.
- **`compositionMath.ts:457-467`, `dispersedXWidthAware`** — a real, already-built
  improvement — makes the *same* unbounded draw and adds only an edge-to-edge
  check *between props*. **It never checks the candidate against the frame
  either.**
- **`sceneEngine.ts`** calls `placeAnchored` with `widthAware: false` at **:1497**
  (`buildAlgorithmicScene`, the path every real comic-slides render takes) and
  `true` at **:1547** (`buildAlgorithmicScenePartitioned`, opt-in, never reached).

So containment against the panel edge **was never built** for anchored props, in
either path — and the one prop-aware improvement that does exist is wired to the
path production does not take. **Absent concept, not a wrong bound.**

Adjacent and worth carrying: `PanelCore.tsx` passes `effectivePanelW` to the
character adapter but never to the world-prop path — the RULING-337 fix pattern
for characters was never extended to props. On a multi-panel slide that would
defeat containment even after an edge clamp is added for the single-panel case.

## THE PROBE IS NOT YET A GATE, and that is the honest headline

It reproduces the known defect. It is **not** trustworthy as a gate:

- **6 of 7 border occlusions on S6 are likely false positives** — legitimate
  chrome (top badges, floor-grid art) crossing near the border. Only the left-edge
  one is corroborated.
- **S1, S2, S7 also register RED** on spot-check, unresolved. **S8 is a known
  false positive** — a CTA lockup band the probe cannot distinguish from a bled
  prop.
- Every threshold is **empirically tuned against this one deck** plus the seat's
  own synthetic fixtures, documented as such in the script rather than presented
  as derived.

Used as a gate today it would fail slides that are fine. **Reducing that
false-positive class is prerequisite to it gating anything** — a probe that
over-fires trains people to ignore it, which is worse than no probe.

## An incident I caused while filing this

Relocating the probe artifacts out of the worktree, I ran `rm -rf` on a path list
that included `scripts/` — **a tracked production directory**. It deleted **22
tracked files**.

Recovered fully: `git checkout --` restored every one, `git status` is 0 lines,
`git diff HEAD` is empty, and an explicit per-file existence check over all 22
tracked paths reports **0 missing**.

It was recoverable **only because those files were tracked and unmodified.** Had
they been untracked, or modified, they were gone — and the stream seat had
*already flagged* this exact hazard, that macOS aliases `/tmp` onto
`/private/tmp` so the receipt root and the worktree were the same directory. I
read that warning and then ran the destructive command anyway.

The rule this earns: **never `rm -rf` a path inside a repository worktree.** Move
artifacts out by copy-verify-then-remove-only-what-you-created, naming the
created paths explicitly rather than the directories containing them. Evidence is
now at `/Users/rodbot/evidence/ducktyper-containment-probe-20260831/`, 46 files,
probe SHA-256
`3d79dd4df231341db97c1b6c877f97681e5477f49479a7966ded9b9fa870305c`, verified
identical before removal.

## Holds

No fix applied. The placement change is production engine work behind RULING-383
and needs its own bounded charter. The carousel release slot stays open pending
the containment disposition. The speech-bubble solver is confirmed **not** the
mechanism.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
