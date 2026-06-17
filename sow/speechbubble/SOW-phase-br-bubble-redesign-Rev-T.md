# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev T · PRE-(A) GATES PASSED · (A) DESIGN FORKS ESCALATED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev S (immutable).
**Status:** Both pre-(A) gates PASSED on the operator's run (§1): the standing enclosure gate is green on all
five fixtures, and the height-estimate validation reports +0px on all five — so the tail-attach corner is now
measured-accurate in BOTH axes, satisfying master's pre-(A) condition. (A) MAY build. But the recon master
specified (reading the committed tail + spline emission) revealed (A) is a real GEOMETRY build with three
design forks that touch (A)'s acceptance and the §0.1 determinism contract (§2). Per the escalation protocol —
(A)'s acceptance is master's to own — FX escalates these three forks with a recommended disposition rather
than picking unilaterally (§3). (A) builds the moment master rules the forks.

---

## 0. LINEAGE (carried; appended)

… → R ((Z) verified) → S ((Z) ratified; standing gates; pre-(A) second-axis added) →
**T (both pre-(A) gates PASSED; (A) is a geometry build; three design forks escalated)**. Rev D–S immutable.

**Committed:** BR-01 (Z) `f53d732b` + fix-1. **Harness:** `phase-br-organic-render-harness-15` (the two
standing gates, both now confirmed green on a real run). **Next:** master rules §3; FX builds (A).

---

## 1. PRE-(A) GATES — BOTH PASSED (the measured confirmation master required)

`phase-br-organic-render-harness-15` on the operator's machine:

- **ENCLOSURE GATE: ✓** all five fixtures' splines contain their text (margins 26-55px each side — the
  consistent organic margin). No letterbox/collapse. The committed standing instrument works on its first
  real run.
- **HEIGHT-ESTIMATE GATE: ✓** `estimateBoxHeight` vs measured content-box height = **+0px on all five**
  fixtures. The y-axis is now proven to the same < 2.5px bar the x-axis (glyph table) already held. **The
  tail-attach corner is measured-accurate in both axes** — master's pre-(A) condition is satisfied.

The gates also SURFACED the exact thing (A) must fix (the gate earning its keep): the tail-attach corner
report shows `tail↔divBottom gap = −3px` constant across all fixtures — the committed `SEAM=3`. The tail is
positioned by a FIXED CSS offset (`bottom: −TAIL_H+3`) with a seam-cover polygon that assumes a STRAIGHT
bottom edge; the organic spline's bottom edge is WAVY, so the seam-cover cannot reliably hide a curved
border. That −3px constant is the two-independent-computations seam (A) exists to eliminate — a number a
human glance would never catch, now visible by measurement.

---

## 2. THE RECON FINDING — (A) is a geometry build, not a SpeechBubble tweak

Reading the committed code (master's specified recon) shows the current architecture concretely:

- The organic branch renders `OrganicBubbleBody` (the CLOSED wavy spline, `boxOrganicPath` `closed: true`)
  AND the SAME CSS-positioned tail `<svg>` — a triangle glued on by CSS `bottom: −TAIL_H+3` with a `SEAM=3`
  seam-cover polygon. So today's organic bubble is a closed spline with a triangle pasted over its border.
- `boxOrganicPath` emits points by angle (`angle = 2πi/(n−1)`, angle 0 = +x edge, CCW); the BOTTOM edge
  (SVG +y down) is the arc near angle π/2, around index i ≈ (n−1)/4.
- The tail-attach x lives in `SpeechBubble` (`anchorOffset` = `tailAnchorX` clamped to
  `[CORNER_INSET=18, w−TAIL_W−CORNER_INSET]`). The committed comment ALREADY states (A)'s rationale: "a tail
  base landing in [the curved corner] zone meets a curved border no straight seam-cover can follow." The code
  knows the seam-cover fails on curves — which is why (A) was ruled.

**(A)'s construction (the one-source-used-twice shape):** the tail must become part of the spline `d`. At the
bottom-edge arc, the path DETOURS — walks the bottom edge, and at the tail-attach interval `[xL, xR]` goes
out to the tail tip and back, then resumes the edge. The two tail-side endpoints `(xL, boxH)` and
`(xR, boxH)` are the SHARED coordinates: the body edge ends/resumes at them AND the tail springs from them —
one emission, two uses, no seam-cover (no border to hide once it's one contour). Inject the detour AFTER the
enclosure-repair loop (so it isn't scaled by the 1.06 expansion); the tail points are not corners, so the
`inPoly` corner test and the enclosure proof are unaffected. This is verified-feasible in-container.

---

## 3. THREE DESIGN FORKS — escalated to master (FX will not pick; (A)'s acceptance is master's)

The recon surfaced three choices that change what "(A) proven by construction" covers and touch the §0.1
determinism contract. FX escalates with a recommendation, decision to master.

**FORK 1 — scope: down tail first, or all directions at once?** The committed tail is not a fixed triangle —
it has a full directional + aiming system: `tailDirection` (down-left/right, up-left/right), side tails,
`tailAnchorX/Y` (the "-tail-aim" feature sliding the base toward a speaker's head). (A)-by-detour handles the
DOWN tail cleanly. Unifying ALL directions into `boxOrganicPath` replicates that whole aiming system inside
the geometry — a much larger cut. **FX recommendation: scope (A) to the DOWN tail first** (the default, the
one in every fixture and every continuity-sweep case), with side/up tails as ruled follow-ons — because the
continuity PROOF is cleanest to establish on one direction and the down tail is what the < 2.5px bar was set
against. **Master's call:** does (A)'s acceptance require all directions in one cut, or is down-first
acceptable with the others as named follow-ons? (The "1600-case sweep including off-center both-axes extremes"
may imply the full aiming range — if so, (A) is the larger cut.)

**FORK 2 — the determinism surface: does the tail-attach x enter the seed?** For "one source used twice," the
tail-attach x must move INTO the geometry (`boxOrganicPath` receives it, emits the detour). But `tailAnchorX`
is a RUNTIME prop (speaker head position) — so the spline `d` would now depend on `tailAnchorX`. That changes
the determinism contract: today same (text, maxWidth) → same `d`; after (A), same (text, maxWidth) but
different tail-aim → DIFFERENT `d`. **FX recommendation: yes, the tail-attach x must enter the seed key**
(the seed becomes `(normalizeBubbleText(text), maxWidth, tailAttachX)`), because the `d` genuinely depends on
it and §0.1 requires the seed to hash everything the path depends on — a `d` that varies by an input NOT in
the seed is a determinism hole. This is a real §0.1 surface change and master owns §0.1. **Master's call:**
confirm the tail-attach x joins the seed key (and whether the existing golden "same text, different maxWidth
→ different spline" gets a sibling "same text, different tailAttachX → different spline").

**FORK 3 — the conditional tail (organic vs rect).** (A) removes the seam-cover and the separate tail svg FOR
THE ORGANIC body only. The rounded-rect (non-organic) body keeps its current CSS tail + seam-cover (it works
on a straight edge). So the tail rendering becomes conditional: organic → detour in `d`; rect → current svg.
**FX recommendation: yes, branch it** — (A) touches only the organic path, the rect path is byte-identical to
committed (the flag-OFF byte-identity discipline, Rev L §2). **Master's call:** confirm (A) is organic-only
and the rect tail is untouched.

---

## 4. THE BUILD, ONCE RULED (unchanged acceptance, restated)

When master rules §3, (A) builds as: a single tail-attach coordinate emitted by `boxOrganicPath` (entering
the seed per Fork 2), consumed by the unified `d` for both the body edge and the tail sides — one source used
twice, NOT two values reconciled. The structural test (master Rev S §5): ONE computation both consumers read;
if FX finds two computations verified to coincide, that is continuity-by-alignment and must be refactored to a
single source before it counts. Proven by construction across the 1600-case continuity sweep (the directions
in scope per Fork 1, including off-center both-axes extremes), under the < 2.5px tail-attach continuity bar.
Flag-OFF / rect path byte-identical (Fork 3). Real tsc + eslint + the goldens (the determinism goldens get
the Fork-2 sibling) before ship; the harness re-run confirms enclosure still green AND the tail now joins as
one contour (no −3px seam gap).

---

## 5. Build order — current

✅ BR-T → ✅ BR-01 (Z) committed + verified + ratified → **[pre-(A) gates PASSED]** →
**BR-02 (A) — tail↔spline single-contour join — ESCALATED (§3 forks); builds when master rules** → BR-04 →
BR-03 → BR-05.

---

**For master, in one line:** both pre-(A) gates passed (enclosure green; height-estimate +0px all five → the
tail-attach corner is proven in both axes), and the recon shows (A) is a real geometry build (the tail
detours into the spline `d`, the two bottom-edge endpoints the shared one-source coordinate) — but it raises
three forks FX won't decide unilaterally because they touch (A)'s acceptance and §0.1: (1) down-tail-first vs
all-directions scope, (2) the tail-attach x must enter the seed key (a §0.1 determinism-surface change), (3)
(A) is organic-only with the rect tail untouched; FX recommends down-first + x-in-seed + organic-only, and
builds the moment master rules.
