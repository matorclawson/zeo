---
sow: single-asset-store
n: 5
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: 'ducktyper-assets PR #2 lands at exact reviewed head 94f6c2e765bb1def3359063b2619c6eb03649d8c; protected main passes make verify; an annotated assets/v0.1.0 tag and private GitHub Release bind the asset commit and manifest digest before DuckTyper writes its lock.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper-assets
requested_by: operator:2026-09-04-ducktyper-assets-repository
branch: principal/dtp1/packet-b-booster-pilot-20260905
last_head_sow_repo: 599ba632be5b2627f04a8e0147344b97f4e6ca2e
last_head_work_repo: 94f6c2e765bb1def3359063b2619c6eb03649d8c
sow_worktree: /private/tmp/org-dtp1-ducktyper-assets-packet-b-20260905
work_worktree: /private/tmp/ducktyper-assets-dtp1-packet-b-pilot-20260905
---

# SOW-05: Booster Jet TV exact-byte pilot promoted for protected review

## Outcome

Packet B selected one already-vectorized, high-use, Operator-approved SVG and
opened `rodriveracom/ducktyper-assets` PR #2. The proposed asset is the Booster
Jet TV's runtime default cel, not a new render or reconstructed derivative.
The proposed repository byte is exactly identical to DuckTyper's committed
byte. No provider call occurred.

The protected-main boundary remains live: `assets/v0.1.0` is not tagged, and
DuckTyper has no asset lock yet. Tagging or locking a PR head would convert a
review candidate into release authority and is therefore refused.

## Selection algorithm and identity

The pilot candidates were bounded by the corrected brief 03 requirements:
existing genuine SVG, high runtime use, durable source provenance, exact-byte
Operator approval, and zero provider work. Booster state 0 satisfies all five:

```text
logical ID       zeroemployeeorg:prop:booster-jet-tv:state-0
DuckTyper commit fd9ffe3dfe2095c53433464fcd82eeb9db62df4a
DuckTyper path   packages/assets/src/assets/props/booster-jet-tv-state-0.svg
Git blob         74ad44712a5d21106882f0bad0222bc63146348f
SVG SHA-256      6f7901a022dc76fb79a7b262fd0cbd7646d5bfbc98b8b58aff9a2c69498204c9
bytes            47,475
source SHA-256   2ba2e7df0a8dcf1bb52e83707c828157f5ffd1476502fd8abc66bdc3eab38d50
provenance SHA   05d7681c06398bc366379b0d6524d7a5bb5d5ed10221b32d8d9b66ececf6a51e
approval receipt org issue #412 record 5547825562
```

The runtime registry uses this exact digest both as default art and as the
frozen display-region basis. The Recraft receipt records 110 paths, no embedded
raster, and no image element. Packet A's broader parsed predicate also admits
the exact byte.

## Proposed repository bytes

- `assets/zeroemployeeorg/props/booster-jet-tv/state-0.svg` is the exact copied
  SVG.
- `manifest/asset-manifest.v1.json` binds logical ID, asset path, digest, byte
  count, brand, role, original source digest, pipeline, approval digest,
  provenance receipt, license scope, and first intended asset release.
- `provenance/zeroemployeeorg/props/booster-jet-tv-state-0.v1.json` replaces
  machine-local identity with portable logical paths and records source,
  measured raster, background-removal, vectorization, DuckTyper origin, and
  approval identities.
- `LICENSES/operator-generated-assets.md` authorizes private definitive-
  repository storage and use. It explicitly does not infer public source-SVG
  redistribution authority.
- `tools/validate_assets.py` now requires every manifest provenance and license
  reference to resolve inside the repository as a regular, non-symlink file.
  A missing-provenance negative control is pinned.

## Verification

- `make verify` exited 0 with twelve tests.
- Direct `cmp` of the proposed SVG and DuckTyper source exited 0.
- Both files report SHA-256 `6f7901a0...04c9`.
- Repository scan reports zero PNG, WebP, JPEG, GIF, TIFF, AVIF, or PSD files.
- The manifest approval digest equals the payload digest.
- The promotion branch is remote-durable at
  `94f6c2e765bb1def3359063b2619c6eb03649d8c`.

## Gates that remain false

1. PR #2 has not landed on protected `ducktyper-assets` main.
2. Protected-main CI has therefore not certified the promoted byte.
3. `assets/v0.1.0` does not exist and no GitHub Release binds the commit,
   manifest digest, and SVG digest.
4. DuckTyper does not yet carry `assets.lock.json`, a shared content-addressed
   view, doctor, resolver, or portable release pack.
5. Public source-SVG redistribution remains an Operator checkpoint. Private
   asset-repository promotion does not decide it by implication.

## Next exact sequence

1. Operator reviews and merges Assets PR #2.
2. Principal verifies the reviewed head is an ancestor of protected main and
   reruns `make verify` from that exact main tree.
3. Principal creates annotated tag `assets/v0.1.0`, publishes the private
   GitHub Release with the manifest and receipt, and verifies remote tag object,
   peeled commit, and asset hashes.
4. Principal opens the DuckTyper lock/shared-view/resolver/portable-pack packet
   against that published immutable identity. The existing tracked byte stays
   until the replacement path renders identically and all negative controls
   pass.

## Catch-up note

Master and Sparring were paused by the Operator during this packet. No peer
verdict is manufactured. The exact PR, hashes, receipt, scope boundary, and
remaining gates above are the complete resumption surface when those seats
return.
