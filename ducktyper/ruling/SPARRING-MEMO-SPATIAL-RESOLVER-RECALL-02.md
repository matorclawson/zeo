# SPARRING MEMO — THE SPATIAL-RESOLVER CORPUS MAP (Rev 2, recon-grounded: where the kiwi/GP doctrine actually lives, what it rules, and how to proceed)

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** ACTIVE
**Genre:** recall + corpus map (grounded in SP-GP-RECON-01, run at org@9e19f95 over 826 md files) · **From:** Sparring
**Supersedes:** SPARRING-MEMO-SPATIAL-RESOLVER-RECALL-01 — VOIDED pre-filing (its drop block SP-GP-01 was never run; it relied on a conversation-search snippet and the operator's paste, not the repo). **Corrections the ground forced on -01:** (a) the canonical home is NOT Rev 36 — the master chain runs to **Rev 39**; (b) -01's "open item #1" (GP transport, TS-vs-Python) was ALREADY CLOSED in **Rev 38 §27.7**; (c) -01's floated alternative (solver as a compile-stage lowering) is ALREADY RULED OUT by §27.6 (resolver above the freeze; renderer never calls a solver); (d) a doctrinal tension -01 couldn't see (fx-6 §9.5 vs §27) is now flagged.

## 1 — THE CORPUS MAP (where it lives; every claim cited)

**The master chain** — `ducktyper/sow/master/`, revisions on disk 21→39. The resolver
doctrine enters at Rev 36 and is carried forward through Rev 39:
- **Rev 36** (`SOW-Rev-36-Master-Document.md`) — mints **§27 the spatial-resolver
  layer** (:482–:507): Layer 2.5 between LLM intent and the Layer-3 verifier; static
  placement → Cassowary via `@lume/kiwi` (:492–:496 — dependency-free TS, BSD-3,
  native in the Node pipeline, "no Python service, no network call"); motion →
  inference-constructed SDE-GP, factor-graph, ~O(N), constructed-not-trained (:499);
  proposers propose, the verifier disposes (:8); the TV anchor+hover worked example
  (:503); **taste as parameters, binding** (:505 — Kiwi priorities/margins, GP
  lengthscale/variance; fit only to ~50–100 of the operator's own splines if ever,
  then freeze); **§27.6 placement in the architecture** (:507): LLM intent → Kiwi →
  GP → verifier → frozen fingerprinted coordinates; effectful implementations behind
  an injected port; **the renderer never calls a solver**; §25 collision experiment
  runs FIRST; no-ambiguous-layouts binding (:496 — break every tie with explicit
  priority, exactly one solution, fail-closed).
- **Rev 37** (`SOW-Rev-37-Master-Document.md`) — mints **PART VII §30, the Kiwi
  `PlacementSolver` adapter** (:552–:556): the §27 spike graduated to a scoped arc —
  same port pattern as the LLM/TTS providers; hand-rolled `VARIANT_MAP`/
  `floorTreatment` behind one adapter, Kiwi behind another; **running both on the
  same scene and diffing the placements IS the §25 experiment** for the static
  regime; "look into" = the scoping spike, not the migration; buffer-gated.
- **Rev 38** (`SOW-Rev-38-Master-Document.md`) — **closes the transport question,
  §27.7** (:6, :524–:525): resolved as a SIZING PROCEDURE, not a language
  preference. Full GPMP2/GTSAM is C++/Eigen/Boost — Python-only, conceded; but
  DuckTyper trajectories are **sticker-on-canvas scale**, for which a **TS-native
  cubic spline with an algebraic repulsion field + gradient descent is adequate,
  fully in-process**. The test: benchmark the 3 hardest REAL collision cases on the
  naive TS spline-with-repulsion; threads them → TS locked, no boundary; fails →
  Python approved via the **invoke-on-demand TTS pattern** (short-lived subprocess,
  geometry JSON in, coordinates out, terminate — never a daemon). Determinism from
  **pinned numerics + frozen output** (lockfile-pinned libs, seeded RNG,
  golden-output CI, coordinates fingerprinted into the IR), never from the language.
- **Rev 39** (four files: base, `-2`, `-Rev3-seam-partial-correction`,
  `-Rev4-editorial-adoption` — latest by name is Rev4) — carries all of it forward
  compressed and UNCHANGED (:180–:185 in each): "§27 … proposers propose, the
  verifier disposes; §27.7 the TS-vs-Python sizing test" and "§30 Kiwi
  PlacementSolver → unchanged: long-road, buffer-gated, behind the §25 experiment."
- Also in the masters: the **IR-design rules** (Rev 37 :343 / Rev 38 :348, banked
  Rev 35), rules 6–7 being the resolver-relevant pair — the IR vocabulary
  distinguishes placement/emphasis from traversal (different primitives, different
  resolvers; collapsing them "is the category error that reintroduces the
  Execution-Spatial Gap"), and no-ambiguous-layouts.

**The executing stream's chain** — `ducktyper/sow/worldprops/
sow-phase-wp-world-props-rev-u.md` **§H (:263–:297)**: the forward roadmap lives in
WP, not only in doctrine — `PlacementSolver` interface with hand-rolled + Kiwi
adapters, diff as the experiment; the honest first item is the **Kiwi SPIKE: one
real scene** (:288); held work lands as the current baseline and the spike measures
Kiwi against it (:211–:212); motion explicitly out of WP's scope, routed to the
SDE-GP (:295); sequencing at :312/:325 — GROW continues, the Kiwi spike is the
buffer-gated long-road bet behind §25.

**The cross-reference already on file** — `ducktyper/sow/doctrine-recon/
DOCTRINE-RECON-SOW-01-prior-art-finding.md` (:47 D5, :89 W7) independently maps the
same two anchors (Rev-38:521 §27.6; rev-u:263–297) — a stream already did this
recon at the claim level; this memo extends it with the chain history and tensions.

## 2 — HOW TO PROCEED (as the record rules it — restated, not invented)

Ordered, all long-road under §7 (buffer-gated; the ratchet governs; D11 absolute):
1. **The §25 collision experiment FIRST** — LLM issuing naive coordinates, per
   regime, to MEASURE how hard the gap bites before building the solver that closes
   it ("building the solver first would assume the problem instead of proving it" —
   Rev 36 :507). For the static regime, the experiment's concrete form is already
   designed: **the adapter diff** (§30) — both `PlacementSolver` adapters on the
   same scene, diff the placements.
2. **The Kiwi spike, one real scene** (WP rev-u §H) — via the port, never a
   big-bang scene-director migration.
3. **The GP transport sizing test when motion work begins** (§27.7) — 3 hardest
   real collision cases on the TS spline-with-repulsion; TS locks or Python enters
   invoke-on-demand. No daemon, ever.
4. **Binding disciplines throughout:** placement ≠ traversal as IR primitives;
   no ambiguous layouts; taste as frozen parameters; solved coordinates baked +
   fingerprinted above the freeze; the renderer never calls a solver.
This memo changes none of that sequencing — it is the map, not a new license.

## 3 — TENSIONS & RESIDUE THE RECON SURFACED (flags for DT Master, not rulings)

1. **fx-6 vs §27 on Cassowary (a real doctrinal tension, unmarked).** `ducktyper/
   sow/fx-6/sow-phase-fx-6-addendum-rev-b.md:139` (and rev-c:147) rules Cassowary
   **"a last resort"** with **"candidates-first remains the house style"** — while
   the later master §27 elevates Kiwi to THE clean architecture for static
   placement. Plausibly both survive scoped (candidates-first for fx-6's surface;
   constraint-solve for scene-director placement), but neither file cites the
   other and the fx-6 line carries no valid_to. Per append-don't-revert, DT Master
   should reconcile: scope both or mark one superseded. Flagged, not resolved here.
2. **Four Rev-39 master files coexist** (base, -2, -Rev3, -Rev4-editorial-adoption)
   with no statuses visible in the recon output distinguishing live from
   superseded — a reader must infer the latest from filename. One chain-hygiene
   line for DT Master's next pass; not this seat's chain to prune.
3. **Unread matches, honestly bounded:** llmals ×3 ("constraint solver" —
   `SOW-phase-ls-llm-language-server{,-rev-a,-rev-i}.md`), `phase-dg/…rev-d.md` +
   two `_legacy/readme-cards` ("trajectory" only). These matched terms OUTSIDE the
   core pattern and were not printed in section [3]; likely different senses (LS's
   selection contract; DG/atmospherics motion prose), but that is an inference —
   one `sed -n` follow-up block pulls them on request. Nothing in the printed
   corpus contradicts §27; these are the only unexamined hits.

## 4 — RECONCILIATION WITH THE COMPILED-MEDIA PROGRAM (carried from -01, now grounded)

Arc One (the space-time verifier) IS Layer 3; §27's resolver is its synthesis twin
(Layer 2.5) — together they answer the program's Rank-1 kill-shot with the
domain-specific pipeline (intent → Kiwi/GP → temporal IR → verifier) no C2V-lane
system has. Arc Two may carry a fourth ablation condition (resolver-issued vs
model-issued coordinates) — note it is now cheap to stage for the static regime,
because §30's adapter-diff design IS that condition's harness. The exposition-props
catalog's R-A5 classes map onto §27.4's template ("placed but alive": Kiwi anchor +
bounded GP oscillation — the Skyship is the TV's sibling). The C2V work order's
Block A (temporal behavior) now doubles as evidence for §26's invariant-#12 case.

*One line: the corpus answers everything -01 left open — the doctrine lives at
master §27 (Rev 36), the work design at §30 (Rev 37) and WP rev-u §H, the transport
at §27.7 (Rev 38), all carried unchanged into Rev 39 — proceed experiment-first
through the adapter diff, and the only genuinely new items this recon adds are two
flags: the fx-6 tension and the Rev-39 file plurality.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-22
