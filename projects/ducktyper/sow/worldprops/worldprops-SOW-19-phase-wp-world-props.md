---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 19
predecessor: worldprops-SOW-18-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-r.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-r.md
  (next rev after rev-q). Rev Q closed brick three (THE SCENE DIRECTOR) - but OVERCLAIMED
  the office cityscape fix. Rev R is the honest correction: the office skyline was a
  HorizonStrip from addIndoorFixed (a SEPARATE code path from VARIANT_MAP, named by the
  founding seed-replay instrument after three theories were falsified), now dropped from
  windowless interiors and RENDER-VERIFIED. Rev R also names the real next phase: the
  recipe-authoring / world-logic pass, which spans BOTH the prop table AND the fixed
  elements. For master. (ASCII-only per the 0x97 lesson - see section E.)
---

# SOW - Phase WP (Rev R - the office cityscape correction + the world-logic pass named)

> **Rev Q overclaimed, and the still caught it.** Rev Q section B asserted the office
> 'reads as an office, NOT a skyline'. The operator render showed a faint city silhouette
> still behind the desk. The still is the verdict; Rev Q asserted a render claim it had not
> read off pixels - the same lapse as the step-3 byte-reasoned commit, recurring on the
> office claim. Rev R corrects the record honestly, names the byte-confirmed cause (found by
> the founding seed-replay instrument after THREE theories were falsified), ships the fix
> RENDER-VERIFIED this time, and names the real next phase the still exposed: the
> recipe-authoring / world-logic pass, which is broader than the prop table.

**Worktree:** `sovereignagents-wp/` @ `763449ca` (the fix) - **Brick three mechanism: CORRECT and
closed. Recipe CONTENT: barely authored (the office skyline was the first instance).**

---

## A. The overclaim, stated plainly (live-bytes-win, applied to WP's own rev)

Rev Q section B claimed the office control 'reads as an office, NOT a skyline'. The render
showed otherwise: a faint Googie-tower city silhouette behind the office desk. **The claim
was asserted from the EXPECTATION that the brick-three AtomicTree drop would resolve the
cityscape, not READ off the pixels.** This is the exact failure mode the program exists to
catch - the same family as the step-3 commit that was byte-REASONED before master required
it be byte-PROVEN. Master caught it via the operator render. The correction is unconditional:
**Rev Q overclaimed; the office cityscape was NOT fully fixed by brick three.** The AtomicTree
drop addressed one thing; the skyline was something else entirely (section B).

The discipline restored in Rev R: **render BEFORE claiming.** The Rev R fix was rendered, the
office still read off the pixels (no skyline, not bare), and only THEN claimed. The last
'reads as an office' was asserted and falsified; this one was rendered and verified.

## B. The byte-named cause - the founding instrument after THREE theories fell

The office skyline diagnosis moved through three theories, each falsified by the bytes, until
the founding seed-replay instrument (SOW Rev A section 3 - 'replay the seed, name the element,
do not theorize') named the actual element. Recording all three, because a diagnosis that
keeps moving is the signal to stop theorizing and let the replay convict (the same discipline
that convicted the founding 'pill' against two prior misattributions):

1. **Master's theory - wrong props in the office recipe.** Falsified: ComputeStack/ModularShelf
   are correct office equipment (the interior-tech vocabulary, in office/lab/factory).
2. **WP's theory - variant-blind far-placement renders interior props as a skyline.** Falsified
   by the bytes: `variant: rng.pick(["near","far"])` is a RollingHill resolver property
   (sceneEngine.ts line 549), NOT a universal anchored-prop draw. Office props do not far-render.
3. **The function-name inference - addIndoorFixed pushes something.** Confirmed only after
   reading the body AND the render (not inferred from the name): **addIndoorFixed (line 667)
   pushes a HorizonStrip at y:floorY, opacity:0.24, zLayer:background into EVERY indoor scene**
   (office/lab/server-room/factory/marketplace, via addFixedElements). The
   `composeScene("office")` replay confirmed HorizonStrip is in the props; worldProps.tsx
   confirmed what it draws - the source comment says it outright: **'Simplified retro-futurist
   city silhouette for far background'** - a path of Googie towers with antenna dots.

**Why the AtomicTree drop did not touch it:** HorizonStrip is NOT a VARIANT_MAP prop. It is a
fixed structural element added by addIndoorFixed - a SEPARATE code path from the recipe table.
Brick three edited the recipe table (dropped AtomicTree from office.anchored); the skyline was
never in the recipe table. That is why a correct, shipped recipe edit left the skyline intact,
and why neither 'wrong recipe props' nor 'far-rendered props' was the cause. The replay named
the element; the element was in a code path neither theory had looked at.

## C. Master's reframe - the fix is per-scene-type world-logic, not 'no horizon for interiors'

WP's first fix instinct was 'interiors do not have horizons, drop it'. Master sharpened the
premise as too blunt: **an office legitimately HAS a horizon - through a window.** The
corner-office-with-a-city-view is an archetype. So the still's incongruity is NOT the skyline;
it is that the skyline has **no interior framing**, so it reads as 'the office has no back wall'
rather than 'the office has a view'. A city behind glass is an office; a city behind nothing is
a missing wall. The error is the missing frame, not the horizon.

**This makes the fix per-scene-type, not one indoor rule** - which is itself the right
structural move (addFixedElements stops being 'one indoor rule' and becomes per-scene-type
world-logic):
- **office** wants a framed view (wall + window + skyline, read as seen-from-inside).
- **server-room / factory** want a solid/industrial wall, windowless by nature.
- **marketplace** keeps the open horizon (semi-outdoor - WP's instinct, master ratified).
- **lab** is a taste call (window vs sealed clean-room).

That is seed-2 recipe-authoring exactly: the engine deciding what belongs in THIS specific
interior, not 'interiors in general'.

## D. The framing-cost recon - master's conditional resolved to the interim

Master's ruling was conditional: **'office keeps the framed view IF framing is cheap (a
window/wall element exists to compose with HorizonStrip); IF framing is a new-element build,
the interim simpler-wall with the framed view deferred.'** WP reconned the framing cost - and
the conditional resolved to the interim:

**Every 'window' in the catalog is welded inside another prop** - RetroKiosk's booth window,
RetroHouse's exterior house windows, WallPanel's blueprint-frame (a hung picture, not a view),
RetroScreen's monitor bezel. **There is NO composable window/wall element** to frame the
HorizonStrip as a view. So framing-as-a-view is a NEW-ELEMENT BUILD (a back-wall-with-window
primitive composed with HorizonStrip at the right z-order) - master's 'expensive' branch. The
conditional routed to the interim, so the interim is the ruling - not a new fork to escalate,
but the resolved output of the fork master already ruled. (A conditional ruling plus the recon
that resolves its condition IS the decision; re-routing it would defer a call that is made.)

**Why the interim and not building the framed view now (the decisive reason):** building a new
structural primitive INSIDE the Rev Q correction would repeat the original sin - a correction
that grows a feature is a new cut wearing a correction's name, vulnerable to the same overclaim
(shipping a framed-view primitive and asserting it works rather than rendering it). The
correction stays tight: drop the incongruous skyline from the windowless interiors,
render-verified; the framed view gets its own cut where it is the headline. One-defect-per-cut
with teeth.

## E. What shipped, render-verified (commit 763449ca, +27/-2)

The per-scene-type split of addFixedElements:
- **addIndoorFramedFixed** (new) - windowless interior fixed elements: NO HorizonStrip, keeps
  the ambient OrbitalDecoration that addIndoorFixed also adds (that is not the skyline).
- **addFixedElements rewired:** office/server-room/factory -> addIndoorFramedFixed (windowless);
  lab + marketplace -> addIndoorFixed (keep the horizon).

**RENDER-VERIFIED (the discipline Rev Q violated):**
- **office: no skyline, and NOT bare** - reads as a clean office (desk + monitors + ambient
  atoms on cream). This answers master's double-duty question: the office-without-horizon does
  not read bare, so **the framed-view build is optional polish, not needed** - the office render
  sized the deferred cut DOWN. (Office atmosphere is null, so the concern was real; the render
  retired it.)
- **lab: no skyline** - lab routes to addIndoorFixed (keeps its HorizonStrip in code), but the
  still shows no skyline because the brick-one atmosphere (gradient-atmosphere) WASHES OUT the
  low-opacity horizon. So the lab taste call is effectively moot: lab reads right keeping its
  HorizonStrip, no drop needed, and **GOLDEN_03 stays green** (lab unchanged).

**Golden-clean:** GOLDEN_03 pins LAB, and its first prop is ['HorizonStrip', 0, 437]. Lab is
untouched, so the pin holds - **no re-bless this commit.** If the lab taste call ever drops its
horizon, THAT re-blesses GOLDEN_03, handled as the Rev-H two-commit discipline (placement
change -> replay LAB -> diff transcript -> re-pin as its own commit). Not needed now. Gated:
tsc + core vitest 65/65 + lint:ci.

**The 0x97 lesson (banked).** WP's installer inserted an em-dash into the source comment that a
tool boundary mangled to a raw 0x97 byte (Windows-1252, invalid UTF-8). It broke the installer's
own display sed, the gates awk, and a fix script's Python decoder - one bad byte, three tools
down. Two compounding errors: (1) **source-code edits must be ASCII** - smart dashes survive
tool chains only as ASCII; (2) WP then asserted 'the codebase is ASCII by convention' WITHOUT
CHECKING - and the byte dump falsified it (the file legitimately uses UTF-8 box-drawing
dividers throughout; only WP's 0x97 was INVALID UTF-8). The right correctness check was 'valid
UTF-8', not 'is it ASCII'. **The same assert-instead-of-check lapse as the Rev Q overclaim, in
miniature** - check the file's actual encoding, do not assume its conventions. Fixed with a
BSD-safe, uniquely-named (the S10 lesson - generic tarball names invite stale-run ambiguity)
byte-strip; the file is valid UTF-8, tsc green.

## F. The durable finding - the world-logic pass spans BOTH tables

The headline of Rev R, the finding worth carrying: **the world-logic problem is not confined to
VARIANT_MAP's prop recipes - it is ALSO in addFixedElements's per-scene fixed structural
elements.** Both answer 'what belongs in this scene type'; both carried stale answers (a
cityscape behind every interior made sense when interiors were empty cream, wrong now that
brick one's atmosphere and the depth model fill that space). So the recipe-authoring /
world-logic pass master named is BROADER than the prop table:

- **VARIANT_MAP** - what props belong in each scene (barely re-authored; office got one prop
  dropped in brick three).
- **addFixedElements** - what fixed structural elements belong (the office skyline was the first
  instance addressed in Rev R).

Both currently carry pre-director assumptions. The pass authors both, per scene type. The office
skyline is instance one; the full pass is the real next phase - **distinct from the WP-04b art
pass** (haze, contact-shadow, BAND_RISE tuning - the LOOK of the world, not what belongs in it).

This is the mechanism-vs-content distinction master drew, made concrete: brick three finished
the MECHANISM (the engine CAN decide per-scene-type recipes from one place - real, proven,
golden-light). The recipe CONTENT (what each scene's recipe and fixed elements SHOULD be) is
barely authored. The office skyline proved the content gap is real and spans both tables.

## G. Carry-forward

- **The recipe-authoring / world-logic pass = the real next phase.** Per-scene-type content
  across BOTH VARIANT_MAP (props) and addFixedElements (fixed elements). The office skyline was
  instance one. Distinct from WP-04b art.
- **The framed-view build (deferred, scoped by the office render).** A back-wall-with-window
  primitive composed with HorizonStrip, office its first home. The office-without-horizon render
  showed it reads clean (not bare), so this is **optional polish, not urgent** - its own cut when
  a scene wants the corner-office view, not a rider on this correction.
- **Lab taste call: effectively closed.** The atmosphere washes lab's kept horizon; lab reads
  right as-is, GOLDEN_03 green. No drop needed unless a future render argues otherwise.
- **R3 (the 03c clamp re-judge) still OPEN** - no 03c cropped-atom beat in these renders. Carry.
- **The deferred Z.weather foreground band** (weather-over-props) - still its own cut when a real
  scene needs rain in front of a lab.
- **Integration merge** of the full WP commit set (brick one/two/three + this Rev R fix
  763449ca) into feat/54-arxiv via operator/master - owed.

## H. Ledger (Rev R)

WP-00...02 OK -> 03a/03c/03b OK -> 04a Part A/B OK -> 909 OK -> cut-1/cut-2/916/cut-2b OK
(Rev K) -> brick one OK (Rev L/M) -> brick two OK (Rev N/O) -> **brick three: THE SCENE
DIRECTOR - mechanism shipped + closed** (Rev P design, Rev Q close; steps dbe743c3 / 57512ccd /
44a45697 / 45741fe0) -> **Rev Q OVERCLAIM corrected: the office skyline was a HorizonStrip from
addIndoorFixed (a separate code path, named by replay after three theories fell), dropped from
windowless interiors, RENDER-VERIFIED, golden-clean (763449ca)** -> **the recipe-authoring /
world-logic pass (THE REAL NEXT PHASE - per-scene-type content across BOTH VARIANT_MAP and
addFixedElements; the office skyline was instance one)** -> WP-04b art pass. WP-05 (PixiJS) out
of scope.

**Brick three's mechanism is the achievement; the composed world is the work it unlocked.** The
engine can now decide per-scene-type recipes from one place - real, proven, golden-light. What
the recipes and fixed elements SHOULD be, per scene, is barely authored - the office skyline was
the first instance, and the still correctly caught that the authoring had not happened. Good
engine, unfinished world. The next phase is authoring the world the director can now compose.

**Next concrete action:** the recipe-authoring / world-logic pass - go through each variant's
recipe (VARIANT_MAP) AND fixed elements (addFixedElements) and author what belongs in that scene
type, render-verified per scene. The director made 'what belongs in each scene' an authorable
place; the work now is authoring it well. (And the integration merge of the WP commit set into
feat/54-arxiv, owed via operator/master.)
