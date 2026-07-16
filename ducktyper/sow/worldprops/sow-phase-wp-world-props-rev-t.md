# SOW Phase WP - World Props & Scene System - Rev T (GROW: interior ceilings + factory props + the placement-architecture finding)

## Status: PROGRESS rev (GROW-1 + GROW-2-factory render-verified; the placement fix designed, pending master; all uncommitted, held for the clean-architecture landing)

**Worktree:** `sovereignagents-wp/` @ the GROW-2 factory tip - GROW-1 ceilings + GROW-2 factory props
built and render-verified on the operator's eye, the placement-architecture fix designed and recon-
corrected (pending master's corrected ruling). All gates green throughout (tsc the oracle, lint:ci, 68/68,
GOLDEN_03 green). **Uncommitted by design:** the placement architecture settles FIRST (the director should
own fixed-element placement), so the GROW-1 + GROW-2 + placement-fix commit set lands together on the
clean model rather than committing the hard-coded ceilings then refactoring them.

## A. The GROW frame (where the pass turned from PURIFY to GROW)
Rev S closed the PURIFY half (ether stripped from physical scenes, the pill retired on the render verdict,
all 7 render-verified, 68/68). Rev T opens the GROW half. GROW is scoped by VISIBLE INCONGRUITY - the
render names the target, WP does not theorize it. The operator's eye on the post-purify renders named two
gaps: (1) the windowless interiors are empty in their upper ~45% (the ceiling/wall zone above the props),
and (2) the interiors read BASIC vs the polished outdoor scenes. Both became GROW instances, each
design-first (the Rev-N/P pattern: surface the design, master rules, then build).

## B. GROW-1 - interior upper-band ceilings (built, render-verified, office re-cut owed)
**The finding:** floorY ~437, props anchor at/below it, so y:0-437 (the top ~45%) is empty in the
windowless interiors. The purify left `addIndoorFramedFixed` a documented no-op - the ready hook.
**Master ratified** (all 5 calls) the upper-band vocabulary as full-width low-opacity background structure
on the HorizonStrip model, with the sharpening that distinctness-at-low-opacity is a RENDER gate (a tray,
a girder, a grid must not collapse into "a faint horizontal thing"). **Built:** three SVG components with
DISTINCT geometry - CeilingTray (server-room: cable-tray rail + drop cables + indicator dots), GantryBeam
(factory: diagonal-braced truss + rivets + work-lights), CeilingGrid (office: tile lattice + recessed
panels). Lockstep across core union + PROP_CLASS.ORBITAL (nominal, like HorizonStrip) + brand parallel
list + render cases + the addIndoorFramedFixed placement. **Render verdict (operator's eye):** server-room
CeilingTray reads great (ships); factory GantryBeam stands; **office CeilingGrid reads as an unclear grid
(re-cut owed** - fewer/larger tiles, distinct recessed lights, maybe a perspective hint - folds into
GROW-2's office work). GOLDEN_03 green (lab routes to the unchanged addIndoorFixed - golden-light).

## C. GROW-2 factory-first - scene-native interior props (built, render-verified "improved")
**The finding (recon-confirmed):** the interiors share ONE thin ~6-prop tech vocabulary (ComputeStack,
OperatorDesk, RetroScreen, ModularShelf, WallPanel, DataPipe), so they do not read as distinct rooms -
factory literally rendered 3 ComputeStacks (server racks in a factory, the operator's exact complaint).
Outdoor reads polished because it has 15 distinct native anchored kinds PLUS reuse. **Master ratified**
(all 6 calls) authoring 2-3 scene-native props per interior with reuse, STAGED factory-first (the worst
case proves the approach before ~1000 lines), with the sharpening that silhouette-distinctness is the gate
(props must read scene-distinct from their SILHOUETTE, not just the kind name - RobotArm = a jointed
reaching arm, StampingPress = a heavy vertical hammer, NOT rounded-rect boxes). **Built (factory):**
StampingPress + RobotArm with distinct silhouettes on the AutomationWorkshop idiom; factory.anchored
re-authored (3 ComputeStacks dropped -> StampingPress + RobotArm added, AutomationWorkshop x2 +
OperatorDesk + ModularShelf kept). Lockstep across core union + PROP_CLASS.ANCHORED (REAL this time -
budget-placed) + kindProps (active states) + brand PROP_GRAMMAR.ANCHORED + render cases. **Render verdict
(operator's eye): factory "looks improved"** - the silhouettes read, the new-native-props approach works.
GOLDEN_03 green (factory's recipe change does not touch lab). The proven style UNLOCKS propagation to lab/
office/server-room (master's gate: factory's verdict gates the rest).

## D. The placement-architecture finding (the director should own fixed-element placement)
**The operator flagged, while approving factory:** prop placement should be the scene director's job, not
hard-coded. **The recon traced it:** buildScene runs two placement paths - the DIRECTOR path
(placeAnchored/Suspended/Orbital read the VARIANT_MAP recipe + BUDGETS, disperse positions - what factory's
floor props correctly use) and a HARD-CODED path (addFixedElements, a switch pushing full-width elements -
HorizonStrip, the ceilings - at explicit coords). The full-width fixed elements have NEVER been in a recipe;
they are hard-pushed because VARIANT_MAP has no slot for them. **Master ratified** (all 4 calls) adding a
`fixed` recipe slot so the director owns the which-fixed-element-per-scene decision (brick-three's own
principle - the recipe owns scene content - applied to the one place it was not), with the slot type
allowing a future per-scene-y override, the component owning its natural band, and behavior-preserving
proven by replay+diff (the y-match: component-default-y must == the switch's explicit-y).

**The correction (recon found the premise too simple):** the fixed pushes are NOT kind+default-y. They
split:
- INTERIORS (ceilings + lab/marketplace horizon): simple, constant-value, ZERO-rng pushes. BUT the
  switch values differ from component defaults (HorizonStrip pushed at y:floorY/opacity:0.24, component
  defaults y:420/opacity:1; ceilings pushed at y:0, components default 70-96). So the slot must carry the
  PRESERVED values {kind, y, opacity}, not bare kinds - the mismatch master flagged is REAL and needed NOW,
  not just hypothetically.
- OUTDOOR/GARDEN: a composed, RNG-CONSUMING group (hills + horizon + clouds at jittered y, ~10-20 rng
  draws in order). NOT a list of kinds - forcing it into the slot would lose the composition or change the
  rng order (shifting the whole transcript). WP's lean: it stays a named composition the reader dispatches
  (the recipe declares WHICH composition; the composition fn owns its rng internals).
This correction is surfaced to master (the corrected slot type + the composed-group boundary) before
building. The hard-coded switch is still deleted; it is replaced by (recipe-driven simple pushes with
preserved values) + (recipe-declared composition dispatch).

## E. The design-first discipline this rev held (3 master ratifications, no byte moved before ruling)
Every GROW cut surfaced its design to master BEFORE implementation: GROW-1's upper-band vocabulary,
GROW-2's scene-native prop vocabulary + factory-first staging, and the placement-architecture fix (then
its recon-correction). This is the Rev-N/P pattern - the architect rules the cross-cutting decisions (what
belongs in each scene, the slot's data model) before the implementer builds. Master's sharpenings shaped
each build: distinctness-at-low-opacity (GROW-1), silhouette-distinctness (GROW-2), the y-match for
behavior-preserving (the placement fix). The render is the verdict every time (server-room ships, office
re-cuts, factory improved) - no "reads right" claim WP did not read off the operator's eye.

## F. Lessons banked this rev
- **iconv is an UNRELIABLE UTF-8 oracle.** `iconv -f UTF-8 -t UTF-8` false-alarmed "BAD UTF-8" on a valid
  file (a locale/buffering quirk). The authoritative check is Python `data.decode('utf-8')` - it finds the
  exact invalid byte offset, or confirms validity. All gates now use the Python check, not iconv. (The
  discipline held: WP STOPPED on the flag rather than building on a possibly-bad file, verified, and turned
  the false alarm into a banked lesson - stopping was right even though the flag was wrong.)
- **The y-match is where a "behavior-preserving" refactor most easily isn't.** The recon measured the
  switch's explicit y/opacity vs the component defaults and found they DIFFER (HorizonStrip floorY vs 420,
  0.24 vs 1) - so the slot must preserve the switch values, not use component defaults. Measuring the
  expected values from the bytes (not assuming kind+default) caught the design flaw BEFORE building. The
  assert-vs-check discipline, applied to a refactor where the values are the whole game.
- **Recon the EXACT values before a behavior-preserving refactor.** "Route fixed elements through a recipe"
  sounded like kind-naming; the bytes showed rng-consuming composed groups + value mismatches. Reading the
  ground truth (every push's exact kind/x/y/opacity/rng) reshaped the design from "a list of kinds" to
  "preserved-value entries + a composition dispatch." Same family as "do not classify a prop you have not
  rendered" - read the ground truth, do not assert from a partial model.
- **The same-element-right-place principle, third instance.** The factory's server racks were not deleted -
  they moved to server-room where they read correctly (ComputeStacks belong in a server room). Same as the
  pill (to ether) and the planned banner re-rig (float -> hung): the fix is often "this element belongs in
  the scene where it reads right," not "remove it."

## G. Carry-forward (the GROW half continues)
- **The placement-architecture fix:** build the corrected `fixed` slot ({kind,y,opacity} + the floorY
  sentinel; outdoor's composition dispatched by name) on master's corrected ruling, replay+diff to prove
  byte-identical (the values preserved), render the fixed-element scenes to confirm unchanged. Then the
  hard-coded switch is gone and the director's ownership is complete.
- **Propagate GROW-2 to the other 3 scenes through the clean slot:** server-room PatchPanel; lab FumeHood +
  LabInstrument (this RE-BLESSES GOLDEN_03 - lab's recipe changes - the owned Rev-H two-commit, diff-
  confirmed); office FilingCabinet + WaterCooler (reused office+lab). Each render-verified per-scene.
- **Office is the heaviest scene:** new props + a backdrop (office has atmosphere:null - give it
  gradient-atmosphere, render, defer a richer interior variant unless the render proves it insufficient) +
  the CeilingGrid re-cut all land together - judge office's whole read at once.
- **The commit set:** GROW-1 ceilings + GROW-2 props + the placement fix land together on the clean model,
  then push + integration merge into feat/54-arxiv (operator/master).
- **GROW further:** missing scenes (classroom/house/hall); the BoomerangBanner re-rig (float -> hung,
  placement-determines-world); richer ether vocab shared with HUD-5.
- Deferred: the framed-view build (office window, its own cut, content-demand-triggered); R3 (03c cropped-
  atom clamp re-judge) still open; the office backdrop richer-variant (gated on the render).

## H. Ledger
WP-00...02 -> 03a/03c/03b -> 04a -> 909 -> cut-1/2/916/cut-2b (Rev K) -> brick one (Rev L/M) -> brick two
(Rev N/O) -> brick three: THE SCENE DIRECTOR (Rev P/Q) -> office skyline (Rev R) -> integration merge ->
world-logic purify: ether stays in ether (Rev S - pill retired on the render verdict, tests re-pointed,
all 7 render-verified, 68/68, filed+corrected+pushed) -> **GROW (Rev T - THIS: interior upper-band
ceilings built [server-room ships, office re-cut owed, factory stands]; factory-first scene-native props
built+render-verified "improved" [StampingPress/RobotArm replace racks]; the placement-architecture finding
[the director should own fixed-element placement - the `fixed` recipe slot, design ratified then recon-
corrected to carry preserved values + dispatch outdoor's rng-composition, pending master's corrected
ruling]; all uncommitted, held for the clean-architecture landing; 3 design-first master ratifications,
render-is-the-verdict throughout)** -> propagate GROW-2 to lab/office/server-room through the clean slot
(owned GOLDEN_03 re-bless when lab's recipe changes) -> GROW further (missing scenes + the re-rig + richer
ether vocab) -> WP-04b art pass. WP-05 (PixiJS) out of scope.
