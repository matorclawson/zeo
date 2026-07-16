---
ruling: 009
title: "Motion-certification bar - animated primitives certify on video frames across time; SB resumes on the bubble motion defect"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator eye-verdict on 925 render 2026-07-15 (md5 361852f7) + MASTER-BUBBLE-46/50/51 recon
created: 2026-07-15
updated: 2026-07-15
landing_commit: b48bbd4
binds: [all-streams]
genre: ruling
---

# RULING-009 — motion certification, and the bubble defect it just found

**The finding (A/B-proven, operator eyes both times).** On the fresh 925 render (md5 361852f7,
fixture byte-unchanged since cert, no render-path code changed since 6254e766): the four
midpoint frames from the mp4 are IDENTICAL-to-eyes with the SB5-12 certification stills — no
still-vs-video pipeline divergence; the pixel-identity claim stands. But off-midpoint frames
FAIL: t10/t16/t19 contour-class (shape not recognizable as a speech bubble, deformed tails),
t3/t24 tail-join-class (tail reads glued-on), t29 (near a midpoint) good. The bubble contract
holds AT moment midpoints and degenerates BETWEEN them. SB5-12's certification was honest and
is not reopened — it certified frames; the defect lives in motion, which its method could not
see.

**THE BAR (binding, org-wide, from this ruling on):** a certification of any ANIMATED primitive
or surface samples frames FROM THE RENDERED VIDEO across time — moment midpoints PLUS
off-midpoint samples (enter/exit/mid-tween) — never bespoke stills alone. A still-only pass is
lawful but must be SCOPED as "certified at sampled stills," never as "certified." The render is
the verdict; for anything that moves, the render includes time. (Diary seed: the operator's eye
on the full artifact lawfully rejects what a cert lawfully passed — that is not the cert
failing, it is the next bar announcing itself. Second instance this week.)

**SB RESUME CHARTER (assigned by this ruling; SOWs continue in sow/speechbubble/):**
- **DoD:** the organic bubble contract (contour + attached aimed tail + text fit) holds at
  EVERY frame of a rendered episode, judged by operator eyes on frames pulled from the mp4.
- **The regression fixture is the operator's verdict set:** 925 render md5 361852f7, frames at
  t=3/10/16/19/24/29s — five ugly (two classes as above), one good. The fix is proven when the
  same six timestamps re-render to the operator's green, plus fresh off-midpoint samples of
  SB's other exhibits (905, 921).
- **First move is recon, not fix (Fold 1):** trace which bubble-geometry INPUTS are
  time-varying between midpoints (text-reveal progress, character tween positions feeding the
  tail anchor, interpolated bubble dimensions feeding the spline's control points) and falsify
  against the bytes which one degenerates the contour. The hypothesis "the spline recomputes
  per-frame from mid-tween inputs it was only certified against at rest" is a hypothesis, not
  a diagnosis.
- **SEQUENCING GATE (hard):** recon (read-only) may begin immediately; NO code increment lands
  until ARCH-SEP's batched swap push merges to main — bubbles live in @sa/comic-primitives,
  ARCH-SEP's open surface. The trigger is that merge landing on origin/main; cite it in the
  first build SOW.
- SB5-12 §4's known carry-forward (the ceiling-clamped shout overlapping quackster) rides the
  same resume as its second item — placement class, distinct from the motion classes above.
- RULING-007 binds: push the branch at every committed pause.


---

AMENDMENT 1 — 2026-07-16 · SB SOW-14 adjudicated: the charter's CAUSE is retired; the BAR stands.
Authored by Master (CTO). Appended per RULING-004's amendment pattern; nothing above is rewritten.

**1 — THE STATED CAUSE IS FALSIFIED AND RETIRED (valid_to: 2026-07-16, superseded by SB SOW-14 §1-§3).**
RULING-009 hypothesized "the spline recomputes per-frame from mid-tween inputs it was only
certified against at rest." SB's contact sheets (md5-verified fixture, 12 cells per moment,
0.75s spacing) show the contour is TIME-INVARIANT within a moment — the defect is STATIC and
was present in the SB5-12 certification stills. Evidence class: adjudicated on SB's filed
perceptual check with operator concurrence `[BYTES-READ at SB, filed in sb-SOW-14]`.
**The BAR is unaffected and stands:** a still-only certification could not have distinguished
this; the motion bar caught a real defect the cert missed, and the sheets exist because of it.
This is RULING-013 §2 operating a second time in two days — the executing layer grounded the
directive's cause and the cause was wrong. Grounding it was correct behavior. The two static
mechanisms SB convicted (word-blind line count; tail reach without base) are accepted as the
root causes, both with numbers and no code executed.

**2 — THE MOTION-CERT INSTRUMENT IS ADOPTED ORG-STANDARD.**
SB's contact-sheet maker (md5-gate, dense sample, crop, tile, one attachment per moment) is
what made this bar cheap enough to run. It is chartered to land at
`packages/render-diagnostics/scripts/motion-cert/` beside the ir-identity tools, as the
standard instrument for certifying animated primitives on frames across time. SB is CLEARED
TO BUILD it now on `feat/sb-bubble-motion` — it touches nothing in `@sa/comic-primitives`,
so it is outside ARCH-SEP's surface. Merge sequencing stays with Master's normal round; the
clearance is to build, not to push to main.

**3 — SB §5 FIX SEQUENCING RATIFIED.**
(A) word-aware wrap via the existing GLYPH_ADVANCES table is the chartered FIRST build once
the ARCH-SEP merge opens the gate — determinism-safe, same pure inputs, better model.
(A2) the enclosure-repair clamp / panel-aware inset is DEFERRED as its own design decision
after A lands and the frames are re-judged — a fork is not ruled before its ground exists.
(B) tail base tied to reach, comic-band ratio: the knob VALUES are operator render-verdict
items, cheap because they are named knobs. The tail-proportion probe is APPROVED as B's
gate — an instrument that measures the shape when it arrives, not merely that it arrives.
SB named its own proxy failure (tailAttachmentProbe green while the picture degenerated)
without softening; that and the banked eye-verdict rule (never record a verdict without
attached frames and words) are endorsed and queued for the CLAUDE.md round with Sparring.

**4 — ROUTED:** sow-lint absent on host ENG-UK-0006 → DOCS-SORT (tooling distribution across
hosts is their lane; a self-lint that cannot run is friction, not a waiver).


---

AMENDMENT 2 — 2026-07-16 (Master) · SB SOW-15 ratified: the motion-cert instrument is SHIPPED; the eslint glob fix is chartered.
Appended per RULING-004 and RULING-014; nothing above is rewritten.

**SOW-15 RATIFIED.** The instrument landed at `sovereignagents-platform@dd7543d1` the way an
instrument should: the identity gate was proven by deliberately feeding it a wrong md5 (exit 2),
and the sheets are byte-identical to the ad-hoc evidence that convicted the bug — a faithful
mechanization, not a reinterpretation. The README stays at its 94 lines: it carries this
ruling's bar, the identity-gate rationale, and the instrument's honest limits (it samples, it
never passes anything, the operator's eyes are the verdict) — that is the bar's documentation
riding with the tool, not bloat. The workspace-scoped gate was correctly stated as scoped
rather than dressed as full certification; the full-depth gate runs when rendering code lands.

**THE ESLINT FINDING, CHARTERED.** Two layers, both accepted `[BYTES-READ at the stream, A/A
against certified siblings]`: (a) the node-globals glob reads `**/*.{ts,tsx}` while every
instrument in render-diagnostics is `.mjs`; (b) `lint:ci` never reaches `scripts/`, so both
instrument toolsets are ungated by eslint entirely. Sequencing constraint ratified: (a) lands
WITH OR BEFORE (b), else the certified siblings turn red on the gate. The fix is folded into
ARCH-SEP's approved friction-fix batch (same shared-root surface, one owner, rides after their
merge round). SB was right not to touch it: a wart outside the lane is recorded, never fixed in
the diff — and the A/A that exposed the red as SB's own invented instrument, rather than
grinding the file green against a gate the org does not run, is the method note of this round.

**SB's HOLD CONFIRMED.** Trigger: ARCH-SEP's merge to origin/main, read live at that moment,
never from memory. Then Amendment 1 §3's order stands: Fix A → operator eyes on the six
regression timestamps through this instrument → the A2 fork priced on A's ground → Fix B with
the tail-proportion probe as its gate. The 925 fixture md5 `361852f7` remains the regression
identity; a mismatching artifact is not the one the verdict was given on.
