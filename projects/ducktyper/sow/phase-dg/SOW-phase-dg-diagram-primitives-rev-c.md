# SOW — Phase DG · Rev C — T9 `point-cloud-diagram`: recon complete, design ratified, build in progress

**Status:** 🟢 ACTIVE. **Ratified by Master** (first delivered as a mis-named `rev-b` that collided with an existing file; re-minted here as the unique `rev-c` for idempotency — see DG-D9). Recon done; the four design points are **ruled** (see §3); the pure layout core is **built and golden-green in the sandbox** (§4.1). **Both anchor reads are now in hand** (§8) — next action is assembling the one `phase-dg-point-cloud` tarball. This Rev supersedes Rev A's open design questions with ratified decisions and records the as-built recon. **Where this doc disagrees with the live repo, the live repo wins.**
**Owner:** Phase DG (implementing-Claude). **Master Claude** ruled the design points (§3). **Operator:** riverar (macOS/zsh).
**Branch / worktree:** platform repo, worktree `sovereignagents-dg` on branch **`feat/dg-diagrams`** (forked from `feat/54-arxiv` @ `1c4c37fc`). Created Master-nodded; PR's back to integration per Rev 29 §8.2. Confirm with `basename "$PWD"; git rev-parse --abbrev-ref HEAD` (expect `sovereignagents-dg` / `feat/dg-diagrams`) before any git action.
**Parent docs:** Rev A (kickoff); Master State Rev 29 §2 (critical path), §7 inv. 3 (pure-core/shell) + inv. 5 (named addressable elements). **`SCHEMA_VERSION` = 8, frozen** (`packages/episode-ir/src/constants.ts`).

---

## 0. CONTINUITY — if you are a fresh Claude resuming this, read this first

**Where we are in one paragraph.** T9 is the first of four missing diagram primitives (T9 point-cloud → then T11 sequence, T12 graph, T13 distribution, all on the same template). The framework (T7) and the worked template (T8 `MatrixDiagram` + `attention()`) are shipped; T9 mirrors T8's *seam wiring* but does the pure-core/shell split T8 skipped. Recon is complete and every load-bearing question is pinned to live bytes (§2). Master has ratified all four design points (§3). The pure layout core `pointCloudDiagramLayout.ts` is written and passes 22/22 golden assertions in the sandbox (§4.1). The only thing between here and cutting the one `phase-dg-point-cloud` tarball is two exact-anchor reads for the modified files `validate/fx/diagram.ts` and `diagrams/index.ts` (§8) — design is settled, this is just count==1 anchor bytes.

**The loop.** Implementing-Claude has **no repo access**; the operator runs copy-pasteable bash and pastes results/renders back. Prototype + prove mechanics in a sandbox, ship **one idempotent uniquely-named tarball** (`phase-dg-*`), operator applies. **APPLY ≠ COMMIT.** Master rules design/shared-contract points via committed SOW revs (this doc). **If it is not in the SOW, it does not exist.**

**Env quirks (learned the hard way — do not re-discover):**
- **`cat` is aliased to `bat` and PAGES — it silently truncates long files at the `:` less-prompt and a script paste shows EMPTY output.** Use `sed -n '1,Np'` or `printf` for reads, never `cat`. (Same class as `find`→`fd`: a reader alias eats output.)
- `find` is aliased to `fd` — use `/usr/bin/find`.
- Run `git log` / `git status` / greps as **separate pastes** — compound blocks silently no-op.
- zsh **history-expands `!`** and **glob-errors bare `--include=*.ts`** ("no matches found") — quote globs: `--include='*.ts'`.
- Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 — known mismatch; unrelated cross-repo red is OUT OF SCOPE (don't fix; don't call the gate green if the log shows `make: *** Error 2`).
- Repo reformats applied files (Prettier hook) → **marker-append** edits keyed on stable comment markers, never whitespace-fragile anchors.
- `$SA_MEDIA_ROOT` = `/Users/riverar/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo.
- **SOWs repo** (separate from the platform repo): `~/r/p/s/sovereignagents-sows/`; this Rev lives at `sow/phase-dg/`.

**Fresh-session first moves** (separate pastes): `git log --oneline -15`; `git status`; `grep -c . .sa-applied-tarballs.log`; `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`); confirm worktree+branch.

**DONE:** worktree created; full recon (§2); design ruled (§3); pure core + golden test written and **green 22/22** in sandbox.
**NEXT (the exact resume action):** get the two `sed -n` anchor reads in §8, then assemble + sandbox-prove + deliver the `phase-dg-point-cloud` tarball per §4–§6. Build nothing that contradicts §3 without a new Master ruling.

---

## 1. The task (recap)

Convert arXiv→episode needs native, term-bindable explanatory diagrams; the vocabulary is **one-fifth built** (T7 framework + T8 matrix only). T9 `point-cloud-diagram` covers embeddings / RAG / semantic-search: dots in a bounded space, named colored clusters, an optional cosine-similarity overlay between two named points. **Critical-path** (Rev 29 §2) and a **T15 unblocker** (the Term-Binding limb needs native named diagram elements). T11/T12/T13 reuse this exact template afterward.

---

## 2. Recon findings (live bytes — `file:line`)

### 2.1 — The T8 chain (the template)
`packages/episode-visuals/src/diagrams/`: `DiagramPrimitive.ts` (T7 base types), `MatrixDiagram.tsx` (primitive), `helpers/attention.ts` (domain helper), `*.discovery.md` (4 H2s each), `discovery.manifest.json` (`{primitives:["MatrixDiagram"], helpers:["attention"]}`), `termBindingHooks.ts`, `NoOpDiagram.tsx`, `index.ts` (barrel), `README.md`.
- **Base interface** (`DiagramPrimitive.ts`): `DiagramPrimitiveProps { startFrame?, holdFrames?, style? }`; `DiagramPhase = "build"|"reveal"|"hold"|"unbuild"`; `DiagramFrameClock`. T9's `PointCloudDiagramProps extends DiagramPrimitiveProps`.
- **No pure core in T8** (`MatrixDiagram.tsx`): `useCurrentFrame()`/`useVideoConfig()` are in the component body (`:538–539`); geometry is interleaved in JSX; only leaf helpers (`normalizeScale`, `clamp`) are module-pure. The `staticHold` short-circuit lives in the shell's `resolvePhaseRamps(staticHold, frame, startFrame, fps, holdFrames)` (`:490+`, `staticHold→{buildT:1,revealT:1,unbuildT:0}` at `:496`). **→ T9 introduces the pure core T8 lacks** (Acceptance #2, inv. 3).
- **Lifecycle tokens** (`packages/render-remotion/src/tokens.ts`): `DIAGRAM_TIMINGS = {build:400, reveal:600, hold:3000, unbuild:300}` (ms); `diagramPhaseFromFrame(localFrame, fps, holdFrames?)`; `NOTATION_COLORS {equationRest,equationDim,equationHighlight}`.
- **Helper contract** (`helpers/README.md`): pure `(input)→Props`, return type names exactly one primitive, ships sibling `.discovery.md` (4 H2s), listed in manifest `helpers`. May pass through `driver`/`startFrame`/`holdFrames`, presets, term-id overrides. Helpers need no harness coverage (tested via the primitive's).

### 2.2 — The IR/authoring seam = Master's **shape (a)** (typed union member)
- IR: `packages/episode-ir/src/schema.ts:464` `MomentDiagramSchema = z.discriminatedUnion("kind", [ <matrix arm> ])`; arm comment `:452–455` states the contract verbatim: *"T9/T11/T12/T13 each APPEND one member here + one case in DiagramDispatcher — the `diagram` field never changes shape."* `CompiledMoment.diagram: MomentDiagramSchema.optional()` at `:602`. `export type MomentDiagram` `:513`. Re-exported `types.ts:34–36`.
- Authoring mirror: `content-collections.ts` carries a **separate** `MomentDiagramSchema` (same discriminated union; `matrix` only) — T14 will consolidate the duplication.
- Dispatcher: `packages/comic-episodes/src/dispatchers/DiagramDispatcher.tsx` — `renderDiagram(d, startFrame)` `switch(d.kind)` with one `case "matrix"` spreading props 1:1 onto `<MatrixDiagram>`; `startFrame = msToFrames(activeMoment.startMs, fps)` supplied; `driver` intentionally omitted until T15; full-frame centered absolute box, `zIndex:75`.
- Validate: `packages/episode-compiler/src/stages/validate/fx/diagram.ts` — `validateMomentDiagram(m,id,lines,filePath,diagnostics): MomentDiagram|undefined` (`MomentDiagramSchema.safeParse` + per-kind cross-field checks `validateMatrixDiagramShape`); error `E274` `invalid-diagram-block` (`errors.ts:123,277`). `validate/types.ts:174 diagram?: MomentDiagram`; `validate/moment.ts:340` calls it, `:410` carries `diagram,`.

### 2.3 — The bump verdict: **NO `SCHEMA_VERSION` bump** (fail-closed three ways)
Appending a union arm is not a version change under this repo's convention:
1. **No frozen-shape test.** The only assertion is `packages/episode-ir/tests/unit/schema.test.ts:38` `expect(parsed.schemaVersion).toBe(SCHEMA_VERSION)` — compares to the **live constant**, not a literal `8`. No test snapshots `MomentDiagramSchema`'s member set (grep for a frozen-shape matcher came back empty → the append is invisible to the suite).
2. **Emit/validate use the constant.** `05-emit.ts:310 schemaVersion: SCHEMA_VERSION`; `schema.ts:1322 z.literal(SCHEMA_VERSION)`. No version-bearing literal changes.
3. **Precedent.** `fd9c5be8 added sidebar` grew `schema.ts` with a new member and is **absent** from the SCHEMA_VERSION-literal change set; the only bump (7→8) is attributed solely to `T10-auto-variety: +ResolvedBackground.seed`. Matrix's whole `diagram` field shipped at v8.
**Consequence:** DG stays decoupled from OV's planned 8→9 — no coordination event. The point-cloud arm mirrors matrix's strict-object style so T14's diagram-IR consolidation folds it without reshaping.

### 2.4 — The seam map: **4 code touches + 3 registrations, 0 elsewhere**
Per-kind sites (the only two kind-switches in the pipeline): **(1)** the IR union arm; **(2)** the `DiagramDispatcher` render case; plus **(3)** the validate per-kind shape check (`validatePointCloudDiagramShape`); and **(4)** the authoring mirror arm in `content-collections.ts`. Registrations (mechanical appends): **(5)** `diagrams/index.ts` barrel; **(6)** `discovery.manifest.json` (primitives+helpers); **(7)** `__harness__/index.ts` (2 imports + 2 entries).
**Verified negatives (no touch):** `04-resolve.ts` carries `diagram` kind-agnostically (`:246 const diagram = m.diagram;`, `:315 diagram,`); `constants.ts` SCHEMA_VERSION unchanged; `05-emit.ts` serializes generically (no per-kind branch).

### 2.5 — Named-element scheme + the cardinality confirm
`termBindingHooks.ts`: diagram elements are addressable via a **`data-term="<id>"` attribute** (not a class); `useDiagramTermBinding(containerRef, driver)` walks `[data-term]` each frame and sets `el.style.color` from `STATE_COLOR` (`rest`/`dim`/`highlight` → `NOTATION_COLORS`). When `driver` is undefined every node renders at `rest` (correct for T9, which ships inert until T15). `findTermNodes(root)` is the pure DOM walk.
**Cardinality (matrix is disjoint — confirmed S1/S2/S3):** `MatrixConnection { from: CellCoord, to: CellCoord, termId?: string }` — the **structural** endpoint is a *coordinate* (`.row/.col`, drawn at `:449–452`); `termId` is a **separate optional binding string** feeding `data-term` (`:437/:463`). `.from/.to` are never `termId`. → T9 mirrors the two-field split: a required **`id`** (structural; the one forced change vs matrix is coord→string-id, since a cloud has no grid) + a separate optional **`termId`** (binding). Not a divergence — the faithful mirror.

### 2.6 — Harness home + fixture id
- Harness cases live at `packages/episode-visuals/src/__harness__/cases/<primitive>/{default,neutral-hold}.tsx`, registered in `__harness__/index.ts` (`HarnessCase {id, primitive, component, durationInFrames}`; neutral-hold `30`f, default `180`f; `HARNESS_VIEWPORT {1080,1080,30}`). **Not** under `diagrams/`. T9's go in `cases/point-cloud-diagram/`. Neutral-hold pattern (from `cases/matrix-diagram/neutral-hold.tsx`): `AbsoluteFill` bg `#e8e3d8`, centered, `<Primitive {...helperProps} staticHold />`.
- **Fixture id = 918.** 907 (matrix) and 908 (notation-boxes) are taken; 918 is the lowest free 9xx. Name `918-fixture-diagram-point-cloud-coverage.md`, parallel to 907 (the authoring template). NB: 907 already exists (Rev 29 thought it missing) — no "cheap add" needed.

---

## 3. Design points — **Master rulings (ratified; first delivered as a mis-named rev-b, re-minted here)**

**P1 — 2D-first + `project()` hook, in a NEW pure `pointCloudDiagramLayout.ts` core. RULED as proposed.** T8 has no pure core (§2.1); T9 must be better-structured than its template here because inv. 3 (pure 0-remotion core = golden-test + Pixi-reuse surface) is load-bearing for RT. Core signature `pointCloudDiagramLayout(props, tMs) → { width, height, phase, points[], clusters[], similarityLines[] }`, ms-based (no fps, no remotion). 2D-first keeps term-targets static/addressable and the core golden-testable; 3D defers behind `projection` (a pure `project()` step; `z?` reserved). *Banked follow-on (out of T9 scope):* retrofit matrix's geometry into a pure core when the track is warm — pays RT reuse forward.

**P2 — Cosine overlay = authored-literal label on a point-id-addressed `connections` entry; similarity SUPPLIED, not primitive-computed. RULED as proposed.** Templated on matrix `connections` (§2.5) but id-addressed. The primitive must never compute similarity from on-screen distance (a layout artifact ≠ the real cosine — the native-primitive-honesty principle, same one that bans pedagogy screenshots). The `embeddings()` helper *may* compute the cosine from real vectors (pure) and emit the label. Compute in the helper, literal in the primitive.

**P3 — Named elements = `id` (structural, required) + `termId` (binding, optional) on every point and cluster, rendered `data-term`, id-addressed, inert until T15. RULED — mirror matrix's field cardinality, confirmed disjoint (§2.5).** Points: `<circle data-term={termId ?? undefined}>`; clusters: `<g data-term={clusterTermId}>…points…</g>` so `\term{documents}` lights the whole group. Satisfies inv. 5 / §0.4 (every point and cluster named and addressable).

**P4 — Seam shape (a), **NO bump**. RULED — airtight (fail-closed three ways, §2.3).** Four code touches + three registrations + fixture; no `04-resolve`/`05-emit`/`constants` touch. T14-compatible arm shape.

---

## 4. T9 build plan + current state

### 4.1 — New files (no anchors needed)
| File | Purpose | State |
|---|---|---|
| `packages/episode-visuals/src/diagrams/pointCloudDiagramLayout.ts` | **Pure layout core** — projection (auto-fit bbox→padded viewport), ms phase ramps, per-point appear/settle + stagger, cluster centroids, id-addressed similarity endpoints, `staticHold` neutral-frame short-circuit. Zero remotion, zero deps. | **DONE — golden-green 22/22 in sandbox** |
| `packages/episode-visuals/tests/pointCloudDiagramLayout.test.ts` | vitest goldens (staticHold neutral, determinism, build-frame invisibility, auto-fit projection, color resolution, id-addressed line endpoints, centroid, phase walk). | **DONE (shipped in tarball)** |
| `packages/episode-visuals/src/diagrams/PointCloudDiagram.tsx` | Thin shell: `useCurrentFrame()/fps→tMs`, call core, paint SVG, `useDiagramTermBinding(ref, driver)`. Takes explicit colors → needs no `colors`/`Easing` import. | pending assembly |
| `packages/episode-visuals/src/diagrams/PointCloudDiagram.discovery.md` | 4 H2s (What/When/When-not/Params+Composes). | pending |
| `packages/episode-visuals/src/diagrams/helpers/embeddings.ts` | Pure `embeddings(input): PointCloudDiagramProps`; assigns stable point ids + palette cluster colors; may compute cosine from real vectors → label. | pending |
| `packages/episode-visuals/src/diagrams/helpers/embeddings.discovery.md` | 4 H2s. | pending |
| `packages/episode-visuals/src/__harness__/cases/point-cloud-diagram/default.tsx` | Animated case. | pending |
| `packages/episode-visuals/src/__harness__/cases/point-cloud-diagram/neutral-hold.tsx` | `staticHold` neutral frame — **populated, settled, multi-cluster, overlay present, named target visible** (Guardrail 1). | pending |
| `content/episodes/918-fixture-diagram-point-cloud-coverage.md` | Coverage fixture (§5). | pending |

**Core design summary (built):** inputs `points[{id,x,y,z?,clusterId?,color?,termId?,label?}]`, `clusters[{id,name,color,termId?}]`, `connections[{from,to,label?,termId?}]`, `projection?`, `width/height/padding/baseRadius`, `staticHold`, `timings?/holdMs?`. Color resolves explicit > cluster-inherit > `DEFAULT_POINT_COLOR`. Easing is an inlined cubic-bezier(0.22,1,0.36,1) solver (matches matrix's EASE, remotion-free). `staticHold` → phase `hold`, opacity 1 / r=baseRadius / line progress 1. Connections naming an unknown id are omitted (total function).

### 4.2 — Modified files (count==1 marker-append `apply_*.py`, fail-loud)
| File | Append | Anchor status |
|---|---|---|
| `episode-ir/src/schema.ts` | `point-cloud` arm to `MomentDiagramSchema` (before `]);` / `export type MomentDiagram`) | bytes in hand (A1) |
| `content-collections.ts` | `point-cloud` arm to authoring `MomentDiagramSchema` | bytes in hand (config bundle) |
| `comic-episodes/.../DiagramDispatcher.tsx` | `case "point-cloud":` in `renderDiagram` | bytes in hand (D) |
| `episode-compiler/.../validate/fx/diagram.ts` | `validatePointCloudDiagramShape` + switch arm (id integrity: connections.from/to ∈ point ids; points.clusterId ∈ cluster ids; ids unique) | **anchors captured**: `validateMatrixDiagramShape(d, momentId, lines, filePath, diagnostics): boolean` pushes `diag(E274, { message, fix, momentId, location: { file: filePath, line: lines.moment } })`; switch is `const d = parsed.data; if (d.kind === "matrix") { … } return d;` → insert fn before `export function validateMomentDiagram(` and the `if (d.kind === "point-cloud")` arm before `return d;` |
| `episode-visuals/.../diagrams/index.ts` | barrel export `PointCloudDiagram` + Props/types + `embeddings` | **anchors captured**: mirror the T8 block (sentinel `MATRIX_DIAGRAM_EXPORTS_v1`, `export { MatrixDiagram } …; export type { … } from "./MatrixDiagram"; export { attention } …`) → end-of-file marker-append after `} from "./helpers/attention";`, own sentinel `POINT_CLOUD_DIAGRAM_EXPORTS_v1` |
| `episode-visuals/.../diagrams/discovery.manifest.json` | `"PointCloudDiagram"` → primitives, `"embeddings"` → helpers | bytes in hand |
| `episode-visuals/.../__harness__/index.ts` | 2 imports + 2 `HARNESS_CASES` entries (`point-cloud-diagram-default` 180f, `…-neutral-hold` 30f, `primitive:"PointCloudDiagram"`) | bytes in hand (N) |

**Validate/core layering (Master-ruled):** the two layers are not redundant — keep both. `validatePointCloudDiagramShape` **rejects authored garbage loud** at validate (E274): a `connections[].from/to` naming an unknown point id, a `points[].clusterId` naming an unknown cluster, or duplicate ids → a diagnostic, mirroring `validateMatrixDiagramShape`'s `diag()`/`E274` idiom exactly. The pure core **tolerates** an unknown-id connection defensively (omits it) so it stays a total function for tests/RT. Validate is the authoring gate; the core's defensiveness is belt-and-suspenders, not a substitute.

### 4.3 — Not touched (verified negatives → asserted in `verify.sh`)
`04-resolve.ts` (kind-agnostic carry, T3); `constants.ts` `SCHEMA_VERSION` literal (no bump); `05-emit.ts` (generic serialize).

---

## 5. Fixture 918 spec
`918-fixture-diagram-point-cloud-coverage.md`, `format: moments`, beats `audio: { kind: hold, duration: "…" }` (zero-API byte-determinism — a diagram isn't an audio feature). Exercise the full surface: points; ≥2 named clusters (e.g. `documents`/`queries`) with distinct colors; a supplied-similarity cosine overlay between two **named** points (label + `termId`); a `staticHold` neutral beat; **plus an empty/negative closer** (a moment with no `diagram:` → dispatcher renders nothing). Baseline via `make fixture-capture episode=918-fixture-diagram-point-cloud-coverage`. Mirror 907's authoring shape.

---

## 6. Guardrails (banked, binding on the build)
1. **The `staticHold` neutral frame must exercise the moving state.** A point cloud is positioned dots — a hold frame at a degenerate/pre-settle state pixel-diffs green while proving nothing. The neutral-hold case + 918's staticHold beat render a **populated, settled, multi-cluster** frame with the overlay present and a named target visible — the frame that proves it *works*, not just that it doesn't crash. The render is the verdict.
2. **count==1 anchors + verified negatives.** Each modified file gets a pure-stdlib `apply_*.py` with an exact-string marker-append anchor matching exactly once (Prettier reformats applied files). `verify.sh` carries independent `grep -qF` assertions — **positives**: `PointCloudDiagram` + `embeddings` present in the barrel (`diagrams/index.ts`) and in `discovery.manifest.json`; both harness cases registered in `__harness__/index.ts`. **Negatives** (what keeps the rulings durable): `SCHEMA_VERSION = 8` unchanged in `constants.ts`; no `04-resolve.ts` / `05-emit.ts` diff; **the layout CORE `pointCloudDiagramLayout.ts` imports no `remotion`** (the inv. 3 / RT-reuse guard — a grep that fails if `remotion` appears in that file; the shell `PointCloudDiagram.tsx` may import remotion, the core may not). Plus a LIVE render gate where node is present.

---

## 7. Acceptance + verdict
1. `PointCloudDiagram` + `embeddings()` render a point cloud with named colored clusters and (when authored) a cosine overlay between two named points. 2. Pure core has zero remotion imports and is golden-tested (**met — §4.1**). 3. Every point and cluster named/addressable (`data-term`, harness references one by name). 4. `staticHold` neutral frame + `viz-discovery --audit` passes (discovery + manifest + harness coverage). 5. Fixture 918 renders with a capture baseline. 6. `make verify-full` (full gate, fresh cache) **plus an actual render** of the harness case + 918. One tarball, installer discipline, APPLY≠COMMIT.

---

## 8. Open items / next actions (the resume list)
1. **DONE — both anchor reads captured** (used `sed -n`, not `cat`, since `cat`=`bat` truncates):
   - `validate/fx/diagram.ts`: the `validateMatrixDiagramShape`/`validateMomentDiagram` idiom (`diag(E274, {message, fix, momentId, location})`, `if (d.kind === "matrix")` switch returning the parsed union) — write `validatePointCloudDiagramShape` to mirror it exactly.
   - `diagrams/index.ts`: the T8 export block (sentinel `MATRIX_DIAGRAM_EXPORTS_v1`) — end-of-file marker-append.
2. Assemble the `phase-dg-point-cloud` tarball (§4–§6): proven core + shell + `embeddings()` + 2 discovery docs + 2 harness cases + 7 touches + fixture 918 + `install.sh`/`verify.sh`/`README.md`. Deterministic packaging (`tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner`).
3. Sandbox red→green, deliver for APPLY, operator runs full gate + render of harness + 918 — the verdict.

---

## 9. The track forward
- T11 (`phase-dg-sequence`), T12 (`phase-dg-graph`), T13 (`phase-dg-distribution`) reuse this exact template (the names are Master-banked). Each: append one IR arm + one dispatcher case + one validate shape-check + barrel/manifest/harness registration + a coverage fixture; same no-bump rule (re-confirm against live `constants.ts`).
- **Banked follow-on:** retrofit `MatrixDiagram`'s geometry into a pure `matrixDiagramLayout.ts` core (T8 has none) — cheap once the diagram track is warm; pays RT reuse forward. Not in T9 scope.
- T14 consolidates all diagram IR additions into the unified strict schema (after MS settles, re-confirm live schema) — keep arms strict-object-shaped so they fold without reshaping.

---

## 10. Board corrections — relay to the next master-state rev (Rev 30)
These are board-vs-disk drifts the recon surfaced; logged here (not as parentheticals) so Rev 30 reconciles them. Same class as the SP Claude finding 905 already on disk.
1. **Fixture board drift.** Rev 29 §3 lists 907 (matrix/T8 fixture) as *missing*; the disk has `content/episodes/907-fixture-diagram-matrix-coverage.md` **present**. 908 is also taken (`908-fixture-notation-boxes-coverage.md`). The kanban's "907 missing / 908+ per new diagram" fixture-gap line is stale — the next free id is **918**, which T9 uses. Rev 30 should mark 907 shipped and re-derive the next-free-id from disk.
2. **Banked env quirk (cross-track).** `cat` is aliased to `bat`, which **pages and silently truncates** long files — a script paste shows EMPTY output where bytes exist. Same reader-alias-eats-output class as `find`→`fd`, the zsh bare-glob error (`--include=*.ts`), and compound-block-no-op. Use `sed -n`/`printf` for reads. Add to the cross-track banked-quirks list (Rev 29 §1 env-quirks) — it will bite the next Claude doing file reads. The vigilance: an empty result might be the instrument, not the bytes.

## Decisions log
- **DG-D1** — Worktree `sovereignagents-dg` on its own branch `feat/dg-diagrams` off `feat/54-arxiv` (not direct on integration: git forbids a second worktree on a checked-out branch; PR-back matches Rev 29 §8.2). *Master-nodded.*
- **DG-D2** — Tarball-prefix family `phase-dg-*` (`-point-cloud`/`-sequence`/`-graph`/`-distribution`); old `phase-e5/e6/e7-*` names are taken by shipped code. *Master-nodded.*
- **DG-D3** — Seam = shape (a) typed union member, **NO SCHEMA_VERSION bump** (fail-closed 3 ways, §2.3). *Master-ruled.*
- **DG-D4** — 2D-first + `project()` hook in a **new** pure core (the split T8 skipped). *Master-ruled.*
- **DG-D5** — Cosine overlay authored-literal, point-id-addressed, supplied-not-computed; helper may compute from real vectors. *Master-ruled.*
- **DG-D6** — Named elements `id`+`termId` per point and cluster, `data-term`, id-addressed, inert until T15; mirror matrix's disjoint two-field cardinality. *Master-ruled.*
- **DG-D7** — Fixture id `918`; `audio.kind: hold`. *Settled (next free id).*
- **DG-D8** — Board corrections logged for Rev 30 (§10): 907 exists on disk (Rev 29 thought missing), 908 taken → 918 next free; `cat`=`bat`-truncates banked as a cross-track reader-alias quirk. *Master-flagged.*
- **DG-D9** — Naming/idempotency: this SOW was first delivered as `…-rev-b.md`, which **collided with an existing rev-b** (created by `498e43e`). Re-minted under the verified-free `…-rev-c.md` (lowest-free in the namespace, the same discipline as fixture-id 918). **Rule banked: every artifact (SOW revs AND tarballs) gets a unique, namespace-checked name — list the namespace, take the next free, never reuse a claimed name.** The clobbered rev-b is to be restored to its `498e43e` content as part of the corrective commit. *Operator-flagged.*

*End — Phase DG Rev C. Recon complete, design ratified, pure core built and green. Next action: the two anchor reads in §8, then cut the one `phase-dg-point-cloud` tarball. The render is the verdict.*
