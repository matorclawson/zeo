# Trusted inventory admission and receipt-bound request coverage

PR: https://github.com/rodriveracom/ducktyper/pull/182
Head: `e56340ec41a54b6a56feac7fb770729dd27754b9`
Base: `ec504b8c614e3c40268d6739ee83dbaa16be984f` (PR181 merged)
Generated: 2026-09-21T21:00:13.971494+00:00

## Exact review request

Please review the trust boundary: the evaluator requires a trusted run-binding inventory and compares packet inventory plus evidence membership against it; incomplete request coverage cannot become complete by packet declaration. Also review whether the explicit `render-requests-only` scope accurately limits the receipt collector's claim.

This is NOT complete painted-primitive enumeration. No primitive or visual checker is qualified, and no publishing is enabled. It is a bounded admission prerequisite for the full inventory work required in comment5765102142. Existing video runs now explicitly hold for missing trusted inventory too.

## Implementation and limits

The comic receipt adapter derives one opaque request entry per verified input, including its kind, raw-array JSON pointer, stable delivery-order ID, canonical definition digest and slide index. Inventory sourceDigest binds the captured input file; collectorDigest binds the receipt verifier source, pngjs, Zod and Node versions. Request extension fields survive validation and contribute to definition hashes. The raw input digest binds the entire file.

The inventory appears in both the observation and trusted binding. The evaluator holds missing/invalid inventories, request-only coverage, packet substitutions and membership omissions. Existing qualification requirements remain. A packet cannot omit an unregistered entry while passing checks for the remaining entries. IDs identify occurrences in this receipt, not globally qualified primitive kinds. No primitive can gain qualification from the request digest.

Full painted inventory still requires renderer-owned enumeration of chrome, title/CTA overlays, background internals, fonts/assets and outro defaults with versioned dependencies. Complete coverage is available only for explicitly synthetic unit fixtures today. The trusted caller supplies the binding; this does not turn local integrity receipts into signed producer attestations. The collector does not claim physical visibility from input presence. Aggregation, clean attribution, calibration/seed corpora, safe zones, fallback reserve and execution remain separate unfinished obligations.

## Validation (implementer-attested)

104 focused tests passed, including missing trusted inventory, attempted packet promotion to complete, omitted unregistered membership while all other evidence passes, substituted definitions, and preservation of future request options. Full dt verify and normal commit/push hooks are retained below. A previously rendered real three-slide deck was re-observed, producing three request entries and HOLD with 68 configuration findings; replay was identical. No new render or independent quality measurement is claimed. The first focused run caught an undefined-property synthetic fixture incompatible with canonical JSON; the fixture was corrected to omit the optional property. No production guard was weakened.

The operator's choices remain 9:16 shorts and comic slides first; 16:9 later; verified fallbacks for held slots; no supplied benchmark. Autonomous publication remains zero.

## pr.json

```json
{"baseRefOid":"ec504b8c614e3c40268d6739ee83dbaa16be984f","headRefOid":"e56340ec41a54b6a56feac7fb770729dd27754b9","mergeable":"MERGEABLE","number":182,"reviewDecision":"REVIEW_REQUIRED","statusCheckRollup":[{"__typename":"StatusContext","context":"ci/woodpecker/pr/ducktyper","startedAt":"2026-09-21T21:00:03Z","state":"PENDING","targetUrl":"https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/85/1"}],"url":"https://github.com/rodriveracom/ducktyper/pull/182"}

```

## checks.json

```json
{"total_count":0,"check_runs":[]}
```

## final-packet.json

```json
{
  "schemaVersion": "ducktyper-comic-slide-observation/1",
  "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
  "episode": "admission-fixture",
  "frameCount": 3,
  "output": {
    "digest": "sha256:ee1365dd4e03341d59e8da461113f2d4e722db8866a9ab65c1c9a8284882b8be",
    "kind": "ordered-png-deck"
  },
  "receiptDigest": "sha256:ddd140ae9756e4e13161e2c88db18515e6e3471e92931d4135918f78d79b6c66",
  "analyzerDigest": "sha256:365e8d7735a733f363a114d8118a95788b904804aec0d4de3cf56ac56841961c",
  "slides": [
    {
      "id": 0,
      "index": 0,
      "type": "hook",
      "file": "admission-fixture_S0_linkedin-carousel.png",
      "digest": "sha256:4ae822a025ce888656835a8a8d2afdc2174184db03aabdde11258f8e0228db3f",
      "width": 1080,
      "height": 1080
    },
    {
      "id": 1,
      "index": 1,
      "type": "explainer",
      "file": "admission-fixture_S1_linkedin-carousel.png",
      "digest": "sha256:2bf9ba2ea8dcc3091788f60fa81fbddedcf78366d16487924c2cf3b6a4c856db",
      "width": 1080,
      "height": 1080
    },
    {
      "id": 2,
      "index": 2,
      "type": "outro",
      "file": "admission-fixture_S2_linkedin-carousel.png",
      "digest": "sha256:e5943ebbfadcb36170f8e3da84765b1b5d85470394c45d28e7d61b06cf604145",
      "width": 1080,
      "height": 1080
    }
  ],
  "primitiveInventory": {
    "coverage": "render-requests-only",
    "sourceDigest": "sha256:a34cf6186d184c5500b8cb3441b2a86b2a362bbc64c4c9f143937f58255fb6e5",
    "collectorDigest": "sha256:365e8d7735a733f363a114d8118a95788b904804aec0d4de3cf56ac56841961c",
    "entries": [
      {
        "id": "render-request:0",
        "kind": "comic-slide",
        "sourcePath": "/0",
        "definitionDigest": "sha256:07af671f291d2d4beab44d036d2578ebe3a3b34a34b40bcd49eea39968a34713",
        "frames": [
          0
        ]
      },
      {
        "id": "render-request:1",
        "kind": "comic-slide",
        "sourcePath": "/1",
        "definitionDigest": "sha256:12071bb23a71d5d6e94966a4d8b3f7a9cea6c57544e1426c9400dc11f976359e",
        "frames": [
          1
        ]
      },
      {
        "id": "render-request:2",
        "kind": "comic-outro",
        "sourcePath": "/2",
        "definitionDigest": "sha256:59614cbaf98d85a3329291b1b44c5b74c1e92fc28124ea3febadacbe0869528b",
        "frames": [
          2
        ]
      }
    ]
  }
}

```

## final-decision.json

```json
{
  "schemaVersion": "ducktyper-autonomous-decision/0",
  "scope": "policy-only",
  "evaluatorDigest": "sha256:e135a7ca9348abc0bd5982973c8519656dd6db8526ed9348f8bbf1c98a93737b",
  "nodeVersion": "24.19.0",
  "decision": "HOLD",
  "run": {
    "primitiveInventory": {
      "coverage": "render-requests-only",
      "sourceDigest": "sha256:a34cf6186d184c5500b8cb3441b2a86b2a362bbc64c4c9f143937f58255fb6e5",
      "collectorDigest": "sha256:365e8d7735a733f363a114d8118a95788b904804aec0d4de3cf56ac56841961c",
      "entries": [
        {
          "id": "render-request:0",
          "kind": "comic-slide",
          "sourcePath": "/0",
          "definitionDigest": "sha256:07af671f291d2d4beab44d036d2578ebe3a3b34a34b40bcd49eea39968a34713",
          "frames": [
            0
          ]
        },
        {
          "id": "render-request:1",
          "kind": "comic-slide",
          "sourcePath": "/1",
          "definitionDigest": "sha256:12071bb23a71d5d6e94966a4d8b3f7a9cea6c57544e1426c9400dc11f976359e",
          "frames": [
            1
          ]
        },
        {
          "id": "render-request:2",
          "kind": "comic-outro",
          "sourcePath": "/2",
          "definitionDigest": "sha256:59614cbaf98d85a3329291b1b44c5b74c1e92fc28124ea3febadacbe0869528b",
          "frames": [
            2
          ]
        }
      ]
    },
    "surface": "comic-slides",
    "format": "linkedin-carousel",
    "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
    "episode": "admission-fixture",
    "receiptDigest": "sha256:ddd140ae9756e4e13161e2c88db18515e6e3471e92931d4135918f78d79b6c66",
    "receiptVerifierDigest": "sha256:365e8d7735a733f363a114d8118a95788b904804aec0d4de3cf56ac56841961c",
    "outputDigest": "sha256:ee1365dd4e03341d59e8da461113f2d4e722db8866a9ab65c1c9a8284882b8be",
    "frameCount": 3,
    "width": 1080,
    "height": 1080
  },
  "contractDigest": "sha256:d79b57060d16beaee08f518ea3bfd97a26fe3eaf01be7267d30b3accd886bafb",
  "packetDigest": "sha256:68317476cd8fd21ddbb6006c18799e2b49a8f1b6a44d0bc2b9d62764d11e87bf",
  "attemptsUsed": 0,
  "publicationAction": "select-verified-fallback",
  "repairBudget": 2,
  "repairsRemaining": 2,
  "action": "file-held-finding",
  "applicability": [
    {
      "checkId": "D1.outsidePixels",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D1.unsafePixels",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D2.overlapRatio",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D2.overlapDuration",
      "status": "not-applicable",
      "reason": "Reading duration is user-controlled; static slides encode no dwell time."
    },
    {
      "checkId": "D3.mouthDistance",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D3.crossings",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D3.outsidePixels",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D4.xHeight",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D4.contrast",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D4.readingRate",
      "status": "not-applicable",
      "reason": "Reading duration is user-controlled; static slides encode no dwell time."
    },
    {
      "checkId": "D4.lineDuration",
      "status": "not-applicable",
      "reason": "Reading duration is user-controlled; static slides encode no dwell time."
    },
    {
      "checkId": "D5.visibleFraction",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D6.flashFrames",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D6.unauthoredPops",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D6.velocity",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D6.unauthoredFlicker",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D7.jerk",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D7.linearHeroFrames",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D7.deadInterval",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D8.phonemeOffset",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.loudness",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.truePeak",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.dialogueMusicRatio",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.silentInterval",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.clippedSamples",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D9.sfxOffset",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "D10.unsafeSubjectPixels",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D10.cutContinuityErrors",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D10.tangents",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D11.deliveryLabelErrors",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D11.fallbackGlyphs",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D11.missingAssets",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "D11.paletteDistance",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q1.deadFrameFraction",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q3.depthPlanes",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q3.parallaxRatio",
      "status": "not-applicable",
      "reason": "Static PNG deck has no camera trajectory."
    },
    {
      "checkId": "Q3.farNearContrast",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q3.farNearSaturation",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q4.paletteClusters",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q5.organicArcFraction",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q6.shotLength",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q6.motivatedTransitionShare",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q7.banding",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q7.aliasing",
      "status": "required",
      "reason": "required"
    },
    {
      "checkId": "Q8.sfxCoverage",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q8.musicMoodAgreement",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q9.firstEvent",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q9.narrationRate",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q9.noveltyFloor",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    },
    {
      "checkId": "Q9.lowNoveltyInterval",
      "status": "not-applicable",
      "reason": "Static PNG deck has no encoded motion, audio or timed playback."
    }
  ],
  "findings": [
    {
      "checkId": "policy",
      "reason": "contract-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "profile",
      "reason": "delivery-profile-unconfigured-or-mismatched",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "benchmark",
      "reason": "reference-benchmark-unconfigured",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "packet",
      "reason": "missing-or-mismatched-autonomy-evidence",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "primitives",
      "reason": "trusted-primitive-inventory-incomplete",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "primitives",
      "reason": "primitive-inventory-membership-mismatch",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "primitives",
      "reason": "missing-or-duplicate-primitive-inventory",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "D1.outsidePixels",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D1.outsidePixels",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D1.unsafePixels",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D1.unsafePixels",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D2.overlapRatio",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D2.overlapRatio",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D2.overlapRatio",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D3.mouthDistance",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D3.mouthDistance",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D3.mouthDistance",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D3.crossings",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D3.crossings",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D3.outsidePixels",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D3.outsidePixels",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D4.xHeight",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D4.xHeight",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D4.xHeight",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D4.contrast",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D4.contrast",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D4.contrast",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D5.visibleFraction",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": null
    },
    {
      "checkId": "D5.visibleFraction",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": null
    },
    {
      "checkId": "D5.visibleFraction",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": null
    },
    {
      "checkId": "D10.unsafeSubjectPixels",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D10.unsafeSubjectPixels",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D10.cutContinuityErrors",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D10.cutContinuityErrors",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D10.tangents",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D10.tangents",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.deliveryLabelErrors",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.deliveryLabelErrors",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.fallbackGlyphs",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.fallbackGlyphs",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.missingAssets",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.missingAssets",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": null
    },
    {
      "checkId": "D11.paletteDistance",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D11.paletteDistance",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "D11.paletteDistance",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.depthPlanes",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 3,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.depthPlanes",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 3,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.banding",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.banding",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.banding",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.aliasing",
      "reason": "checker-unqualified",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.aliasing",
      "reason": "threshold-unconfigured-or-invalid",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    },
    {
      "checkId": "Q7.aliasing",
      "reason": "missing-or-duplicate-measurement",
      "holdClass": "configuration",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": null
    }
  ],
  "decisionDigest": "sha256:d115faab07d9f9eb1183f0510eb4f2c0dc698feccbf8ce68356aecb4d9b644b0"
}

```

## focused.log

SHA256 `6ab1793c8935c991eb11967b586baddf20501f9fbb464e97c4a88f9c132f558c`; 477 bytes. Final 40 lines:

```text

 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes

 ✓ packages/run-contract/test/comicSlideReceipt.test.ts (15 tests) 47ms
 ✓ packages/cli/tests/comic-slide-autonomy.test.ts (1 test) 16ms
 ✓ packages/run-contract/test/autonomous.test.ts (88 tests) 106ms

 Test Files  3 passed (3)
      Tests  104 passed (104)
   Start at  21:52:20
   Duration  457ms (transform 118ms, setup 0ms, collect 222ms, tests 170ms, environment 0ms, prepare 83ms)

```

## verify.log

SHA256 `1079471b1bd37ba8c1b91833183d98ed2a392090054f015d2d39d801703ab05a`; 101037 bytes. Final 40 lines:

```text


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1440x900
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ narrow
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/901-fixture-furniture-coverage/furniture-grid-01 (furniture)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01 (living-background)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/912-fixture-world-prop-scenes-coverage/scene-office-03 (world-prop)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/900-fixture-captions-coverage/captions-frame-01 (source-backed read-only)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/compose-persist-smoke/hook-01 (persistence flow)
compose-fixture-smoke: ok

Tips:
  - Regenerate reviewed baselines with UPDATE_COMPOSE_SCREENSHOTS=1.

[34m[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B[m
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[34m[5/6] viz-discovery audit (both packages)(B[m
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

[32m✓ verify complete: pre-push gates pass(B[m

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
```

## commit.log

SHA256 `6b792326ae749d642ff92482168520f32b2ec763cfe4aa4c306dc30b8e968426`; 1493 bytes. Final 40 lines:

```text
[STARTED] Backing up original state...
[COMPLETED] Backed up original state in git stash (437d093e)
[STARTED] Running tasks for staged files...
[STARTED] package.json — 5 files
[STARTED] packages/**/*.{ts,tsx,js,jsx} — 4 files
[STARTED] packages/**/*.{md,mdx,json,yml,yaml,css} — 0 files
[STARTED] apps/**/*.{ts,tsx,js,jsx} — 0 files
[STARTED] apps/**/*.{md,mdx,json,yml,yaml,css} — 0 files
[STARTED] content/!(eval-gold)/**/*.md — 0 files
[STARTED] packages/assets/public/episodes/*.ir.json — 0 files
[SKIPPED] packages/**/*.{md,mdx,json,yml,yaml,css} — no files
[SKIPPED] apps/**/*.{ts,tsx,js,jsx} — no files
[SKIPPED] apps/**/*.{md,mdx,json,yml,yaml,css} — no files
[SKIPPED] content/!(eval-gold)/**/*.md — no files
[SKIPPED] packages/assets/public/episodes/*.ir.json — no files
[STARTED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[COMPLETED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[STARTED] prettier --write
[COMPLETED] prettier --write
[COMPLETED] packages/**/*.{ts,tsx,js,jsx} — 4 files
[COMPLETED] package.json — 5 files
[COMPLETED] Running tasks for staged files...
[STARTED] Applying modifications from tasks...
[COMPLETED] Applying modifications from tasks...
[STARTED] Cleaning up temporary files...
[COMPLETED] Cleaning up temporary files...
[codex/comic-trusted-inventory e56340ec] Require trusted inventory and bind incomplete comic request coverage
 5 files changed, 217 insertions(+), 8 deletions(-)
```

## push.log

SHA256 `447ed6fcee831c40335667d3171227508dd1301edea0f5cb6bc63222cb972178`; 90396 bytes. Final 40 lines:

```text
      Tests  100 passed (100)
   Start at  21:59:11
   Duration  2.46s (transform 118ms, setup 0ms, collect 343ms, tests 2.00s, environment 0ms, prepare 26ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 2ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 8ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  21:59:14
   Duration  196ms (transform 47ms, setup 0ms, collect 56ms, tests 10ms, environment 0ms, prepare 54ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 54ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  21:59:15
   Duration  309ms (transform 41ms, setup 0ms, collect 75ms, tests 54ms, environment 0ms, prepare 38ms)

remote: 
remote: Create a pull request for 'codex/comic-trusted-inventory' on GitHub by visiting:        
remote:      https://github.com/rodriveracom/ducktyper/pull/new/codex/comic-trusted-inventory        
remote: 
To github.com:rodriveracom/ducktyper.git
 * [new branch]        codex/comic-trusted-inventory -> codex/comic-trusted-inventory
branch 'codex/comic-trusted-inventory' set up to track 'origin/codex/comic-trusted-inventory'.
```

## Full patch

```diff
diff --git a/docs/autonomy/COMIC_SLIDE_ADMISSION.md b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
index a7565a3e..e06bf2c1 100644
--- a/docs/autonomy/COMIC_SLIDE_ADMISSION.md
+++ b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
@@ -120,3 +120,32 @@ The following remain prerequisites for qualification or the later executor:
 The steward approved pngjs 7.0.0; its 6.x type package needs drift monitoring.
 The verifier digest also binds the installed Zod version. This changes observation
 identity, so existing packets must be recollected before admission.
+
+## Receipt-derived request inventory and admission
+
+Observation now includes `primitiveInventory`, copied from the verified receipt
+adapter into the trusted run binding. Each captured render request has a stable
+`render-request:<index>` ID, request kind, source path, canonical definition digest
+and its zero-based slide index. The inventory binds the raw input-file digest and
+collector/verifier digest. Request extension fields are retained in definition
+hashes; the collector does not drop unknown options and pretend they were absent.
+
+This is explicitly `render-requests-only` coverage, not a complete inventory of
+painted primitives. Browser-owned chrome, title and CTA overlays, backgrounds,
+outro defaults, fonts and asset internals still need independent enumeration.
+Request records are opaque roots for that future expansion, not qualified visual
+primitives and not a reason to exempt any check.
+
+The shared evaluator now requires a trusted inventory on every surface. Missing
+inventories (including the current video adapter), invalid inventories and
+incomplete coverage hold as configuration findings. The packet's inventory must
+match the trusted copy exactly, and its evidence primitive IDs must match the
+trusted membership. Omitting an unregistered primitive cannot hide it. Existing
+primitive qualification checks still apply. Only a trusted collector may eventually
+supply `complete`; a packet cannot promote its own coverage. Synthetic unit fixtures
+use explicitly complete test inventories, never production qualification.
+
+This closes the packet-owned inventory admission loophole while leaving production
+HOLD in place. Next work is renderer-owned painted-primitive enumeration with
+versioned source/asset dependencies, followed by aggregation/attribution contracts
+and independent raster measurement. No complete painted inventory is claimed here.
diff --git a/packages/run-contract/src/autonomous.ts b/packages/run-contract/src/autonomous.ts
index dc8e4df7..d1cf0bea 100644
--- a/packages/run-contract/src/autonomous.ts
+++ b/packages/run-contract/src/autonomous.ts
@@ -56,7 +56,21 @@ export interface AutonomousContract {
   primitives: { id: string; qualificationDigest: string }[];
   checks: AutonomousCheck[];
 }
+export interface TrustedPrimitiveInventory {
+  coverage: "complete" | "render-requests-only";
+  sourceDigest: string;
+  collectorDigest: string;
+  entries: {
+    id: string;
+    kind: string;
+    sourcePath: string;
+    definitionDigest: string;
+    frames: number[];
+  }[];
+}
 export interface AutonomousRunBinding {
+  primitiveInventory?: TrustedPrimitiveInventory;
+
   surface?: "episode-video" | "comic-slides";
   format?: string;
   runId: string;
@@ -217,6 +231,7 @@ export function decideAutonomousEpisode(
     (check) => !table || table[check.id] === "required",
   );
   const primitives = list(evidence.primitives).map(row);
+  checkPrimitiveInventory(packet, expected, primitives, add);
   if (
     primitives.length === 0 ||
     new Set(primitives.map((p) => p.id)).size !== primitives.length
@@ -266,6 +281,52 @@ type Report = (
   check?: AutonomousCheck,
   sample?: Record<string, unknown>,
 ) => void;
+function checkPrimitiveInventory(
+  packet: Record<string, unknown>,
+  expected: AutonomousRunBinding,
+  primitives: Record<string, unknown>[],
+  add: Report,
+) {
+  const inventory = expected.primitiveInventory;
+  if (!inventory) {
+    add("primitives", "trusted-primitive-inventory-missing");
+    return;
+  }
+  const entries = inventory.entries;
+  if (
+    !sha(inventory.sourceDigest) ||
+    !sha(inventory.collectorDigest) ||
+    !Array.isArray(entries) ||
+    entries.length === 0 ||
+    entries.some(
+      (e) =>
+        !e ||
+        typeof e.id !== "string" ||
+        !e.id ||
+        typeof e.kind !== "string" ||
+        !e.kind ||
+        typeof e.sourcePath !== "string" ||
+        !e.sourcePath ||
+        !sha(e.definitionDigest) ||
+        !Array.isArray(e.frames) ||
+        e.frames.length === 0 ||
+        e.frames.some(
+          (f) => !Number.isInteger(f) || f < 0 || f >= expected.frameCount,
+        ),
+    ) ||
+    new Set(entries.map((e) => e.id)).size !== entries.length
+  ) {
+    add("primitives", "trusted-primitive-inventory-invalid");
+    return;
+  }
+  if (inventory.coverage !== "complete")
+    add("primitives", "trusted-primitive-inventory-incomplete");
+  if (contentHash(packet.primitiveInventory ?? null) !== contentHash(inventory))
+    add("primitives", "primitive-inventory-binding-mismatch");
+  const ids = primitives.map((p) => p.id);
+  if (ids.length !== entries.length || entries.some((e) => !ids.includes(e.id)))
+    add("primitives", "primitive-inventory-membership-mismatch");
+}
 function validatePolicy(policy: AutonomousContract) {
   if (policy.schemaVersion !== "ducktyper-autonomous-episode-contract/0")
     throw new TypeError("Unsupported AEC schema");
diff --git a/packages/run-contract/src/comicSlideReceipt.ts b/packages/run-contract/src/comicSlideReceipt.ts
index 2767425f..5a976457 100644
--- a/packages/run-contract/src/comicSlideReceipt.ts
+++ b/packages/run-contract/src/comicSlideReceipt.ts
@@ -42,14 +42,16 @@ const manifestSchema = z.object({
 });
 const inputSchema = z
   .array(
-    z.object({
-      kind: z.enum(["comic-slide", "comic-outro"]),
-      props: z.unknown(),
-      width: positive,
-      height: positive,
-      frame: z.number().int().nonnegative().optional(),
-      outputFormat: z.literal("png").optional(),
-    }),
+    z
+      .object({
+        kind: z.enum(["comic-slide", "comic-outro"]),
+        props: z.unknown(),
+        width: positive,
+        height: positive,
+        frame: z.number().int().nonnegative().optional(),
+        outputFormat: z.literal("png").optional(),
+      })
+      .passthrough(),
   )
   .min(1)
   .max(100);
@@ -156,6 +158,7 @@ async function collect(root: string) {
   )
     throw new Error("Carousel dimensions must be uniform");
   return {
+    inputs,
     manifest,
     manifestDigest: hashBytes(manifestBytes),
     inputsDigest: hashBytes(inputsBytes),
@@ -236,7 +239,22 @@ export async function readComicSlideReceipt(receiptPath: string) {
   if (existsSync(join(root, LOCK)) || !readLocal(root, RECEIPT).equals(bytes))
     throw new Error("Carousel changed during verification");
   const receiptDigest = hashBytes(bytes);
+  // Request coverage is deterministic, but not a complete painted-primitive
+  // inventory: browser defaults/overlays and transitive assets remain unresolved.
+  const primitiveInventory = {
+    coverage: "render-requests-only" as const,
+    sourceDigest: collected.inputsDigest,
+    collectorDigest: verifierDigest,
+    entries: collected.inputs.map((input, index) => ({
+      id: `render-request:${index}`,
+      kind: input.kind,
+      sourcePath: `/${index}`,
+      definitionDigest: contentHash(input),
+      frames: [index],
+    })),
+  };
   const binding = {
+    primitiveInventory,
     surface: "comic-slides" as const,
     format: receipt.format,
     runId: receipt.runId,
@@ -257,6 +275,7 @@ export async function readComicSlideReceipt(receiptPath: string) {
     receiptDigest,
     analyzerDigest: verifierDigest,
     slides: receipt.slides,
+    primitiveInventory,
   };
   return { receipt, receiptDigest, binding, observation };
 }
diff --git a/packages/run-contract/test/autonomous.test.ts b/packages/run-contract/test/autonomous.test.ts
index 11920482..d17076e2 100644
--- a/packages/run-contract/test/autonomous.test.ts
+++ b/packages/run-contract/test/autonomous.test.ts
@@ -14,6 +14,20 @@ const INVALID_THRESHOLD = "threshold-unconfigured-or-invalid";
 const PRIMITIVE = "test-primitive";
 const hash = `sha256:${"a".repeat(64)}`;
 const binding: AutonomousRunBinding = {
+  primitiveInventory: {
+    coverage: "complete",
+    sourceDigest: hash,
+    collectorDigest: hash,
+    entries: [
+      {
+        id: PRIMITIVE,
+        kind: "synthetic-test-only",
+        sourcePath: "/test",
+        definitionDigest: hash,
+        frames: [4],
+      },
+    ],
+  },
   runId: "run-1",
   episode: "episode-1",
   receiptDigest: hash,
@@ -51,6 +65,7 @@ function fixture() {
     };
   }
   const packet = {
+    primitiveInventory: structuredClone(binding.primitiveInventory),
     schemaVersion: "ducktyper-episode-observation/1",
     runId: binding.runId,
     episode: binding.episode,
@@ -429,3 +444,59 @@ describe("trusted output applicability", () => {
     expect(() => verdict(h)).toThrow(/applicability/);
   });
 });
+
+describe("trusted primitive inventory admission", () => {
+  it("does not accept a packet's self-declared inventory without a trusted source", () => {
+    const f = fixture();
+    const unbound = { ...binding };
+    delete unbound.primitiveInventory;
+    const result = decideAutonomousEpisode(f.packet, unbound, 0, f.policy);
+    expect(
+      result.findings.some(
+        (x) => x.reason === "trusted-primitive-inventory-missing",
+      ),
+    ).toBe(true);
+  });
+  it("cannot promote request coverage to complete inside the packet", () => {
+    const f = fixture();
+    const result = decideAutonomousEpisode(
+      f.packet,
+      {
+        ...binding,
+        primitiveInventory: {
+          ...binding.primitiveInventory!,
+          coverage: "render-requests-only",
+        },
+      },
+      0,
+      f.policy,
+    );
+    expect(result.findings.map((x) => x.reason)).toContain(
+      "trusted-primitive-inventory-incomplete",
+    );
+    expect(result.findings.map((x) => x.reason)).toContain(
+      "primitive-inventory-binding-mismatch",
+    );
+  });
+  it("refuses an omitted primitive even if remaining measurements pass", () => {
+    const f = fixture();
+    const trusted = structuredClone(binding);
+    trusted.primitiveInventory!.entries.push({
+      ...trusted.primitiveInventory!.entries[0],
+      id: "unregistered-but-present",
+    });
+    f.packet.primitiveInventory = structuredClone(trusted.primitiveInventory);
+    const result = decideAutonomousEpisode(f.packet, trusted, 0, f.policy);
+    expect(result.findings.map((x) => x.reason)).toEqual([
+      "primitive-inventory-membership-mismatch",
+    ]);
+    expect(result.decision).toBe("HOLD");
+  });
+  it("refuses substituted definitions under the same primitive ID", () => {
+    const f = fixture();
+    f.packet.primitiveInventory!.entries[0].definitionDigest = `sha256:${"b".repeat(64)}`;
+    expect(verdict(f).findings.map((x) => x.reason)).toContain(
+      "primitive-inventory-binding-mismatch",
+    );
+  });
+});
diff --git a/packages/run-contract/test/comicSlideReceipt.test.ts b/packages/run-contract/test/comicSlideReceipt.test.ts
index 32b75914..d148a557 100644
--- a/packages/run-contract/test/comicSlideReceipt.test.ts
+++ b/packages/run-contract/test/comicSlideReceipt.test.ts
@@ -72,12 +72,41 @@ describe("completed static-deck receipt", () => {
       width: 16,
       height: 12,
     });
+    expect(a.binding.primitiveInventory.coverage).toBe("render-requests-only");
+    expect(
+      a.binding.primitiveInventory.entries.map((e) => [e.id, e.kind, e.frames]),
+    ).toEqual([
+      ["render-request:0", "comic-slide", [0]],
+      ["render-request:1", "comic-outro", [1]],
+    ]);
+    expect(a.observation.primitiveInventory).toEqual(
+      a.binding.primitiveInventory,
+    );
+    expect(a.binding.primitiveInventory.sourceDigest).toBe(
+      a.receipt.inputsDigest,
+    );
     expect(a.observation.slides.map((s) => s.index)).toEqual([0, 1]);
     expect(a.observation.slides[0].digest).not.toBe(
       a.observation.slides[1].digest,
     );
     expect(await readComicSlideReceipt(f.receipt)).toEqual(a);
   });
+  it("binds request extension fields without stripping them from definitions", async () => {
+    const f = await fixture();
+    const before = await readComicSlideReceipt(f.receipt);
+    Object.assign(f.inputs[0], { futureRenderOption: { opacity: 0.2 } });
+    await withComicSlideRun(f.root, () =>
+      writeComicSlideReceipt(f.root, f.inputs),
+    );
+    const after = await readComicSlideReceipt(f.receipt);
+    expect(
+      after.binding.primitiveInventory.entries[0].definitionDigest,
+    ).not.toBe(before.binding.primitiveInventory.entries[0].definitionDigest);
+    expect(after.binding.primitiveInventory.entries[0].sourcePath).toBe("/0");
+    expect(after.binding.primitiveInventory.coverage).toBe(
+      "render-requests-only",
+    );
+  });
   it.each([
     "changed",
     "missing",

```

## Complete packages/run-contract/src/autonomous.ts

```typescript
import { readFileSync } from "node:fs";
import { contentHash } from "./canonical.js";

export interface AutonomousCheck {
  id: string;
  group: string;
  kind: "hard" | "quality";
  title: string;
  source: "final-raster" | "final-audio" | "final-raster-and-audio";
  unit: string;
  binding: "min" | "max" | "band";
  min: number | null;
  max: number | null;
  calibration: "pending" | "qualified";
  qualification: null | {
    checkerDigest: string;
    corpusDigest: string;
    independenceEvidenceDigest: string;
    seededCases: number;
    detectedCases: number;
    cleanEpisodes: number;
    falsePositives: number;
    maxFalseAlarmRate: number;
  };
  repair: string;
}
type Applicability = "required" | { notApplicable: string };
export interface AutonomousContract {
  schemaVersion: "ducktyper-autonomous-episode-contract/0";
  status: "draft-unqualified" | "qualified";
  directive: string;
  profile: null | {
    id: string;
    width: number;
    height: number;
    safeZoneDigest: string | null;
  };
  productionScope: {
    first: string[];
    later: string[];
    comicSlidesDefaultFormat: string;
    benchmarkAvailability: string;
    cadence: string;
    minimumReadyFallbacks: number;
  };
  formatApplicability: Record<
    "episode-video" | "comic-slides",
    Record<string, Applicability>
  >;
  comicSlideProfile: AutonomousContract["profile"];
  benchmarkDigest: string | null;
  holdPolicy: "delay" | "verified-fallback" | null;
  repairBudget: number;
  requiredCorpusRecall: number;
  minimumCleanEpisodes: number;
  primitives: { id: string; qualificationDigest: string }[];
  checks: AutonomousCheck[];
}
export interface TrustedPrimitiveInventory {
  coverage: "complete" | "render-requests-only";
  sourceDigest: string;
  collectorDigest: string;
  entries: {
    id: string;
    kind: string;
    sourcePath: string;
    definitionDigest: string;
    frames: number[];
  }[];
}
export interface AutonomousRunBinding {
  primitiveInventory?: TrustedPrimitiveInventory;

  surface?: "episode-video" | "comic-slides";
  format?: string;
  runId: string;
  episode: string;
  receiptDigest: string;
  receiptVerifierDigest?: string;
  outputDigest: string;
  frameCount: number;
  width: number;
  height: number;
}
export interface AutonomousFinding {
  checkId: string;
  reason: string;
  holdClass: "configuration" | "threshold";
  frames: number[];
  primitiveIds: string[];
  measured: number | null;
  threshold: { min: number | null; max: number | null } | null;
  repair: string | null;
}
const COMIC_SLIDES = "comic-slides";
const EPISODE_VIDEO = "episode-video";
const THRESHOLD_FAILED = "threshold-failed";
const SHA = /^sha256:[a-f0-9]{64}$/;
const sha = (v: unknown): v is string => typeof v === "string" && SHA.test(v);
const row = (v: unknown): Record<string, unknown> =>
  v !== null && typeof v === "object" && !Array.isArray(v)
    ? (v as Record<string, unknown>)
    : {};
const list = (v: unknown): unknown[] =>
  Array.isArray(v) ? (v as unknown[]) : [];
const integer = (v: unknown): v is number =>
  typeof v === "number" && Number.isSafeInteger(v) && v >= 0;
const finite = (v: unknown): v is number =>
  typeof v === "number" && Number.isFinite(v);

function freeze<T>(v: T): T {
  if (v && typeof v === "object") {
    Object.values(v).forEach(freeze);
    Object.freeze(v);
  }
  return v;
}
/** Versioned policy data, not a grant of qualification to an existing observer. */
export const autonomousEpisodeContract = freeze(
  JSON.parse(
    readFileSync(
      new URL("./autonomous-episode-contract.v0.json", import.meta.url),
      "utf8",
    ),
  ) as AutonomousContract,
);

// This package is source-first and Node-only, like its canonicalizer/persistence API.
const evaluatorDigest = contentHash({
  evaluator: readFileSync(new URL(import.meta.url), "utf8"),
  canonicalizer: readFileSync(
    new URL("./canonical.ts", import.meta.url),
    "utf8",
  ),
  node: process.versions.node,
});

function publicationAction(decision: string, policy: AutonomousContract) {
  if (decision === "PUBLISH") return "publish-candidate";
  return policy.holdPolicy === "verified-fallback"
    ? "select-verified-fallback"
    : "withhold";
}
function repairAction(
  decision: string,
  attempts: number,
  budget: number,
  findings: AutonomousFinding[],
) {
  if (decision === "PUBLISH") return "eligible";
  if (findings.some((finding) => finding.holdClass === "configuration"))
    return "file-held-finding";
  return attempts < budget ? "repair-or-file" : "file-held-finding";
}

/**
 * Pure policy evaluator. The policy and expected binding come from trusted local
 * configuration/receipt verification, never from the observation being judged.
 * Digests bind evidence; they do not authenticate arbitrary checker claims.
 */
export function decideAutonomousEpisode(
  observation: unknown,
  expected: AutonomousRunBinding,
  attemptsUsed = 0,
  policy: AutonomousContract = autonomousEpisodeContract,
) {
  const contractDigest = contentHash(policy);
  const packetDigest = contentHash(observation);
  const findings: AutonomousFinding[] = [];
  const add = (
    id: string,
    reason: string,
    check?: AutonomousCheck,
    sample?: Record<string, unknown>,
  ) => {
    findings.push({
      checkId: id,
      reason,
      holdClass: reason === THRESHOLD_FAILED ? "threshold" : "configuration",
      frames: list(sample?.frames).filter(
        (f): f is number => integer(f) && f < expected.frameCount,
      ),
      primitiveIds: list(sample?.primitiveIds).filter(
        (p): p is string => typeof p === "string",
      ),
      measured: finite(sample?.value) ? sample.value : null,
      threshold: check ? { min: check.min, max: check.max } : null,
      repair: reason === THRESHOLD_FAILED ? (check?.repair ?? null) : null,
    });
  };
  if (!integer(attemptsUsed) || !integer(policy.repairBudget))
    throw new TypeError("Repair counters must be nonnegative safe integers");
  validatePolicy(policy);
  checkConfiguration(policy, expected, add);
  if (attemptsUsed > policy.repairBudget)
    add("repair-budget", "repair-budget-exceeded");
  const packet = row(observation),
    output = row(packet.output),
    evidence = row(packet.autonomy);
  if (
    packet.schemaVersion !==
      (expected.surface === COMIC_SLIDES
        ? "ducktyper-comic-slide-observation/1"
        : "ducktyper-episode-observation/1") ||
    packet.runId !== expected.runId ||
    packet.episode !== expected.episode ||
    output.digest !== expected.outputDigest ||
    packet.frameCount !== expected.frameCount
  )
    add("packet", "observation-run-mismatch");
  if (
    evidence.schemaVersion !== "ducktyper-autonomy-evidence/0" ||
    evidence.contractDigest !== contractDigest ||
    evidence.receiptDigest !== expected.receiptDigest ||
    evidence.outputDigest !== expected.outputDigest
  )
    add("packet", "missing-or-mismatched-autonomy-evidence");
  const surface = expected.surface ?? EPISODE_VIDEO;
  const table =
    surface === EPISODE_VIDEO || surface === COMIC_SLIDES
      ? policy.formatApplicability[surface]
      : undefined;
  if (!table) add("format", "unsupported-output-surface");
  const applicability = policy.checks.map((check) => ({
    checkId: check.id,
    status:
      !table || table[check.id] === "required" ? "required" : "not-applicable",
    reason: applicabilityReason(table?.[check.id]),
  }));
  const required = policy.checks.filter(
    (check) => !table || table[check.id] === "required",
  );
  const primitives = list(evidence.primitives).map(row);
  checkPrimitiveInventory(packet, expected, primitives, add);
  if (
    primitives.length === 0 ||
    new Set(primitives.map((p) => p.id)).size !== primitives.length
  )
    add("primitives", "missing-or-duplicate-primitive-inventory");
  for (const p of primitives) {
    if (
      !policy.primitives.some(
        (allowed) =>
          allowed.id === p.id &&
          sha(allowed.qualificationDigest) &&
          allowed.qualificationDigest === p.qualificationDigest,
      )
    )
      add("primitives", "unqualified-primitive");
  }
  const ids = required.map((c) => c.id);
  const samples = list(evidence.checks).map(row);
  if (samples.some((s) => typeof s.id !== "string" || !ids.includes(s.id)))
    add("packet", "unknown-check-evidence");
  for (const check of required)
    checkMeasurement(check, policy, expected, samples, primitives, add);
  const decision = findings.length ? "HOLD" : "PUBLISH";
  const body = {
    schemaVersion: "ducktyper-autonomous-decision/0",
    scope: "policy-only",
    evaluatorDigest,
    nodeVersion: process.versions.node,
    decision,
    run: expected,
    contractDigest,
    packetDigest,
    attemptsUsed,
    publicationAction: publicationAction(decision, policy),
    repairBudget: policy.repairBudget,
    repairsRemaining: Math.max(0, policy.repairBudget - attemptsUsed),
    action: repairAction(decision, attemptsUsed, policy.repairBudget, findings),
    applicability,
    findings,
  };
  return { ...body, decisionDigest: contentHash(body) };
}

type Report = (
  id: string,
  reason: string,
  check?: AutonomousCheck,
  sample?: Record<string, unknown>,
) => void;
function checkPrimitiveInventory(
  packet: Record<string, unknown>,
  expected: AutonomousRunBinding,
  primitives: Record<string, unknown>[],
  add: Report,
) {
  const inventory = expected.primitiveInventory;
  if (!inventory) {
    add("primitives", "trusted-primitive-inventory-missing");
    return;
  }
  const entries = inventory.entries;
  if (
    !sha(inventory.sourceDigest) ||
    !sha(inventory.collectorDigest) ||
    !Array.isArray(entries) ||
    entries.length === 0 ||
    entries.some(
      (e) =>
        !e ||
        typeof e.id !== "string" ||
        !e.id ||
        typeof e.kind !== "string" ||
        !e.kind ||
        typeof e.sourcePath !== "string" ||
        !e.sourcePath ||
        !sha(e.definitionDigest) ||
        !Array.isArray(e.frames) ||
        e.frames.length === 0 ||
        e.frames.some(
          (f) => !Number.isInteger(f) || f < 0 || f >= expected.frameCount,
        ),
    ) ||
    new Set(entries.map((e) => e.id)).size !== entries.length
  ) {
    add("primitives", "trusted-primitive-inventory-invalid");
    return;
  }
  if (inventory.coverage !== "complete")
    add("primitives", "trusted-primitive-inventory-incomplete");
  if (contentHash(packet.primitiveInventory ?? null) !== contentHash(inventory))
    add("primitives", "primitive-inventory-binding-mismatch");
  const ids = primitives.map((p) => p.id);
  if (ids.length !== entries.length || entries.some((e) => !ids.includes(e.id)))
    add("primitives", "primitive-inventory-membership-mismatch");
}
function validatePolicy(policy: AutonomousContract) {
  if (policy.schemaVersion !== "ducktyper-autonomous-episode-contract/0")
    throw new TypeError("Unsupported AEC schema");
  const ids = policy.checks.map((c) => c.id);
  if (ids.length !== new Set(ids).size || policy.checks.length === 0)
    throw new TypeError("AEC check IDs must be unique and nonempty");
  for (const group of [
    ...Array.from({ length: 11 }, (_, i) => `D${i + 1}`),
    ...Array.from({ length: 9 }, (_, i) => `Q${i + 1}`),
  ]) {
    if (!policy.checks.some((c) => c.group === group))
      throw new TypeError(`Missing AEC group ${group}`);
  }
  validateApplicability(policy, ids);
}
function applicabilityReason(entry: Applicability | undefined): string {
  if (!entry) return "Unknown surface cannot exempt checks";
  return entry === "required" ? entry : entry.notApplicable;
}
function validApplicability(entry: unknown): boolean {
  if (entry === "required") return true;
  const value = row(entry);
  return (
    Object.keys(value).length === 1 &&
    typeof value.notApplicable === "string" &&
    value.notApplicable.trim().length > 0
  );
}
function validateApplicability(policy: AutonomousContract, ids: string[]) {
  for (const surface of [EPISODE_VIDEO, COMIC_SLIDES] as const) {
    const table = policy.formatApplicability?.[surface];
    if (
      !table ||
      Object.keys(table).length !== ids.length ||
      ids.some((id) => !validApplicability(table[id]))
    )
      throw new TypeError(`Incomplete applicability table: ${surface}`);
    if (surface === EPISODE_VIDEO && ids.some((id) => table[id] !== "required"))
      throw new TypeError(
        "Episode checks cannot be exempted by the static format table",
      );
  }
}
function checkConfiguration(
  policy: AutonomousContract,
  expected: AutonomousRunBinding,
  add: Report,
) {
  if (policy.status !== "qualified") add("policy", "contract-unqualified");
  const profile =
    expected.surface === COMIC_SLIDES
      ? policy.comicSlideProfile
      : policy.profile;
  if (
    !profile ||
    !sha(profile.safeZoneDigest) ||
    profile.width !== expected.width ||
    profile.height !== expected.height ||
    (expected.surface === COMIC_SLIDES && expected.format !== profile.id)
  )
    add("profile", "delivery-profile-unconfigured-or-mismatched");
  if (!sha(policy.benchmarkDigest))
    add("benchmark", "reference-benchmark-unconfigured");
  if (!policy.holdPolicy) add("hold-policy", "hold-policy-unconfigured");
  if (
    !sha(expected.receiptDigest) ||
    !sha(expected.outputDigest) ||
    !integer(expected.frameCount) ||
    expected.frameCount < 1 ||
    !expected.runId ||
    !expected.episode
  )
    add("receipt", "invalid-run-binding");
}
/** The domain floor/ceiling alone cannot configure a defect threshold. */
function bindingConfigured(check: AutonomousCheck): boolean {
  switch (check.binding) {
    case "min":
      return finite(check.min);
    case "max":
      return finite(check.max);
    case "band":
      return finite(check.min) && finite(check.max);
    default:
      return false;
  }
}
function checkMeasurement(
  check: AutonomousCheck,
  policy: AutonomousContract,
  expected: AutonomousRunBinding,
  samples: Record<string, unknown>[],
  primitives: Record<string, unknown>[],
  add: Report,
) {
  const matches = samples.filter((s) => s.id === check.id),
    sample = matches[0];
  const q = check.qualification;
  const qualified =
    check.calibration === "qualified" &&
    q &&
    sha(q.checkerDigest) &&
    sha(q.corpusDigest) &&
    sha(q.independenceEvidenceDigest) &&
    integer(q.seededCases) &&
    q.seededCases > 0 &&
    q.detectedCases === q.seededCases &&
    policy.requiredCorpusRecall === 1 &&
    integer(q.cleanEpisodes) &&
    q.cleanEpisodes >= Math.max(20, policy.minimumCleanEpisodes) &&
    integer(q.falsePositives) &&
    q.falsePositives <= q.cleanEpisodes &&
    finite(q.maxFalseAlarmRate) &&
    q.maxFalseAlarmRate >= 0 &&
    q.maxFalseAlarmRate <= 1 &&
    q.falsePositives / q.cleanEpisodes <= q.maxFalseAlarmRate;
  if (!qualified) add(check.id, "checker-unqualified", check, sample);
  if (
    !bindingConfigured(check) ||
    (check.min !== null && !finite(check.min)) ||
    (check.max !== null && !finite(check.max)) ||
    (check.min !== null && check.max !== null && check.min > check.max)
  )
    add(check.id, "threshold-unconfigured-or-invalid", check, sample);
  if (matches.length !== 1) {
    add(check.id, "missing-or-duplicate-measurement", check);
    return;
  }
  const coverage = row(sample.coverage);
  const frameList = list(sample.frames),
    primitiveIds = list(sample.primitiveIds);
  if (
    !finite(sample.value) ||
    sample.unit !== check.unit ||
    sample.source !== check.source ||
    sample.checkerDigest !== q?.checkerDigest ||
    !sha(sample.evidenceDigest) ||
    coverage.firstFrame !== 0 ||
    coverage.lastFrame !== expected.frameCount - 1 ||
    frameList.length === 0 ||
    frameList.some((f) => !integer(f) || f >= expected.frameCount) ||
    primitiveIds.length === 0 ||
    primitiveIds.some((id) => !primitives.some((p) => p.id === id))
  ) {
    add(check.id, "invalid-or-incomplete-measurement", check, sample);
    return;
  }
  if (
    (check.min !== null && sample.value < check.min) ||
    (check.max !== null && sample.value > check.max)
  )
    add(check.id, THRESHOLD_FAILED, check, sample);
}

```

## Complete packages/run-contract/src/comicSlideReceipt.ts

```typescript
import { createHash, randomUUID } from "node:crypto";
import { existsSync, lstatSync, readFileSync } from "node:fs";
import { mkdir, open, rename, rm, writeFile } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { PNG } from "pngjs";
import { createRequire } from "node:module";
import { z } from "zod";
import { contentHash } from "./canonical.js";

const verifierDigest = contentHash({
  source: readFileSync(new URL(import.meta.url), "utf8"),
  decoder: (
    createRequire(import.meta.url)("pngjs/package.json") as { version: string }
  ).version,
  schema: (
    createRequire(import.meta.url)("zod/package.json") as { version: string }
  ).version,
  node: process.versions.node,
});
const RECEIPT = "carousel.receipt.json";
const LOCK = ".carousel-render.lock";
const INPUTS = "carousel.inputs.json";
const MANIFEST = "carousel.manifest.json";
const digest = z.string().regex(/^sha256:[a-f0-9]{64}$/);
const filename = z.string().regex(/^[a-zA-Z0-9][a-zA-Z0-9_.-]*$/);
const positive = z.number().int().positive();
const manifestSchema = z.object({
  protocol: z.string().min(1),
  slug: z.string().min(1),
  format: z.string().min(1),
  slides: z
    .array(
      z.object({
        id: z.number().int().nonnegative(),
        index: z.number().int().nonnegative(),
        type: z.string().min(1),
        filename,
      }),
    )
    .min(1)
    .max(100),
});
const inputSchema = z
  .array(
    z
      .object({
        kind: z.enum(["comic-slide", "comic-outro"]),
        props: z.unknown(),
        width: positive,
        height: positive,
        frame: z.number().int().nonnegative().optional(),
        outputFormat: z.literal("png").optional(),
      })
      .passthrough(),
  )
  .min(1)
  .max(100);
const slideSchema = z
  .object({
    id: z.number().int().nonnegative(),
    index: z.number().int().nonnegative(),
    type: z.string().min(1),
    file: filename,
    digest,
    width: positive,
    height: positive,
  })
  .strict();
const receiptSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-comic-slide-receipt/1"),
    status: z.literal("complete"),
    attestation: z.literal("local-integrity"),
    runId: z.string().uuid(),
    protocol: z.string().min(1),
    format: z.string().min(1),
    manifestDigest: digest,
    inputsDigest: digest,
    outputDigest: digest,
    slides: z.array(slideSchema).min(1).max(100),
  })
  .strict();
const hashBytes = (bytes: Buffer) =>
  `sha256:${createHash("sha256").update(bytes).digest("hex")}`;
function readLocal(root: string, file: string): Buffer {
  filename.parse(file);
  const target = join(root, file);
  if (!lstatSync(target).isFile())
    throw new Error("Carousel artifact must be a regular file");
  return readFileSync(target);
}
function pngSize(bytes: Buffer): Promise<{ width: number; height: number }> {
  if (
    !bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))
  )
    throw new Error("Carousel requires static PNG bytes");
  let offset = 8,
    ended = false;
  while (offset + 12 <= bytes.length) {
    const length = bytes.readUInt32BE(offset),
      type = bytes.toString("ascii", offset + 4, offset + 8);
    if (type === "acTL") throw new Error("Animated PNG is not a static slide");
    offset += 12 + length;
    if (type === "IEND") {
      ended = length === 0 && offset === bytes.length;
      break;
    }
  }
  if (!ended) throw new Error("Incomplete PNG");
  if (
    bytes.length < 33 ||
    bytes.toString("ascii", 12, 16) !== "IHDR" ||
    bytes.readUInt32BE(16) * bytes.readUInt32BE(20) > 64_000_000
  )
    throw new Error("PNG dimensions exceed the decoder limit");
  return new Promise((resolveSize, reject) => {
    new PNG({ checkCRC: true }).parse(bytes, (error, decoded) => {
      if (error) reject(error);
      else resolveSize({ width: decoded.width, height: decoded.height });
    });
  });
}
async function collect(root: string) {
  const manifestBytes = readLocal(root, MANIFEST),
    inputsBytes = readLocal(root, INPUTS);
  const manifest = manifestSchema.parse(JSON.parse(manifestBytes.toString()));
  const inputs = inputSchema.parse(JSON.parse(inputsBytes.toString()));
  const rows = manifest.slides;
  if (
    rows.length !== inputs.length ||
    new Set(rows.map((s) => s.id)).size !== rows.length ||
    new Set(rows.map((s) => s.filename)).size !== rows.length
  )
    throw new Error("Carousel inventory must be complete and unique");
  const slides: z.infer<typeof slideSchema>[] = [];
  for (const [index, slide] of rows.entries()) {
    if (slide.index !== index) throw new Error("Carousel order mismatch");
    const bytes = readLocal(root, slide.filename),
      size = await pngSize(bytes);
    if (
      inputs[index].width !== size.width ||
      inputs[index].height !== size.height
    )
      throw new Error("Carousel dimensions mismatch");
    slides.push({
      id: slide.id,
      index,
      type: slide.type,
      file: slide.filename,
      digest: hashBytes(bytes),
      ...size,
    });
  }
  if (
    slides.some(
      (s) => s.width !== slides[0].width || s.height !== slides[0].height,
    )
  )
    throw new Error("Carousel dimensions must be uniform");
  return {
    inputs,
    manifest,
    manifestDigest: hashBytes(manifestBytes),
    inputsDigest: hashBytes(inputsBytes),
    slides,
  };
}

/** Serialize writers and invalidate a previous completion before any new attempt. */
export async function withComicSlideRun<T>(
  outDir: string,
  render: () => Promise<T>,
): Promise<T> {
  await mkdir(outDir, { recursive: true });
  const lock = await open(join(outDir, LOCK), "wx");
  try {
    await rm(join(outDir, RECEIPT), { force: true });
    return await render();
  } catch (error) {
    await rm(join(outDir, RECEIPT), { force: true });
    throw error;
  } finally {
    await lock.close();
    await rm(join(outDir, LOCK));
  }
}

/** Called by the renderer only after the entire deck and exports have succeeded. */
export async function writeComicSlideReceipt(
  outDir: string,
  renderInputs: unknown[],
) {
  if (!existsSync(join(outDir, LOCK)))
    throw new Error("Carousel receipt requires active render lock");
  await writeFile(
    join(outDir, INPUTS),
    JSON.stringify(renderInputs, null, 2) + "\n",
  );
  const collected = await collect(outDir);
  const receipt = receiptSchema.parse({
    schemaVersion: "ducktyper-comic-slide-receipt/1",
    status: "complete",
    attestation: "local-integrity",
    runId: randomUUID(),
    protocol: collected.manifest.slug,
    format: collected.manifest.format,
    manifestDigest: collected.manifestDigest,
    inputsDigest: collected.inputsDigest,
    slides: collected.slides,
    outputDigest: contentHash(collected.slides),
  });
  const temporary = join(outDir, `receipt-${receipt.runId}.tmp`);
  await writeFile(temporary, JSON.stringify(receipt, null, 2) + "\n", {
    flag: "wx",
  });
  await rename(temporary, join(outDir, RECEIPT));
  return join(outDir, RECEIPT);
}

/** Re-decode every PNG and bind the complete ordered deck, inputs and manifest. */
export async function readComicSlideReceipt(receiptPath: string) {
  const root = dirname(resolve(receiptPath));
  if (resolve(receiptPath) !== join(root, RECEIPT))
    throw new Error("Expected carousel.receipt.json");
  if (existsSync(join(root, LOCK)))
    throw new Error("Carousel render is in progress");
  const bytes = readLocal(root, RECEIPT),
    receipt = receiptSchema.parse(JSON.parse(bytes.toString()));
  const collected = await collect(root);
  if (
    receipt.protocol !== collected.manifest.slug ||
    receipt.format !== collected.manifest.format ||
    receipt.manifestDigest !== collected.manifestDigest ||
    receipt.inputsDigest !== collected.inputsDigest ||
    receipt.outputDigest !== contentHash(collected.slides) ||
    contentHash(receipt.slides) !== contentHash(collected.slides)
  )
    throw new Error("Carousel receipt bytes or inventory changed");
  if (existsSync(join(root, LOCK)) || !readLocal(root, RECEIPT).equals(bytes))
    throw new Error("Carousel changed during verification");
  const receiptDigest = hashBytes(bytes);
  // Request coverage is deterministic, but not a complete painted-primitive
  // inventory: browser defaults/overlays and transitive assets remain unresolved.
  const primitiveInventory = {
    coverage: "render-requests-only" as const,
    sourceDigest: collected.inputsDigest,
    collectorDigest: verifierDigest,
    entries: collected.inputs.map((input, index) => ({
      id: `render-request:${index}`,
      kind: input.kind,
      sourcePath: `/${index}`,
      definitionDigest: contentHash(input),
      frames: [index],
    })),
  };
  const binding = {
    primitiveInventory,
    surface: "comic-slides" as const,
    format: receipt.format,
    runId: receipt.runId,
    episode: receipt.protocol,
    receiptDigest,
    receiptVerifierDigest: verifierDigest,
    outputDigest: receipt.outputDigest,
    frameCount: receipt.slides.length,
    width: receipt.slides[0].width,
    height: receipt.slides[0].height,
  };
  const observation = {
    schemaVersion: "ducktyper-comic-slide-observation/1",
    runId: receipt.runId,
    episode: receipt.protocol,
    frameCount: receipt.slides.length,
    output: { digest: receipt.outputDigest, kind: "ordered-png-deck" },
    receiptDigest,
    analyzerDigest: verifierDigest,
    slides: receipt.slides,
    primitiveInventory,
  };
  return { receipt, receiptDigest, binding, observation };
}

```
