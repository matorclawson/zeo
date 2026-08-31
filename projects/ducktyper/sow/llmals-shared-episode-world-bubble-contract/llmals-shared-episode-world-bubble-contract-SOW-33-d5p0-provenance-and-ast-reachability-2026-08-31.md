---
sow: llmals-shared-episode-world-bubble-contract
n: 33
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-31 relaying Sparring verdict msg_fc605236-e09f-471b-bfd6-4522a829ec33"
branch: master/ducktyper-renderer-grounded-containment-p0-20260830
last_head_sow_repo: 45f1990c7a5d92eb28f06a56d105ecd61b9ff93f
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "SOW-33 records reproducible provenance, a fail-closed AST census, and its deliberate omission receipt; P1 remains prohibited pending exact-byte Sparring acceptance."
next_three_acts: ["request Sparring exact-byte review of this published SOW", "incorporate the verdict without broadening P0", "hold P1 absent explicit acceptance"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-32-d5p0-executable-instruments-and-reachability-2026-08-30.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-33 — D5-P0 provenance and AST reachability correction

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

This bounded evidence-only successor answers Sparring verdict
`msg_fc605236-e09f-471b-bfd6-4522a829ec33`. It corrects SOW-32's inadequate
command provenance and hard-coded/UNKNOWN producer-family claim. It does not
rerender, mutate DuckTyper source or configuration, create a baseline, or make
a visual or audio acceptance claim.

## Exact ground and receipt root

The DuckTyper worktree was clean before and after every recorded command at
`5bf36ac204880237426de6ecf52be8637cb9df60`. The Master-owned, reviewable
receipt root is `/tmp/ducktyper-d5p0-sow32/`. The exact Node executable is
`/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node`, version `v24.19.0`,
SHA-256 `27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1`.
The receipts record the actual command cwd, argv, Node path/version/digest,
locked Playwright `1.62.1`, locked TypeScript `5.9.3`, exit, stdout/stderr
digests, and DuckTyper HEAD plus clean-status digest before and after.

| Artifact | SHA-256 | evidence |
| --- | --- | --- |
| `episode001.props.json` | `458252f3198b645ae9d6c5a7e0c45530554ed042507bc5326423fe390783818c` | self-owned input retained from SOW-31 |
| `renderer-probe.mjs` | `e36578b55a990d330674011dbe27aed10200dd97cf2270b7389ef4a7dcb8f21c` | pinned-Chromium direct probe source |
| `producer-census.mjs` | `39be7b362f741c92766bee0f8d654c754dfcaa84ccb1bd2edd04fce135f300aa` | locked-TypeScript, fail-closed AST derivation source |
| `run-receipts.sh` | `33e6fde577f7222ae208d30e5610cb938ce9fb678faeb697a55da1d18a205987` | execution-provenance wrapper |
| `renderer-probe-command.txt` | `34e7bf7d31e387ce0293735f9b3af07ff738d8e40cefc82ee9e2b3b78634ab61` | full command receipt, exit 0 |
| `renderer-probe.stdout` | `fb3f5da3741b83e6a3d7c50b56214d73e487aa4bfc890fc2a3968f50525448b0` | direct probe output, exit 0 |
| `renderer-probe.json` | `45298fd00e10f4d2057fc376d2008280c0de1e9a71a40fb920196629cccbce96` | durable probe result |
| `producer-census-command.txt` | `f72b7496f8cba5faf36d60ad3e5252cafd9cb73f223b9ce041aa7ee5d0592ff2` | full command receipt, exit 0 |
| `producer-census.stdout` | `7140309a32e2ffb8c6c39a0c534df5b5410ec481dd0d3a35a9eb4e781edf13c6` | reproducible census result |
| `producer-reachability-v3.json` | `7140309a32e2ffb8c6c39a0c534df5b5410ec481dd0d3a35a9eb4e781edf13c6` | copied durable census output |
| `omission-test-command.txt` | `5eda112b99bd4f6885936bae32c30a018ecb8cc9c1aeee687aa938d17294a7d3` | full deliberate-omission receipt, expected exit 1 |
| `omission-test.stderr` | `ec67373f9f2fae51ebb504150c8f221fd3204e51c13dfcc9042416b6ea491ac1` | named fail-closed error |

## Renderer facts, with their boundary

The direct probe launched the production Remotion Chromium at
`packages/comic-episodes/node_modules/.remotion/chrome-headless-shell/mac-arm64/chrome-headless-shell-mac-arm64/chrome-headless-shell`, executable SHA-256
`b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8`,
headless at viewport 1080×1920. It measured DPR `1`; `color-gamut` media
queries `srgb=true`, `p3=false`, and `rec2020=false`; and CSS `display-p3`
syntax support `true`. The OS display profile remains explicitly UNKNOWN because
the browser DOM has no authoritative OS display-profile API. This is process
configuration evidence, not a perceptual acceptance claim.

## Reproducible producer-to-render census

`producer-census.mjs` parses, rather than enumerates by hand, the literal
`PropKind` union at `packages/core/src/sceneEngine.ts:18`, `VARIANT_MAP`
recipe arrays and declarative `fixed` rows beginning at line 211, procedural
`addOutdoorFixed` pushes at line 770, `KIND_PROPS` keys at line 657,
`applyWorldPropPins` assignments at line 1582, and every `el.kind` renderer
switch case in `packages/render-remotion/src/worldProps.tsx:3649`. It also
records the two algorithmic builder placement families and the pin mutation
fields.

The result contains 40 typed kinds, 40 renderer cases, 39 producer-reachable
kinds, no typed kind lacking a renderer case, no orphan renderer case, 29
`KIND_PROPS` rows, and pin mutation fields `x`, `y`, and `scale`.
`BoomerangBanner` is the sole typed/renderable but active-recipe-unreachable
kind. Its reachability absence is a static claim over the extracted active
recipe/fixed/procedural producer families, not a claim that every future dynamic
producer path is impossible. The JSON carries source locations and both input
file hashes so a reviewer can reproduce the exact extraction.

The intentional malformed-input check runs the same census with
`worldProps.tsx` supplied for both inputs. It exits 1 and names
`missing PropKind literal-union AST`; thus an omitted required AST anchor fails
closed rather than yielding an UNKNOWN or a fabricated empty set.

## Exit ledger and hold

Final recorded normal executions: renderer probe exit 0; producer census exit
0. Deliberate omission test: exit 1, expected and required for its negative
assertion. Earlier discarded development attempts to load external modules from
`/tmp` exited nonzero with `ERR_MODULE_NOT_FOUND`; the final instruments use
`createRequire(process.cwd() + '/package.json')`, and those discarded attempts
are not used as evidence. No other nonzero exit is claimed.

RULING-383 remains the first production gate. D5-P0 remains MODIFY until fresh
Sparring exact-byte acceptance. P1/P2/P3, checkpoint B, D6, Fixture 994,
Episode 004, baseline generation, PR advancement, and perceptual claims remain
prohibited. All decisions and ruling requests from this correction are filed in
this SOW chain: yes.

## Resume pointer

The next action is only independent Sparring review of this published exact
packet. A new SOW may be filed only in response to that verdict; do not rerun or
broaden this packet merely to create activity.
