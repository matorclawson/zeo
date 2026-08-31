---
sow: comic-slides-release
n: 5
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Packet B, released by Sparring DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8 with failing-control probes"
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: fdd94391a9e2c568d44aa2cf918c6e69d2acb7c1
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "Defect reproduced and one scale-only correction made; probes go to Sparring before Operator eyes. The correction is uncommitted by design and the perceptual verdict is not mine."
next_three_acts: ["Sparring reviews the mechanical and phone-scale probes", "Operator eyes on the corrected deck only after Sparring", "dispose the uncommitted correction and the pre-existing thumbnail-identifier bug"]
supersedes: 4
ledger:
  - claim: phone-scale-defect-reproduced-on-current-main
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Packet B reproduce-or-close gate"
    check: "phone-scale probe on pre-correction root 20260831211245 S9: 44px native ink -> 14.67 CSS px at the 360px worst-case viewport, RED against the 24px floor. Reproduced AFTER an earlier partial fix (0cb96f3c) was already on main."
  - claim: probe-proven-capable-of-both-verdicts
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring failing-control requirement"
    check: "synthetic 10px mark -> RED (3.33 CSS px); synthetic 200px mark -> PASS (66.67 CSS px); both through the identical probe() code path as the real artifact."
  - claim: correction-is-scale-only-and-isolated
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Packet B at-most-one-scale-only-correction bound"
    check: "SHA-256 of slides S0 through S8 byte-identical between the pre- and post-correction artifact roots; only S9 differs. Typecheck clean, exit 0."
---

# SOW-05 — Packet B: phone-scale mark reproduced, one scale-only correction

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

Packet B, released parallel to the D5-P1 review. Supersedes SOW-04, which rested
at `PROGRESS` — a working status left as a chain tail, which the terminal-state
rule forbids. This filing closes that tail.

**No perceptual acceptance is claimed.** Probes go to Sparring first; Operator
eyes come after, and only they can settle "unmistakably legible".

## The gate was reproduce-or-close, and it reproduced

Reconstructed entirely from current main. The old worktree named by SOW-04 is
gone, and it was **not** chased — must-not invariant 2 forbids resuming a
diverged branch without current-main reproduction.

Current main already carried a **partial** prior fix (`0cb96f3c`, an ancestor of
HEAD, taking the sponsor logo from `fontSize * 1.4` to `fontSize * 3`). Rather
than assume that sufficed, a mechanical probe measured it: the real S9 Rasa mark
rendered **44px native ink → 14.67 CSS px** at the worst-case 360px viewport,
**RED** against a 24px floor. **The defect reproduces after the earlier fix.**
Had the packet stopped at "a fix already landed", it would have closed a live
defect as absent.

## The probe can fail, and was shown to

| Run | Native ink | Worst-case display | Verdict |
| --- | --- | --- | --- |
| synthetic undersized control | 10px | 3.33 CSS px | **RED** |
| synthetic legible control | 200px | 66.67 CSS px | **PASS** |
| real artifact, pre-correction | 44px | 14.67 CSS px | **RED** |
| real artifact, post-correction | 87px | 29.00 CSS px | **PASS**, +21% over floor |

Both controls run through the **identical** `probe()` path as the real artifact,
so the passing control is not a separately-coded tautology and the failing one
proves the instrument can go red. That was Sparring's condition: a probe that
cannot flag a synthetic too-small mark is not a probe.

## One correction, scale only

`packages/comic-primitives/src/OutroSlide.tsx`, `TechPartnerCard`:
`height: fontSize * 3` → `fontSize * 6`. One line, shared by all three carousel
layouts, so the fix is uniform rather than duplicated per format. No colour,
padding, border, layout or position change.

**Isolation proved mechanically, not asserted:** SHA-256 of slides S0-S8 are
**byte-identical** between the pre- and post-correction artifact roots; only S9
differs. Typecheck clean.

Delivery candidate: `…/975-rasa-local-global-tools/20260831211728/` — ten slides,
thumbnail, PDF, manifest, contact sheet, each hash-bound in the seat's report.
The pre-correction root `20260831211245` is **left intact as reproduction
evidence**; nothing was overwritten (must-not invariant 9).

## FINDING — the correction sits in the D5 evidence worktree

The scale correction is uncommitted in
`/private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831`,
which is **also the D5 evidence ground**. `git status --porcelain` there is no
longer empty — it shows exactly one modified file.

Every value D5's receipts actually bind is **unchanged**, verified rather than
assumed: HEAD `5bf36ac204880237426de6ecf52be8637cb9df60`, `package.json`
`a83f9ef1…`, `package-lock.json` `45df37ec…`, browser binary `b469d05c…`. The
`.env` the packet needed is a gitignored symlink and never entered `git status`.

But D5's receipts assert an **empty** tree, so a re-verification of SOW-47 or
SOW-48 run right now would find one dirty line and could read it as
contamination. It is not — it is Packet B's authorized correction — and this
paragraph exists so nobody has to guess.

**Structural fix proposed, not taken unilaterally:** give Packet B its own
worktree so the content lane and the evidence lane stop sharing ground. Two lanes
in one tree is how an authorized change in one becomes an apparent contamination
of the other.

## FINDING — a pre-existing thumbnail identifier mismatch

The render make-target exits **3** on both the pre- and post-correction runs,
identically, after all real artifacts are written. Reported cause: the baked-cover
assertion expects `${protocol.id}_thumbnail.png` while the generator writes
`${protocol.slug}_thumbnail.png` — I confirmed the writer side directly
(`packages/covers/src/protocolCarousel/render.ts:781` uses `protocol.slug`) and
carry the asserter side as the seat reported it, since my own grep of
`baked-cover.mjs` did not surface the string.

Pre-existing, reproducible on both runs, independent of this packet's change, and
**not fixed** — it is engine code and outside Packet B's bounds. Recorded for
disposition.

## Provisioning note

The worktree had no `.env`, blocking the render. Per RULING-261 the seat
**symlinked** rather than copied from the canonical root, then ran
`make link-fonts link-media content-gen build-brand`. `make prisma-generate` does
not exist in this repo's live Makefile — CLAUDE.md §10's ritual line is stale
here, and the repo wins.

## Holds

Episode 004, Fixture 994, production baseline, checkpoint B, D5-P2/P3, placement
changes, held-PR advancement and perceptual acceptance all remain prohibited.
RULING-383 remains the first production gate.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
