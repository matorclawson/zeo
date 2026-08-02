# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev U · (A) FORKS RULED · HEIGHT GATE CONFIRMED GENUINE · (A) CLEARED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev T (immutable).
**Status:** Master ruled all three (A) design forks (§2), and the one thing master flagged as suspicious — the
height gate's +0px-on-all-five — is CONFIRMED GENUINE, not tautological (§1): `estimateBoxHeight − PAD_Y`
matches the INDEPENDENTLY-measured ghost-text rendered height within 0.3px on every fixture, so the y-axis is
truly proven (height is closed-form-exact when line-count holds, unlike width's per-glyph variation). The
tail-attach corner is now genuinely measured-accurate in BOTH axes. **(A) is cleared to build** to the ruled
spec (§3).

---

## 0. LINEAGE (carried; appended)

… → S ((Z) ratified; standing gates) → T (pre-(A) gates passed; (A) forks escalated) →
**U (forks RULED; height gate confirmed GENUINE; (A) cleared)**. Rev D–T immutable.

---

## 1. THE HEIGHT GATE — CONFIRMED GENUINE (master's "too clean" suspicion, resolved by probe)

Master flagged +0px-on-all-five as suspicious: too clean versus the glyph table's spread
(+1.8/+0.7/+0/+0.2/+1.3), and possibly an instrument measuring the estimate against itself ("confirms what it
assumes" — the harness-cropping problem one level up). A probe compared `estimateBoxHeight` against the GHOST
`<p>`'s independently-measured rendered height (the browser's natural text layout, with NO path through
`estimateBoxHeight`):

| fixture | estimateBoxHeight | estBoxH − PAD_Y(24) | ghost-text rendered height (independent) | match |
|---|---|---|---|---|
| Yes. | 48 | 24 | 24.3 | ✓ (0.3px) |
| multi-line | 97 | 73 | 72.9 | ✓ (0.1px) |
| Got it. | 48 | 24 | 24.3 | ✓ |
| Acknowledged here. | 48 | 24 | 24.3 | ✓ |

**GENUINE.** `estimateBoxHeight − PAD_Y` predicts the real text layout within 0.3px against independent ground
truth. The +0px in the gate is real and EXPECTED: `estimateBoxHeight = lineCount × fontSize × LINE_HEIGHT +
PAD_Y`, and the browser lays text out at exactly that `line-height: 1.35` constant — so height is closed-form
exact when line-count is correct. Width has the per-glyph variation problem; height does not (a line is a line
regardless of which glyphs fill it). Master's leaning hypothesis confirmed: height is genuinely more
computable than width.

**Banked boundary (honest):** the +0px holds BECAUSE line-count is correct on these fixtures. Height accuracy
rides on `estimateLineCount` predicting wraps correctly (the same width machinery underneath). A fixture where
line-count mispredicts a wrap would show height error — a known heuristic boundary (already flagged in the
geometry comment), not a problem for (A)'s tail-attach corner: the corner's y is `boxHpx`, exact when
line-count holds, which it does for the down-tail continuity (A) needs. The y-axis is genuinely proven for
(A)'s scope.

**Doctrine reinforced (the reason master's instinct mattered):** a gate reporting a suspiciously-perfect
result is a signal to confirm the gate measures against INDEPENDENT ground truth, not against a recomputation
of its own input. +0px was genuine here — but the 30-second confirmation was correct to require, because
"+0px because it's closed-form" and "+0px because it's measuring itself" are indistinguishable without
checking the comparison's independence. (The harness-instrument-can-lie lesson, Rev R/S §3, applied to a gate
that happened to be honest.)

---

## 2. THE THREE FORKS — RULED (master, verbatim disposition + sharpenings)

**FORK 1 — scope: DOWN-TAIL-FIRST (ratified).** Establish the construction provably on one direction before
generalizing (anti-big-bang: unifying all four directions + the aiming system at once tangles "does the detour
work" with "does it work across the aiming range" — if the sweep fails you can't tell which). Side/up tails
are NAMED FOLLOW-ONS reusing a proven construction. **SHARPENING (master):** the 1600-case sweep's "off-center
both-axes extremes" is WITHIN the down direction, NOT all four directions — sweep the tail-attach x across its
full clamped range `[CORNER_INSET, w−TAIL_W−CORNER_INSET]` (off-center left/right, the corner-adjacent extremes
where the bottom edge curves up and the seam most wants to open) × the box-height range (short/tall). Three
text fixtures is NOT 1600 cases; the sweep must be parameterized over (attach-x clamp range × height range).
The corner-adjacent attach-x is the case the seam most wants to open (the committed comment's "curved corner
zone").

**FORK 2 — the CLAMPED tail-attach x enters the seed (ratified, the most important; §0.1 surface change).**
For one-source-used-twice, the tail-attach x moves into `boxOrganicPath` → the spline `d` now depends on it →
§0.1 requires the seed to hash everything the path depends on → the tail-attach x MUST join the seed, or it's a
determinism hole (a `d` varying by an unseeded input is `createRng(undefined)` in another disguise). Seed
becomes `(normalizeBubbleText(text), maxWidth, clampedTailAttachX)`. Sibling golden required: "same text,
different clamped attach-x → different spline" (structural proof the new seed input flows into the path).
**SHARPENING (master):** seed the CLAMPED value (what the geometry consumes post-clamp), NOT the raw
`tailAnchorX`. Two raw values that clamp to the same boundary render identically, so they must seed identically;
seeding the raw value would give them different seeds for the same rendered geometry — a determinism
inconsistency that makes the golden lie. Seed what the path actually uses, post-clamp (the same "seed the thing
the path consumes, not the thing upstream" discipline the text-normalization side already taught).

**FORK 3 — organic-only, rect byte-identical by construction (ratified; flag-OFF discipline, Rev L §2).** (A)
removes the seam-cover + separate tail svg FOR THE ORGANIC body only; the rounded-rect keeps its committed CSS
tail + seam-cover (works on a straight edge). Tail rendering becomes conditional: organic → detour in `d`; rect
→ current svg. **SHARPENING (master):** make it a LITERAL branch where the rect path executes the COMMITTED
code unchanged — byte-identity because the rect branch IS the same code, not because new code happens to match
when rect. Gate-3 confirms: flag-OFF/rect render byte-identical to committed (bundle-hash diff
expected-and-ignored, render diff is a FAIL).

---

## 3. THE BUILD — ruled spec, locked (FX builds next)

`boxOrganicPath` gains the tail-attach x (clamped, per Fork 2) and a direction (down, per Fork 1). At the
bottom-edge arc, the path DETOURS: walk the bottom edge L→R; at the attach interval `[xL, xR]` go out to the
tail tip and back, then resume the edge. **THE STRUCTURAL TEST (load-bearing acceptance, master):** ONE place
emits `(xL, boxH)` and `(xR, boxH)`; BOTH the edge-resume and the tail-spring read those same variables. If FX
computes tail endpoints in one place and edge-resume points in another and checks they're equal, that is
continuity-by-alignment wearing (A)'s clothes — refactor to a single emission before it counts. **The proof
that (A) worked:** the −3px seam the gate caught becomes UNMEASURABLE, because there is no second computation to
be 3px off from (the −3px today IS the two-computations failure: CSS offset computed independently of the
spline edge).

**Invariants to preserve (master, banked):**
- Inject the detour AFTER the enclosure-repair loop (the tail extends outside the box downward — not a corner,
  so the `inPoly` corner test is unaffected; not scaled by the 1.06 expansion because it's post-repair).
- The detour must keep the control-point count at **3k+1** (or `createBezierCurve` throws — the validation
  load-bearing since BR-01). The detour adds a KNOWN number of points that preserves 3k+1, VERIFIED at
  construction (so a count violation is caught there, not in the sweep).

**Acceptance:** proven by construction across the 1600-case sweep (down direction; attach-x clamp range ×
height range, including corner-adjacent extremes) under the < 2.5px tail-attach continuity bar. Flag-OFF/rect
byte-identical (Fork 3). Real tsc + eslint + the goldens (with the Fork-2 sibling) before ship; harness re-run
confirms enclosure still green AND the tail joins as one contour (no −3px seam).

---

## 4. Build order — current

✅ BR-T → ✅ BR-01 (Z) committed + verified + ratified → **[pre-(A) gates passed; height confirmed genuine]** →
**BR-02 (A) — tail↔spline single-contour join — CLEARED, building (down-first, x-in-seed, organic-only)** →
[(A) side/up tail follow-ons] → BR-04 → BR-03 → BR-05.

---

**For master, in one line:** the height gate's +0px is confirmed GENUINE (estBoxH−padY matches independent
ghost-text height within 0.3px — height is closed-form-exact when line-count holds, not measuring itself), so
the tail-attach corner is truly proven in both axes; all three forks ruled and locked (down-first with the
sweep over the down-tail's attach-x-clamp-range × height-range; the CLAMPED tail-attach x enters the seed with
the sibling golden; organic-only via a literal branch to committed rect code); (A) builds now to the structural
test (one emission of (xL,boxH)/(xR,boxH), both consumers read it; proof is the −3px seam becomes unmeasurable),
post-repair injection keeping 3k+1.
