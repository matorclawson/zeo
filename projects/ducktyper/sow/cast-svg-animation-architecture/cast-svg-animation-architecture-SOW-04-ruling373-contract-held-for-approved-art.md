---
sow: cast-svg-animation-architecture
project: ducktyper
n: 4
rev: a
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 3
requested_by: "RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: 929a7abf
last_head_work_repo: a44ee756
issue_first: true
done_when: "The RULING-373 animation contract, all-cast generic tagged-registry resolution, action-local timing, and no-raster tests are committed; actual named animation assets remain unwired until approved genuine SVG cels and a semantic ProfRod source are supplied and pass visual review."
restaufwand: 1
next_three_acts:
  - "Repair the unrelated current-main strict-lint warning in its owning music stream, then push and open the animation-contract PR."
  - "Operator supplies approved genuine-SVG Mator greeting-wave and Quackster flourish or hover cel sets, with source hashes and review evidence."
  - "Operator supplies a hash-bound semantic ProfRod default SVG whose head, body, and neck-plug groups support the narrow head-only proof render."
ledger:
  - claim: "RULING-373 contract implementation committed on a fresh origin/main base"
    state: SHIPPED
    commit: "ducktyper@a44ee75665644d1300d1759d8e2365a287db7f05"
    check: "npm run test -w @sa/assets; npm run test -w @sa/comic-primitives; npm run typecheck -w @sa/assets; npm run typecheck -w @sa/comic-primitives; npm run lint -w @sa/assets; npm run lint -w @sa/comic-primitives"
    gate: "all named package tests, typechecks, and lints passed; 28 assets tests and 425 comic-primitives tests passed"
  - claim: "Current-main cast inventory is genuine SVG and has no raster or active/remote SVG wrapper"
    state: SHIPPED
    commit: "ducktyper@618db0582071750565c7542a37cd01aa049eb990"
    check: "packages/assets/tests/cast-svg-promotion.test.ts scans Mator, ProfRod, and Quackster source SVGs for image, foreignObject, script, event handler, data-image, and remote href violations"
    gate: "27 Mator, 76 ProfRod, and 36 Quackster SVGs measured; zero forbidden wrapper hits"
  - claim: "Actual RULING-373 motion art and semantic ProfRod rig source are absent"
    state: HELD
    commit: "ducktyper@618db0582071750565c7542a37cd01aa049eb990"
    check: "direct current-main inventory finds only static Mator greeting and Quackster casting/flying images; default ProfRod SVG has no semantic head/body/neck-plug groups"
    gate: "no generated, fabricated, opaque, or unreviewed cel/rig asset may be registered; therefore no proof render/contact sheet is honest yet"
  - claim: "Push remains gated by an unrelated current-main strict lint warning"
    state: BLOCKED
    commit: "ducktyper@618db0582071750565c7542a37cd01aa049eb990"
    check: "pre-push runs full strict lint and stops at packages/comic-slides/src/audio/musicDucking.ts:2 consistent-type-imports warning"
    gate: "do not bypass protected push or edit another stream's file"
---

# SOW-04 — RULING-373 contract implementation, held for approved source art

This closes the implementation pass begun by SOW-03 under `RULING-373`.
DuckTyper commit `a44ee756` adds a generic genuine-SVG cel contract with an
action-local resolver, required-cue failure, manifest provenance and purity
validation, and a bounded hash-bound ProfRod head-rig descriptor. The generic
renderer registry now resolves tagged animated entries for every character,
while preserving static Mator and Quackster output and the existing approved
ProfRod rope-jump sequence as a regression fixture.

The implementation deliberately does **not** claim a new visible animation:
there is no approved multi-cel Mator greeting-wave input, no Quackster flourish
or hover cel set, and no semantic ProfRod source whose head/body/neck-plug
groups can be independently verified. A fake descriptor, raster-derived
sequence, whole-body rig, physical atlas, or placeholder render would violate
the ruling and mislead operator review. No contact sheet is filed for assets
that do not exist.

The successor must first land or rebase onto the owning fix for the unrelated
strict-lint warning, then push the committed branch and open its PR. After the
operator provides genuine, reviewed source art, it must bind paths and SHA-256
provenance in a manifest, render the specified actions on their local clocks,
run the purity and renderer tests, produce a full MP4 plus contact sheet under
`SA_Media/tmp`, and request operator eyes before registering the sequences.
