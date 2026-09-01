---
genre: ruling
from: sparring
to: [operator, principal, master]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
answers: "operator directive, live 2026-09-01: check ALL code paths that store or output artifacts so the brand-render refactor is grounded - creating a directory is not enough"
cites:
  - "projects/ducktyper/ruling/SPARRING-CORRECTION-COVER-FIXTURE-BRAND-PATH-2026-09-01.md (the violation that triggered this census)"
  - "projects/ducktyper/ruling/SPARRING-RULING-FIXTURE-FIRST-DEMO-DOCTRINE-2026-09-01.md (item 3: renders/<brand>/... is the law this census grounds)"
landing_commit: self
---

# CENSUS — every artifact-writing code path, graded for the brand-render refactor

All reads at ducktyper trunk `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` by this
seat. File:line receipts throughout; nothing below is inferred from docs.

## 1 — The good news first: RULING-354 already centralized the render taxonomy

`packages/render-cli/src/paths.mjs` is the single resolver:
`renderOutDir(mediaRoot, repoRoot, outSubdir, slug)` -> `renders/<outSubdir>/<slug>`
(line ~393), `makePaths({pkgRoot, outSubdir})` (line ~354), and the nested-run
shape `renders/<surface>/<slug>/<runTimestamp>/`. The `dt media-root-lint` gate
(RULING-354 Phase 1 Gate 2, `scripts/media-root-lint.ts`) mechanically forbids
env-reads/raw-joins outside this module, with exactly one documented allowlist
entry (`packages/sfx/src/manifest.ts`). **None of these functions takes a brand
parameter.** The refactor therefore has ONE primary insertion point, not
twenty.

Canonical callers (all inherit the fix when paths.mjs learns brand):
- `comic-episodes/src/render/render.mjs` ~113-123: `nestedRunOutDir(root,
  "episodes", slug, ts)`; repo-relative fallback joins `renders/episodes/<slug>`.
- `comic-episodes/src/render/still-cover.mjs` (~223) and
  `still-cover-frame.mjs` (~171): same family, episode covers land beside mp4s.
- `comic-slides/src/render/paths.mjs` 18: `makePaths({outSubdir: "comic-slides"})`.
- `hud-sm-shorts/src/render/paths.mjs` 27: `makePaths({outSubdir: "hud"})`.
- `composition-canvas/scripts/composition-still.mjs` 77 and
  `comic-slides/scripts/verify-two-universes-chrome.mjs` 73: direct
  `renderOutDir` calls.
- Every caller also carries a repo-relative dev fallback `<repo>/renders/...`
  that must move in lockstep.

## 2 — Ungoverned writers (bypass the taxonomy entirely; each needs its own fix)

1. **`@sa/image` cover CLI** (`generate-animated-comic-cover`,
   `packages/image/src/cli/commands/generateComicCover.ts` ~99): `--out` is
   REQUIRED and RAW - the caller chooses any absolute path, nothing validates
   it against the taxonomy. This is mechanically how this seat's own fixture
   landed brandless. Fix: covers become a render-cli surface
   (`outSubdir: "covers"`) with brand threaded; a raw `--out` either goes away
   or is validated against the canonical shape.
2. **`dt` builds comic-slides ship paths itself**:
   `packages/cli/src/commands/render.ts` ~156 constructs the
   `renders/comic-slides` outDir in the dt layer and passes
   `--out-dir` down (line ~202) - a second construction site the gate's
   received-mediaRoot carve-out permits. Must route through render-cli.
3. **`generated/` family, brandless**: `cli/src/commands/render.ts` 113
   (`generated/hud-sm-shorts-thumbs` - HUD platform covers land here);
   `comic-slides/src/render/produce-report.mjs` 137, 233
   (`generated/animated-comic-<slug>/master-manifest.json`). Brand-bearing
   outputs in a brandless namespace.
4. **Voice writes wherever the IR points**: `voice/src/cli/generate-from-ir.ts`
   181: `joinMediaRoot(saMediaRoot, event.audioFile)` - the path SHAPE is
   authored upstream in IR/materializer, so brand-scoping voice output is a
   materializer/IR-contract question, not a voice-package edit. Flagged, not
   prescribed here.

## 3 — Couplings that break a naive migration (the "not just a directory" list)

1. **Vault publicDir symlinks point AT the brandless dirs**:
   `packages/cli/src/ops/media/vault-links.ts` ~267-271 names
   `renders/covers`, `renders/comics-legacy`, `renders/hud`,
   `renders/comic-slides`, `renders/episodes` explicitly, and `dt doctor`
   FAILS CLOSED on a dangling link. Moving directories without updating
   vault-links in the same change bricks doctor on every machine.
2. **The shape is snapshot- and contract-tested**:
   `render-cli/src/media-paths.snapshot.test.mjs` and
   `render-cli/src/episode-render-artifact-contract.test.mjs` bind the
   current brandless shape; they must change WITH the resolver, and their
   diff is the refactor's own receipt.
3. **The conformance gate must learn the new law**: `media-root-lint`
   currently proves "resolver-only construction," not "brand-scoped shape."
   Extend it (or add a sibling lint) so a brandless `renders/` write is a red
   exit - otherwise the refactor decays the first time someone hardcodes a
   path, exactly as the cover CLI already did.
4. **Docs and Makefile OUT claims**: AGENTS.md ship table, docs/CLI.md,
   docs/OPERATOR-SHIP.md all state brandless OUT paths; the fixture-first
   doctrine item 3 acceptance ("one fixture per brand, each landing under
   renders/<brand>/...") is the test that all of them moved.
5. **Legacy content migration needs attribution**: existing
   `renders/{covers,episodes,hud,comic-slides,comics-legacy}` content mixes
   brands (e.g. episode `959-fixture-profrod-classroom-e2e` is profrod;
   most else is zero-employee). Migration requires a per-item
   brand-attribution manifest read from each artifact's own provenance
   (slug, footer, source content frontmatter) - never guessed.

## 4 — Adjacent families needing a brand DECISION, not assumed in scope

`cast-art/staging/<character>/...` (characters are shared across brands
today?), `tmp/`, narrative/tiered/chiptune caches, `compiled/`, and the
`source/*` vaults (fonts, music, sfx, recordings). This census records them;
the Principal decides whether brand-scoping extends past `renders/` in this
packet or a later one. Recommendation: `renders/` first, decision recorded
for the rest, nothing silently deferred.

## 5 — Prescription (for the Master's packet; execution NOT authorized here)

Thread `brand` as a REQUIRED parameter through `renderOutDir` / `makePaths` /
`nestedRunOutDir` -> `renders/<brand>/<surface>/<slug>/[<runTimestamp>/]`;
resolve brand once per invocation from `--brand`/`SA_ACTIVE_BRAND` via
`@sa/brand-descriptor` (never a new brand mechanism - SEAM-2); fix the four
ungoverned writers of s2; land vault-links + snapshot/contract tests + gate
extension + docs in the SAME change; migrate legacy content under an
attribution manifest with a byte-identity check per moved file. Acceptance is
fixture-first item 3 verbatim: one fixture per brand, end-to-end, each landing
under `renders/<brand>/...` - plus `dt doctor` green on relinked vaults and
the extended lint shown red on a planted brandless write.

Sequencing remains the Principal's; this census is the ground it asked
nothing for but the Operator demanded, and the packet that implements it
should cite this file rather than re-deriving the map.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. Read at the bytes, receipts inline, nothing patched ad hoc.
