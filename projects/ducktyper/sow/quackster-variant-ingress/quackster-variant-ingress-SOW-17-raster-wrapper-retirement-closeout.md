---
sow: quackster-variant-ingress
n: 17
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
supersedes: 16
requested_by: 'Master recovery from Sparring RULING-373 finding that four Quackster embedded-raster wrappers remained live after V4 promotion'
incarnation: 3874f8a7
resume_cost: 0
restaufwand: 0
abweichung: DOD-MET-WITH-INHERITED-GATE-EXCEPTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-svg-wrapper-retirement
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-svg-wrapper-retirement
branch: stream/quackster-svg-wrapper-retirement-20260823
last_host: matormini-01.local
last_head_sow_repo: f8206ba8a76994d624888450136e4a71768a578d
last_head_work_repo: 0e497bbbed4be96242afffc413c37265971ac3b0
issue_first: true
done_when: 'every live Quackster asset and runtime resolution is one of the 36 approved genuine V4 SVGs, with all embedded-raster wrappers retired, downstream canonical-default paths rewired, and directory-wide no-raster gates'
standdown_cause: DOD-MET
standdown_ground: 'ducktyper@0e497bbb deletes all four Quackster raster wrappers, leaves exactly 36 approved genuine SVGs, retires the three unavailable mouth keys with genuine-default fallback, and passes all affected gates; PR 74 is open'
ledger:
  - claim: quackster-live-svg-only-reconciliation
    state: SHIPPED
    commit: ducktyper@0e497bbbed4be96242afffc413c37265971ac3b0
    gate: full Quackster directory enumeration, genuine-vector geometry, no embedded raster, exact registry cardinality, and runtime fallback tests
    check: '36 SVG files equal the 36 approved catalog paths; all 36 contain path geometry; zero image, foreignObject, or data:image; 24 assets tests and 423 comic-primitives tests PASS'
  - claim: inherited-covers-red-a-a-proven
    state: SHIPPED
    commit: ducktyper@0e497bbbed4be96242afffc413c37265971ac3b0
    gate: clean PR73 base versus promotion branch full Covers comparison
    check: 'clean base 355a4bae and branch both fail the identical six assertions in the identical two Covers test files; base passes 610 and branch passes 611 because the branch adds one green Quackster resolver test; no new failure and no Mator or ProfRod path changed'
---

# SOW-17: Quackster raster-wrapper retirement closeout

## Trigger and ground

Sparring RULING-373 correctly found that SOW-16's all-promoted claim was too broad. Current
DuckTyper main at `355a4baefcb5450839544e90c1d28fff51745d39` included PR 73 and still carried four
Quackster SVG wrappers containing `<image>` elements: legacy `default.svg` plus
`quackster-mouth-closed.svg`, `quackster-mouth-mid.svg`, and `quackster-mouth-wide.svg`.
SOW-16's V4 test inspected only manifest-listed promoted files and therefore did not see these
four directory siblings. This successor corrects the live state and the blind instrument; it
does not edit SOW-16.

The retired wrapper SHA-256 values are:

- `default.svg`: `c82265aebac8959c41d86d4ba7f616fe762dc49074b9efb97e808983c78151f3`;
- mouth closed: `d6123549567398fd1fadc877885b7567836f40716425bdb3e008e73acfe2215c`;
- mouth mid: `95f6f00d715d5ed380e2bb2754d6b5cd6f43fb8cd41b52075d1764c7039583cc`;
- mouth wide: `68b75e55c4c182dc3f4395a7ba8feb343a3301b8e03ca5e4638c0ce5b6b6f9f7`.

The approved genuine default remains `quackster-default.svg`, SHA-256
`4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d`.

## Reconciliation decision

No genuine closed, mid, or wide Quackster mouth-state candidate exists in DuckTyper or anywhere
under the operator media root. The only available mouth-state art was the three unapproved
raster payloads inside the wrappers. Relabelling unrelated approved full-body V4 variants as
mouth states would falsify semantic provenance, and provider work was not in scope. The precise
missing inputs for future mouth animation are three operator-approved, visually aligned V4
genuine-vector mouth states: closed, mid, and wide.

Commit `0e497bbbed4be96242afffc413c37265971ac3b0` therefore retires the three mouth keys and
their wrapper files rather than silently retaining raster art. Existing lip-sync behavior already
fails safe: an absent mouth asset returns false from `checkAssetExists`, so the renderer uses the
genuine default Quackster asset and its non-mouth coiling/static fallback. Runtime
`resolveAsset("quackster", "mouth-wide")` is now mechanically tested to resolve to the same
genuine V4 default as `resolveAsset("quackster", "default")`.

The legacy wrapper `default.svg` is deleted. Quackster-specific cast-art reference profiles,
proof scripts, adapters, tests, and the Covers palette resolver now name the approved
`quackster-default.svg`. Other characters retain their existing `default.svg` convention. No
Mator or ProfRod asset, registry, or test file changed.

## Closed verification blind spot

The central all-cast no-raster test now enumerates the complete Quackster asset directory just as
it enumerates the promoted Mator and ProfRod directories. The Quackster-specific promotion test
also requires the complete directory listing to equal the 36 approved catalog filenames. Every
enumerated file must contain native path geometry and must not contain an image element,
foreign object, or data-image reference. A hidden sibling wrapper now fails both cardinality and
raster checks instead of escaping a manifest-only scan.

Direct post-change measurement is exactly 36 SVG files, 36 containing `<path>` geometry, and
zero matching `<image>`, `<foreignObject>`, or `data:image`. Registry cardinality is exactly 36,
all from the approved semantic catalog. No opaque ingress name was introduced.

## Gates and inherited red

Affected gates pass:

- `@sa/assets`: typecheck PASS, strict lint PASS, 24 tests PASS;
- `@sa/comic-primitives`: typecheck PASS, strict lint PASS, 423 tests PASS;
- `@sa/cast-art-pipeline`: typecheck PASS, strict lint PASS, 82 tests PASS;
- `@sa/preview`: typecheck PASS, strict lint PASS, 5 tests PASS;
- `@sa/covers`: typecheck PASS, strict lint PASS, all five resolver-focused tests PASS;
- full `lint:ci`, all-workspace typecheck, media-root-lint at 1,632 files / zero violations,
  Prettier over every changed TypeScript file, and `git diff --check` PASS.

`make verify` remains red in the full Covers suite. A clean detached worktree at the exact
approved base `355a4baefcb5450839544e90c1d28fff51745d39` and the promotion branch both fail
the same six assertions: five in `palette/regressionFixtures.test.ts` and the Mator cool-hue
assertion in `palette/characterColorExtraction.test.ts`. The clean base records 610 passing / 6
failing Covers tests; the promotion records 611 passing / 6 failing because the only cardinality
delta is the new passing Quackster default resolver test. Exact failure values, assertion paths,
and the exit chain are otherwise identical. Those pre-existing palette expectations follow PR
73's Mator/ProfRod art promotion and are disjoint from this Quackster-only asset retirement; they
were not edited.

The DuckTyper branch is pushed at `0e497bbb`, and PR 74 is open:
`https://github.com/rodriveracom/ducktyper/pull/74`. No provider call, production render, media
mutation, or registry expansion occurred.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
