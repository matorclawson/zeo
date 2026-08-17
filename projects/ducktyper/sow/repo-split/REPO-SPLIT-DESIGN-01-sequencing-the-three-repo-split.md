---
design: repo-split
project: ducktyper
genre: design
created: 2026-08-17
status: DECIDED
decided_into: "projects/ducktyper/ruling/RULING-291-three-repo-split-concurrent-burndown-and-vendor-pattern.md
  -- approach C chosen (split + burndown concurrently, combined DoD), explicitly distinguished
  from RULING-090's own ship-now precedent rather than silently diverging from it; the
  shared-character-component question resolved not by this design's own analysis but by
  RULING-091 sec3a's already-binding vendor pattern, applied a third time"
---

QUESTION: given that the operator has confirmed a full three-repo split (ducktyper = pure
engine; a new zeroemployeeorg repo holding that brand's descriptor + tokens + its own content;
profrod-site becoming profrodai's equivalent), and that real prior work (RULING-053's Phase 0-1
leak burndown) is genuinely incomplete (4 of 6 originally-identified packages still directly
import `@sa/brand`), what order should the real, non-trivial pieces of this migration happen in
to avoid shipping a "split" that still secretly couples engine to brand?

## Real evidence gathered (not asserted — read directly this session)

- **RULING-053** ("THE ONE RULE": engine imports no brand; brands import the engine) chartered a
  4-phase plan; only Phase 0 (fence) and part of Phase 1 (leak burndown) ever executed.
- **`SEAM-2-Leak-Inventory-Rev1.md`** (2026-07-09, now 5+ weeks stale) found 65 `@sa/brand`
  import lines across 6 engine packages (`office-hours-scenes` 23, `comic-primitives` 13,
  `image` 11, `comic-slides` 8, `render-remotion` 7, `comic-episodes` 3). Only 2 of 6
  (`comic-slides`, `comic-primitives`) were ever actually converted
  (`SEAM-2-Conversion2-Swaps-Shipped-Rev1.md`, 2026-07-15). `render-remotion`,
  `office-hours-scenes`, and `image` were never touched — confirmed by this session's own
  package.json grep (`packages/render-remotion/package.json`, `packages/image/package.json`
  both still declare `@sa/brand` as a dependency).
- **The descriptor-parsing half of the seam is already repo-agnostic** — `packages/brand-
  descriptor/src/node.ts`'s `loadBrandDescriptor(filePath)` takes an explicit path parameter, no
  hardcoded directory. The one real fragility: `select.ts`'s `BRAND_DIR` is `process.cwd()`-
  relative and globs a fixed local directory for fail-closed unknown-id errors and default-brand
  resolution — this is the concrete, scoped piece of work standing between "descriptor parsing
  works" and "descriptor can live in a sibling repo."
- **A real, hard-won lesson exists and must not be repeated**: `SEAM-2-Swap2-Pixel-Verdict-
  FAIL-Rev1.md` — a brand-token conversion passed every automated gate (typecheck, lint,
  structural parse) and STILL failed the operator's real eye-verdict on the rendered output
  (wrong font, a timing regression), traced to a worktree missing `make link-fonts` plus an
  unverified "byte-identical" claim. Separately, `docs/BRAND-SEAM.md` records a real
  "nameplate leak" that passed a sha256-identical migration proof under single-brand testing and
  was only caught once a SECOND brand was actually rendered — single-brand testing cannot prove
  brand-blindness.
- **Real, useful, unmerged infrastructure already exists**: branch
  `arch-sep/54-capability-manifest-layer2` (commit `8f35b930`) ships a capability-manifest CLI
  that reports which brand descriptors are missing which capability keys before render-time —
  directly useful for verifying descriptor completeness across the split brands, sitting ready
  to merge.
- **profrod-site is already living proof the "brand-site-as-its-own-repo" half of this pattern
  works** — RULING-090's own citation (`DT-BRAND-CARVE-RECON-74/75`) confirms its `@sa/brand`
  surface was verified engine-free (4 imports: Starburst/Boomerang/AtomicOrbital/brandGlobals,
  none engine-coupled) when it was first carved. What's NEW in the operator's current
  instruction, beyond what RULING-090 already cleared, is moving CONTENT (episodes/protocols,
  not just the pre-built website) out of ducktyper too — RULING-090 explicitly deferred that as
  a "tenancy productization" concern for later; the operator is now asking for it now.

NOT DECIDING HERE: the exact new repo names/GitHub org placement for the zeroemployeeorg
content+brand repo (an operator/Master administrative act at execution time, not an engineering
fork). ALSO NOT OPEN, corrected from an earlier draft of this design that wrongly treated it as
undecided: whether `packages/brand`'s shared character-component MECHANISM stays in ducktyper or
moves to a shared repo. `RULING-091` §3a (2026-07-29, operator-ratified, status AMENDED not
superseded, still active law) already rules this for every brand site, generalized: **each brand
site VENDORS what it needs from ducktyper (provenance header, `make check-vendor` drift gate,
freeze-time neutrality assertion) — no live cross-repo imports, and explicitly NO third
shared-brand repo**, rejected by name as "a structure that would have to be DISMANTLED" once
tenancy productizes; the ruled long-term home for shared mechanism is the ENGINE itself, via the
descriptor work. The new zeroemployeeorg content+brand repo this design's Approaches assume is
therefore itself a THIRD brand site under RULING-091's existing pattern (ducktyper engine /
sa-site / profrod-site already exist as two; this is the third named in §3a's own "extract when a
THIRD brand site appears" revisit trigger — which this design's own execution is what fires that
trigger, a fact any ruling built on this design should name explicitly, not bury). It vendors
character-component code the same way sa-site and profrod-site already do (or are supposed to —
worth verifying at execution time whether sa-site's own vendor pattern is actually live, since
Amendment A1 named it as still owed there as of 2026-07-29), it does not get a live import path,
and RULING-091 §4's named-but-deliberately-uncharted "DEP-LINT neutrality assertion for a live
shared dependency" mechanism class stays uncharted — approach C's own coordination plan must not
quietly require a live shared package between split repos, which would reopen a door RULING-091
closed on purpose.

APPROACHES:

- name: "A — finish the engine-side leak burndown FIRST (all 6 packages brand-blind, verified),
    then split repos"
  evidence: >
    Directly closes the real gap RULING-053's own Phase 1 left open. A ducktyper repo cannot
    honestly be called "pure engine, zero brand-specific code" while render-remotion, image, and
    office-hours-scenes still directly import @sa/brand (confirmed via package.json grep this
    session) — shipping the repo split before this is finished means the "engine" repo still
    secretly contains brand-coupled code, just now harder to see because it is in a different
    physical repo than the brand content that would have made the coupling obvious. Sequencing
    the burndown first means every subsequent step (repo split, content migration) starts from
    an actually-clean foundation, and the existing leak-inventory + conversion precedent
    (2 packages already done) is directly reusable prior art, not new invention.
  tradeoff: >
    Real, possibly substantial delay before the operator sees the actual repo split they asked
    for — 4 packages' worth of real conversion work (some, like image's pillarMaps, flagged in
    the original inventory as a genuine unresolved data-vs-logic architecture fork, not a
    mechanical swap) sits between "start" and "3 repos exist." If the operator's priority is
    getting brands into separate repos SOON (e.g. to unblock separate content-authoring
    cadences), this ordering directly delays that visible outcome behind invisible-to-them
    engine hygiene work.

- name: "B — split the repos first (mechanical move, descriptor-discovery externalized), finish
    the leak burndown afterward as a tracked but non-blocking cleanup"
  evidence: >
    Gets the operator's actual stated outcome (3 real repos, content separated, independent
    authoring cadence per brand) fastest. The descriptor-parsing half of the seam is already
    proven repo-agnostic (loadBrandDescriptor takes an explicit path) — externalizing
    select.ts's BRAND_DIR to accept a configurable external descriptor location is a real but
    genuinely small, well-scoped task, not a redesign. profrod-site is living proof the
    website-extraction half of this pattern already works. A remaining @sa/brand import in
    render-remotion/image/office-hours-scenes does not by itself prevent content from living in
    a separate repo and being rendered by CLI-invoking ducktyper as a dependency — it just means
    those 3 specific packages still carry latent brand-coupling risk (e.g. a future brand's
    render could silently inherit a hardcoded assumption from one of these) that a later
    cleanup pass closes. **This is also the shape RULING-090 itself already chose for the
    directly analogous fork** — "ship the sites we have as their own repos now... the tenancy
    system is a product ducktyper grows into... not a wall between us and our own website" —
    real, cited, operator-ratified precedent for "visible outcome now, structural cleanliness
    as tracked non-blocking cleanup," not merely a hypothetical B could claim.
  tradeoff: >
    Ships a repo split that does not yet fully deliver on "ducktyper has zero brand-specific
    code" — the operator's own framing THIS TIME ("this way, there is no risk of affecting the
    engine") is explicitly about RISK REDUCTION from brand work touching the engine, and 3
    packages still directly importing @sa/brand is exactly the kind of residual risk that
    framing is trying to eliminate. A future brand-specific change routed through image's
    unresolved pillarMaps fork, for instance, could still leak brand assumptions into engine
    code even after the physical repos are separate — the risk moves from "obviously visible in
    one repo" to "latent inside a nominally-pure engine package," arguably worse, not better,
    for exactly the risk the operator named. **Distinguishing this case from RULING-090's own
    precedent, not merely citing a different lean:** RULING-090's fork was launch-speed (ship a
    website now) versus a productization concern with no live urgency (a future multi-tenant
    engine feature); THIS fork is explicitly framed by the operator as risk-elimination from
    brand code touching the engine, a structural safety property, not a feature-completeness
    timeline — the two forks share a shape (ship-now vs. clean-first) but differ in what "later"
    costs: RULING-090's deferred tenancy system has no standing exposure while unbuilt, whereas
    B's deferred burndown leaves 3 packages ACTIVELY coupled to brand code in a repo the operator
    just asked to be risk-free, every day the cleanup is pending, not merely a feature not yet
    built.

- name: "C — split repos AND finish the burndown concurrently, as two coordinated but
    independently-dispatchable streams, with the repo-split's own DoD requiring both real
    physical separation AND a verified zero-@sa/brand-import engine before calling it done"
  evidence: >
    Avoids A's "operator waits a long time to see the outcome they asked for" problem and B's
    "ships something that doesn't actually deliver risk-elimination" problem, by running both
    real workstreams in parallel rather than choosing one to go first. The engine-hygiene
    burndown (4 packages, one of which — office-hours-scenes — the original inventory already
    flagged as cheap/mechanical) does not structurally depend on the repo-split's own mechanical
    steps (creating new repos, moving content files, externalizing BRAND_DIR) — they can proceed
    on separate branches/streams and converge at a single real gate: the split is only DONE
    when both a physical 3-repo structure exists AND grep for @sa/brand-imports-in-engine-
    packages returns zero hits, checked together, not sequentially.
  tradeoff: >
    Real coordination cost — two concurrent workstreams touching an overlapping dependency
    graph (both need packages/brand-descriptor's own API to be stable; both may touch the same
    render call sites in different ways) risk merge conflicts or, worse, one stream's
    "brand-blind" conversion assuming a directory structure the other stream's repo-move
    invalidates mid-flight. Requires more careful up-front interface-freezing (e.g. locking
    packages/brand-descriptor's public API before either stream starts) than a strictly
    sequential approach would, and the Swap2-FAIL lesson (automated gates can pass while a real
    render is subtly wrong) means BOTH streams' work needs real two-brand render verification
    before the combined DoD is trusted, which is more real verification work than either A or B
    alone would require, done twice if not coordinated carefully.
