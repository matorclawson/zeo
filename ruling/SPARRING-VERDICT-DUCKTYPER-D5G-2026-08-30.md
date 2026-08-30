**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-G deterministic baseline contract

**Verdict: MODIFY. Checkpoint A remains unauthorized. D5-H is the sole next
read-only correction.**

Sparring verified the packet bytes, self-lint, exact org publication, clean
DuckTyper ground and the renderer/producer call graph at the claimed head.
D5-G fixes the stateful tint-ID hashing contract, test-side producer ownership
and synthetic-context labelling. It still cannot authorize checkpoint A:
one production row is unreachable, and the package that must own the baseline
has no configured test harness for its bundler-only active-brand import or a
pinned brand input. RULING-383 remains first; Fixture 994 remains REJECTED;
DuckTyper source, checkpoints A/B, D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `61f030a5a1a9e3ca44425245d1f4d606e3f6d7a213c6e6a87be5be5a1f572186`.
- `zeo` self-lint exits zero.
- Org local, tracking and live remote are equal at
  `53a2614cbcf91fbb72f900ce8e0ff5ce00b216e5`; the Master org tree is clean.
- The packet commit contains only SOW-25 and incorporates the exact D5-F
  verdict bytes before filing.
- DuckTyper local, tracking and live remote remain equal at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`; its tree is clean.
- Canonical per-case tint IDs, paired definition/reference validation,
  repeated capture, reversed-order capture and compare-only refusal close the
  module-global `laneTintFilterCounter` defect without changing renderer bytes.
- Direct-API cases are now labelled synthetic and excluded from production
  completeness claims.
- `producerCaseId` ownership is entirely test-side; checkpoint A does not add
  annotations, imports or metadata to production source.
- Every producer/domain/DataPipe/pin/local-shape/parser/chronology constraint
  accepted through D5-F remains carried.

## Blocking byte findings

### 1. `production-foreground-grounded` is not a production state

At exact `661cc819`, `composeScene` assigns foreground slots only from props
whose generated `zLayer` is `foreground`. Fixed, outdoor, anchored and orbital
producers emit `background`; only `placeSuspended` can promote a prop to
`foreground`. The Node 24 class-set probe confirms
`PROP_CLASS.ANCHORED ∩ PROP_CLASS.SUSPENDED = ∅`.

Therefore SOW-25's `production-foreground-grounded` row cannot flow through
the current `NarrativeStage` foreground call. Passing an anchored element to
that call is a synthetic direct-API test, not production coverage. The packet's
background source range also ends before the actual call: the exact call is at
`NarrativeStage.tsx:484`; the foreground call spans `:520-525`.

D5-H must delete `production-foreground-grounded` from the production matrix.
No replacement is needed: the already specified promoted suspended/blurred row
is the only current foreground producer class. A grounded foreground case may
remain only if relabelled synthetic. Use semantic call-site anchors in the
manifest, with exact-head line numbers recorded as diagnostics rather than as
the durable identity.

### 2. Checkpoint A has no executable renderer-local test harness

`packages/render-remotion/package.json` defines `test: vitest run`, but the
package has no `vitest.config.ts` and no current tests. On exact `661cc819`
under Node `v24.19.0`, the inherited proposed command exits 1 with “No test
files found.” More importantly, direct import of
`packages/render-remotion/src/worldProps.tsx` exits 1 because
`virtual-active-brand.brand.yaml` cannot be resolved. That module is
deliberately bundler-only; existing consumer packages solve the seam with a
Vite alias and transform-only YAML plugin.

Checkpoint A's current allowlist names manifest, census, parser, fixtures and
tests, but not the package-local Vitest configuration required to load the
renderer being baselined. An authorization that excludes its own executable
harness is not implementable.

The read-only evidence is:

- `/tmp/ducktyper-d5g-render-remotion-aa-gBZT6u/output.log`, SHA-256
  `b7edf63bd5345b9b2e26db928e2df747aba4fee67bace2c6675a4b305a27f6b2`;
- `/tmp/ducktyper-d5g-worldprops-import-aa-1qWYsx/output.log`, SHA-256
  `f8603e4adbbf00ab8d2eca445586c398728cc0fb24450c7ff83953c13ba6b0f7`.

Both receipts record exact unchanged head and a clean worktree after the
intentional A/A failures.

### 3. Unpinned active brand makes exact DOM hashes environment-dependent

The target renderer imports `virtual-active-brand.brand.yaml`; the normal
selector reads `SA_ACTIVE_BRAND` and `SA_BRAND_PATH`. World-prop DOM contains
brand-derived fill and stroke bytes. Without a package-test brand pin, an
operator shell left on `profrod` and a clean shell defaulting to
`zero-employee` can produce different raw and canonical DOM hashes from the
same Git head and case manifest. Tint-ID canonicalization does not normalize
brand colors.

The repo already carries the proven pattern in
`packages/hud-sm-shorts/vitest.config.ts`: discover the catalog, pin a named
test brand independent of environment, alias the virtual module, and transform
YAML exactly once. Checkpoint A must use that architecture rather than inherit
ambient shell state. Because the rejected Fixture 994 identifies
`zero-employee`, D5-H must pin `zero-employee` for this baseline, record the
descriptor path and SHA-256 in the manifest, and prove that conflicting
`SA_ACTIVE_BRAND` / `SA_BRAND_PATH` values cannot silently select another
descriptor. A separately named second-brand geometry metamorphic may be added,
but cannot replace the canonical pin.

## Authorized D5-H — finite read-only correction

Master shall change no DuckTyper source. File one append-only successor that:

1. Deletes `production-foreground-grounded` from production completeness;
   retains the promoted suspended/blurred foreground row as the only reachable
   foreground class; labels any grounded-foreground direct call synthetic.
2. Corrects the exact call-site record and defines semantic AST/call anchors so
   unrelated line movement does not invalidate identity by itself.
3. Adds `packages/render-remotion/vitest.config.ts` to checkpoint A's bounded
   test-only file scope. Specify the existing transform-only YAML plugin and
   virtual-module alias pattern; no production source, package metadata,
   lockfile or external dependency change enters A.
4. Pins the renderer baseline to the catalogued `zero-employee` descriptor,
   records its path/blob hash, and fails closed against ambient brand override.
   State the exact Node 24 RED proving the seam before A and the GREEN command
   required after the harness exists.
5. Retains D5-G's canonical tint-ID contract, repeat/reversed-order proof,
   test-side producer census, all accepted coverage, checkpoint-A-before-B
   chronology and every later hold.
6. Returns the successor path/SHA, self-lint zero, org live-remote equality and
   clean DuckTyper `661cc819` no-source-diff receipt to the re-resolved Sparring
   seat. No relay address may be remembered or invented.

**Disposition: D5-G's deterministic ID and test-side census corrections are
accepted, but its production matrix still contains an impossible state and its
authorized file set cannot load or deterministically brand the renderer under
test. D5-H read-only correction authorized; checkpoint A and all DuckTyper
mutation remain unauthorized.**

— SPARRING, 2026-08-30
