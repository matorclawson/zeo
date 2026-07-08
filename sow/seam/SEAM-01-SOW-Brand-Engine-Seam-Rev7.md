# SOW — SEAM-01 — **Rev 7: Gate 2b DESIGN NOTE** (SEAM→Master, §0.7-light)

## Context
Operator verdict recorded (appended to Rev 6 record): mechanism PASS,
demonstration incomplete — SA decorative chrome (starburst/atom/radar),
SA ground palette, and shared ticker copy render inside AIPE's frame.
Gate 2b ruled in-stream, pre-merge; R6 atom deferred post-merge.
Operator amendment to input (c): AIPE gets SEAM-GENERATED placeholder
SVGs (not `chrome: none`) — the re-render must prove chrome SWAPS;
absence stays proven by the expressibility fixture. All operator content
facts land as DUMMY values, marked in-YAML, replaced by the later
brand-Claude.

## D1 — Declared decorative chrome: a two-arm element union
Descriptor gains an optional `chrome.elements[]`; each element is:
- `{ kind: component, ref, slot, opacity?, spinRps? }` — ref into a small
  ENGINE chrome-component registry (watermark-characters precedent). SA
  claims its three existing primitives this way (starburst, radar,
  atomOrbital) — pixels preserved, ownership transferred: the SVeng
  furniture becomes SA's declared property. Adding a COMPONENT is engine
  work, honestly.
- `{ kind: svg, asset, slot, width, opacity?, spinRps? }` — asset resolves
  via Remotion staticFile from the public dir
  (`packages/assets/public/brand-chrome/<brand-id>/<file>.svg`), rendered
  generically by the engine at the declared slot. **A new brand's chrome =
  SVG drop + YAML edit, zero engine code** — the ruling's sentence, made
  mechanical. (staticFile chosen over svgr imports deliberately: bundler
  svgr requires static import paths; staticFile resolves by string, which
  is what data-driven chrome needs.)
- `slot` is an engine vocabulary (top-left / top-right / bottom-left /
  bottom-right / backdrop), positioned per aspect-ratio by the engine —
  layout is engine, occupancy is brand. `spinRps` gives the generic
  rotation capability (covers the radar sweep class); everything else
  static. Validation: colocated HUD contract checks component refs ∈
  registry and slot ∈ vocabulary at load, fail-closed with names.

## D2 — Two optionality flavors (BRAND-SEAM.md addition)
- **Required-by-consumer** slices (formats, and now `ground`): absence
  throws loud at consumer load — the engine cannot render without them.
- **Presence-optional** slices (`chrome`, `links`): absence renders
  NOTHING — "what a brand lacks simply isn't there, never inherited."
  No defaults either way; the two flavors are declared per-slice in the
  contract, and the doc says which is which and why.

## D3 — Ground slice (F-3 pulled, scoped to the SHELL)
Descriptor gains required-by-HUD `ground`: `{ background, surface,
foregroundMid, border }` as palette refs (canonical values stay in
`palette`; ground names ROLES). VideoShell/TopChrome consume
`hudBrand.ground.*` in place of barrel `colors.background/foregroundMid`
(+ the shell's border/surface uses); `fonts.display` already flows from
the descriptor — the shell's type ref switches to it. SCOPE FENCE:
template-interior `colors.*` beyond the shell remains F-3-remainder,
recorded not built (Gate 2b completes the frame's brand identity, not
every interior token). SA ground = today's cream values (byte-compatible
transcription). AIPE ground = SEAM first-pass, VISIBLY different (warm
parchment ~"40 35% 93%", grimoire-ink foreground), operator retunes as
YAML. AIPE display face = an ALREADY-VAULTED family differing from SA's
(Source Serif 4 stack — no new binaries; novel faces are a PH1-Part-C
coordinated add, flagged not built).

## D4 — Ticker links
Descriptor gains presence-optional `links`: `{ url?, handles?: [string] }`
under meta-adjacent top level. Ticker composition becomes
`status // url // handles… //` — status stays per-format brand voice;
links are brand identity appended by the engine. Absent links → status
only. DUMMIES: SA `sovereignagents.ai` + `@sovereignagents`; AIPE
`aiproduct.engineer` + `@aipe_hq` — each carrying `# DUMMY — replace at
brand handoff` in-YAML.

## D5 — Placeholder AIPE chrome (SEAM-generated)
Three small hand-authored SVGs (few hundred bytes, currentColor-friendly,
alchemy register): transmutation-circle (backdrop/top-left, slow spin —
the radar-slot analog), rune-sigil (top-right — the starburst analog),
potion-swirl (bottom-left). Named `# DUMMY` in the descriptor; the later
brand-Claude replaces files + YAML, zero engine edits — which is itself
the acceptance property.

## D6 — Tests & gates for the build
Schema: three new slices, strict-within; loader tests extended (chrome
arms parse; unknown slot/ref rejected AT THE HUD CONTRACT with names;
ground required-by-HUD throw; links optional). Expressibility fixture
gains ground (required) and stays chrome-less/links-less (the
presence-optional proof). Embedded-gates single commit; then the verdict
re-render runbook (same post, both brands, explicit --brand): SA
full-chrome/cream/own-ticker; AIPE parchment/serif/own-SVGs/own-ticker —
two frames that cannot be mistaken for the same brand.

## Ask
Rule D1–D5 (fast per your note — principles were pre-ruled; the union's
two arms, the slot vocabulary, the two optionality flavors, and the
shell-scope fence are the only genuinely new shapes). SEAM builds on
receipt.
