# SEAM-2 — Full Missing-Slice Inventory (recon finding), Rev1  (SOW / read-only gap map, informs schema design)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `RECORDED` (recon complete; informs per-slice designs)
**Stream:** SEAM-2 · @ `56ffc649` · base `86ceb474`.
**Purpose:** per Master's clearance — map the WHOLE missing-slice surface across all remaining
packages NOW (read-only), so the capability-slice schema is designed complete-in-one-pass, not
discovered one-conversion-at-a-time. This RECORDS the gap; per-slice DESIGN happens on each
slice's own ruling (comic ratified; pillars/others follow).

---

## 1. Method
For render-remotion, office-hours-scenes, image (comic-slides/comic-primitives already mapped):
every `colors.*`/`fonts.*` key used, classified — already-in-descriptor (base) / domain-specific
(only in a dead token source) / canon-but-descriptor-missing. Byte-mapped, read-only.

## 2. The complete inventory (VERIFIED)

**Base vocabulary** (palette + ground + fonts — used by ALL packages; mostly present):
- Present: background→cream, surface/card→cardCream, foregroundMid/foregroundMuted→warmGray,
  border→warmBorder, primary, secondary, accent, terracotta, navy(canon 224), primaryLight.
- **ADD to base** (canon-verified, NOT drift): `foreground` = NEAR_BLACK `30 10% 15%`;
  `foregroundDim` = canon `30 8% 55%` (drift was 65% — do NOT carry); `white` = `#ffffff`.
- office-hours-scenes (23 imports) uses ONLY base keys (background, backgroundCard,
  foreground, foregroundMid, primary, secondary) → **needs NO new slice; pure base.**

**`comic` slice** (NEW — RATIFIED, authoring now): panelBorder, captionBg, captionText,
  narratorBg, narratorText, bubbleBg, thoughtBg, shoutBg. Used by comic-slides,
  comic-primitives, and render-remotion (panelBorder via the comic bundle's token source).

**`formats` slice** (HUD): EXISTS (`content/.../sovereign-agents.brand.yaml:87`). The proven
  optional-slice+fail-closed pattern the comic slice copies.

**`pillars` slice** (NEW — R2 already ruled): image's `@sa/brand/pillarMaps`
  (`resolvePillarVisuals`, `PILLARS`). Own slice, own design on the R2 follow-up. image also
  base-vocab (background, foreground, foregroundMuted, primary) + the build-bundle esbuild
  alias (§3.5 boundary doc) — separate mechanism, not a slice.

## 3. The whole surface, summarized
| Layer/slice | New? | Needed by | Design status |
|---|---|---|---|
| base vocabulary | +3 keys | all | add foreground/foregroundDim/white (canon), rest present |
| `comic` | NEW | comic-slides, comic-primitives, render-remotion | RATIFIED — authoring now |
| `formats` (HUD) | exists | hud-sm-shorts | the pattern |
| `pillars` | NEW | image | R2-ruled; design on follow-up |
| (office-hours) | none | office-hours-scenes | pure base — no slice |

**Total NEW slices: 2 (comic + pillars).** Not a per-package explosion — office-hours needs
nothing new, render-remotion is base+panelBorder(comic), image is base+pillars. The schema's
total shape is now known: base vocabulary + formats(exists) + comic(new) + pillars(new).

## 4. Consequence for schema design
The comic slice can be authored knowing it's not the first of many ad-hoc slices — the full
set is base + formats + comic + pillars. `pillars` design follows on its R2 ruling; its
existence is known now so the schema isn't surprised later. No package will surface a slice
not in this table (all six mapped). If one somehow does, it's a finding — but the byte-map
covers all six packages' full `colors.*`/`fonts.*`/pillar usage.

## 5. Changelog
- **Rev1 — 2026-07-09:** full missing-slice recon across all remaining packages (render-remotion,
  office-hours-scenes, image). Result: 2 new slices total (comic ratified + pillars R2-ruled);
  office-hours needs no slice (pure base); base vocab needs 3 canon-verified additions
  (foreground, foregroundDim@55%, white). Schema total shape known — complete-in-one-pass.
  Read-only; commits to nothing; informs per-slice design.
