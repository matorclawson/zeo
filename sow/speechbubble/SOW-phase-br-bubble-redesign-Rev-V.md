# SOW — Phase BR: Speech-Bubble Redesign — Rev V · ESCALATION: (A) RENDER REGRESSED + BR SCOPE EXPANSION (3 bubble types)

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev U (immutable).
**Status:** ESCALATION to master, two coupled items. (1) BR-02 (A) down-tail is BUILT and every
non-render check is green (tsc, eslint, 21/21 vitest incl. the Fork-2 + no-tail goldens, enclosure gate,
height gate) — but the RENDER is aesthetically WORSE than the stitched-triangle it replaced (§1): the tail
reads as a detached pinched triangle, the spline body is lumpy, and a newly-diagnosed boxShadow stub shows.
The structural test passed (one contour, −3px seam gone) while the aesthetic verdict failed — the
verification-layers-can-all-pass-while-the-render-is-wrong trap, one level up again. (2) The operator wants a
BR SCOPE EXPANSION (§2): THREE bubble types mapped to existing dialogue semantics (rounded-rect = speech;
spiky-spline = shout/alarm; smoothed-cloud = thought) + variable-length tails + a tailless shout variant.
This redefines BR's surface, so per the escalation protocol FX escalates for a scope + acceptance ruling
BEFORE building (operator explicitly chose "escalate scope first"). FX has NOT built the expansion.

---

## 0. LINEAGE (carried; appended)

… → T (forks escalated) → U (forks ruled; height genuine; (A) cleared) →
**V ((A) built but render-regressed + boxShadow bug; BR scope-expansion to 3 bubble types escalated)**.
Rev D–U immutable. **Built + applied (NOT committed):** `phase-br-organic-body-tailjoin-1` (the (A)
down-tail). **Its disposition pends this ruling** — it may need rework, not commit.

---

## 1. (A) AS-BUILT — every check green, the RENDER regressed (the trap, one level up)

`phase-br-organic-body-tailjoin-1` applied on the operator's machine. ALL non-render checks pass:
tsc clean; eslint clean (3 style warnings only — cognitive-complexity 21>15 on boxOrganicPath, duplicate
string literals in the test — no errors); **vitest 21/21** including the two new (A) goldens (Fork-2:
different clamped tailAttachX → different spline; no-tail: byte-identical to the (Z) closed loop); the
ENCLOSURE gate green (all five enclose); the HEIGHT gate +0px. The −3px seam IS gone (the corner report now
shows `tailTopY=null` because the separate CSS tail svg is correctly suppressed — the contour is single).

**But the render is WORSE than what it replaced.** On the operator's stills: the down-tail reads as a
DETACHED, pinched triangle sitting below a notch in the bubble (not one flowing contour to the eye), the
spline BODY has become lumpy/jagged, and a GRAY HORIZONTAL STUB shows beside the tail. The operator's verdict
(the only one that counts): "extremely weird… looked better before when the tail was a stitched triangle than
now where it looks like a small child drew it very shoddy."

This is the program's core doctrine (Rev R/S §3) at the NEXT level: the STRUCTURAL test (one source, no
measurable seam) passed, the unit goldens passed, the geometry gates passed — and the AESTHETIC render
failed. A green check at every layer sat atop a render the eye rejects. The structural correctness of (A) is
real (the seam is genuinely gone); its aesthetic execution is bad. These are SEPARABLE: the one-source detour
is the right architecture; the handle placement / tail shape / body smoothness is the wrong execution.

**Two concrete defects diagnosed (measured, not guessed):**
- **The pinched/detached tail:** the detour dips inward-and-down, cutting the bubble edge UP between the tail
  sides, so the tail reads as a separate triangle under a notch rather than a smooth exit. The handle factors
  (the 0.18 colinear pulls) and the in-place anchor REPLACEMENT (which deletes bottom-edge wave points the
  body needed) produce the lumpiness. Fixable in the detour math — but see §2, the aesthetic target itself is
  changing (spiky for shout, smooth for thought, clean for the down-tail speech case).
- **The gray stub (NEW bug):** the bubble DIV carries `boxShadow: 3px 4px 0 rgba(0,0,0,0.14)` (the hard
  paper-cutout shadow). On the rect bubble the shadow sits under the rounded rect. On the ORGANIC bubble the
  spline is `position:absolute` and carries NO shadow, so the div's own bottom edge shadow peeks out
  below/right of the spline — the gray bar. The organic spline must carry the shadow itself (an SVG
  drop-shadow on the path) and the div's boxShadow must be suppressed when organic. This is an
  organic-spline-vs-committed-shadow interaction bug, independent of the tail.

---

## 2. THE SCOPE EXPANSION — three bubble types + variable tails (operator request; master's to rule)

The operator, with the Judge Dredd reference (spiky shout balloons "YAAAH!"/"WUMP!", tails of varying length
to reach speakers without colliding) and the committed comic protocol (dialogue `type` already carries
"speech" / "shout" / "thought" / "narrator" / "caption" / "whisper"), wants BR to deliver THREE broad bubble
shapes mapped to dialogue semantics. This is a redefinition of BR's surface — currently BR is "make the
organic spline body + join its tail." The expansion is:

**TYPE 1 — SPEECH (rounded rect, committed):** normal speech. Already shipped, works, the OFF render. The
clean rounded-rect with the stitched triangle tail. UNCHANGED.

**TYPE 2 — SHOUT / ALARM (spiky spline):** raised voice, alarm, alert. The organic-spline bubble, but the
operator's visual target is **JAGGED/SPIKY edges like Dredd's "YAAAH!"/"WUMP!"** (sharp zigzag), NOT the
current soft wavy-organic look. The data model ALREADY has `type: "shout"` (committed comic protocol). Per the
operator, shout can render **WITHOUT a tail** (a freestanding alert/alarm balloon). So: a spiky spline, tail
OPTIONAL.

**TYPE 3 — THOUGHT (smoothed cloud):** thoughts, reflection. A SMOOTHED spline that reads as a CLOUD (bumpy
but soft, not spiky), with **stacked ovals instead of a triangle tail** (the classic thought-bubble trail).
The data model ALREADY has `type: "thought"`, and SpeechBubble ALREADY has a ThoughtBubble component (seen in
recon, lines 387+, with its own dot-trail tail) — so this may be partly built; the ask is to give it the
smoothed-cloud spline body.

**CROSS-CUTTING — VARIABLE-LENGTH TAILS:** the Dredd reference shows tails of different lengths so the bubble
reaches its speaker without colliding with panel elements. Currently TAIL_H is a fixed 46. The ask is a
variable tail length (and the existing `tailAnchorX/Y` "-tail-aim" already aims the base; length is the new
axis).

**Mapping to the current (A) work:** the down-tail single-contour detour (A) just built is the TYPE-2 tail
join (and TYPE-1 keeps the CSS triangle). The aesthetic of the detour (spiky vs smooth) now depends on which
TYPE — so the (A) tail shape can't be finalized until the type's edge style is ruled. This is why the
render-regression (§1) and the scope (§2) are coupled: "fix the ugly spline" and "what should the spline LOOK
like per type" are the same question.

---

## 3. WHAT FX NEEDS RULED (the escalation asks)

1. **Scope shape:** is BR redefined to deliver the three bubble TYPES (speech/shout/thought) mapped to the
   dialogue `type` field, with variable tails — as ONE expanded phase, or as a sequence of sub-cuts? FX
   recommendation: a sequence, anti-big-bang — (V-a) fix the (A) down-tail aesthetic + the boxShadow stub on
   the EXISTING spline first (get ONE clean spline bubble), then (V-b) spiky-edge variant for shout + tailless
   option, (V-c) variable tail length, (V-d) smoothed-cloud thought body + stacked-oval tail. Each its own
   cut, each render-verified, before the next.

2. **The (A) tail-join's disposition:** does `phase-br-organic-body-tailjoin-1` get REWORKED in place (fix the
   handles + the body-point deletion + the shadow) and re-rendered before commit — or REVERTED (un-applied)
   while the type system is designed, then rebuilt as part of (V-b)? FX recommendation: REWORK the aesthetic
   (the one-source architecture is correct and worth keeping — the seam is genuinely gone), do NOT commit
   until the render is clean, and treat the spiky/smooth edge-style as the type-driven parameter.

3. **The edge-style mechanism:** spiky (shout) vs wavy/smooth (speech) vs cloud (thought) are three edge
   treatments of the SAME box-organic spline. FX recommendation: one `boxOrganicPath` with an `edgeStyle`
   parameter ("smooth" | "spiky" | "cloud") driving the jitter/handle math, so the three types share the
   enclosure proof + the seed discipline + the tail-join, differing only in edge treatment. Master: confirm
   one parameterized path vs three separate functions.

4. **Determinism surface (§0.1):** the bubble TYPE and edgeStyle and tail length all change the `d` — so they
   must ALL enter the seed (same rule as Fork 2: a `d` varying by an unseeded input is a determinism hole).
   FX recommendation: the seed key extends to (normalizeBubbleText(text), maxWidth, edgeStyle, tailAttachX,
   tailLength). Master: confirm, since §0.1 is master's.

5. **The data mapping:** dialogue `type: "shout"` → spiky spline; `type: "thought"` → cloud; `type: "speech"`
   → rounded rect (or wavy spline?). FX needs the type→shape map ruled: specifically, does PLAIN "speech" stay
   the rounded rect (organic only for shout/thought), or is there a wavy-organic speech too? The operator's
   framing ("classic rounded for regular speech, splines to raise voice/alarm, smoothed cloud for thoughts")
   suggests: speech=rect, shout=spiky-spline, thought=cloud. FX recommendation: adopt that exact map. Master:
   confirm.

---

## 4. Build order — proposed (pending master's §3 ruling)

✅ BR-01 (Z) → ⚠️ BR-02 (A) down-tail BUILT but render-regressed (rework pending) →
**[ESCALATED: BR bubble-type expansion]** → proposed sequence: (V-a) clean the down-tail spline + fix the
boxShadow stub → (V-b) spiky shout + tailless option → (V-c) variable tail length → (V-d) smoothed-cloud
thought + stacked-oval tail → then the deferred 1600-case continuity sweep on the finalized tail → BR-04/03/05.

---

**For master, in one line:** BR-02 (A)'s down-tail is built and every non-render check is green (tsc, eslint,
21/21 goldens, both gates) but the RENDER regressed — a detached pinched tail + lumpy body + a newly-diagnosed
boxShadow stub (the organic spline doesn't carry the div's hard shadow) — the structural test passed while the
aesthetic verdict failed, the all-layers-green-render-wrong trap one level up; and the operator wants BR
expanded to three bubble TYPES mapped to dialogue semantics (speech=rounded-rect, shout=spiky-spline tail
optional, thought=smoothed-cloud with stacked-oval tail) plus variable-length tails, which redefines BR's
surface — so FX escalates for a scope + acceptance ruling and recommends: sequence it anti-big-bang (fix the
one clean spline first, then spiky-shout, then variable tail, then cloud-thought), rework (not commit) the (A)
tail since its one-source architecture is right but its aesthetic is wrong, one parameterized boxOrganicPath
with an edgeStyle term that joins the seed, and the type→shape map speech=rect/shout=spiky/thought=cloud.
