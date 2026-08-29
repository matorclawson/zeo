---
sow: llmals-shared-episode-world-bubble-contract
n: 25
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Sparring accepts D5-G; checkpoint A remains separately unauthorized until that review grants it."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5F-2026-08-30.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5F-2026-08-30.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-24-d5f-producer-and-context-matrix-2026-08-30.md
---

# SOW-25 — D5-G deterministic baseline contract

## Binding state

D5-F received Sparring **MODIFY** at `58c856b4a8abb7cf9346e98227fa8ce23aad7f41`, integrated before this filing. D5-G is the sole read-only correction. Checkpoint A, checkpoint B, all DuckTyper source changes, D6, rendering, E04 and PR work remain unauthorized. DuckTyper is clean and remote-equal at `661cc81937c8692b2d607e2bd1483d2268fcfddb`.

## Deterministic tint-ID baseline contract

Checkpoint A stores a **canonicalized DOM hash**, never raw markup. Its test-side canonicalizer replaces each paired `id="lane-tint-N"` and `url(#lane-tint-N)` produced by module-global `laneTintFilterCounter` with one case-local token, `lane-tint:<caseId>:<ordinal>`, after checking a one-to-one definition/reference pair. It rejects dangling, multiply-referenced, mismatched, or unrecognized tint IDs before hashing. It does not change renderer bytes, reset the counter, or alter production rendering.

The baseline test proves determinism for every tint-producing context, at minimum `tint-present`:

1. capture the same case twice in one long-lived process; canonical hashes must match;
2. capture the complete case manifest in declared order and record each canonical hash;
3. capture the same manifest in reversed order in the same process; each case ID's canonical hash must equal its declared-order result; and
4. compare-only mode reruns those proofs and refuses fixture writes.

The raw DOM hash is diagnostic only and never a stored acceptance hash. This distinguishes legitimate global ID allocation from semantic DOM drift.

## Actual production contexts versus labelled synthetic API cases

Production context rows derive exclusively from `NarrativeStage.tsx:419-480` and `:505-527`: background invokes `renderElement(el,i,propDepthOpt,groundColorFor(variant))`; foreground invokes `renderElement(el,i+bgElements.length,undefined,groundColorFor(variant))`.

| case | provenance | required behavior |
| --- | --- | --- |
| `production-background-grounded-depth` | background call, anchored element, `propDepthOpt` present | depth scale, depth blur and contact-shadow ellipse; ground color supplied |
| `production-background-nongrounded` | background call, suspended/orbital | depth bypass; supplied ground color; a non-grounded class has tint strength zero and is the production-reachable tint-absent case |
| `production-foreground-grounded` | foreground call, anchored element | depth argument is `undefined`; no depth/contact shadow; supplied ground color |
| `production-foreground-nongrounded-blur` | foreground call, suspended element with nonzero blur | depth bypass plus CSS blur; this remains resolver fail-closed until browser measurement |
| `production-tint-present` | background anchored element with nonzero `tintStrengthForScale` | filter defs and paired ID/reference canonicalization |
| `synthetic-foreground-depth` | direct `renderElement` API only | explicitly synthetic; excluded from production-context completeness claims |
| `synthetic-groundColor-omitted` | direct API only | explicitly synthetic; proves omitted-color branch without pretending NarrativeStage reaches it |

Flip, pin x/y/scale metamorphics, local-shape branch cases, producer domains, HorizonStrip dynamic y, RollingHill 55..120, DataPipe 2/3/4 arrow cases, and the generic parser remain exactly as accepted in D5-F. Synthetic cases test adapter behavior only and cannot satisfy a production row.

## Test-side future-producer census

Checkpoint A owns `producerCaseId` entirely in a test-only manifest and AST census. The census discovers every `PlacedProp` object construction, `VARIANT_MAP.fixed` entry, procedural `addOutdoorFixed` emission, and `applyWorldPropPins` path from exact `661cc819`; the manifest maps each discovered stable source location/fingerprint to one or more matrix case IDs. The test fails on an unmapped new source site, changed fingerprint, or manifest case that no longer resolves.

No production source carries `producerCaseId`, annotations, test imports, or baseline metadata. In particular checkpoint A may not edit `sceneEngine.ts`, `worldProps.tsx`, or `NarrativeStage.tsx`; it may add only test-side manifest/census/parser/fixtures/compare-only tests rooted in the exact current head.

## Retained constraints

The historical Fixture WallPanel remains background, blur absent, non-promoted, foreground collision check inapplicable, and corrected once at `dx=-8.15538263046949`. No post-correction call to `applyPromotionCure` is permitted. The baseline is still checkpoint A, independently remotely durable and reviewed before resolver checkpoint B; B consumes fixtures read-only and remains held. Commands scope Node 24 across the full compound command; no external dependency, D6, `make verify`, rendering, or source mutation enters D5-G.

## Handoff

D5-G is review material only. All decisions and findings in this session are filed in this SOW chain: yes.
