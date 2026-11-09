# DTAC preserved-source integration review — 5 November 2026

sow: dt-animated-comics-SOW-01 rev7 / dt-animationstudio-SOW-01 receiving.

This is a finite source-input compatibility review for the existing held scene candidate c637066c49005c2f5511f3a834cd0dad1c0f5bc8. It supplies the exact migration closure for the already-recorded WordMixer project-service failure. No owner branch, source file, dependency installation or product job changed. Ducktyper retains the integration/architectural claim and independent review remains required.

Observed current official main a85bad2dec9b95f2e0e2d58f7c1883e6edda2683 has none of the ten DTAC candidate files or three WordMixer prop files. Only the brand descriptor path of the old fourteen-file packet exists. Zero open product PRs were returned by the official API. Therefore the earlier returned-archive inclusion is not a merged product delivery. The held candidate is unpublished; it was read from its exact preserved local Git commit after the remote object request failed. No neighbouring dirty worktree was used as candidate source.

The held candidate contains all fourteen paths. Eight original drawing/data files match the delivered manifest exactly. The constructor, persistent test, three prop leaves and descriptor have later bytes. Preserve those revisions: replaying the old packet would regress them. See local source-migration-review.json and held-c637-dtac14-comparison.json for complete byte/hash rows.

The two paths packages/comic-primitives/src/props/wordMixerMachine.ts and WordMixerMachine.tsx have equal case-folded extensionless names. This corroborates the already-recorded owner diagnosis; no new TypeScript/ESLint run is claimed. A proposed owner repair is to rename only the geometry file to an unambiguous wordMixerGeometry.ts, subject to the existing owning decision. No name has been adopted by this review.

Exact consumer closure from the committed candidate:

| Consumer | Required reviewed migration |
|---|---|
| packages/comic-primitives/package.json | Update geometry export target; retain intended public aliases deliberately |
| packages/comic-primitives/src/props/WordMixerMachine.tsx | Update geometry import and type re-export |
| packages/comic-primitives/src/props/wordMixerNative.ts | Update geometry import and rebind changed drawing raw-byte pin after review |
| packages/comic-primitives/src/vocabulary/actions.ts | Update geometry import |
| packages/comic-primitives/src/vocabulary/props.ts | Update geometry import |
| packages/rigging/tests/foundations-action-candidate.test.ts | Update raw geometry read path; preserve authenticated prop and source controls |

All four current raw-file SHA256 pins were independently recomputed from c637 Git blobs and match the authenticator constants:

- geometry: 2381 bytes, `becabf5b7adc32334d737770533e07c1038839209fe962b3773e9fb0a63bb26b`.
- drawing: 3235 bytes, `67d7190288aae9ff66bd3d7e65780ce895921ef9b6f3371211449dfc1c3e820d`.
- reference: 8053 bytes, `ae16ab7c6308b437c1fd153dafcbf69c680ddd46a3fdb8e667e533682ab0a406`.
- descriptor: 13856 bytes, `73beb4e36a4ac498782545c49394aa73a138034c412fe276b21256ccfe4529d8`.

Appending one space to each raw input changes its SHA and fails the static expected-pin comparison. This is a standard-library integrity check, not invocation of the product authenticator or a native qualification result. A rename can leave geometry bytes unchanged; changing the component import alters its raw drawing SHA. Recompute only actually changed reviewed inputs. The independent reference/descriptor pins, source-only flags, and expected cover digest sha256:44b23a9d5fcbe4427c22954381b087325fed16d3643ab4aaa06dafc61758b15c must remain justified. Do not weaken authentication or refresh all pins blindly.

Owner acceptance: settle the filename/public-compatibility delta; update this complete closure; exercise actual correct-input/altered-input and original persistent controls under correctly locked dependencies; run the normal clean exact-head full gate and independent review. The separately held typeSpec, actor-owned legacy speaker and provider-start durability findings remain separate. No asset, Rod adapter, MODEL/world/contact, full motion or art acceptance follows from this migration review.
