# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev A · DRAFT FOR MASTER RULING

**Owner:** Phase FX (proposed) · **Branch:** `feat/54-arxiv` · **Status:** DRAFT — not buildable
until master rules on the cross-format question in §4. This document is a *proposal and a set of
decision requests*, not yet a working contract.

> **Master, the one-line ask:** our speech bubble is a rounded rectangle. We want the
> hand-drawn, organic, multi-type balloon vocabulary of Comic Chat (Kurlander/Skelly/Salesin,
> SIGGRAPH '96). The blocker isn't the geometry — it's that `SpeechBubble.tsx` is a **shared
> primitive** consumed by multiple content formats, so reshaping it changes all of them at once.
> We need a ruling on ownership/sequencing before a single byte moves. §4 + §7 hold the questions.

---

## 1. Where we stand (what's already done, what's missing)

The side-tail program (Phase FX, just completed) built the **tail half** of this vision:
- down/up + side tails aim at the speaker's head (`tailAnchorX` / `tailAnchorY`);
- the tail join reads as one continuous contour (seam-cover depth, both axes).

What remains stale is the **body**: a `borderRadius: 18` rounded rectangle (`SpeechBubble.tsx`,
the `SpeechBubbleInner` render). It's functional but generic — the "boring ellipse" problem.
Two variants already exist as separate components — `ThoughtBubble` and `WhisperBubble` — so the
type system is partially scaffolded; what's missing is the *organic body geometry* and a *shout*
type. The tail work we shipped is the foundation the new body attaches to — none of it is wasted.

---

## 2. The reference craft (Comic Chat, paraphrased — not a spec to copy verbatim)

The SIGGRAPH '96 system is the design north star. Paraphrasing its methods (its §5), the moves
that make a balloon read as hand-drawn rather than machine-regular:

- **Spline body that flows around the laid-out text.** Text is laid out first (word breaks,
  centered lines); the body is a tensioned spline computed *outward* from the text bounds with a
  margin. They used B-splines at high tension for moderately sharp bends.
- **Two anti-"amoeba" rules.** (a) Never dip the outline inward toward one text line only to swing
  back out on the next. (b) Respond only to *larger* changes in the text outline, not every small
  turn — otherwise the body hugs the text too tightly and looks nervous.
- **Low-frequency richness.** Along long straight runs of the outline, add small alternating
  control points (gentle waves) so flat segments aren't dead-straight.
- **Tail emanates from under the last text line** and curves toward the speaker — counter-clockwise
  from the left, clockwise from the right — ending above the face. (We already aim the tip; this is
  the body-side attachment + curve.)
- **Halos.** A white outline drawn *before* the body so the bubble pops off busy backgrounds; also
  what keeps a dashed whisper balloon legible.
- **Types.** speech (solid outline), thought (oval-chain tail, cloud-ish body), whisper (dashed +
  halo, often italic text), shout (jagged outline). The '96 paper left shout unimplemented — so for
  us shout is net-new.
- **Routing channels** (their §5.2) reserve tail space when several balloons share one panel, so
  tails don't collide. Lower priority for us today (our fixtures are mostly single-bubble) but it's
  the right long-term layout primitive.

No text from the paper is reproduced here; these are the techniques restated for our own build.

---

## 3. The proposed phased plan (each an independent, render-gated, revertible cut)

All cuts gate on a stills render and follow the established installer doctrine (anchor-on-current-
bytes, stage-then-swap failure-atomic, `--uninstall`, marker-free, unique names). Sequencing is
deliberately **body-behind-a-flag first** so nothing else breaks while the hard geometry is proven.

- **BR-00 — recon + baseline census (no code).** Enumerate every consumer of `SpeechBubble`
  across the monorepo; capture a baseline still per format (the regression instrument); read the
  current text-layout/measurement path the body must wrap; confirm no OV-shared file is touched.
  Resolves the ⚠ claims in §5. *Deliverable: a census table + per-format baseline stills.*

- **BR-01 — organic body geometry behind a feature flag (`organicBubble`, OFF by default).** The
  big one. Add a spline-based body path; the rounded-rect stays the default, so **every format is
  byte-identical until the flag flips**. Implements the spline + the two anti-amoeba rules + the
  low-frequency waves. Render-gated against a text-coverage fixture (short line, long wrapped line,
  multi-line). This is genuinely hard (the paper calls reproducing it "far from trivial") — the
  flag is the de-risker.

- **BR-02 — attach the shipped tail to the organic body.** The tail currently joins a rect edge;
  on a spline body the attachment point + the seam-cover geometry shift. Thread the existing
  `tailAnchorX/Y` through the new body; re-verify aim + seam on the organic shape.

- **BR-03 — type variants on the organic body.** Upgrade `ThoughtBubble` (oval-chain tail, cloud
  body) and `WhisperBubble` (dashed + halo) to the new geometry; add `ShoutBubble` (jagged
  outline) as net-new. Each gated on a per-type fixture.

- **BR-04 — halos.** White-outline-first render so bubbles pop off WP's living backgrounds (this
  matters more now that scenery is richer). Gated on a bubble-over-busy-background still.

- **BR-05 — multi-bubble routing channels (optional / later).** Reserve tail space across a panel
  with multiple balloons. Deferred unless/until a fixture needs it.

- **Flag flip (per format).** Once a format's stills are approved, flip `organicBubble` on for that
  format only. Per-format opt-in means comic-episodes can adopt without waiting on comic-slides/hud.

---

## 4. Why this is a master decision (the cross-format constraint)

`SpeechBubble.tsx` lives in `packages/comic-primitives` and is (believed — see §5) consumed by
**multiple content formats**: `comic-episodes`, `comic-slides`, and `hud-sm-shorts`. Reshaping the
body changes the rendered bubble in **every** format simultaneously. That crosses program
boundaries, so per the operating protocol (§7.7 of the FX SOW) FX must not decide it unilaterally.

**Rulings requested:**

1. **Ownership.** Is this an FX-owned cut on the shared primitive (FX builds, each format owns its
   own flag-flip + sign-off), or a coordinated multi-program effort? Who signs off each format's flip?
2. **Feature-flag approach.** Approve additive, OFF-by-default, per-format opt-in? (This is what
   keeps every format byte-identical until deliberately flipped — the safe path.)
3. **Geometry dependency.** If no spline utility exists in-repo (BR-00 will check), is adding one
   (e.g. a small B-spline/Catmull-Rom helper, or `d3-shape`) acceptable, or must we hand-roll to
   avoid a new dep?
4. **Scope ordering.** Endorse body-behind-flag-first (BR-01) before variants/routing? Or a
   different priority (e.g. halos first, since WP backgrounds already make legibility an issue)?
5. **Shared measurement harness.** The magenta-probe → render → pixel-dump loop that verified the
   tail work deserves to be a reusable tool (`sa-probe-harness`): apply a temp probe, render,
   report the loud color's **raw bbox** + the reference edge's raw position — and *stop there*,
   any "suggested fix" advisory only (the existing seam-scan auto-suggestion has lied — it read a
   text glyph as the border). WP and DF also gate on stills, so this is plausibly cross-program.
   Build it as part of BR, as its own FX-owned tooling cut, or shared? Your call.
6. **Placement distance (adjacent ask).** Renders show the bubble sometimes beside Rod's head
   (side-cell, ~0.28 head-y) and sometimes far above (orbit, larger radius) — two placement paths
   with two speaker-distances. The fix is harmonizing the orbit distance with the cell distance in
   `bubblePlacementUtils`/dispatcher. It's **placement, not appearance**, so our recommendation is
   a *separate* FX cut, not folded into BR — but flagging it here so it's on the board.

---

## 5. Unverified claims to resolve in BR-00 (⚠ before any build)

Per doctrine (live bytes over assumptions), these are explicitly marked unverified:

- ⚠ **The consumer list.** "comic-episodes / comic-slides / hud-sm-shorts all render `SpeechBubble`"
  is inferred from the cross-package-sharing history, not confirmed by a current grep. BR-00 pins
  the exact import sites; the cross-format risk in §4 scales with this list.
- ⚠ **Spline utility availability.** Whether a usable spline helper already exists in `@sa/core` or
  elsewhere, or a dependency is needed (ruling #3 depends on this).
- ⚠ **Text-measurement path.** The organic body must wrap the *laid-out* text, so BR-00 must read
  exactly how text dimensions are currently computed before BR-01 can size a spline to them.
- ⚠ **OV isolation.** Assert no cut here touches `schema.ts` / `05-emit.ts` (expected clean — this
  is pure primitive rendering — but stated for the record).

---

## 6. Sequencing & cross-program notes

- **Land after Cut B is committed** (it is, or is about to be). BR builds on the committed tail.
- **WP (living backgrounds)** raises the value of BR-04 halos — bubbles now sit over busy scenery.
  Otherwise orthogonal.
- **DF (facing)** and **LS (language server)** are orthogonal; no collision expected.
- **OV / `-6`** untouched — flag if BR-00 surprises us.
- The per-format feature flag means BR can land incrementally without a flag-day for all formats.

---

## 7. The decision the rest depends on

Everything in §3 is shaped by ruling #1 (§4). If FX owns it with per-format flag-flips, this
proceeds as a normal FX cut-series starting at BR-00. If it needs a coordinated multi-program
effort, the phasing and ownership change and this SOW gets re-cut accordingly. **We will not start
BR-01 (the body geometry) until that ruling is in hand** — the flag scaffolding (BR-00 → BR-01's
OFF-by-default path) is the most we'd build speculatively, and only with master's nod on #2.

Operating protocol is unchanged from the FX SOW §7 (no repo access; heredoc recon; tarball
installers; render is the only verdict; APPLY ≠ COMMIT; stage specific files). This document adds
nothing to that contract — it requests the rulings that let the contract apply to a shared primitive.
