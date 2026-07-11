# SEAM-2 — Capability-Manifest Architecture (design-agency model), Rev1  (SOW / scope + design ruling)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (conversion #2 + slice authoring gated on §5 ruling)
**Stream:** SEAM-2 · @ `56ffc649` · base `86ceb474` · device `riverar`.
**Trigger:** authoring the comic slice surfaced a larger architecture the operator articulated:
the descriptor as sole source of truth + a capability-requirements manifest + template/linting
that tells a brand author what they're missing (the "design agency" model). This is a meatier
build than one slice; requesting scope adjudication + confirming it must be documented.

---

## 1. The operator's model (the architecture, restated)
The descriptor is the ONLY source of truth. Not `colors.ts`, not `designTokens` — those are
engine-side token files a little Claude could (and did) inline values into instead of adding
them to the brand's descriptor. That laziness is possible because the seam has no enforcer.
SEAM-2's job is to give it teeth. The model, in the operator's own analogy:

> A design agency: a brand brings its brand document. The designer says "you don't have
> enough colors for this component." The brand then decides: recycle an existing color, don't
> build that component, or add a new color to their brand.

Made mechanical:
- **Only what's in the descriptor can be consumed.** An engine value not in the descriptor
  does not exist; the product that needs it does not build.
- **Each product (capability) declares its required values** — comic needs [panelBorder,
  captionBg, …]; hud needs [formats, …]; cover needs […]. This is the *capability manifest*.
- **Template + linting = the designer's feedback.** Loading/validating a brand reports, per
  capability: "brand X can build hud; brand X CANNOT build comic — missing panelBorder,
  captionBg." The brand author then chooses: recycle (reference an existing palette key),
  omit (no comic slice → can't make comics, correct), or add (new palette entry).
- **Fail-closed** at build: attempting a product a brand lacks the values for throws with the
  named missing values — never a silent default, never an inlined patch.

This is the `formats`/HUD optional-slice-with-fail-closed pattern (already in the descriptor)
generalized into a **capability system with author-facing feedback.**

## 2. captionBg — RESOLVED (recency tiebreak, per operator ruling)
The `captionBg` value conflicted between two engine-side inlinings (neither authoritative):
- `colors.ts` golden brass `45 70% 50%` — first committed **2026-04-19** (`a5e516b5`).
- `designTokens.ts` cream (`= card`, `40 25% 95%`) — first committed **2026-05-25** (`2c176790`).
Operator rule: newer wins. **cream (`card`, `40 25% 95%`) is newer → captionBg = card (cream).**
Consequence: SA comic captions render cream, not golden brass — a visible change from today's
(older-value) render, correct per "newer value + descriptor-is-truth." Pinned as an expected
delta for the comic-cluster D-verdict (not a regression).

## 3. The build, scoped into two layers
**Layer 1 — the comic slice (ratified R-capability-slice; unblocks conversion #2):**
schema optional `comic` slice (strictObject, palette-ref values) + SA fills it (values §4) +
`foreground`/`foregroundDim`(55, canon)/`white` to base vocab + AIPE omits + fail-closed
adapter (`if (d.comic === undefined) throw "no comic surface"`). This alone gives real
enforcement: an incomplete comic slice fails schema validation; a brand without one can't
render comics. **Enough to author comics correctly and convert comic-slides/comic-primitives.**

**Layer 2 — the capability-manifest + designer-feedback linting (the meatier build):**
a machine-checkable manifest declaring each capability's required values; validation that
cross-checks a brand and reports "can build X, cannot build Y — missing Z"; the template as
the canonical filled reference + the manifest as the requirements contract. This is the full
"designer tells you what's missing" enforcement, spanning ALL capabilities (comic, hud, cover,
and future products), not just comic. It's a distinct system with its own design (manifest
structure; validation at lint-time vs load-time vs build-time; the feedback report format).

## 4. SA comic-slice values (all resolved, for Layer 1)
Reference-not-duplicate (alias existing palette keys where they match; new triples only for
genuinely-new). Canon-verified, NOT drift:
- `panelBorder: "30 10% 12%"` (new — comic-specific, uncontested)
- `captionBg: card` (reference existing cardCream — cream, per §2 recency)
- `captionText: foreground` (reference — NEAR_BLACK)
- `narratorBg: foreground` (reference — NEAR_BLACK `30 10% 15%`)
- `narratorText: cream` (reference existing)
- `bubbleBg: "40 40% 98%"` (new — warm white; or reference `white` if it matches — verify)
- `thoughtBg: "42 30% 95%"` (new)
- `shoutBg: "45 90% 92%"` (new)
Base-vocab additions: `foreground: "30 10% 15%"`, `foregroundDim: "30 8% 55%"` (canon 55 NOT
drift 65), `white: "#ffffff"`.

## 5. RULING REQUESTED
- **R-capability-scope:** which shape —
  - **(b) [recommended]:** land Layer 1 (comic slice + schema fail-closed) NOW — it's
    ratified, unblocks conversion #2, and already enforces claim-it→complete-it. Then design
    Layer 2 (capability-manifest + designer-feedback linting) as its OWN deliverable, spanning
    all capabilities, with its own design pass. Comic slice proves the pattern; manifest
    generalizes it.
  - **(a):** build Layer 1 + Layer 2 together as one capability-system landing before
    converting comic-slides. Fuller, but blocks conversion #2 on the whole manifest system.
  I lean (b): the comic slice is the proven pattern and the unblocker; the manifest is a
  general system that deserves its own design rather than being bolted onto one slice.
- **Documentation (not optional):** this architecture MUST be documented — a design doc (in
  the code repo `docs/`, per §5 non-SOW docs) covering the capability-slice model, the
  manifest, fail-closed enforcement, and the design-agency workflow. Confirm the doc is a
  required deliverable of whichever layer(s), and where it lives (code repo `docs/` vs a SOW).

## 6. Documentation deliverable (flagged first-class)
The operator flagged: "this is a meatier build and it must be documented." Proposed:
`docs/architecture/BRAND-CAPABILITY-MODEL.md` in the CODE repo (it's engine/architecture
doctrine, not a SOW/decision-record) — covering: descriptor-as-sole-source, capability slices
(comic/hud/…), the requirements manifest, fail-closed enforcement, the recycle/omit/add
author workflow, and how template+linting deliver the "designer feedback." Written as Layer 2
lands (or alongside Layer 1 if (a)), and referenced from the boundary doc.

## 7. Changelog
- **Rev1 — 2026-07-09:** filed after comic-slice authoring surfaced the capability-manifest
  architecture (operator's design-agency model). Resolved captionBg by recency (cream, newer).
  Requested scope ruling (b: comic slice now + manifest as own deliverable, vs a: together).
  Flagged documentation as a required first-class deliverable (`docs/architecture/
  BRAND-CAPABILITY-MODEL.md`, code repo). Conversion #2 + slice authoring held pending.
