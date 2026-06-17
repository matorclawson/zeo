# SOW — Phase-FX Fixture-Coverage Workstream · CONSOLIDATED STATE (Rev A)

**Status:** 🟢 LIVE — reflects what is shipped + rendered as of 2026-06-09.
**Supersedes:** every prior FX-905/906 draft (Rev 1, Rev 2, Rev 4, Rev 5). Those were
planning revisions for the notation/text-layout mount; that work shipped and the
workstream has since expanded to diagram, container, sidebar, living-backgrounds,
and world-prop-scene coverage. This is the single current reference.
**Parent:** Master SOW Rev 24 §V.7 (fixture-coverage discipline), §I, §II.
**Branch:** `feat/54-arxiv`. **`SCHEMA_VERSION` = 8** (frozen; additive optional
`CompiledMoment` fields do NOT bump it — proven repeatedly across this workstream).

---

## §0 — What this workstream is

A program of **installer tarballs** that (a) mount episode-authoring seams for
primitives that were harness-proven but had no authoring path in `@sa/comic-episodes`,
and (b) ship `fixture-*` coverage episodes that are simultaneously regression nets
**and** the canonical reference other Claudes read to learn what the system can do.

The render primitives already exist and are harness-proven. The work per feature is:
authoring schema → compiler passthrough → dispatcher → composition mount → coverage
fixture. For features whose seam already exists, the fixture is a **drop-only** tarball
(no engine, no edits).

**The discipline (hard-won, non-negotiable):**
- Recon on the real repo before building — never author a field/scene/prop from
  inference. Two separate rounds in this workstream shipped green-but-wrong because a
  model was assumed; both were caught and corrected by recon.
- Prove red→green in a sandbox against faithful real-byte fixtures before shipping.
- One tarball at a time, each independently green.
- `verify.sh` green is **necessary, not sufficient** — the bar is `make verify-full`
  PLUS an actual `make episode-render`, eyeballed. "Compiles" never means "renders what
  was intended" (see §3, the living-backgrounds lesson).
- Installer contract: deterministic `tar`; `install.sh` self-logs to
  `.sa-applied-tarballs.log`; built-in idempotent `--uninstall`; `verify.sh` is
  `/bin/sh`-safe with a compile gate.

---

## §1 — Corpus state (content/episodes, id-prefixed filenames)

The filename convention is now **`<id>-<slug>.md`** (id prefix mandatory — it resolves
the historical 905 collision and is how the Makefile finds episodes; see §6).

| id  | slug | surface | status |
|-----|------|---------|--------|
| 001 | memory-architecture | real episode | ✅ |
| 002 | loops-forever | real episode | ✅ |
| 900 | fixture-captions-coverage | captions | ✅ |
| 901 | fixture-furniture-coverage | furniture authoring | ✅ |
| 902 | fixture-attention-video-overlay | video overlay | ✅ |
| 903 | fixture-e2-paper-anchor | paper anchor | ✅ |
| 904 | fixture-code-narrated | code-block narration | ✅ |
| 905 | fixture-notation-text-coverage | notation kinds + term-binding | ✅ |
| 906 | fixture-text-effects-coverage | 9–10 text-layout primitives | ✅ |
| 907 | fixture-diagram-matrix-coverage | diagram seam + MatrixDiagram | ✅ |
| 908 | fixture-notation-boxes-coverage | notation container boxes | ✅ |
| 909 | fixture-sidebar-coverage | sidebar panel | ✅ |
| 910 | fixture-living-backgrounds-coverage | 9 living backgrounds (scene-driven) | ✅ |
| 911 | fixture-bg-showcase | per-moment auto-variety seed test | ✅ |
| 912 | fixture-world-prop-scenes-coverage | 8 world-prop scenes | ✅ |

Next free id: **913**.

---

## §2 — Shipped tarballs (all in /mnt/user-data/outputs, applied + committed)

Seam-building tarballs (schema + compiler + dispatcher + mount):
- `phase-fx-furniture-authoring` — furniture authoring gate (unblocked 901).
- `phase-fx-notation-mount` — notation kinds; NotationDispatcher (zIndex 71, E270); 905.
- `phase-fx-text-layout-mount` — 9 text-layout kinds; TextLayoutDispatcher (zIndex 70,
  E271); 906. Exports `MomentTextLayoutSchema`.
- `phase-fx-container-boxes` — notation boxes; ContainerDispatcher (zIndex 73, E272); 908.
- `phase-fx-sidebar-panel` — Sidebar; SidebarDispatcher (zIndex 74, E273); 909. The
  hardened engine template.
- `phase-fx-matrix-diagram` — `diagram:` discriminated-union field + DiagramDispatcher
  (zIndex 75, E274); 907. Paid the one-time comic-episodes→@sa/episode-visuals dep +
  `./diagrams` export (all future diagram primitives inherit it free).

Drop-only tarballs (seam already existed; fixture file only):
- `phase-fx-living-backgrounds` — 910. **Scene-driven** (see §3).
- `phase-fx-world-prop-scenes` — 912.

Dispatcher ladder (zIndex): TextLayout 70, Notation 71, CodeBlock 72, Container 73,
Sidebar 74, Diagram 75. Error codes: E270 notation / E271 text-layout / E272 container /
E273 sidebar / E274 diagram.

---

## §3 — The `visual.scene` model (the load-bearing correction this arc produced)

This was the most important finding of the recent work and is now fully documented by
three fixtures. The single field `visual.scene` is a **three-way overload**, and
`background.variant` is NOT the selector:

- **`EnvironmentDispatcher` renders `<NarrativeStage variant={scene} …>`.** The rendered
  backdrop is selected by **`scene`**, never by `background.variant`.
- **`visual.scene` accepts** (per `SCENE_FIELD_VALUES`):
  - one of **8 world-prop scenes** — `void, lab, office, outdoor, server-room,
    marketplace, factory, garden` — each a hand-composed static prop scene
    (`@sa/core` `buildScene` places anchored/suspended/orbital props per a recipe table
    in `sceneEngine.ts`; each has its own sky gradient + horizon, all genuinely distinct);
  - one of **9 living-background primitives** — `starfield, orbital-cluster,
    diamond-wave-lattice, boomerang-field, gradient-atmosphere, orbiting-satellites,
    infinity-dance, drift-field, marble-atmosphere` — animated, procedural;
  - the markers `auto` (first moment → pillar default) and `inherit` (carry previous).
- **`visual.background`** only tunes `palette` (one of `atomic, solar_radiance,
  blueprint, midcentury, lounge`), `opacity` (0..1), and an auto-stamped per-moment
  `seed`; it records `variant` in the IR but does NOT select the rendered primitive.
  For world-prop scenes the living layer is bypassed, so the background block is **inert**
  and should be omitted. For living backgrounds, mirror `scene` ↔ `background.variant`.
- **`backgroundPlan`** (frontmatter, glob→assignment) bulk-sets the background block
  (palette/opacity); it does NOT switch the rendered primitive.
- **`coverBackground`** (frontmatter) drives the cover only; there `variant` IS
  load-bearing (`resolveCoverBackground` reads it directly).

**The lesson, recorded:** fixture v1 of 910 set `scene: void` on every beat and selected
via `background.variant`. It compiled green and rendered the static `void` world-props on
every beat — "green but misleading." The fix was scene-driven authoring (mirroring
episode 001). `verify.sh` for scene fixtures now asserts each variant appears as a real
`scene:` line and that distinct scenes are authored distinctly — the regression can't
recur silently.

The `visual.scene` field is now fully covered by three non-overlapping fixtures:
**910** (the 9 living primitives), **911** (per-moment seed auto-variety), **912** (the 8
world-prop scenes).

---

## §4 — Vocabularies (current, byte-confirmed)

- PILLARS (6): architecture, operator-diary, stack-tools, business-case, community, metrics.
- SCENE_VARIANTS (8): void, lab, office, outdoor, server-room, marketplace, factory, garden.
- LIVING_BACKGROUND_VARIANTS (9): as listed in §3.
- SCENE_FIELD_VALUES = SCENE_VARIANTS ∪ LIVING_BACKGROUND_VARIANTS ∪ {auto, inherit}.
- PALETTES (5): atomic, solar_radiance, blueprint, midcentury, lounge.
- CAMERA_MOVES (6): static, push-in, pull-back, pan-left, pan-right, hold.
- Notation kinds: equation, theoremBox, algorithm, notationGlossary, citationPop,
  definitionBox, proofStep (+ term-binding via `termBindings`/`resolveTermStates`).
- Text-layout kinds (10): tagline, keyValueGrid, bulletReveal, numberedList, quotePull,
  codeSnippet, locationCard, valueCounter, badgeRow, sidebar.
- Diagram family: discriminated union on `kind`; `matrix` is the sole shipped member
  (T9/T11/T12/T13 append members + DiagramDispatcher cases).

---

## §5 — Coverage-fixture conventions (the proven template)

- `<id>-fixture-<surface>-coverage.md`, `format: moments`, 900-range id, id-prefixed
  filename, slug WITHOUT the id prefix.
- Self-documenting prose header = the canonical reference for the surface (catalog +
  authoring syntax), written from real bytes, not inference.
- `characters: [profrod]` + `compilerOptions.disable: [W002]` when no character appears
  (profrod satisfies the non-empty characters rule but never enters a beat). Add `W015`
  to the disable list if a long all-inherit run should capture zero-warning.
- Zero-API: every beat `audio: hold` (deterministic from seed+frame), except where a
  single live beat is the explicit point (905's one ASR beat — paid once, cached).
- An empty/negative closer where the surface has a meaningful "nothing" state.
- `verify.sh`: presence + per-item coverage asserts + a distinctness/anti-regression
  tripwire where applicable + live `content:gen` + `make episode-compile`.

---

## §6 — Makefile episode-key convention (corrected this session)

`make episode-render`/`episode-compile` resolve `episode=` against the **full filename
stem including the id prefix**, e.g. `episode=912-fixture-world-prop-scenes-coverage`
(NOT the bare slug). A `verify.sh` that compile-gates with the bare slug fails to find
the file. **Fix applied going forward:** verify.sh passes `episode="<id>-<slug>"`. The
910/911/912 verify scripts should use the id-prefixed key; this is the only known defect
left from the scene arc and is cosmetic (the fixtures themselves render correctly).

---

## §7 — Open threads (operator-directed; not started)

1. **`getSceneComponent` reveal components** (Shelves, Pipeline, Graph, Inventory,
   ZoomStack, SplitReveal) live in `@sa/render-remotion/src/scenes` but are **unwired
   into comic-episodes** (zero references to `getSceneComponent`/`SceneProps`/
   `transitionPhase`). This is a fourth, separate thing also called "scene." Decision
   still open: (a) they render in `@sa/comic-slides` and the fixture belongs there;
   (b) wire them into comic-episodes as a real seam+dispatcher build (matrix-sized);
   (c) deprecate like `@sa/animated-comic`. Not built; would be id 913 if pursued.
2. **§V.7 ledger reconciliation** in the master SOW: flip 905/906/907 to ✅; add rows
   for 908, 909, 910, 911, 912; record the 905-collision fix + the id-prefix filename
   convention; bump future diagram-primitive id reservations past 912.
3. **verify.sh episode-key fix** for 910/911/912 (§6) — trivial, bundle with the next cut.

---

## §8 — Backlog (carried, lower priority)

- Opportunistic StageEvent coverage fixture (bubbles / camera moves / character variants)
  — the remaining incidental §V.7 gap; doubles as RT-00 fold input.
- T9 point-cloud-diagram: the diagram seam now accepts a 2nd union member — the primitive
  is the only work; plumbing is paid.
- Out-of-lane/blocked: video-human materialize fixture (MS-08 gate); next MS stage
  (translate → resolve-overlays); RT-00 recon.

*End — Rev A. The notation/text-layout mount that the old 905/906 SOWs planned is
shipped; the workstream now spans 900–912 with the `visual.scene` model fully documented
and self-guarding. The standing rule that earned its keep twice this arc: recon before
building, and "renders correctly" — not "compiles" — is the bar.*
