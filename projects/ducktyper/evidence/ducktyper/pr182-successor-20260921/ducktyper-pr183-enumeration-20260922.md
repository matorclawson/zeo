# Ducktyper PR183 — renderer-owned painted-primitive enumeration

Snapshot: 2026-09-22T02:35Z · Successor seat, executing under operator directive.

PR: [#183](https://github.com/rodriveracom/ducktyper/pull/183) · head `6b360cc5` · base `663fa548` (merged PR182)

PR182 merged at `663fa548` by rodriveracom, including the follow-up commit `92e5ed91`.
This is the next bounded scope the elders named, started from a fresh `origin/main` as
directed.

## What this implements

Request records describe what was *asked for*, not what was *painted*. `buildElement`
computes `showTitlePlate` from `isCover` and `showCtaLockup` from `isLast && cta.text`, and
`ComicSlideCore` paints chrome unconditionally — none of it visible to a
`render-request:<index>` entry. Recomputing those conditions in Node was rejected
deliberately: it would duplicate renderer logic and drift, which is what makes an
inventory untrustworthy. **The renderer self-reports instead.**

- `paintedNodes.ts` — recorder plus canonical definition digest. Nodes ordered by id, not
  composition order, so an unrelated subtree reorder cannot shift the inventory digest.
  One recorder per pass, cleared before each render: a pass that throws publishes no
  enumeration and the driver reads `null` rather than inheriting the previous slide.
- `entry.tsx` records each composited element; the Playwright driver returns it; the
  carousel collects at its single capture chokepoint, so a new call site cannot add a
  render that silently contributes nothing.
- Written to `carousel.painted.json`, bound by `paintedDigest`.
- Dependency provenance collected **after** fonts/images settle — only `status ===
  "loaded"` faces and images with `naturalWidth > 0`, so a font that failed to load never
  appears satisfied. Paint-package versions baked in at bundle time.

Verification compares the digest **both directions**, so an enumeration edited after
sealing and one added after the fact are both refused; a length mismatch against the
requests fails the render rather than sealing a receipt claiming an unsupported inventory.

## Coverage deliberately stays `render-requests-only`

The operator asked to go all the way to `coverage: "complete"`. I built everything
required for it and **did not flip the flag**, because promoting it here would contradict
constraints committed in `main` by PR182:

1. **The dependency closure is only partially versioned.** Most paint packages are
   unversioned workspace packages pinned at `0.0.0`, so the closure identifies *which*
   packages paint, not *which revision*. A version string that never changes cannot detect
   drift. `main` defines the next step as enumeration "with versioned source/asset
   dependencies"; real revision identity (source digest or commit) is still missing.
2. **No independent raster checker is qualified.** Promoting coverage clears
   `trusted-primitive-inventory-incomplete` — currently what holds every real deck.
   Clearing it before a qualified checker exists lets unmeasured output move toward
   PUBLISH, the fail-open the AEC exists to prevent. The elders retained "no checker,
   primitive or safe-zone profile is qualified" and "applicability alone qualifies
   nothing".

Flipping the flag is a one-line change once those hold. It is left as a deliberate
operator/elder decision, and both gaps plus the discharge condition are recorded in
`docs/autonomy/COMIC_SLIDE_ADMISSION.md`.

## Verification

- `npx dt verify` → `✓ verify complete: pre-push gates pass`.
- 32 focused tests pass: 11 recorder, 21 receipt (15 pre-existing, unchanged).
- `paintedDigest` is optional, so receipts written before this change still parse.

## Two infrastructure findings, neither caused by this change

### 1. Observer source capacity was exhausted (resolved)

Both PR183 and main were `BLOCKED` with `ci.server_source_capacity_refused` — the
condition the handover documents. Each source record is ~483MB and seven were active.

Resolved exactly as the handover prescribes: archived **four completed, superseded,
verified-terminal** records under exclusive locks, with every file hash compared before
and after. **1,933,581,864 bytes retained**, nothing deleted, no quota changed.
Manifest: `terminal-archive-pr183-20260922-0230/manifest.json`, retained to 2026-12-22.

| Archived | Head | Receipt | Why superseded |
|---|---|---|---|
| `d74e7d46748d` | `be4e0f80` | PASSED | PR180, merged |
| `979f664971ad` | `3d576b14` | PASSED | PR181 intermediate, merged |
| `129aa249ae0b` | `ec504b8c` | PASSED | PR181 merge, superseded by `663fa548` |
| `58fd8ce4ce28` | `e56340ec` | PASSED | PR182 intermediate, superseded by `92e5ed91` |

Deliberately **retained** in active source: `0014708e8225` (`92e5ed91` — direct parent of
the current tip and PR182's final reviewed head), plus two in-flight records with no
`run.lock`/`receipt.json` (`3f5405965b4c`, `e2160ec0ff11`), which the script's
terminal-state assertion would refuse anyway.

### 2. Main's pipeline 87 failed on a native-download timeout (NOT a code failure)

Pipeline 87 on `663fa548` failed three lanes (`rigging-24`, `scene-cli`, `verify-ci`) with
an identical signature:

```
npm error signal SIGTERM
AssertionError: locked native dependency provisioning failed: @rspack/binding-linux-arm64-gnu
```

Root cause: `ci/provision-native.mjs` calls `spawnSync` with `timeout: 120_000`, and Node
sends SIGTERM on timeout. The `@rspack/binding-linux-arm64-gnu@1.7.6` download exceeded
120s. In the same logs `@resvg` took 17–18s and `@remotion` 6–34s, so this is download
variance against a large binary, not a defect. The script is correctly fail-closed.

My commit touched neither `ci/` nor `package-lock.json`, and these same lanes passed on
`92e5ed91` in pipeline 86 — so this is independent of both PR182 and PR183.

**This is a latent flake that will recur**, and per the handover's pipeline-80 precedent
the response is to investigate the runner, not weaken the checkout. A raised timeout or a
bounded retry around the native download would be the fix; that is a separate CI change
and is **not** bundled here. No pipeline was retried and no empty commit was made.

## Status

PR183 is open with `dt verify` green locally. Pipeline 88 is running on `6b360cc5`. The
trusted check must be re-issued for this head; the observer was unblocked by the capacity
archive above. Review, approval and exact-head CI are all still outstanding.
