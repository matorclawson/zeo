---
sow: quackster-variant-ingress
n: 20
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
supersedes: 19
requested_by: 'operator directive 2026-08-24: convert the three retired Quackster mouth states to genuine SVG, restore registry/lip-sync resolution, and prove focused talking-mouth behavior'
incarnation: 3a1aef0a
resume_cost: 1
restaufwand: 3
standdown_cause: GATE-CLOSED
standdown_ground: 'provider spend remains zero until the exact archived wrapper/payload provenance, three-source cap, receipt-first ledger, alpha/fidelity/no-raster gates, and no-retry execution path are implemented and green'
next_three_acts:
  - 'implement a dedicated one-run conversion script that recovers the three exact historical wrapper blobs, extracts and records both mask and visual PNG payloads, then persists the six-call cap before credentials are used'
  - 'run one background-removal and one Recraft vectorize call per mouth source, fail closed without retry, and produce source-wrapper/cleaned/vector/difference/contact-sheet evidence under SA_Media/tmp'
  - 'after all three pass mechanical gates, add only the three Quackster mouth assets/keys and tests, render a focused mouth-cycle proof, open new DuckTyper and org PRs without merging, and hold for operator eyes'
abweichung: SCOPE-CHANGED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-mouth-svg-restoration-20260824
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-mouth-svg-restoration-20260824
branch: stream/quackster-mouth-svg-restoration-20260824
last_host: matormini-01.local
last_head_sow_repo: e5d4f5f3eb587ebd7dee142f1ab93370783accda
last_head_work_repo: 89436570d358f2260b02bf6d7f1c61806eb79d80
issue_first: true
done_when: 'all three exact retired mouth sources become distinct genuine SVGs with durable source/transform/provider provenance and review evidence; all three registry keys resolve without default fallback; lip-sync selects closed/mid/wide; focused temporal render evidence exists; affected gates pass; new PRs remain unmerged'
ledger:
  - claim: quackster-mouth-restoration-pre-spend-contract
    state: FINDING
    commit: self
    gate: exact git/blob/payload enumeration, prior conversion instrument review, current registry/lip-sync trace, economics cap, and SOW self-lint
    check: 'three stable wrapper blobs introduced at 992935e3 and retired by PR74 each contain exactly one 1024px grayscale mask plus one 1024px RGB visual PNG; zero provider calls before filing; hard ceiling is 6 attempts / 60 units / $0.06 with no retries'
---

# SOW-20: Quackster mouth genuine-SVG restoration pre-spend hold

## Trigger and runtime ground

The operator directed restoration of Quackster's retired `mouth-closed`, `mouth-mid`, and
`mouth-wide` states as genuine SVGs. This is conversion of the exact existing character art,
not pose generation, seeded variation, identity redesign, or substitution with the default.

Current DuckTyper `origin/main` at `89436570d358f2260b02bf6d7f1c61806eb79d80`
contains PR 74's deliberate retirement. `QuacksterRegistry.ts` and `QuacksterTypes.ts` omit the
three keys; `checkAssetExists("quackster-mouth-wide")` is false; and
`resolveLipSyncForFrame` therefore leaves the base variant unchanged. This is the exact fallback
regression the successor must close. No Mator or ProfRod file is in scope.

## Exact archive provenance

Git history proves all three files first appeared at
`992935e3b9b459d3335372b976f540623de5619e` on 2026-04-25, were temporarily removed and
restored on 2026-06-07, and retained byte-identical blobs until retirement by PR 74 at
`beef3bff099feffbae073fd4b2d66ef3e3c70b3b`. Recovery reads the parent of the isolated
retirement commit, `0e497bbb^`, but the blob ids match the original introduction exactly.

| Mouth | Git blob | Wrapper bytes | Wrapper SHA-256 | Mask PNG bytes / SHA-256 | Visual PNG bytes / SHA-256 |
|---|---|---:|---|---|---|
| closed | `3f19d7a3cd9c3b88b200ab2f0c2f76ad0da40577` | 1,147,163 | `d6123549567398fd1fadc877885b7567836f40716425bdb3e008e73acfe2215c` | 27,669 / `e638d98963efea60120f8916a443aa6591954bffcb8f9b10303578e4e7ec07ec` | 831,880 / `21f3429af92551478e3a292f3e7ee2261a546749e74240e06911d182492743dd` |
| mid | `0263e06a474a4be6b4cfbf62303e3947370e3f29` | 1,151,431 | `95f6f00d715d5ed380e2bb2754d6b5cd6f43fb8cd41b52075d1764c7039583cc` | 27,808 / `41ec95f0658187b5a008e764e608292a39a67545b6e14629eaa5b940344c6850` | 834,940 / `0caf076f2f9a6a4dd5049f8c0f09752dd09404b3ea60eed0fd81328653314749` |
| wide | `06ff92ed506c43497a877359cb98a6098081f4a2` | 1,152,143 | `68b75e55c4c182dc3f4395a7ba8feb343a3301b8e03ca5e4638c0ce5b6b6f9f7` | 27,465 / `5282bf65739bf661baa57e8bf7ff5235fd111ca8f725d61d259a2af280acd019` | 835,820 / `e017fe550273c26b11d265ce80e53827ebe2a30ed2f9b7e2ef1129d9fa7bc682` |

Every payload is 1024x1024 at 8-bit depth. The first payload is grayscale mask data; the second
is the RGB visual source. This matches the already-tested
`inspectVectorizationSourceWrapper` `largest-of-mask-and-content` strategy. Both payloads remain
in provenance; only the exact visual PNG is submitted to background removal. It is already far
below the provider's 5MB/16MP transport limit, so an additional WebP transcode is neither
required nor allowed: direct PNG transport preserves the existing pixels most exactly.

The historical wrapper rasterized at 1024x1024 is the visual ground for fidelity, because it
combines the visual payload with its archived mask. Extracting only the RGB payload is not itself
an alpha claim.

## Approved conversion chain

For each exact source, the dedicated one-run path must:

1. recover the wrapper by exact commit/path and assert Git blob, byte length, wrapper hash,
   payload count, payload dimensions/types, and both payload hashes;
2. persist the wrapper, mask, visual PNG, wrapper rasterization, and preflight ledger below
   `SA_Media/tmp/quackster-mouth-svg-restoration/<timestamp>/<mouth>/`;
3. call Recraft `removeBackground` once on the visual PNG and persist its receipt before alpha
   or visual gates; require useful transparency and compare it to the wrapper-render ground;
4. call Recraft `vectorize` once on that exact cleaned PNG and persist its receipt before
   download/verification; require an SVG root, native path/vector geometry, zero `image`,
   `foreignObject`, data URI, script, event handler, or remote reference;
5. rasterize the raw genuine SVG on checker/black/white, compute alpha/fidelity differences
   against both wrapper-render and cleaned raster, and create per-source plus batch contact
   sheets; no generative prompt or character alteration occurs;
6. copy only gate-passing raw genuine SVG bytes into the three semantic asset paths, then restore
   the three types/imports/registry/alt-text entries and prove runtime/lip-sync selection.

Any missing or ambiguous archive source, provider/auth/credit deviation, unsuccessful response,
alpha failure, excessive visual difference, embedded raster, missing vector geometry, duplicate
final hash, or registry fallback stops the whole run without retry or later-source calls.

## Exact economics and cap

Official Recraft pricing checked on 2026-08-24 lists background removal at 10 API units / $0.01
and vectorization at 10 API units / $0.01. The authorized maximum is exactly:

- three background-removal attempts = 30 units / $0.03;
- three vectorize attempts = 30 units / $0.03;
- total ceiling = six attempted provider operations, 60 API units, and $0.06.

There are zero retries and zero candidate-generation calls. A call is consumed when attempted;
uncertain billing is recorded and halts. The execution lock survives failures so rerunning cannot
silently spend again.

## Wiring and Episode 004 boundary

The three semantic keys must again resolve to three distinct genuine SVG assets, never the
default and never a fallback alias. Tests must cover asset existence, exact resolution,
PuppetSpec completeness, no embedded raster, and `resolveLipSyncVariant` returning closed/mid/
wide for Quackster's default pose. A focused temporal talking-mouth proof must visibly cycle the
three exact resolved assets across time and be stored under `SA_Media/tmp`; no production Episode
004 render is owned by this stream.

Current Episode 004 remains safe during branch work because this work begins from current main,
touches only Quackster mouth conversion/wiring surfaces, and will ship as a new unmerged PR.
Master must reconcile that PR into any concurrent Episode 004 branch; this stream will report
the exact commit and changed paths so no fallback-era test or asset deletion is reintroduced.

## Falsifier and blind spot

The restoration is falsified if any output is character generation rather than a conversion of
the exact archived pixels, if mouth shapes become indistinguishable, if the body/costume differs
materially from the wrapper ground, or if runtime resolution returns default. Mechanical hashes,
alpha, SVG structure, difference metrics, and a temporal proof cannot approve perceptual identity
or lip-sync cadence. The PR therefore remains unmerged pending operator eyes on the contact sheet
and focused talking render.

No provider call, media mutation, DuckTyper edit, registry restoration, or render occurred before
this filing. All decisions, ruling-requests, and findings from this checkpoint are filed in the
SOW chain: yes.
