---
sow: single-asset-store
n: 7
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: 'DuckTyper PR #127 lands at exact reviewed head a5ba6fbdab18afbc77247e767d58bf185f381332; development materializes the v0.1.1 lock through verified symlinks; release provisioning copies exact locked bytes; production identity refuses absent, linked, or mutated asset views.'
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator:2026-09-05-assets-pr-2-merged-and-org-pr-457-done
branch: principal/dtp1/ducktyper-asset-lock-sow-20260905
last_head_sow_repo: f6eede873ce0781141efed4af709aed96f4f1e3e
last_head_work_repo: a5ba6fbdab18afbc77247e767d58bf185f381332
sow_worktree: /private/tmp/org-dtp1-ducktyper-asset-lock-20260905
work_worktree: /private/tmp/ducktyper-dtp1-asset-lock-v1-20260905
---

# SOW-07: immutable asset lock, shared development view, and portable release gate

## Outcome

DuckTyper PR #127 proposes the first consumer-side asset release contract. It
pins `assets/v0.1.1` by all identities needed to prevent a mutable name from
becoming authority: annotated tag object, peeled commit, deterministic release
archive digest, manifest digest, asset digest, and byte count.

Development worktrees materialize symlinks into the single dedicated
`ducktyper-assets` repository. They therefore carry no second SVG copy.
Production worktrees materialize regular files from the exact tagged Git
object. They remain usable without the source repository after provisioning.

The existing runtime SVG is deliberately not deleted in this packet. The live
link-backed view and tracked runtime file compare byte-identically at SHA-256
`6f7901a022dc76fb79a7b262fd0cbd7646d5bfbc98b8b58aff9a2c69498204c9`.
Removing the tracked import before a render-identity proof would exchange a
storage problem for an availability problem.

## Implemented contract

### Lock

`ducktyper-assets.lock.json` binds:

```text
repository       rodriveracom/ducktyper-assets
tag              assets/v0.1.1
tag object       611f61ccccb86e7b59964e06273c36d768abc662
commit           b72d40dc0e5891032252a16bcc7accb231b6c5f4
archive SHA-256  965f1c0dd9fa4cee4189673b629c2804c3874ff41535c0e82e2f55abaa831eb8
manifest SHA-256 cfe637b2043f48809c5db63cf88d1b23bb18e7c46a51990e658224601d25cefa
asset SHA-256    6f7901a022dc76fb79a7b262fd0cbd7646d5bfbc98b8b58aff9a2c69498204c9
```

The parser refuses unsupported schemas, malformed digests, path escape,
duplicate logical IDs, empty asset sets, and invalid byte counts.

### Materializer and resolver

Three flat `dt` commands are registered and included in the governed
capability census:

- `asset-materialize --mode=link` verifies the tag, commit, manifest entry,
  source working byte, tagged byte, digest, and byte count before creating a
  symlink under the ignored `.ducktyper-assets/view/` tree.
- `asset-materialize --mode=copy` writes the exact tagged Git-object byte as a
  regular file and emits a verified receipt. An existing non-identical file is
  never overwritten.
- `asset-doctor` re-derives receipt identity, materialization type, digest, and
  byte count. `asset-resolve` returns a logical ID only after doctor passes.

Repeated materialization is idempotent. A link to another source, a regular
file in link mode, a non-file in copy mode, or a mutated byte refuses.

### Production release conjunction

`release-provision` detects whether the target engine tag contains the asset
lock. If it does, an assets source is mandatory and the release worktree gets
copy-mode materialization before it is reported usable. `release-current`,
the run kernel, and the acceptance slate all consume the shared engine-release
inspection. For a locked engine, that inspection now also requires a valid
copy-mode asset receipt and bytes. A symlink-backed development view cannot
claim production identity.

Older engine releases without a lock retain their existing behavior; this is
a forward release contract, not a retroactive invalidation.

## Mechanical evidence

- Actual development materialization against the published asset repository:
  link created, doctor passed, resolver returned the expected path, and `cmp`
  against the tracked runtime SVG exited 0.
- Four lock fixtures pass: verified link, verified portable copy, mutated-byte
  refusal, and replaced-tag-object refusal.
- All 78 CLI tests pass.
- Strict CLI lint and TypeScript checks pass.
- The provisioned full `make verify` gate exits 0: doctor, 80 font faces,
  SFX, variant coverage, hygiene, dependency direction, media-root policy,
  strict lint, all workspace tests, Compose browser smoke, source-only
  coverage, and visualization discovery.
- The exact commit is remote-durable at
  `a5ba6fbdab18afbc77247e767d58bf185f381332`.

## Finding: current verify-ci label exceeds its actual environment boundary

In a clean, unprovisioned worktree, `make verify-ci` cleared source-only
checks, strict lint, typecheck, and all workspace tests, then the Compose smoke
required `SpaceGrotesk-Regular.ttf`. After normal worktree provisioning linked
the governed font vault, the full `make verify` passed. This packet neither
weakens nor relocates the font predicate. The observation is recorded because
the `verify-ci` name currently implies a vault-independent boundary its
Compose stage does not satisfy on current trunk.

## Remaining sequence

1. Operator reviews and merges DuckTyper PR #127.
2. Principal verifies protected-main ancestry and reruns the lock probes on
   the merged tree.
3. A separate transition packet changes the Booster runtime import to the
   materialized view, renders the accepted code-display fixture through both
   paths, and demands byte/pixel identity before removing the tracked copy.
4. Subsequent asset packets promote the remaining three approved Booster cels,
   character blink cels, and high-use props. Each migration uses the same lock
   and render transition; no bulk deletion occurs ahead of proof.
5. The next immutable engine patch release includes the lock and proves
   copy-mode provisioning plus `release-current` before an acceptance slate.

## Catch-up note

Master and Sparring remained paused by Operator direction. No peer verdict is
represented. On return, they should review PR #127 at its exact head, the
source-only font-gate finding, and the separation between this substrate packet
and the later render-transition packet.
