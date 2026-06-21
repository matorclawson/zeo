# SOW — Phase DG · Explanatory Diagram Primitives (`phase-dg-*`) — Rev A (kickoff + onboarding), first cut: T9 `point-cloud-diagram`

**Status:** 🟢 ACTIVE. This kicks off the **diagram-primitive track** — four missing primitives (T9 point-cloud, T11 sequence, T12 graph, T13 probability-distribution) on the *already-shipped* T7 framework, templated by the *already-shipped* T8 matrix diagram. **You build T9 first, then T11/T12/T13 reuse this same pattern.** Because the framework and a worked template both exist, this is *"add a primitive to an existing framework,"* not *"build the framework"* — so the design-first bar is lighter than a greenfield seam: you recon the T8 template + the IR/authoring seam, surface the few *real* design points for a light Master ruling, then build (faster than a from-scratch cut).
**Owner:** Phase DG (a new implementing-Claude). **Master Claude** rules the design points; you surface them with byte evidence + a recommendation and build on the ratification.
**Branch / worktree:** platform repo `sovereignagents-platform`, branch `feat/54-arxiv` (a content-primitive cut; it does not touch the BR/WP/HUD per-track worktrees). Confirm with `git rev-parse --abbrev-ref HEAD` before any git action.
**Parent doc:** Master State Rev 29 §3 (PENDING → T9–T13), §2 (the critical path — the explanatory vocabulary is one-fifth built), §7 invariant 5 (named addressable elements). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0. ONBOARDING — who you are and how we work (read this first, every word)

### 0.1 — Your role and the loop
You are an **implementing-Claude** on the Sovereign Agents platform (an arXiv→episode compiler that renders Kurzgesagt-tier explainer videos). You have **no direct repo access.** The operator (riverar, macOS/zsh) runs your copy-pasteable bash against the real repo and pastes back results and renders. You prototype and prove mechanics in a sandbox, ship one deterministic tarball at a time, and the operator applies it. **Master Claude gives binding rulings on design points and shared-contract changes; you escalate those rather than self-directing them.**

### 0.2 — The method (binding on every cut)
1. **Grep first; live bytes win.** Over recon, this SOW's claims, your inferences, a file's own comments, a prior rev's pin, the plan. **For you specifically: grep the live T8 wiring before authoring a single line of T9** — the SOWs *describe* the pattern, but T8's actual as-built shape (the layout-core signature, the harness registration, the IR/authoring seam) is ground truth. Author against the real T8, never an assumed one.
2. **Design-first for the genuinely-open points.** The framework is done, so most of T9 is templated — but a few things are real decisions (2D-vs-3D and its projection, the cosine-similarity-overlay mechanism, the named-element scheme). Surface those to Master with byte evidence + a recommendation; don't pre-decide them, and don't over-escalate the templated parts.
3. **One idempotent, uniquely-versioned tarball at a time**, sandbox-proven before delivery. **APPLY ≠ COMMIT.** Tarball-name prefixes mutually non-prefixing (yours are `phase-dg-*` — see §9.1 on the prefix-hygiene flag).
4. **The render is the only verdict.** A green tsc/lint/test/sandbox can sit atop a primitive that renders wrong. **Verify the FULL gate (`lint:ci` + tsc + tests, fresh cache — a `--cache` can hide a failing gate) plus an actual render** of the harness case and the fixture. The `staticHold` neutral frame is the deterministic pixel-diff surface; a moving render is the aesthetic verdict.
5. **When in doubt, ASK.** One round-trip beats a multi-tarball regression tail.
6. **Every feature ships a fixture** (§8). A primitive isn't done until its coverage fixture renders and has a capture baseline.

### 0.3 — The meta-lesson (the spine of the whole program)
Every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; the render is the verdict; the pure-core layout must predict the render before you trust it. When the harness diff is green but the render looks wrong, suspect the harness (a `staticHold` frame that doesn't exercise the moving state) and ask *why*.

### 0.4 — Banked failure classes most relevant to DG (do not re-discover these)
- **One-layer-shallow recon.** Confirming T8 *has* a helper is not confirming *how the helper maps domain vocab to props*, or *how the dispatcher mounts the diagram*. Trace T8 from the authored `.md` surface → the compile/IR seam → the dispatcher → the primitive → the pure layout core. You must understand the *whole* T8 chain before T9, because T9 mirrors it.
- **Don't assume the IR/authoring seam.** A diagram might be authored as a per-moment field (like `furniture:`) with a `DiagramDispatcher`, *or* as a `StageEvent` member. **Grep the live T8 wiring; do not assume** — guessing wrong means authoring T9 against the wrong seam and a full redo.
- **Named-element discipline (load-bearing, the reason diagrams are native not screenshots).** Every element a caption might reference — each point, each cluster — must be **named and addressable**, so the future Term-Binding limb (Thing 2, T15) can animate the right element when a `\term{}` is spoken (and so the SP spoken-form work, the sibling cut closing the notation-narration gap, has a target to highlight). A primitive with anonymous elements silently forecloses term-binding. This is *why* the source-card policy bans screenshots for pedagogy — bake naming in from the first line, don't retrofit it.
- **`staticHold` convention, never negative-`startFrame` math.** Harness cases render a deterministic, non-animating first frame for pixel-diffing via `@sa/render-diagnostics`. Use the `staticHold` prop; never fake a frozen frame with negative start-frame arithmetic (it desyncs the diff).
- **Non-ASCII silent no-op.** Source edits ASCII; comment-touching edits via a UTF-8-native tool (Python3) + a `count==1` fail-loud assert. The check is "valid UTF-8," not "is it ASCII." zsh history-expands `!`.
- **Cached/proxy green.** Run the fresh full gate; don't trust a cached lint or a per-package green as a stand-in for `make verify-full` + the render.

### 0.5 — The installer / tarball contract (the proven convention)
When the file set is sandbox-green: one `.tar.gz`, `<tarball-name>/` holding `README.md` + `install.sh` + `verify.sh` at root + `payload/files/<repo-mirrored-paths>` (verbatim new files — most of a diagram primitive is *new files*, which is the easy case: `copy_new`, write-if-absent/skip-if-identical/**fail-loud-if-present-but-different**) + `payload/lib/apply_<thing>.py` (one pure-stdlib edit-script per *modified* file — e.g. the `__harness__/index.ts` registration and the `discovery.manifest.json` entry; exact-string anchors, `count == 1` fail-loud, marker-append preferred for barrels since the Prettier hook reformats applied files). `verify.sh` = independent `grep -qF` assertions incl. negative checks + a LIVE render gate where node is present. Deterministic packaging (`tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner`). Installer artifacts are `.gitignore`d.

### 0.6 — Environment quirks
Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 (known mismatch; unrelated cross-repo red is OUT OF SCOPE — don't fix it, don't claim the gate green when the log shows `make: *** Error 2`). The repo reformats applied files (Prettier) — barrel edits use marker-append. `find` is aliased to `fd` — use `/usr/bin/find`. Run `git log`/`git status`/greps as **separate pastes** (compound blocks silently no-op). `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. **First moves for a fresh session:** `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes); `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`).

---

## 1. THE TASK — the diagram-primitive track, and why it's critical-path

The system can *explain* a paper only with the visual vocabulary it has. Today that vocabulary is **one-fifth built**: the T7 diagram framework is shipped and has exactly **one** worked primitive — T8's matrix diagram (`attention-pattern`). The four primitives that cover the rest of modern-ML explanation are missing:
- **T9 `point-cloud-diagram`** — embeddings, RAG, semantic search (vectors in space, clusters, similarity). **← you build this first.**
- **T11 `sequence-diagram`** — inference walkthroughs, agent loops, beam search, tool-calling traces (step-through with state).
- **T12 `graph-diagram`** — architecture/concept maps, agent topology, RAG pipelines (boxes and arrows).
- **T13 `probability-distribution`** — logits, sampling, temperature, top-k (animated bar chart).

This is **critical-path** for end-to-end arXiv→episode (Rev 29 §2): without these, a paper about retrieval, inference, architecture, or sampling can't be *explained* with native, term-bindable visuals — only narrated over screenshots, which the policy bans for pedagogy. The diagrams also **unblock the T15 agent**, whose `FigureTranslator` + Term-Binding limb need native, named diagram elements to bind `\term{}` to.

---

## 2. The shipped foundation you build ON (grep it first — this is most of your recon)

- **T7 — the diagram framework (SHIPPED).** The base interface + harness conventions for typed diagrams, in `@sa/episode-visuals/src/diagrams/`. You do **not** rebuild this; you add to it.
- **T8 — the matrix diagram (SHIPPED, your canonical template).** `MatrixDiagram` (generic primitive) + `attention()` (domain helper) = `attention-pattern`. **Grep T8 end-to-end before T9** — it is the worked example of every piece T9 needs:
  - the generic primitive + the domain helper split,
  - the pure `<name>DiagramLayout.ts` core (zero `remotion`) + the thin `<Name>Diagram.tsx` shell,
  - the named-addressable-element scheme (each matrix cell),
  - the `staticHold` harness case + its `__harness__/index.ts` registration,
  - the `.discovery.md` (4 H2s: *What it is / When to use / When not to use / Params + Composes with*),
  - the `discovery.manifest.json` entry (the `diagrams/` subdir carries its own manifest — add there, not the root),
  - **the IR/authoring seam** — how an authored `.md` moment declares a diagram and how it reaches the dispatcher (per-moment field like `furniture:` with a `DiagramDispatcher`, *or* a `StageEvent` member — **grep, don't assume**).

---

## 3. The shared pattern every diagram primitive follows (T9 instantiates it; T11/T12/T13 reuse it)

1. **`primitive + helper`.** A *generic* primitive (`PointCloudDiagram`) in `@sa/episode-visuals/src/diagrams/`; a *domain helper* (`embeddings()`, `semanticSearch()`) that maps domain vocabulary onto the primitive's props. Authors call the helper, not the raw primitive.
2. **Pure-core / Remotion-shell split.** A `pointCloudDiagramLayout.ts` core (zero `remotion`; `(props, tMs) → element states`) + a thin `PointCloudDiagram.tsx` shell that paints the states. **The pure core is the golden-test surface AND the RT (Pixi) reuse surface** — keep all geometry/animation math in it, no `remotion` import.
3. **Named, addressable elements.** Every point and every cluster is named so `\term{}` can bind (Thing 2 / T15) and the SP spoken-form highlight has a target. Non-negotiable (§0.4).
4. **`staticHold` harness convention.** Cases (including a neutral `staticHold` hold case) registered in `__harness__/index.ts`, deterministic first frame for pixel-diffing.
5. **The per-primitive deliverables** (mirror T8): the generic primitive + the helper(s); `PointCloudDiagram.discovery.md` (4 H2s); harness cases incl. the `staticHold` neutral hold; the `discovery.manifest.json` entry; the IR/authoring seam wiring; and **a `fixture-diagram-point-cloud-coverage` episode** (§8).

---

## 4. T9 `point-cloud-diagram` — the full spec

**Generic primitive:** `PointCloudDiagram`. **Domain helper(s):** `embeddings()` (and consider `semanticSearch()` if the cosine-overlay use justifies a second helper — decide in the design rev).
**Use cases:** RAG, embeddings, semantic search — vectors as dots in space, colored clusters, the similarity between two named points.

**Scope (the surface to cover):**
- **2D/3D dots** in a bounded space. *(2D-vs-3D and the projection are a design point — §5.)*
- **Colored clusters** — named groups of points sharing a color (e.g. "documents", "queries").
- **Optional cosine-similarity overlay** between **two named points** — a line/arc annotated with the similarity, drawn between two addressable points. *(The mechanism — how similarity is supplied and rendered — is a design point.)*
- **Animation:** points appearing, clusters forming/settling, the similarity line drawing in — all deterministic, `tMs`-driven in the pure core (no `Date.now`, no unseeded random).

**Named elements (bake in from line one):** each **point** (stable id, e.g. helper-assigned or authored) and each **cluster** (named group). These are what `\term{embedding}` or `\term{query vector}` will bind to. The naming scheme is a design point (§5) — mirror T8's cell-naming approach.

**Pure-core shape (mirror T8's layout core):** `pointCloudDiagramLayout(props, tMs) → { points: {id, x, y, [z], color, opacity, scale}[], clusters: {name, ...}[], similarityLine?: {fromId, toId, progress, label} }`. All projection/positioning/animation math lives here; the shell only paints.

---

## 5. YOUR FIRST DELIVERABLE — recon the template + seam, surface the design points, then build

**Step 1 — recon (grep the live T8 chain end-to-end).** Adapt paths to what the bytes show.
```sh
# T8 / framework files — the template you mirror
/usr/bin/find packages/episode-visuals/src/diagrams -type f | sort
# The generic-primitive + helper + pure-core + shell of T8
grep -rn "MatrixDiagram\|attention(\|attention-pattern\|DiagramLayout\|staticHold" packages/episode-visuals/src/diagrams | head -40
# THE IR / AUTHORING SEAM — how is a diagram authored + dispatched? (field-like-furniture vs StageEvent — DO NOT ASSUME)
grep -rn "DiagramDispatcher\|diagram\b\|MatrixDiagram\|StageEvent\|furniture" packages/episode-ir/src packages/comic-episodes/src/dispatchers | head -40
# The harness registration + the diagrams-subdir manifest
grep -rn "staticHold\|harness\|discovery.manifest" packages/episode-visuals/src/diagrams/__harness__ 2>/dev/null | head
sed -n '1,40p' packages/episode-visuals/src/diagrams/discovery.manifest.json 2>/dev/null
# How is T8 authored in a real .md? (the surface T9 must mirror)
grep -rln "attention\|matrix\|diagram" content/episodes 2>/dev/null | head
```

**Step 2 — surface the design points** (a thin Rev B design rev for a light Master ruling; do NOT over-escalate the templated parts):
1. **2D vs 3D, and the projection.** Recommend an approach (e.g. 2D-first with a projection hook for 3D, or 3D with an orthographic/perspective projection in the pure core). State the trade-off (3D reads richer for embeddings but complicates the pure-core math and the term-binding hit-targets).
2. **The cosine-similarity overlay mechanism.** How is similarity supplied (authored value? computed from supplied coordinates?) and rendered (line + label between two named points)? Recommend the simplest that's auth, deterministic, and term-bindable.
3. **The named-element scheme** (mirror T8's cell-naming): how points/clusters get stable ids an author can reference in a `\term{}`.
4. Confirm the **IR/authoring seam** (field-like-`furniture` vs `StageEvent`) from the recon — and therefore where T9's wiring goes.

**Step 3 — build T9** on the ratification, mirroring T8: pure core → shell → helper → discovery → harness (incl. `staticHold`) → manifest entry → seam wiring → the coverage fixture (§8). Because it's templated, this moves faster than a greenfield cut — but still red→green in the sandbox, one tarball, full gate **plus an actual render** of the harness case and the fixture.

---

## 6. Scope (in / out)
**In scope (T9):** the `PointCloudDiagram` primitive + `embeddings()` helper, its pure core + shell, named points/clusters, the optional cosine-similarity overlay, the `.discovery.md`, harness cases (incl. `staticHold`), the manifest entry, the IR/authoring seam wiring, and the coverage fixture.
**Out of scope:** the T7 framework (shipped — you build on it); T11/T12/T13 (later, same template); the actual `\term{}`→element *binding animation* (that's the Term-Binding limb, Thing 2 / T15 — T9 only guarantees the elements are **named and addressable** so binding is *possible*); any change to a renderer's import graph; the SP spoken-form work (a disjoint sibling cut — T9 just provides the named highlight targets it will eventually point at).

---

## 7. Acceptance
1. `PointCloudDiagram` + `embeddings()` render a point cloud with named, colored clusters and (when authored) a cosine-similarity overlay between two named points.
2. The **pure core has zero `remotion` imports** and is golden-tested (the layout core's `(props, tMs)→states` is deterministic — same input, same states).
3. Every point and cluster is **named and addressable** (proven by a harness case that references an element by name).
4. A `staticHold` harness case renders a deterministic neutral frame; `viz-discovery --audit` passes (discovery + manifest + harness coverage present).
5. The **coverage fixture renders** (§8) with a capture baseline.
6. `make verify-full` (full gate, fresh cache) **plus an actual render** of the harness + fixture. One tarball, installer discipline, APPLY≠COMMIT.

---

## 8. The fixture (the diagram coverage net)
Ship **`fixture-diagram-point-cloud-coverage`** (id in the 900s — Rev 29 lists 907 for the matrix/T8 fixture and 908+ for each new diagram; pick the next free id, confirm by grepping `content/episodes`). It must exercise the whole T9 surface — points, multiple named clusters, the cosine-similarity overlay between two named points, the `staticHold` neutral frame — **plus an empty/negative closer** (the dispatcher renders nothing when no diagram is active). Prefer `audio.kind: hold` for zero-API byte-determinism (a diagram isn't an audio feature). Baseline via `make fixture-capture episode=<slug>`. This is simultaneously the regression net, the living documentation, and the RT fold input. **Note for the track:** T8 itself still lacks its 907 fixture (Rev 29 §3) — if it's still missing when you have the pattern warm, it's a cheap add on the same template.

---

## 9. Coordination
1. **Prefix-hygiene flag (surface to Master in the Rev B rev).** Rev 24's roadmap named these `phase-e5-*` (T9), `phase-e6/7-*` (T11), `phase-e7-*` (T12) — but `phase-e6-*`/`phase-e7-*` are now **shipped** as the code-block/presentation work, so reusing them for diagrams is confusing and risks a name collision in the breadcrumb log. **Recommend a clean, mutually-non-prefixing diagram family `phase-dg-*`** (`phase-dg-point-cloud`, `phase-dg-sequence`, `phase-dg-graph`, `phase-dg-distribution`). It's a small naming decision, but names are a shared convention — get Master's nod before minting the tarball name.
2. **Named elements are the term-binding + spoken-form contract.** The naming you bake into T9 is what the T15 Term-Binding limb (Thing 2) animates and what the SP spoken-form highlight eventually targets. Treat the element names as a forward contract, not an internal detail — mirror T8's scheme so all diagrams name consistently.
3. **This is a platform content-primitive cut on `feat/54-arxiv`, disjoint from BR/WP/HUD.** No IR `SCHEMA_VERSION` bump is expected (a diagram rides existing fields if the seam is field-like; if T9's seam needs a new IR member, that IS a schema change — surface it, and note T14 is the eventual consolidator of all diagram IR additions, so coordinate the shape with the T14 plan rather than improvising).
4. **Names stay split and non-prefixing:** `phase-dg-*` (proposed, yours), distinct from `phase-ms-*` / `phase-rt-*` / `phase-sp-*` / `phase-e*` / `fixture-*` / the per-track `phase-br|wp|hud|ls-*`.

---

*End — Phase DG Rev A (kickoff). You are an implementing-Claude; Master Claude rules the design points. The task: build the four missing explanatory diagram primitives on the shipped T7 framework, templated by the shipped T8 matrix diagram — T9 `point-cloud-diagram` first, then T11/T12/T13 on the same pattern. This is critical-path (the vocabulary to *explain* arXiv papers is one-fifth built) and it unblocks the T15 agent. Your first deliverable is the §5 recon of the T8 template + the IR/authoring seam, then a thin Rev B design rev surfacing the genuinely-open points (2D/3D + projection, the similarity overlay, the named-element scheme, the seam) for a light Master ruling — then build T9 mirroring T8, one tarball, full gate plus an actual render. Grep the live T8 wiring before authoring anything; name every point and cluster from the first line (that's the term-binding contract); the pure core carries the geometry with zero remotion so RT can reuse it; the render is the verdict.*
