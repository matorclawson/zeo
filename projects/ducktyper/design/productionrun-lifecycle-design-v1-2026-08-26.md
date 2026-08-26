# ProductionRun lifecycle design v1

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** DESIGN

## Decision

Implement one `ProductionRun v2` at `@sa/run-contract`, with three thin
surface adapters: `episode`, `hud`, and `comic-slides`. A run has an immutable,
content-addressed `RunSpec`, then an append-only `RunRecord`. Distribution is
unavailable until an operator appends `operator-accepted`; rejection is terminal
and a rerender creates a new run identity.

This implements RULING-382 after the RULING-381 semantic composition resolver
is integrated. It does not change any renderer's visual implementation or allow
Episode 004-specific placement data.

## Ground and gap

Ground was read at DuckTyper `origin/main@c85f59e2`:

| Fact | Evidence |
| --- | --- |
| `dt ship` branches directly into three independent procedures. | `packages/cli/src/commands/render.ts:844-978` |
| Episode materializes then invokes its Remotion renderer. | `packages/cli/src/commands/episode.ts:183-227` |
| HUD runs content generation, the renderer, then separate cover generation. | `packages/cli/src/commands/render.ts:58-139` |
| Comic renders through content generation, image bundle, and Playwright image output. | `packages/cli/src/commands/render.ts:142-244` |
| Episode, HUD, and comic write separate timestamped output directories/manifests. | `packages/comic-episodes/src/render/render.mjs:96-123,595-616`; `packages/hud-sm-shorts/src/render/render.mjs:65-134`; `packages/cli/src/commands/render.ts:149-244` |
| Existing manifests carry time/SHA/command/brand/formats only. | `packages/render-cli/src/paths.mjs:493-542` |
| The existing v1 contract already has canonical RunSpec, append-only records, and operator-only acceptance/distribution transitions. | `packages/run-contract/src/types.ts:122-201`; `packages/run-contract/src/record.ts:17-166` |
| Only the HUD paired-plan command emits the existing RunSpec. | `packages/cli/src/commands/hud.ts:58-107` |

Therefore nested timestamp directories are not a run identity, manifests are
not acceptance records, and the current HUD-only pilot cannot govern episode or
comic distribution.

## v2 contract

`RunSpecV2` is immutable canonical JSON. Its SHA-256 is the run identity input
and its bytes are written once as `run-spec.json`. It contains only resolved,
repository-relative identities:

```ts
interface RunSpecV2 {
  schemaVersion: 2;
  intent: "production" | "diagnostic" | "gate";
  surface: "episode" | "hud" | "comic-slides";
  source: { id: string; path: string; sha256: Sha256 };
  code: { repository: "zeroemployeeorg/ducktyper"; commit: string };
  brand: { requested: string | null; resolved: string };
  formats: readonly FormatSpec[];
  seeds: readonly SeedReceipt[];
  inputs: readonly InputIdentity[];
  providerPlan: ProviderPlanV1 | { kind: "none" };
  composition?: { schemaVersion: number; planHash: Sha256; obstacleHash: Sha256 };
  adapter: { name: string; version: number; resolvedArgv: readonly string[] };
  requiredArtifacts: ArtifactRequirementV1;
}
```

`InputIdentity.path` is repository-relative for tracked source and a stable
media-root-relative identity for approved vault inputs. It never records a
worktree path, `$SA_MEDIA_ROOT` absolute path, clock timestamp, selected output
directory, or provider secret. Host/worktree diagnostics belong solely in the
append-only record.

`RunRecordV2` is written as immutable-event JSONL plus an optional compact
projection. Each event contains the RunSpec hash, strictly increasing sequence,
actor, observed artifact hashes/relative paths, mechanical check result, and
operator rubric/verdict. The durable states are:

`QUEUED → RUNNING_TMP → MECHANICALLY_VALID → REVIEW_PENDING → ACCEPTED → DISTRIBUTION_ENABLED`.

`FAILED`, `CANCELLED`, and `REJECTED` are terminal. A rejection cannot be
overwritten, and a changed input, code SHA, resolved brand, format, seed,
provider plan, or composition hash necessarily yields a different RunSpec hash
and a distinct rerender directory.

## Directory and adapter contract

Every production adapter writes first under:

`$SA_MEDIA_ROOT/tmp/production-runs/<runSpecHash>/`

Only after artifact validation and mechanical checks does it atomically promote
to:

`$SA_MEDIA_ROOT/renders/<surface>/<source-id>/<runSpecHash>/`

The timestamp directory remains a human-readable `createdAt` record field, not
an identity. The adapter may make a backward-compatible timestamp alias during
migration, but publication/read-side code resolves only a `DISTRIBUTION_ENABLED`
RunRecord, never "latest directory".

| Adapter | Existing source selection | v2 adapter responsibility | Required artifacts |
| --- | --- | --- | --- |
| Episode | `content/episodes/<id>.md`, materialized IR, audio/cast/vault inputs | Invoke RULING-381 resolver; hash source, compiled plan, obstacle inventory, IR/audio/asset receipts, brand, ratio, deterministic seeds; stage current renderer. | MP4, baked cover, full contact sheet, audio probe/report, manifest. |
| HUD | daily-post identity plus generated props/music/voice/cover assets | Hash content identity, resolved descriptor, post-derived seeds, selected HUD recipe, music/voice receipts and cover inputs; stage Remotion output and covers. | MP4 per requested format, baked cover proof, audio probe/loudness report, manifest. |
| Comic slides | `content/protocols/<id>.md`, resolved brand and slide assets | Hash protocol, resolved static layout input, image-bundle assets, requested/resolved brand; stage Playwright deck. | Ordered PNG deck, carousel manifest, montage/contact sheet, baked cover/slide-0 proof. |

The existing output manifests remain compatibility projections. Each gains
`runSpecHash`, `runRecordPath`, and `state`; no adapter may independently write
the life-cycle fields.

## Required failure behavior

- Required unresolved catalog/vault input fails before rendering; optional
  decoration emits a typed omission event and cannot silently substitute.
- Production rejects unseeded RNG and render-time `Math.random`; `SovereignGrid`,
  `RadarSweep`, and `createRng(seed?)` are repaired before a v2 production run.
  The known sites are `packages/brand/src/primitives/SovereignGrid.tsx:25`,
  `packages/brand/src/primitives/RadarSweep.tsx:21`, and
  `packages/dynamics/src/rng.ts:24-28`.
- A RunSpec records the provider plan even when no provider call is expected;
  generated/AI sources include model/version, input hashes, approved cap, cache
  policy, and retry plan, never credentials.
- No output in `renders/` is a distribution candidate without an accepted
  RunRecord. Rejected runs are retained under their original identity for audit.

## Compatibility and rollout

1. Preserve `RunSpecV1`/`RunRecordV1` readers and HUD pair-plan receipts. Add
   v2 builders/adapters alongside them; no migration rewrites old receipts.
2. First wire the shared RULING-381 compiler output into `EpisodeAdapterV2` and
   demonstrate E04 plus a semantic-only non-004 episode fixture. This work
   owns no episode-specific coordinates or prop IDs.
3. Add HUD and comic adapters, keeping their current CLI command shapes as
   compatibility façades. `dt ship` becomes the sole lifecycle entry point;
   legacy commands delegate and print the resulting RunSpec hash.
4. Change read-side/publish surfaces from timestamp/latest lookup to accepted
   RunRecord lookup. Until migration ends, old manifests are visible as
   `legacy-unaccepted`, never inferred accepted.
5. Only after all adapters pass canonical smoke tests may the false-green,
   CI, and orphan-disposition tracks declare a production lifecycle baseline.

## Tests and evidence

1. Contract tests: canonical byte identity, v1 reader compatibility, immutable
   spec collision refusal, append-only JSONL, rejection terminality, distinct
   identity on rerender, and distribution refusal before acceptance.
2. Adapter conformance table: the same source/hash/code/brand/format/seed/provider
   fields are populated by every surface; each adapter rejects absent required
   inputs before renderer invocation.
3. Determinism: two clean-process plans/runs for a semantic-only non-004 episode
   have equal plan and RunSpec hashes; different seed or source hash differs.
4. Canonical surface smokes: real episode MP4/audio/cover, HUD MP4/audio/cover,
   and comic ordered deck/manifest/montage from a temporary approved media root.
5. Acceptance gate: simulate mechanical completion, confirm `distribution-enabled`
   fails before operator acceptance, then succeeds only with an operator event.
6. Render evidence: E04 plus non-004 episode, and later two real episodes/two
   decks/two HUDs, each with exact-head RunSpec/Record, ordered visual evidence,
   audio evidence where relevant, and an operator verdict.

## Explicit non-goals

This design does not authorize provider calls, content generation, a new
renderer, deletion of any orphan package, premium-readiness claims, or E04-only
composition data. Orphan tracing and hosted-gate work remain separate RULING-382
tracks with their own evidence and review.
