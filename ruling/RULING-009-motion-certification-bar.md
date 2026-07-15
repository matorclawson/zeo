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
landing_commit:                  # filled by the follow-up ack commit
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
