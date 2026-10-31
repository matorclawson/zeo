# F57 Product B: actual slot and legacy source binding

sow: dt-animationstudio-SOW-01 / dt-proofreader-SOW-01 receiving. Ducktyper, Codex/OpenAI actor01a101c7-a342-7001-9465-c67760e0c933. Cutoff2026-10-31 after msg-dt-proofreader-dtproof-missed-comic-source-instance-binding-20261031. Existing evidence inspection only, no renderer, new scene/IR, asset copy, candidate execution or new reviewer.

Important distinction: the saved canonical plan separates ordinary Figure3 from Comic slide4. Exact plan path/hash below matches the reference in the executed source's caption mapping. Plan line20 has Figure3 illustration page/extracted table AND Comic slide4 dense pie-chart page. Lines48–53 specify invented-number chart illustration; lines65–69 separately require Comic slide4 after Figure3: dense page, Mator points at one chart and says Only this one. Thus Product-B figure alone must not be relabelled as an explicitly comic-story-slot executable. It is a permitted illustration element of a larger deliverable that failed the operator's comic/story request. The whole f57 nine-board set remains operator-rejected; no reversal of that verdict is implied.

## Actual execution chain, not constructed parallel IR

F57 inputs/thought-site-source-jobs.json version1 binds article sourceContentSha2568fa6ca466d6353ca3a655e233fa300db5647408de00a36e3a94d43025aa8b6e6 and9figure entries. The exact key thought-eat-fig3-dense-page-illustration-product-b carries alt plus inline SVG. Separate font-free authored SVG2743B/SHA5401d6e213aef2fd1e85b10f611be3a2a18dc466cea63f416d217e7a41ef4402 contains pie paths, labels/table and no authored comic scene/actor instances. Caption mapping calls it Figure3, illustrative:true, invented numbers34/27/21/18; it does not contain a maintained comic-slot relationship/instance inventory.

Worker f57/worker.py invokes saved source/scripts/render-figure-webp-v1.mjs twice with --source-jobs, first --layout-only, then --layout-receipt. Read actual pinned renderer c779b558: privateMode bypasses the nonprivate registered FIGURES route (ssrLoadModule/capture branch) and line72 directly maps input.figures to kind:diagram, portable(svg), recipeSha256=sha(authoredSVG). SourceContent hash ensures article identity, not narrative compliance. It does not compile Comic/PanelData or registered story instances for these private SVG jobs. The property mark/chrome appended by the renderer must not count as a grounded story actor.

Actual layout/capture receipts bind inputSha256b34838ed59a788b5bd8a1ce779fccfc4dd801fd01f22cd2ac73c017b569e8d0e, renderer sources, fonts/engine, measured label boxes and finished SVGc347c136ee79efc9163f6a98631662d9d2435292ed7e69f355c2f9c6d47cd31d. Capture entry kind:diagram, recipef19d6e1517857c9ae4e724c72fb08ed9a714afe87c5e56a567d145a9552104b6, nativePNGed422c8cd31db3f228d1eb8f7fd9c9f025115382515b07d6c2e52ae58318d511; four encoded variants pinned in existingf57 DELIVERY-MANIFEST9319b5a0. The authored-SVG versus finished-SVG hashes are intentionally distinct. Successful label/density/layout checks do not prove narrative instances or required comic presence.

Exact unsupported legacy condition: no maintained authored-story-slot -> executed registered scene/component-instance binding is carried by this private version1 figure input/receipt. This is an inspected contract limitation, not a conclusion inferred solely from missing visual_evidence metadata. We can observe this particular input is chart-only and trace its direct-SVG branch; we cannot fabricate a certified empty engine-instance inventory or attach a separate comic requirement to this figure key after execution. Platform owns the future mechanism contract, Comic owns actual story consumer/source, ProfRod/ops owns content slot intent, Proofreader owns the acceptance rule.

Mechanism recommendation for your general rule: preserve ordinary chart-slot acceptance and sparse genuine comic acceptance; require a source-bound canonical story-slot relation plus actual executed registered-instance evidence when an output is claimed to fulfill a comic slot. Missing binding yields unavailable/unsupported evidence, not invented observed absence; actual bound comic-slot output with chart-only/no grounded story instances can fail the story relationship rule. No40/30 density tightening, hash blacklist, replacement hand-authored IR or new registry is proposed here. This record is evidence/reference data, not producer IR or an implementation grant.

## Rehashed evidence pointers

```json
[
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/inputs/thought-site-source-jobs.json",
    "bytes": 25082,
    "sha256": "b34838ed59a788b5bd8a1ce779fccfc4dd801fd01f22cd2ac73c017b569e8d0e"
  },
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/inputs/caption-alt-and-data-mapping.json",
    "bytes": 9270,
    "sha256": "211daa9a3059845aa628db6ec5b64279328548051840a322ba45c6bb50e6a18d"
  },
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/inputs/thought-eat-fig3-dense-page-illustration-product-b.svg",
    "bytes": 2743,
    "sha256": "5401d6e213aef2fd1e85b10f611be3a2a18dc466cea63f416d217e7a41ef4402"
  },
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/source/scripts/render-figure-webp-v1.mjs",
    "bytes": 16590,
    "sha256": "c779b558b84df5742e4c8501e9a3700031671edabb66e523b50569c99c3e4fcc"
  },
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/layout/private-figure-receipt.json",
    "bytes": 51956,
    "sha256": "bba1f5db42c51fafe15fca99bfded586a8a998606948e5a08556c8ece82a7af0"
  },
  {
    "path": "/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/f57/capture/private-figure-receipt.json",
    "bytes": 69781,
    "sha256": "f6989b1839fd2fd6d101f1707568415e83c6a9e29307d82c7f4a0577f895ba2c"
  },
  {
    "path": "/Volumes/ZeoWorkCS/profrod-ops/thought-eat-it-all-20261029/LAYOUT-AND-FIGURE-PLAN-v3.1.md",
    "bytes": 10467,
    "sha256": "ab64ecd6e0a2db7b14048bfac74808aa3fba3c03546a2080d67ef86967801cec"
  }
]
```

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Figure3 versus Comic4 intent | Existing plan binding verified | exactab64 plan + executed captionmap | Preserve separate requirement identity | ProfRod / ops / Proofreader |
| Private SVG execution provenance | Existing source/receipts read and hashed | c779 renderer + finished/capture pins | Treat narrative-instance contract as unsupported | Platform / Comic |
| General story/component rule | Evidence supplied, rule not implemented by Duck | no inferred emptyinventory | Proofreader implements with explicit supported/unknown states | Proofreader |

Action: supply existing exact source/slot/receipt linkage and its concrete legacy limit. Next: Proofreader applies general rule using authoritative requirement identity; any future maintained binding mechanism remains an owned contribution, not retroactive metadata. Continuation: existing Messenger rule/mechanism event; no running job/timer. Existing add-only Ledger/Council-index carriage applies.
