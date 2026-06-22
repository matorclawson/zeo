---
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-s.md
  (next rev after rev-r). Rev R named the recipe-authoring / world-logic pass as the
  real next phase and shipped its first instance (the office skyline / addFixedElements).
  Rev S is the SECOND instance: the ether-vocabulary leak - abstract concept-forms
  (atoms, starbursts, nodes, the floating pill, the floating banner) appearing IN physical
  scenes, a category error. The durable headline is master's two-world rule, made
  first-class on floorTreatment. Code-complete (lint:ci + tsc clean, 68/68); the all-7-scene
  render verdict is owed before close. ASCII-only per the Rev R 0x97 lesson. For master.
---

# SOW - Phase WP (Rev S - the world-logic purify: ether vocabulary stays in the ether world)

> **The world-logic pass, instance two: the ether-vocabulary leak.** Rev R's office skyline was
> instance one (a fixed structural element in the wrong scene). Rev S is the same class at the prop
> level: abstract ETHER vocabulary (orbital atoms, starbursts, credential-nodes, the floating
> WorkflowCapsule pill, the floating BoomerangBanner) was appearing IN physical scenes
> (lab/office/server-room/factory/marketplace/outdoor/garden), where a floating atom behind a desk
> reads as a category error - the same incongruity as the skyline. The fix is NOT deletion: master's
> two-world rule says the same element belongs in a different world. The purify keeps each world's
> vocabulary in its world. Code-complete; the all-7-scene render verdict is owed before close.

**Worktree:** `sovereignagents-wp/` @ the Rev S commit set (orbital strip `3196a734` + re-bless
`9cf564e1`, then the complete purify + mote removal + test re-point + pill relocation) - **purify
code-complete, lint:ci + tsc clean, 68/68; render-verify of all 7 physical scenes OWED.**

---

## A. The durable headline - two worlds, first-class on floorTreatment (master's framing)

The finding worth carrying, bigger than any single scene: **there are two valid worlds, each with its
own vocabulary, and the bug is a CATEGORY LEAK - not junk to delete.**

- **PHYSICAL** world (rooms + exteriors): floors, walls, ceilings, room-appropriate objects - desks,
  shelves, pipes, kiosks, trees, benches, lamps.
- **ETHER** world (void + the living scenes): free-floating abstract forms - atoms, orbitals,
  starbursts, diamonds, capsules - where explanations and the visualization machinery live, SHARED
  with HUD-5.

A floating atom in the void is beautiful; the same atom behind an office desk is incongruous. **Same
element, different world - the believability lives in the consistency.** The registry already exists:
`floorTreatment` classifies `tiled`+`ground` = PHYSICAL, `none` = ETHER. The two-world split is
90 percent built; Rev S makes the leak unconstructable by keeping the ether vocabulary out of the
physical recipes.

A sharpening the operator added, banked: **world membership is set by PLACEMENT and PROPORTION, not
just shape.** A banner that hangs on something is physical street decoration; the same banner floating
is ether. So purify has two moves - STRIP (ether kinds) and RE-RIG (float -> hang, a grow-phase
build). BoomerangBanner is instance one of re-rig: stripped now (it floats), returns as a hung banner
in grow.

## B. What shipped - the purify, all three slots + both fixed-element paths

The leak was in MORE places than the first pass found - the cut widened correctly as each render and
recon exposed the next site (the honest as-built; see section E for the discipline ledger):

- **Orbital slots (all 7 physical recipes):** emptied. Every physical orbital slot was 100 percent
  ether (OrbitalDecoration/StarburstOrnament/CredentialNode/AtomicSun/KidneyShape/BoomerangShape). SAFE
  + draw-neutral: `placeOrbital`'s `if (kinds.length === 0) break` places zero, consumes zero rng
  draws, so anchored/suspended stay byte-identical.
- **Suspended slots:** WorkflowCapsule (the pill) removed from lab + factory; BoomerangBanner (floats)
  removed from marketplace + outdoor + garden. The mixed slots kept every physical prop (DataPipe,
  WallPanel, Signpost, StreetLamp, OrbitalCloud).
- **Both indoor fixed-element paths:** the ambient OrbitalDecoration atom-mote removed.
  `addIndoorFramedFixed` (office/server-room/factory) is now a documented no-op placeholder for
  grow-phase physical upper-space props; `addIndoorFixed` (lab/marketplace) keeps its HorizonStrip
  (the Rev R taste call) and drops only the mote.

**KEPT as physical (by SVG read or operator ruling - the name is not the verdict):** OrbitalSculpture
(plaza art, operator ruled), DispatchBox (a mailbox - rect body + letter slot, NOT an ether box; the
name misled, the SVG ruled), DataPipe (a conduit with flow-arrow diamonds - real infrastructure),
OrbitalCloud (a cloud), BoomerangShrub (a plant), AtomicLamp (a lamp despite the name), HorizonStrip
where Rev R wanted it. **UNTOUCHED:** void + LIVING_VMAP keep their full ether vocabulary.

## C. The pill - relocated to the ether world (kept, not retired)

Removing WorkflowCapsule from physical scenes orphaned it from EVERY scene (void and LIVING_VMAP never
carried it - the purify only removed it from physical). The pill was also the witness for the WP-03b
promotion/cure golden tests (buildScene(LAB)[8] === WorkflowCapsule). This was escalated to master as
a feature-test-vs-world-rule collision; master ruled the two decisions are INDEPENDENT (section D).

**The pill decision (operator's eye, master delegated): KEEP + relocate to void.** A floating capsule
is ether vocabulary by placement/proportion - it belongs in the ether world. Relocating it (into
void's suspended slot) is the 'same element, different world' principle the whole purify is built on,
and it GROWS the ether vocab shared with HUD-5. Data confirms it places (opacity 0.633, the most
opaque prop in void's replay). **Carry-forward:** the pill was not visible in one void still despite
the high opacity - a visibility investigation (occlusion / crop / position), recorded as a follow-up,
not a blocker. The data says it renders; the one still is inconclusive, not a falsification.

## D. The test re-point - master's ruling, decoupled from the pill (the durable fix)

The 3 failing WP-03b tests were pinned to a WorkflowCapsule at lab[8]; the purify relocated the pill,
orphaning them. **Master ruled the tests and the pill are INDEPENDENT - do NOT re-home the tests onto
the pill's new location** (that would re-create the exact coupling that caused the orphan).

The decisive fact (WP established, master ratified): **promotion is POSITION-based, not kind-based.**
`resolveSuspendedLayer` promotes any suspended prop that lands the foreground slot, regardless of kind
- the pill was never special-cased, it was an incidental witness. A test pinned to WorkflowCapsule was
testing the wrong invariant. The real contract is 'the foreground suspended slot promotes regardless
of kind.'

**The re-point (master's intent, with a refinement WP surfaced):** master suggested a purpose-built
fixture SCENE. The recon found `VARIANT_MAP` is `Record<BackgroundVariant, ...>` - EXHAUSTIVE over the
type union, direct lookup - so a fixture variant cannot be test-only; it would ship. WP achieved
master's actual intent (test the mechanism against a controlled, deterministic subject, decoupled from
vocabulary) more cleanly via **direct mechanism unit tests:**
- `resolveSuspendedLayer` tested with a controlled STUB rng (bool -> true forces the promotion coin):
  the position-gate invariant (index >= 1, not-already-promoted, coin hits -> foreground), kind-agnostic.
- `applyPromotionCure` tested as a PURE function (it takes no rng - structurally cannot draw): all three
  cure branches direct (no-band -> foreground stays; band-collides + repulse -> x moved, z foreground;
  attenuate -> background, dimmed).

These reference no kind, no scene, no VARIANT_MAP entry - **they can NEVER be orphaned by a vocabulary
change.** That permanently ends the 'the world pass moved my test's subject' class. Surfaced to master
as a refinement of the fixture-scene approach, not a contradiction - if master prefers an
integration-level fixture despite the shipping-pollution tradeoff, that is a re-ruling. GOLDEN_03
re-pinned to the clean 8-row physical lab (-pill -mote). Added a world-rule assertion test: the
purified lab carries NO ether vocabulary (a re-leak now fails loudly). 68/68 green (up from 65 - the
re-point ADDED coverage).

## E. The discipline ledger - what the build cost and what caught it

Rev S took many gated rounds; the honest record, because the pattern generalizes:

- **The orbital strip missed server-room (quoted key).** server-room is `"server-room":` (quoted, for
  the hyphen); the installer's bare-key pattern silently skipped it AND the count guard said '6 want 6'
  when there are 7 physical recipes - the guard validated an incomplete strip against a target that had
  already dropped server-room. **The RENDER caught it** (server-room rendered heavy ether while the
  data-recon read it clean). When render and recon disagree, the recon is wrong.
- **The ether vocab was in THREE slots, not one.** The first pass stripped only orbital; the pill and
  banner live in suspended, the mote in fixed elements. Each render/recon exposed the next site; the cut
  widened to the complete purify.
- **Count guards must MEASURE their expected value, not GUESS it.** Three false-stops from guessed
  targets: '6 want 6' (server-room), 'before-4' BoomerangBanner (counted untouchable type-union +
  registry + LIVING_VMAP + void occurrences), 'want 1 HorizonStrip' (there are 2 -
  addOutdoorFixed's, legitimately). Each time the EDIT was right; my guard's NUMBER was an assumption.
  The guards correctly stopped; the targets were unchecked. **This is the same failure as the Rev Q
  overclaim and the Rev R 0x97 'is it ASCII' assumption - a guard or recon that ASSERTS its expected
  value instead of READING it from the bytes. Banked, self-applied at the guard level.**
- **A fix at the error site must check for sibling instances from the same cause.** The mote removal
  orphaned unused params in BOTH indoor functions; fixing one left the other (lint caught it). Same
  shape as the strip that cleaned 6 recipes and missed the 7th.
- **Do not classify a prop you have not rendered.** DispatchBox (guessed 'ether box' from the name) is
  a mailbox; AtomicLamp is a lamp despite 'Atomic'. The SVG decides, not the identifier.

Every gap was caught by a gate or a render before a bad commit or push. The world rule is now ALSO a
test (section D), so the purify is protected against regression - structural-over-behavioral.

## F. Status - code-complete, the render verdict OWED (the Rev Q discipline)

Rev Q overclaimed a render result it had not read off pixels; Rev S does NOT repeat it. The purify is
CODE-complete (lint:ci + tsc clean, 68/68), but **the all-7-physical-scene render verdict is OWED
before this rev closes.** The render is the verdict: do the physical rooms now read as clean physical
PLACES (no ether swarm), and do the ether scenes (void/living) read unchanged? Server-room and factory
especially - they exposed every gap this cut. This rev is filed as a PROGRESS rev (the world rule
established + purify code-complete + test re-point + pill relocation), NOT a close - the close is the
render verdict plus the integration merge.

## G. Carry-forward

- **The all-7-scene render verdict - OWED.** The purify's aesthetic gate. Read each physical room
  clean, ether scenes unchanged, before claiming. Then close.
- **The pill visibility investigation.** WorkflowCapsule places in void at opacity 0.633 but was not
  visible in one still - occlusion / crop / position. A follow-up read, not a blocker (data says it
  renders).
- **The GROW half of the world-logic pass** (master named): physical world needs missing scenes
  (university hall, classroom, house) + room props (ceiling/wall/signage - addIndoorFramedFixed's no-op
  is the placeholder); ether world needs richer abstract vocabulary (shared with HUD-5). Scoped by
  VISIBLE incongruity (the render flags which scenes read wrong), each scene its own render-verified
  investigation - NOT an exhaustive author-everything sweep.
- **The re-rig move** (the placement-determines-world principle): BoomerangBanner stripped as floating
  ether; grow-phase re-rigs it as a HUNG banner (physical street decoration). The first instance of a
  prop that is physical-if-placed-right, ether-if-floating.
- **The framed-view build** (deferred from Rev R): a back-wall-with-window primitive, office its first
  home; the office render showed it is optional polish, not urgent.
- **R3 (the 03c clamp re-judge) still OPEN** - no 03c beat in these renders. Carry.
- **The deferred Z.weather foreground band** (weather-over-props) - its own cut when a scene needs rain
  in front of a lab.
- **Integration merge** of the Rev S commit set into feat/54-arxiv via operator/master - owed (Rev R's
  763449ca already merged via b5e39453; the Rev S commits owed next).

## H. Ledger (Rev S)

WP-00...02 OK -> 03a/03c/03b OK -> 04a Part A/B OK -> 909 OK -> cut-1/cut-2/916/cut-2b OK (Rev K) ->
brick one OK (Rev L/M) -> brick two OK (Rev N/O) -> brick three: THE SCENE DIRECTOR - mechanism shipped
+ closed (Rev P/Q) -> Rev Q overclaim corrected: the office skyline (Rev R, 763449ca) -> integration
merge (b5e39453, HUD-5 unblocked) -> **the world-logic purify: ether vocabulary stays in the ether
world (THIS REV - instance two of the pass; all 7 physical recipes + both fixed-element paths purified;
the pill relocated to void; the WP-03b tests re-pointed to direct position-based mechanism tests,
decoupled from the pill forever; world-rule now a test; 68/68; RENDER-VERIFY of all 7 OWED, not a
close)** -> the GROW half (missing scenes + room props + richer ether vocab, scoped by visible
incongruity) -> WP-04b art pass. WP-05 (PixiJS) out of scope.

**Brick three's mechanism was the achievement; the world-logic pass is authoring the world it can
compose.** Rev R named the pass and shipped instance one (the skyline); Rev S ships instance two (the
ether leak) and establishes the durable rule that makes the leak unconstructable: two worlds, each
with its vocabulary, the ether vocabulary kept in the ether world. The render verdict closes it.

**Next concrete action:** render all 7 physical scenes (the purify verdict - rooms read as clean
physical places, ether scenes unchanged, operator's eye, server-room/factory especially); on a clean
verdict, push the Rev S commit set and request the integration merge into feat/54-arxiv; then the GROW
half opens, scoped by what the next renders flag as reading wrong.
