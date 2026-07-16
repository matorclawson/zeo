# SEAM-2 — Descriptor Capability-Slice Design (comic slice), Rev1  (SOW / ruling before conversion #2)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (conversion #2 gated on §4 ruling)
**Stream:** SEAM-2 · @ `56ffc649` (conv #1 committed) · base `86ceb474` · device `riverar`.
**Trigger:** conversion #2 (comic-slides) needs comic-domain tokens the descriptor doesn't
carry. Operator ruled the architecture: canonical schema of OPTIONAL capability slices, brands
complete what they support, engine fails-closed on absence. Filing the design for ratification.

---

## 1. The operator ruling (the architecture, restated)
Not "patch missing values" — define capability. Specifically:
- **The canonical schema defines the FULL token vocabulary**, organised as **optional
  capability slices** (comic, HUD/formats, …). A slice is a named feature surface.
- **A brand descriptor completes whichever slices it supports.** SA makes comics → SA fills
  the comic slice. AIPE makes HUDs, not comics → AIPE omits the comic slice. That's correct,
  not a gap. Not all brands need comics; not all need HUDs; some need both.
- **The engine fails CLOSED**: building a Y that needs slice X, for a brand whose descriptor
  lacks X, throws immediately with a named error — never a silent default, never an invented
  value. "AIPE has no comic slice → AIPE cannot render comics" is a correct, loud outcome.
- **A descriptor template** documents the canonical shape (reference + linting), so "what's
  available" is checkable and missing values are schema-validation failures, not render-time
  surprises.

**This pattern already exists in the descriptor:** `formats` (the HUD surface) is an
`optional()` schema slice, and `buildHudBrand` throws `brand '...' does not define the HUD
format surface` when it's absent. The comic slice is the SAME pattern for a different domain.
I was over-complicating by trying to invent AIPE comic values; the ruling dissolves that —
AIPE simply has no comic slice.

## 2. The gap that surfaced it (conversion #2, byte-mapped)
comic-slides + comic-primitives use 20 `colors.*` keys. Split:
- **Already in descriptor** (palette/ground): background→cream, border→warmBorder,
  foregroundMid→warmGray, primary, secondary, accent, terracotta, navy, white, primaryLight.
- **Comic-specific, ONLY in the dead `colors.ts` (absent from descriptor + designTokens):**
  `panelBorder, captionBg, captionText, narratorBg, narratorText, bubbleBg, thoughtBg, shoutBg`
- **Canon-but-descriptor-missing:** `foreground` (=NEAR_BLACK `30 10% 15%`), `foregroundDim`
  (canon `30 8% 55%`; the drifted colors.ts had 65% — do NOT carry the drift).

## 3. Proposed design (for ratification)
**(a) Schema: add an optional `comic` slice** to `@sa/brand-descriptor/schema.ts`, parallel to
`formats`. Shape (palette-ref values, like ground roles, so single-source holds):
```
comic: z.strictObject({
  panelBorder, captionBg, captionText, narratorBg, narratorText,
  bubbleBg, thoughtBg, shoutBg
}).optional()        // absent ⇒ brand cannot render comics
```
Plus add `foreground` + `foregroundDim` (non-comic; belong in the base/ground vocabulary —
these are general, not comic-only; likely ground roles or palette keys).

**(b) Fill SA's comic slice** in `sovereign-agents.brand.yaml` — values are legitimate SA
brand data currently misplaced in the dead `colors.ts`. **Reference existing palette keys
where they alias** (single source of truth — same discipline as `ground.background: cream`):
- `narratorText` = cream (existing), `narratorBg`/`captionText` = a near-black key,
  `captionBg` ≈ accent (`45 70% 50%` — VERIFY exact match), `bubbleBg` ≈ white.
- Genuinely NEW palette entries (no existing alias): `panelBorder` `30 10% 12%`,
  `thoughtBg` `42 30% 95%`, `shoutBg` `45 90% 92%`, and `foreground`/`foregroundDim`.
Only add new triples for values that don't already exist; alias the rest.

**(c) AIPE gets NO comic slice.** comic-primitives'/comic-slides' adapter fails-closed:
`if (d.comic === undefined) throw "brand '<id>' has no comic surface — cannot render comics"`.
So the comic cluster's AIPE second-brand render-verify is REPLACED for AIPE by a
fail-closed assertion (AIPE correctly refuses comics), NOT a second-brand comic render. The
AIPE second-brand proof stays meaningful for HUD (which AIPE supports); for comics the proof
is "SA renders, AIPE correctly refuses."

**(d) Template + lint:** a `descriptor-template.brand.yaml` documenting all slices as the
canonical reference; schema validation is the lint (a brand claiming a slice must complete it).

## 4. RULING REQUESTED
- **R-capability-slice:** approve the optional-`comic`-slice design (§3a), SA fills it (§3b,
  reference-not-duplicate), AIPE omits it + adapter fails-closed (§3c), template documents it?
- **Scope confirm:** authoring the schema slice + SA's descriptor values + the template is
  SEAM-2's work (it's the descriptor-as-data completion the conversion requires), or a
  separate brand-schema workstream? I lean SEAM-2-owns-it: the conversion can't land honestly
  without the tokens it reads existing in the descriptor, and the values are transcription +
  aliasing, not new brand design (SA's comic palette already exists — just misplaced).
- **`foreground`/`foregroundDim` placement:** base vocabulary (ground roles / palette) since
  they're general, not comic-only — confirm.
- **AIPE comic second-brand:** confirm the comic-cluster D-verdict for AIPE is "fails-closed
  correctly (no comic slice)" not "renders a second-brand comic."

## 5. Consequence for the order / gate
The comic cluster (comic-episodes done, comic-slides + comic-primitives pending) is BLOCKED on
this ruling — they read comic tokens that must exist in the descriptor first. render-remotion,
office-hours-scenes, image may have their own missing-slice needs (to be checked per package).
Conversion #1 (comic-episodes) stands — it only used primary+background, both present; it is
unaffected. The comic-cluster D-verdict (pixel render-verify) now also awaits SA's comic slice.

## 6. Changelog
- **Rev1 — 2026-07-09:** filed after conversion #2 (comic-slides) surfaced that comic-domain
  tokens are absent from the descriptor (exist only in dead `colors.ts`). Operator ruled the
  capability-slice architecture (optional slices, brands complete what they support, engine
  fails-closed on absence — comic like the existing formats/HUD slice). Proposed optional
  `comic` schema slice + SA fills it (reference-not-duplicate) + AIPE omits it + fail-closed
  adapter + template. Conversion #2 held pending R-capability-slice.
