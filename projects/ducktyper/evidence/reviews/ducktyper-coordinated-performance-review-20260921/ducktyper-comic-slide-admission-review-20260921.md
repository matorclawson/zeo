# Comic-slide receipt and format-aware autonomous admission

PR: https://github.com/rodriveracom/ducktyper/pull/181
Head: `3d576b140966dc573912d0faaceef7e736d6e0bf`
Base: `be4e0f806034ab45172cbeb1b605bb29d450a003` (PR179 and PR180 already merged)
Generated: 2026-09-21T20:38:05.301719+00:00

## Latest acceptance and CI capacity maintenance

Steward accepted `3d576b14` in org issue721 comment5767072686. GitHub approval is present. The trusted observer initially refused source capacity. Four completed superseded records (PR179, PR180 and older main heads) were moved out of active capacity under exclusive locks, with signed terminal receipts verified and every file hash compared before/after. All 1,933,185,058 bytes are retained through 2026-12-22. Current-main and unfinished records were left active. Capacity limits and qualification rules were unchanged; no provider pipeline retry was requested.

## Review disposition and follow-up

Steward accepted `cdbc4f45` in comment5766660733 and `9cd656f0` in comment5766855457, both advisory. The latest review identified a missing verifier-identity comparison in the packet admission path. This follow-up rejects missing or stale packet analyzerDigest against the verified receipt adapter, before evaluation or output. Regression coverage checks stale and absent identities, no decision file on refusal, and restored current-packet admission. No applicability or qualification changes. The subsequent comment5767072686 accepts this follow-up at `3d576b14`.

Provider pipeline80 failed on the earlier head: the initial private Git fetch succeeded, but the subsequent `git fetch origin -- main` had no usable credentials. Ownership and missing-evidence failures followed skipped setup. No test lane completed; the trusted check correctly withheld qualification. The failure logs are retained. No pipeline was retried and no CI configuration was weakened.

## Exactly what needs review

The applicability mapping and receipt boundary were accepted on the previous head. No further steward review is requested: comment5767072686 accepts the verifier-identity delta at `3d576b14`. The missing-binding regression case is a nonblocking future test; the fail-closed guard is already present. All merge gates now pass on `3d576b14`: pipeline82 success, trusted ci/zeo/ducktyper success with a verified receipt, and GitHub approval. The PR is mergeable. No source change was made after acceptance. This changes policy applicability but qualifies no checker and enables no publication. The full patch and complete evaluator/receipt verifier source are included in this flat file.

The operator's choices remain: 9:16 shorts and comic slides first, 16:9 later, verified fallbacks for held slots, no supplied benchmark. Static PNGs have no encoded duration, motion or audio; user reading time is not invented as a media property. Videos still require all 52 checks. The first static profile is LinkedIn 1080x1080 with safe zones still unconfigured. Other formats can render but cannot pass that profile.

## Result

The existing production carousel renderer now captures its resolved serialized browser requests and writes `carousel.inputs.json` plus an atomic `carousel.receipt.json` after all pages, thumbnail and PDF succeed. The receipt covers ordered delivery PNGs, not independent PDF/thumbnail qualification. A directory lock serializes writers; a new attempt removes old completion before validation; errors leave no receipt. Readers refuse live locks, unsafe filenames, symlink artifacts, missing/changed files, duplicate/shifted inventory, malformed or animated PNGs, mismatched decoded dimensions and a receipt changing during verification. An interrupted writer can leave a lock, requiring confirmation it has stopped before cleanup; no timeout fabricates completion.

`comic-slides-observe` fully decodes each PNG with pinned pngjs 7.0.0 plus CRC checking, then returns a bound inventory without invented quality measurements. `comic-slides-autonomy-decide` rechecks those artifacts and the packet inventory/receipt binding, then invokes the shared evaluator. Static applicability comes from that adapter, not packet claims or an override flag. Unknown surfaces hold; missing/invalid table entries fail. Exemptions require an explicit object with a nonempty `notApplicable` reason, so a typo in `required` cannot silently exempt a check. Old video packets and the episode command retain all video checks.

## Evidence and limits

Implementer-attested: full `dt verify`, normal hooks, 103 focused policy/receipt/CLI tests, real production-renderer three-slide fixture, full PNG observation, deterministic HOLD replay, and production failed-rerender invalidation. All three PNG byte digests match before/after replacing the initial native decoder. The initial `001-memory-architecture` render failed at its existing missing `mator/working` anchor and left no receipt. No anchor or verifier was weakened; the successful fixture uses a caption and brand cover/outro without character anchors.

The 66 findings on the final real deck are configuration/admission gaps, not visual defects. No checker, primitive, safe-zone profile or benchmark is qualified. Local integrity is not a signed producer attestation. Asset/font bytes are not transitively snapshotted. Captured input is not yet a complete trusted primitive inventory. Aggregation/clean attribution, per-class corpus minima/archive verification and independent raster checks remain necessary before qualification. Q3 declared-depth plus raster evidence still needs definition. The fallback bank, slot/executor and attempt ledger remain future work. No production publishing guarantee is claimed.

The gate caught and we corrected a test type annotation and an eager Sharp/native-library startup regression. The shipped decoder is pure JavaScript; the existing CLI output/exit assertions were preserved and pass. Failed logs remain retained separately.

## Per-check applicability

| Check | Video | Static deck |
|---|---|---|
| D1.outsidePixels | required | required |
| D1.unsafePixels | required | required |
| D2.overlapRatio | required | required |
| D2.overlapDuration | required | not applicable: Reading duration is user-controlled; static slides encode no dwell time. |
| D3.mouthDistance | required | required |
| D3.crossings | required | required |
| D3.outsidePixels | required | required |
| D4.xHeight | required | required |
| D4.contrast | required | required |
| D4.readingRate | required | not applicable: Reading duration is user-controlled; static slides encode no dwell time. |
| D4.lineDuration | required | not applicable: Reading duration is user-controlled; static slides encode no dwell time. |
| D5.visibleFraction | required | required |
| D6.flashFrames | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D6.unauthoredPops | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D6.velocity | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D6.unauthoredFlicker | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D7.jerk | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D7.linearHeroFrames | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D7.deadInterval | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D8.phonemeOffset | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.loudness | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.truePeak | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.dialogueMusicRatio | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.silentInterval | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.clippedSamples | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D9.sfxOffset | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| D10.unsafeSubjectPixels | required | required |
| D10.cutContinuityErrors | required | required |
| D10.tangents | required | required |
| D11.deliveryLabelErrors | required | required |
| D11.fallbackGlyphs | required | required |
| D11.missingAssets | required | required |
| D11.paletteDistance | required | required |
| Q1.deadFrameFraction | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q2.gradientAngleSpread | required | required |
| Q3.depthPlanes | required | required |
| Q3.parallaxRatio | required | not applicable: Static PNG deck has no camera trajectory. |
| Q3.farNearContrast | required | required |
| Q3.farNearSaturation | required | required |
| Q4.paletteClusters | required | required |
| Q4.subjectValueContrast | required | required |
| Q5.organicArcFraction | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q6.shotLength | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q6.motivatedTransitionShare | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q7.banding | required | required |
| Q7.aliasing | required | required |
| Q8.sfxCoverage | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q8.musicMoodAgreement | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q9.firstEvent | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q9.narrationRate | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q9.noveltyFloor | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |
| Q9.lowNoveltyInterval | required | not applicable: Static PNG deck has no encoded motion, audio or timed playback. |

## pr.json

```json
{"baseRefOid":"be4e0f806034ab45172cbeb1b605bb29d450a003","headRefOid":"3d576b140966dc573912d0faaceef7e736d6e0bf","mergeable":"MERGEABLE","number":181,"reviewDecision":"APPROVED","statusCheckRollup":[{"__typename":"StatusContext","context":"ci/woodpecker/pr/ducktyper","startedAt":"2026-09-21T20:36:38Z","state":"SUCCESS","targetUrl":"https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/82/1"},{"__typename":"CheckRun","completedAt":"2026-09-21T20:37:01Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/ducktyper/commit/3d576b140966dc573912d0faaceef7e736d6e0bf","name":"ci/zeo/ducktyper","startedAt":"2026-09-21T20:22:43Z","status":"COMPLETED","workflowName":""}],"url":"https://github.com/rodriveracom/ducktyper/pull/181"}

```

## checks.json

```json
{"total_count":1,"check_runs":[{"id":106502042904,"name":"ci/zeo/ducktyper","node_id":"CR_kwDORR-G7M8AAAAYzAQ1GA","head_sha":"3d576b140966dc573912d0faaceef7e736d6e0bf","external_id":"zeo-ci-908713749a02425cdf91ad20856d84a1ea69bedc896d8671b08322448678715f","url":"https://api.github.com/repos/rodriveracom/ducktyper/check-runs/106502042904","html_url":"https://github.com/rodriveracom/ducktyper/runs/106502042904","details_url":"https://github.com/rodriveracom/ducktyper/commit/3d576b140966dc573912d0faaceef7e736d6e0bf","status":"completed","conclusion":"success","started_at":"2026-09-21T20:22:43Z","completed_at":"2026-09-21T20:37:01Z","output":{"title":"Local verification PASSED","summary":"sha256:19f588684bd307b7196963c066aa86169435ae04681ecfaad6499c7b1a0c293e","text":null,"annotations_count":0,"annotations_url":"https://api.github.com/repos/rodriveracom/ducktyper/check-runs/106502042904/annotations"},"check_suite":{"id":96524042139},"app":{"id":4796237,"client_id":"Iv23lii3CU1YCtFYLllq","slug":"zeo-delivery","node_id":"A_kwDOAAGLyM4ASS9N","owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"name":"zeo-delivery","description":"","external_url":"https://zeroemployee.org","html_url":"https://github.com/apps/zeo-delivery","created_at":"2026-09-01T18:32:10Z","updated_at":"2026-09-06T17:37:09Z","permissions":{"checks":"write","contents":"write","metadata":"read","pull_requests":"write","statuses":"write"},"events":[]},"pull_requests":[{"url":"https://api.github.com/repos/rodriveracom/ducktyper/pulls/181","id":4595483670,"number":181,"head":{"ref":"codex/comic-slide-autonomy-admission","sha":"3d576b140966dc573912d0faaceef7e736d6e0bf","repo":{"id":1159694060,"url":"https://api.github.com/repos/rodriveracom/ducktyper","name":"ducktyper"}},"base":{"ref":"main","sha":"be4e0f806034ab45172cbeb1b605bb29d450a003","repo":{"id":1159694060,"url":"https://api.github.com/repos/rodriveracom/ducktyper","name":"ducktyper"}}}]}]}
```

## final-trusted-receipt.json

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"979f664971ad39be00c8b2967698dd78b2a4e5f75005f96947507b8ae5711a61","plan_id":"server-4929edf9433164ec528d3c07b298e9a9b94e7831","plan_digest":"1ab63f9db1085c9b1b3bb347cead09e721d852c776bfdf0b3825d8eaa29dee97","repository":"rodriveracom/ducktyper","head_sha":"3d576b140966dc573912d0faaceef7e736d6e0bf","base_sha":"be4e0f806034ab45172cbeb1b605bb29d450a003","source_digest":"a7b46db95cbf67fce1219364e808070cff4daae456119c0b61e2dddda9bb7735","generation":"server","created_at":"2026-09-21T20:32:19.195751Z"},"plan_digest":"1ab63f9db1085c9b1b3bb347cead09e721d852c776bfdf0b3825d8eaa29dee97","executor":"woodpecker-server-6607476fc4ef03c33f0be4a79fe8ffc1db28a580ddb0dd7e7d11a3c83e0a9fe0","image":"sha256:ee5e17c893b6d6082101d1d15aceffa716eeb79d932800f6c2dfeb8bc2c1276f","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-21T20:36:58.897903Z","completed_at":"2026-09-21T20:36:58.903404Z","log_digest":"5a209cd82b9a2cdbb1e40cd06fd5b4a89bdce3138f46300eaea1c0c0bd55926b","log_bytes":1021777,"signature":"j8cQ4cweduNyeiQLNqzqITlZ0Ik3+ESkh9Df6AAxjx8QV9vxEshiVnQLOQaYbimVvU2twjBrlEg2CdS5IkwsBQ=="}

```

## ci-capacity-archive-manifest.json

```json
{
  "reason": "Retain completed superseded qualification records outside active-source capacity; preserve bytes and limits",
  "at": "2026-09-21T20:30:19.477176+00:00",
  "retain_until": "2026-12-22",
  "records": [
    {
      "id": "f8b69bbf0d6b08badcf64fa5eb5556cfbfe591baeecb5c7fc69e54ace383026c",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "f8b69bbf0d6b08badcf64fa5eb5556cfbfe591baeecb5c7fc69e54ace383026c",
        "plan_id": "server-68712c5c2082099cc2a3b984f397b843b80308d3",
        "plan_digest": "ec14433a7a5ef81d137639e0db1c451625570da0e098ce366085410aafac2ca9",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "6b306b2f0ec52015782166c25f0088f2e61312f8",
        "base_sha": "493b055e105c077a92938a3937edefaef70b57c4",
        "source_digest": "33d3d06fc613840af2f9f0ffa0021b6c6a9953615bb3994b89c9476e37fd9ffb",
        "generation": "server",
        "created_at": "2026-09-21T17:16:13.300169Z"
      },
      "verified_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "d84ab4a073b2df939850100d658903e4f6dab444dae187ae22a98e090f7d99ed"
        },
        "output.log": {
          "bytes": 1023973,
          "sha256": "d10dfaa358702494f9c21cd6120f022a0b244db6239c9256c44ed29ab7e99515"
        },
        "receipt.json": {
          "bytes": 1242,
          "sha256": "1ad9a18b04abef1fa62181bd01e767ec7da13bb554c05d62bb091e0451e2c288"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "d84ab4a073b2df939850100d658903e4f6dab444dae187ae22a98e090f7d99ed"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 482302550,
          "sha256": "33d3d06fc613840af2f9f0ffa0021b6c6a9953615bb3994b89c9476e37fd9ffb"
        }
      }
    },
    {
      "id": "edb44155c6ff16f04f511881137d69fa948ba2192f05bf3e58378fbd4d85f858",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "edb44155c6ff16f04f511881137d69fa948ba2192f05bf3e58378fbd4d85f858",
        "plan_id": "server-e657fbbd20e3ef1e294a4af5202fe3b3e799a914",
        "plan_digest": "bf2d1a212787d633939de4fca4a8ea0f237d7083024443d5040905bd7c1b765d",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "83e772617102492a0b1fe34bccb1f75275e8ec4e",
        "base_sha": "493b055e105c077a92938a3937edefaef70b57c4",
        "source_digest": "cbc57608e72dc5276d152d3851c675f57bab8d93a1d6a4578ee2911a705610e2",
        "generation": "server",
        "created_at": "2026-09-21T17:59:29.407507Z"
      },
      "verified_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "72e2d10de442582a53c2401a33b565618b8317c64f44aae97f31b37f9ee0f42a"
        },
        "output.log": {
          "bytes": 1021177,
          "sha256": "506378b8e84f66e482e9e5bca9fdd91936bdecc1139880e04b0afdd29b3b7015"
        },
        "receipt.json": {
          "bytes": 1242,
          "sha256": "feeda3dd64b7a58b3c7f88f9a0a44ad4273fda51794867c879d521cec7fada84"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "72e2d10de442582a53c2401a33b565618b8317c64f44aae97f31b37f9ee0f42a"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 482303492,
          "sha256": "cbc57608e72dc5276d152d3851c675f57bab8d93a1d6a4578ee2911a705610e2"
        }
      }
    },
    {
      "id": "45040ae7e77d5c87ea9f97cda98dc0236a72bafa029f5e60db6243e9b1a9b5ac",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "45040ae7e77d5c87ea9f97cda98dc0236a72bafa029f5e60db6243e9b1a9b5ac",
        "plan_id": "server-80fd679f4729d9c63aa783e0a79733399d636841",
        "plan_digest": "90a866be06806a560077094eb3e68dbf56e9c1b48b15ad4f0ca4be30e807b50e",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "bca50dbd4ac71fec74e885e6885eb42550f1624d",
        "base_sha": "83e772617102492a0b1fe34bccb1f75275e8ec4e",
        "source_digest": "c5cc86094811834dc22aa7517c5690c5d27391ca4d3e7620d6a0bf3eda477799",
        "generation": "server",
        "created_at": "2026-09-21T18:12:59.538622Z"
      },
      "verified_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "4c9797a6903f71aa61acdb0d909d7c11e9c1dfdf0c8a39016e5f541faf6203c6"
        },
        "output.log": {
          "bytes": 1015865,
          "sha256": "0699af3ab9429b57c4bb496202210e42e914af7d382d5c8ae08dbded39eb31ac"
        },
        "receipt.json": {
          "bytes": 1242,
          "sha256": "1f7f4264cf19dd7aa90b0978d835d693aae5ad86c9d34b49926413d86bfd9377"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "4c9797a6903f71aa61acdb0d909d7c11e9c1dfdf0c8a39016e5f541faf6203c6"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 482308619,
          "sha256": "c5cc86094811834dc22aa7517c5690c5d27391ca4d3e7620d6a0bf3eda477799"
        }
      }
    },
    {
      "id": "6bae84db4f76f7c3e3d7fa671fd4e7f1d16c850ab700cc342169264cb4fc0c39",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "6bae84db4f76f7c3e3d7fa671fd4e7f1d16c850ab700cc342169264cb4fc0c39",
        "plan_id": "server-f2080b7ae48d8501b62ffb9838fa3828d012bb77",
        "plan_digest": "3ed2c0d691e631491e2d608a1d059add301de73b3922df4727f32b57464b98fc",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "493b055e105c077a92938a3937edefaef70b57c4",
        "base_sha": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "source_digest": "9faed88165d5a3f226638132278e370fde06d7bb2b6901cbd1192d1243ffbbc1",
        "generation": "server",
        "created_at": "2026-09-21T17:18:55.888964Z"
      },
      "verified_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "1a3298564dd16bcdf571f111c1bb396a0a1c5a798a04e764bee5a239b412627e"
        },
        "output.log": {
          "bytes": 1010889,
          "sha256": "3f4d6245dac36cff03f02d0d9d85b2c566e444fd17b50d6262d49cc178f1f574"
        },
        "receipt.json": {
          "bytes": 1241,
          "sha256": "3471d7c7368a38ac1b30b95499f97b6d93e5e2a18327117d2103674d50224efe"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "1a3298564dd16bcdf571f111c1bb396a0a1c5a798a04e764bee5a239b412627e"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 482189230,
          "sha256": "9faed88165d5a3f226638132278e370fde06d7bb2b6901cbd1192d1243ffbbc1"
        }
      }
    }
  ]
}

```

## verifier-binding-real-proof.json

```json
[
  {
    "case": "old-verifier",
    "exitCode": 3,
    "response": {
      "ok": false,
      "kind": "environment-error",
      "message": "Comic-slide packet verifier mismatch; recollect observation",
      "data": null,
      "command": "comic-slides-autonomy-decide"
    }
  },
  {
    "case": "current-verifier",
    "exitCode": 1,
    "response": {
      "ok": false,
      "kind": "check-failure",
      "message": "Comic slides held by autonomous policy",
      "data": {
        "schemaVersion": "ducktyper-autonomous-decision/0",
        "scope": "policy-only",
        "evaluatorDigest": "sha256:d61c6951ac513533f9eeabcd153de3d05a919f388c0ec91f899972a015c364e5",
        "nodeVersion": "24.19.0",
        "decision": "HOLD",
        "run": {
          "surface": "comic-slides",
          "format": "linkedin-carousel",
          "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
          "episode": "admission-fixture",
          "receiptDigest": "sha256:ddd140ae9756e4e13161e2c88db18515e6e3471e92931d4135918f78d79b6c66",
          "receiptVerifierDigest": "sha256:93837dd133bc49c14b8ead75b0480791e206cd6d3612ded272c71be6c8479d48",
          "outputDigest": "sha256:ee1365dd4e03341d59e8da461113f2d4e722db8866a9ab65c1c9a8284882b8be",
          "frameCount": 3,
          "width": 1080,
          "height": 1080
        },
        "contractDigest": "sha256:d79b57060d16beaee08f518ea3bfd97a26fe3eaf01be7267d30b3accd886bafb",
        "packetDigest": "sha256:08aed22470b17383f55bf128d828db012b62f23878dc6cd8989d6a6529fb071c",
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
        "decisionDigest": "sha256:05f285b714d71d325af032fe7b9175673352a0f6b3b4f47d5f8f18b5e0908b2d"
      },
      "command": "comic-slides-autonomy-decide"
    }
  }
]

```

## review-followup-decision.json

```json
{
  "schemaVersion": "ducktyper-autonomous-decision/0",
  "scope": "policy-only",
  "evaluatorDigest": "sha256:d61c6951ac513533f9eeabcd153de3d05a919f388c0ec91f899972a015c364e5",
  "nodeVersion": "24.19.0",
  "decision": "HOLD",
  "run": {
    "surface": "comic-slides",
    "format": "linkedin-carousel",
    "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
    "episode": "admission-fixture",
    "receiptDigest": "sha256:ddd140ae9756e4e13161e2c88db18515e6e3471e92931d4135918f78d79b6c66",
    "receiptVerifierDigest": "sha256:93837dd133bc49c14b8ead75b0480791e206cd6d3612ded272c71be6c8479d48",
    "outputDigest": "sha256:ee1365dd4e03341d59e8da461113f2d4e722db8866a9ab65c1c9a8284882b8be",
    "frameCount": 3,
    "width": 1080,
    "height": 1080
  },
  "contractDigest": "sha256:d79b57060d16beaee08f518ea3bfd97a26fe3eaf01be7267d30b3accd886bafb",
  "packetDigest": "sha256:08aed22470b17383f55bf128d828db012b62f23878dc6cd8989d6a6529fb071c",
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
  "decisionDigest": "sha256:05f285b714d71d325af032fe7b9175673352a0f6b3b4f47d5f8f18b5e0908b2d"
}

```

## real-run-summary.json

```json
{
  "receipt": "/Users/rodbot/Documents/SA_Media/recon/comic-admission-20260921/rendered-deck-pngjs/carousel.receipt.json",
  "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
  "slides": 3,
  "dimensions": [
    [
      1080,
      1080
    ],
    [
      1080,
      1080
    ],
    [
      1080,
      1080
    ]
  ],
  "decision": "HOLD",
  "action": "file-held-finding",
  "publicationAction": "select-verified-fallback",
  "findings": 66,
  "requiredChecks": 24,
  "exemptChecks": 28,
  "identicalReplay": true,
  "allPNGsIdenticalAcrossDecoderChange": true,
  "decisionDigest": "sha256:85058f07c7fdf371aeafa50e4242e1cee54ebe707d54f698b6b829676336e169",
  "evaluatorDigest": "sha256:d61c6951ac513533f9eeabcd153de3d05a919f388c0ec91f899972a015c364e5",
  "contractDigest": "sha256:d79b57060d16beaee08f518ea3bfd97a26fe3eaf01be7267d30b3accd886bafb",
  "receiptVerifierDigest": "sha256:5f6b34f166f11e4e2bcb871eed56640011df8f19bedfbc9c99768f455d83b128"
}

```

## failed-rerender-proof.json

```json
{
  "priorRun": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
  "failure": "Error: Protocol failed carousel validation:\n  • id: Invalid input: expected string, received undefined\n  • slug: Invalid input: expected string, received undefined\n  • title: Invalid input: expected string, received undefined\n  • slides: Invalid input: expected array, received undefined",
  "completionAbsent": true,
  "lockAbsent": true
}

```

## rendered-deck-pngjs/carousel.receipt.json

```json
{
  "schemaVersion": "ducktyper-comic-slide-receipt/1",
  "status": "complete",
  "attestation": "local-integrity",
  "runId": "09f62145-cc45-4d3c-b4dc-2bdf75d7560c",
  "protocol": "admission-fixture",
  "format": "linkedin-carousel",
  "manifestDigest": "sha256:2637ad8351d39c251ed58f79a65757ae35bc2ebe95bf7514323ad36d5fc1e748",
  "inputsDigest": "sha256:a34cf6186d184c5500b8cb3441b2a86b2a362bbc64c4c9f143937f58255fb6e5",
  "outputDigest": "sha256:ee1365dd4e03341d59e8da461113f2d4e722db8866a9ab65c1c9a8284882b8be",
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
  ]
}

```

## focused-tests.log

SHA-256 `6e1d89ebc4120d37f60f923e6bb3b4ef1fda3e9f7c30970d8cacf1cb2dec7b7d`; 596 bytes. Final 55 lines:

```text

 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes

 ✓ packages/run-contract/test/comicSlideReceipt.test.ts (14 tests) 47ms
 ✓ packages/cli/tests/autonomy.test.ts (1 test) 8ms
 ✓ packages/cli/tests/comic-slide-autonomy.test.ts (1 test) 14ms
 ✓ packages/run-contract/test/autonomous.test.ts (84 tests) 100ms
 ✓ packages/cli/tests/cli-open-handle.test.ts (3 tests) 730ms

 Test Files  5 passed (5)
      Tests  103 passed (103)
   Start at  20:40:26
   Duration  1.06s (transform 166ms, setup 0ms, collect 390ms, tests 899ms, environment 0ms, prepare 146ms)

```

## verify.log

SHA-256 `cd99fb32f137ce32c115fe05e0896c9d1622159d64719491abf2d523cde1e803`; 105336 bytes. Final 55 lines:

```text


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
8:44:14 PM [vite] (client) Re-optimizing dependencies because lockfile has changed
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
8:44:17 PM [vite] (client) ✨ new dependencies optimized: remotion, katex, framer-motion, ml-matrix
8:44:17 PM [vite] (client) ✨ optimized dependencies changed. reloading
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

SHA-256 `2e91c090aa837c470e1a9036bdb8222347af98f25455f0db5ffc883ad1b78d87`; 1888 bytes. Final 55 lines:

```text
[STARTED] Backing up original state...
[COMPLETED] Backed up original state in git stash (93129159)
[STARTED] Running tasks for staged files...
[STARTED] package.json — 18 files
[STARTED] packages/**/*.{ts,tsx,js,jsx} — 9 files
[STARTED] packages/**/*.{md,mdx,json,yml,yaml,css} — 3 files
[STARTED] apps/**/*.{ts,tsx,js,jsx} — 0 files
[STARTED] apps/**/*.{md,mdx,json,yml,yaml,css} — 0 files
[STARTED] content/!(eval-gold)/**/*.md — 0 files
[STARTED] packages/assets/public/episodes/*.ir.json — 0 files
[SKIPPED] apps/**/*.{ts,tsx,js,jsx} — no files
[SKIPPED] apps/**/*.{md,mdx,json,yml,yaml,css} — no files
[SKIPPED] content/!(eval-gold)/**/*.md — no files
[SKIPPED] packages/assets/public/episodes/*.ir.json — no files
[STARTED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[STARTED] prettier --write
[COMPLETED] prettier --write
[COMPLETED] packages/**/*.{md,mdx,json,yml,yaml,css} — 3 files
[COMPLETED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[STARTED] prettier --write
[COMPLETED] prettier --write
[COMPLETED] packages/**/*.{ts,tsx,js,jsx} — 9 files
[COMPLETED] package.json — 18 files
[COMPLETED] Running tasks for staged files...
[STARTED] Applying modifications from tasks...
[COMPLETED] Applying modifications from tasks...
[STARTED] Cleaning up temporary files...
[COMPLETED] Cleaning up temporary files...
[codex/comic-slide-autonomy-admission cdbc4f45] Bind completed comic decks and apply static autonomy checks
 18 files changed, 1182 insertions(+), 26 deletions(-)
 create mode 100644 docs/autonomy/COMIC_SLIDE_ADMISSION.md
 create mode 100644 packages/cli/src/commands/comicSlideAutonomy.ts
 create mode 100644 packages/cli/tests/comic-slide-autonomy.test.ts
 create mode 100644 packages/run-contract/src/comicSlideReceipt.ts
 create mode 100644 packages/run-contract/test/comicSlideReceipt.test.ts
```

## push.log

SHA-256 `faa9ccefa2f484e2584d97dcb36629124c4c5a6d75a6a48c8f3778bf86913bb9`; 93860 bytes. Final 55 lines:

```text
 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 884ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  373ms
 ✓ tests/unit/watcher.test.ts (3 tests) 862ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 234ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 17ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 11ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 6ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 6ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 3ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  20:47:55
   Duration  2.44s (transform 111ms, setup 0ms, collect 299ms, tests 2.03s, environment 0ms, prepare 25ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 2ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 7ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  20:47:58
   Duration  154ms (transform 26ms, setup 0ms, collect 34ms, tests 9ms, environment 0ms, prepare 49ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 48ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  20:47:58
   Duration  242ms (transform 39ms, setup 0ms, collect 68ms, tests 48ms, environment 0ms, prepare 24ms)

remote: 
remote: Create a pull request for 'codex/comic-slide-autonomy-admission' on GitHub by visiting:        
remote:      https://github.com/rodriveracom/ducktyper/pull/new/codex/comic-slide-autonomy-admission        
remote: 
To github.com:rodriveracom/ducktyper.git
 * [new branch]        codex/comic-slide-autonomy-admission -> codex/comic-slide-autonomy-admission
branch 'codex/comic-slide-autonomy-admission' set up to track 'origin/codex/comic-slide-autonomy-admission'.
```

## review-followup-focused.log

SHA-256 `fd1ba8649bbed3304ede852352cd8a02bdf7d6fa1f70b9fc371b4ef923bb60c8`; 476 bytes. Final 55 lines:

```text

 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes

 ✓ packages/run-contract/test/comicSlideReceipt.test.ts (14 tests) 59ms
 ✓ packages/run-contract/test/autonomous.test.ts (84 tests) 103ms
 ✓ packages/cli/tests/comic-slide-autonomy.test.ts (1 test) 16ms

 Test Files  3 passed (3)
      Tests  99 passed (99)
   Start at  21:00:11
   Duration  817ms (transform 144ms, setup 0ms, collect 277ms, tests 178ms, environment 0ms, prepare 158ms)

```

## review-followup-verify.log

SHA-256 `dbbcbffa8c585db56519632da9c36cb27466e6514a009b42adb6ac9aeb28739e`; 100738 bytes. Final 55 lines:

```text
      Tests  163 passed (163)
   Start at  21:03:30
   Duration  1.93s (transform 466ms, setup 0ms, collect 1.27s, tests 534ms, environment 0ms, prepare 24ms)


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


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

## review-followup-commit.log

SHA-256 `ad9339c6818a57198156cfbb7df9a0b11c7ad0f06b004fadf229f9518d04a1a1`; 1499 bytes. Final 55 lines:

```text
[STARTED] Backing up original state...
[COMPLETED] Backed up original state in git stash (ab8dbbd9)
[STARTED] Running tasks for staged files...
[STARTED] package.json — 2 files
[STARTED] packages/**/*.{ts,tsx,js,jsx} — 1 file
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
[COMPLETED] packages/**/*.{ts,tsx,js,jsx} — 1 file
[COMPLETED] package.json — 2 files
[COMPLETED] Running tasks for staged files...
[STARTED] Applying modifications from tasks...
[COMPLETED] Applying modifications from tasks...
[STARTED] Cleaning up temporary files...
[COMPLETED] Cleaning up temporary files...
[codex/comic-slide-autonomy-admission 9cd656f0] Bind schema library version and record steward calibration requirements
 2 files changed, 28 insertions(+), 1 deletion(-)
```

## review-followup-push.log

SHA-256 `9342df7033d4e10ca501291ea71344460a20e268f2456a9672e6a0aff1941f7d`; 89380 bytes. Final 55 lines:

```text
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 918ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  386ms
 ✓ tests/unit/watcher.test.ts (3 tests) 845ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 237ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 37ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 35ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 18ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 26ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 12ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 7ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 1ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  21:07:50
   Duration  3.50s (transform 416ms, setup 0ms, collect 1.07s, tests 2.14s, environment 0ms, prepare 76ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/catalog/rime-catalog.test.ts (3 tests) 14ms
 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 6ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  21:07:54
   Duration  359ms (transform 139ms, setup 0ms, collect 187ms, tests 19ms, environment 0ms, prepare 91ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 180ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  21:07:55
   Duration  804ms (transform 138ms, setup 0ms, collect 252ms, tests 180ms, environment 0ms, prepare 61ms)

To github.com:rodriveracom/ducktyper.git
   cdbc4f45..9cd656f0  codex/comic-slide-autonomy-admission -> codex/comic-slide-autonomy-admission
```

## verifier-binding-focused.log

SHA-256 `aa2ca83710794571ab20a48362af091a4dc966b1c7e5c3db5f05b0985fa43084`; 475 bytes. Final 55 lines:

```text

 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes

 ✓ packages/run-contract/test/comicSlideReceipt.test.ts (14 tests) 50ms
 ✓ packages/run-contract/test/autonomous.test.ts (84 tests) 99ms
 ✓ packages/cli/tests/comic-slide-autonomy.test.ts (1 test) 18ms

 Test Files  3 passed (3)
      Tests  99 passed (99)
   Start at  21:13:57
   Duration  781ms (transform 233ms, setup 0ms, collect 379ms, tests 167ms, environment 0ms, prepare 127ms)

```

## verifier-binding-verify.log

SHA-256 `99b489b7c4bb171a498102294f10b4d4c2aeaac648674aabbd253c5f58b3c9e5`; 101308 bytes. Final 55 lines:

```text
      Tests  163 passed (163)
   Start at  21:17:45
   Duration  2.07s (transform 603ms, setup 0ms, collect 1.39s, tests 522ms, environment 0ms, prepare 27ms)


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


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

## verifier-binding-commit.log

SHA-256 `d5c1aabb2694d641be072898011c587fad507d86dd8ef34c470b1b02ccc83a3d`; 1493 bytes. Final 55 lines:

```text
[STARTED] Backing up original state...
[COMPLETED] Backed up original state in git stash (49fc1a09)
[STARTED] Running tasks for staged files...
[STARTED] package.json — 3 files
[STARTED] packages/**/*.{ts,tsx,js,jsx} — 2 files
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
[COMPLETED] packages/**/*.{ts,tsx,js,jsx} — 2 files
[COMPLETED] package.json — 3 files
[COMPLETED] Running tasks for staged files...
[STARTED] Applying modifications from tasks...
[COMPLETED] Applying modifications from tasks...
[STARTED] Cleaning up temporary files...
[COMPLETED] Cleaning up temporary files...
[codex/comic-slide-autonomy-admission 3d576b14] Reject comic packets from missing or stale verifier identities
 3 files changed, 29 insertions(+), 2 deletions(-)
```

## verifier-binding-push.log

SHA-256 `2919a2e5ad9b41acc94b7769e23aeeb8bd00c3c79fa06801f317db42cc6365e1`; 89374 bytes. Final 55 lines:

```text
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 876ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  371ms
 ✓ tests/unit/watcher.test.ts (3 tests) 839ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 232ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 20ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 13ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 7ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 8ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 4ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 1ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  21:22:02
   Duration  2.48s (transform 117ms, setup 0ms, collect 359ms, tests 2.01s, environment 0ms, prepare 26ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 1ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 7ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  21:22:05
   Duration  220ms (transform 40ms, setup 0ms, collect 48ms, tests 9ms, environment 0ms, prepare 58ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 67ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  21:22:05
   Duration  347ms (transform 40ms, setup 0ms, collect 76ms, tests 67ms, environment 0ms, prepare 36ms)

To github.com:rodriveracom/ducktyper.git
   9cd656f0..3d576b14  codex/comic-slide-autonomy-admission -> codex/comic-slide-autonomy-admission
```

## Exact follow-up since accepted 9cd656f0

```diff
diff --git a/docs/autonomy/COMIC_SLIDE_ADMISSION.md b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
index e4faec14..a7565a3e 100644
--- a/docs/autonomy/COMIC_SLIDE_ADMISSION.md
+++ b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
@@ -44,7 +44,8 @@ dt comic-slides-autonomy-decide --receipt=<run>/carousel.receipt.json \
 Observe returns the decoded ordered inventory and receipt/output bindings. It
 emits no invented defect measurements. Observe success means byte admission only.
 Decide re-verifies the entire receipt, matches the packet’s ordered inventory
-and receipt digest, and uses
+and receipt digest, rejects a missing or stale `analyzerDigest` against the current
+receipt verifier digest, and uses
 the same AEC evaluator as videos. HOLD exits1; invalid files are environment
 errors (exit3). Output JSON files use exclusive creation. Neither command
 publishes, requests a human verdict, or executes repairs.
diff --git a/packages/cli/src/commands/comicSlideAutonomy.ts b/packages/cli/src/commands/comicSlideAutonomy.ts
index 54e4f671..d38fd70a 100644
--- a/packages/cli/src/commands/comicSlideAutonomy.ts
+++ b/packages/cli/src/commands/comicSlideAutonomy.ts
@@ -12,15 +12,24 @@ function readPacket(
   file: string,
   outputDigest: string,
   receiptDigest: string,
+  verifierDigest: string | undefined,
 ): unknown {
   const value: unknown = JSON.parse(readFileSync(file, "utf8"));
-  const packet = value as { slides?: unknown; receiptDigest?: unknown } | null;
+  const packet = value as {
+    slides?: unknown;
+    receiptDigest?: unknown;
+    analyzerDigest?: unknown;
+  } | null;
   if (
     !packet ||
     contentHash(packet.slides ?? null) !== outputDigest ||
     packet.receiptDigest !== receiptDigest
   )
     throw new Error("Comic-slide packet inventory or receipt mismatch");
+  if (!verifierDigest || packet.analyzerDigest !== verifierDigest)
+    throw new Error(
+      "Comic-slide packet verifier mismatch; recollect observation",
+    );
   return value;
 }
 
@@ -87,6 +96,7 @@ export const comicSlideAutonomyCommands: CommandDefinition[] = [
                 packet.value,
                 verified.receipt.outputDigest,
                 verified.receiptDigest,
+                verified.binding.receiptVerifierDigest,
               ),
               verified.binding,
               Number(ctx.args.attempts ?? 0),
diff --git a/packages/cli/tests/comic-slide-autonomy.test.ts b/packages/cli/tests/comic-slide-autonomy.test.ts
index ce4ed49c..37862df3 100644
--- a/packages/cli/tests/comic-slide-autonomy.test.ts
+++ b/packages/cli/tests/comic-slide-autonomy.test.ts
@@ -67,6 +67,22 @@ it("observes exact PNG bytes, holds applicable checks and refuses replacement or
     });
     delete ctx.args.output;
     expect((await decide.handler(ctx)).data).toEqual(held.data);
+    const currentPacket = readFileSync(String(ctx.args.packet), "utf8");
+    for (const analyzerDigest of [undefined, "sha256:" + "0".repeat(64)]) {
+      const stale = JSON.parse(currentPacket) as { analyzerDigest?: string };
+      stale.analyzerDigest = analyzerDigest;
+      writeFileSync(String(ctx.args.packet), JSON.stringify(stale));
+      ctx.args.output = join(root, "refused-decision.json");
+      const refused = await decide.handler(ctx);
+      expect(refused.kind).toBe("environment-error");
+      expect(refused.message).toContain(
+        "verifier mismatch; recollect observation",
+      );
+      expect(() => readFileSync(String(ctx.args.output))).toThrow();
+    }
+    writeFileSync(String(ctx.args.packet), currentPacket);
+    delete ctx.args.output;
+    expect((await decide.handler(ctx)).data).toEqual(held.data);
     const changed = JSON.parse(
       readFileSync(String(ctx.args.packet), "utf8"),
     ) as { slides: { file: string }[] };

```

## Full patch (includes accepted foundation and small follow-up)

```diff
diff --git a/CAPABILITIES.md b/CAPABILITIES.md
index 78738860..d21ad307 100644
--- a/CAPABILITIES.md
+++ b/CAPABILITIES.md
@@ -1,11 +1,11 @@
 # CAPABILITIES
 
 > GENERATED — do not edit. Regenerate with `dt capabilities` (or `make capabilities`). Check with `dt capabilities-check`.
-> Derived at: 2026-09-21T16:30:04.749Z
+> Derived at: 2026-09-21T19:27:17.922Z
 > Navigation, not evidence. Prefer `dt commands --json` for the live agent catalog.
 
 ## Summary
-- 116 dt commands
+- 118 dt commands
 - 225 make targets
 - 9 hud formats
 - 2 source cards
@@ -32,6 +32,8 @@
 | dt:character-agents-down | Stop writers' room character-agent processes | character-agents-down | ops |
 | dt:character-agents-status | Show character-agent process status | character-agents-status | ops |
 | dt:character-agents-up | Start writers' room character-agent processes | character-agents-up | ops |
+| dt:comic-slides-autonomy-decide | Evaluate a verified static deck against applicable autonomous checks; never publish | comic-slides-autonomy-decide |  |
+| dt:comic-slides-observe | Verify a completed carousel receipt and decode every ordered PNG; no visual qualification | comic-slides-observe |  |
 | dt:comic-slides-render | Ship comic-slides carousel PNGs: content/protocols → $SA_MEDIA_ROOT/renders/comic-slides/<slug>/ | comic-slides-render |  |
 | dt:commands | List all commands (agent discovery catalog) | commands |  |
 | dt:composition-compose-smoke | Run the Compose Playwright fixture and screenshot matrix | composition-compose-smoke |  |
diff --git a/capabilities.generated.json b/capabilities.generated.json
index df4bfeef..781b06e2 100644
--- a/capabilities.generated.json
+++ b/capabilities.generated.json
@@ -1,10 +1,10 @@
 {
   "meta": {
-    "generatedAt": "2026-09-21T16:30:04.749Z",
+    "generatedAt": "2026-09-21T19:27:17.922Z",
     "repoRoot": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes",
     "countsByKind": {
       "composition": 38,
-      "dt-command": 116,
+      "dt-command": 118,
       "hud-format": 9,
       "image-format": 12,
       "make-target": 225,
@@ -473,6 +473,24 @@
       "studioSurface": "ops",
       "notes": "group=agents"
     },
+    {
+      "id": "dt:comic-slides-autonomy-decide",
+      "kind": "dt-command",
+      "label": "Evaluate a verified static deck against applicable autonomous checks; never publish",
+      "path": "packages/cli",
+      "makeTarget": "comic-slides-autonomy-decide",
+      "studioSurface": null,
+      "notes": "group=comic"
+    },
+    {
+      "id": "dt:comic-slides-observe",
+      "kind": "dt-command",
+      "label": "Verify a completed carousel receipt and decode every ordered PNG; no visual qualification",
+      "path": "packages/cli",
+      "makeTarget": "comic-slides-observe",
+      "studioSurface": null,
+      "notes": "group=comic"
+    },
     {
       "id": "dt:comic-slides-render",
       "kind": "dt-command",
diff --git a/docs/CLI.md b/docs/CLI.md
index db856f9b..e2ba5152 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -186,3 +186,13 @@ drain; it does not impose a timeout on a consumer that stops reading a pipe.
 --json` verifies the existing run and records a deterministic policy decision.
 HOLD exits1; the command never publishes. All v0 checker qualifications are
 pending. See [Autonomous Episode Contract](autonomy/AUTONOMOUS_EPISODE_CONTRACT.md).
+
+### Static comic admission
+
+Completed comic renders write `carousel.receipt.json`. `dt comic-slides-observe
+--receipt=<run>/carousel.receipt.json --output=<new-packet.json> --json` verifies
+the manifest, captured render requests and every decoded PNG in order.
+`dt comic-slides-autonomy-decide --receipt=<run>/carousel.receipt.json
+--packet=<new-packet.json> --output=<new-decision.json> --json` applies static
+policy. It currently returns HOLD (exit1): no visual check is qualified. Both
+commands refuse overwriting output files. See [static admission](autonomy/COMIC_SLIDE_ADMISSION.md).
diff --git a/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
index 94a0e466..7face054 100644
--- a/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
+++ b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
@@ -109,9 +109,9 @@ pipeline-impact order, with 100% D1–D6 corpus recall and false-alarm measureme
 at least 20 clean episodes. Trace consistency and deterministic policy tests do not
 count toward that gate. The operator has no benchmark episode. Establishing a calibrated benchmark is
 therefore research work, not a pending request for the operator to provide one.
-The initial comic-slide scope is recorded in policy data, but its per-slide
-receipt adapter and static-check applicability remain implementation work; the
-current decision CLI consumes episode observation packets only.
+The comic-slide receipt adapter and format applicability are now implemented;
+see [Comic-slide admission](COMIC_SLIDE_ADMISSION.md). The video CLI consumes
+episode packets; separate comic commands verify completed static PNG decks.
 
 
 ## Required follow-ups before qualification
@@ -120,12 +120,14 @@ Authority: [steward review of PR179, 2026-09-21](https://github.com/rodriveracom
 No checker is qualified by the binding-side fix. The following admission gaps
 remain explicit blockers to qualifying a production checker:
 
-1. Add a format-aware applicability table and receipt adapters. Start with comic
+1. The format applicability table and static PNG receipt adapter are implemented.
+   Qualify the actual collectors next, starting with comic
    slides' static D1–D5, D10 and D11 checks, with explicit handling of absent tails,
    dialogue and transitions. Then carry checks to 9:16 shorts and add D6–D9 motion
-   and audio. Define applicable craft checks too; skipping a group must be a
+   and audio. Static craft checks are also retained; skipping a group must be a
    trusted format rule, never a packet's self-declared exemption. The current
-   evaluator still requires all 52 checks and an unconfigured benchmark.
+   evaluator requires all 52 video checks or 24 applicable static checks, plus
+   the currently unconfigured benchmark.
 2. Derive the complete primitive inventory from receipt-bound IR in the trusted
    collector/evaluator and compare it with packet claims. Packet-declared
    inventory alone is insufficient; omitted unregistered primitives must fail.
diff --git a/docs/autonomy/COMIC_SLIDE_ADMISSION.md b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
new file mode 100644
index 00000000..a7565a3e
--- /dev/null
+++ b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
@@ -0,0 +1,122 @@
+# Comic-slide admission and format applicability
+
+This implements the applicability/receipt step from the steward's PR179 review
+(issue721 comment5765102142). It does not qualify a checker or publish a fallback.
+
+## One production render, one completion receipt
+
+The existing `renderProtocolCarousel` path owns the receipt. It records the exact
+serialized requests passed to the browser after variant/anchor/brand resolution,
+including cover and settled outro. After all slides, thumbnail and PDF succeed,
+it writes `carousel.inputs.json` and atomically completes `carousel.receipt.json`.
+The receipt binds the input snapshot, existing carousel manifest, generated run ID,
+format and ordered PNG inventory (slide ID, index, type, filename, byte digest and
+decoded dimensions). `outputDigest` is the canonical digest of that ordered list.
+It covers delivery PNGs; PDF/thumbnail are exports, not independently qualified
+outputs. Source assets and fonts are not snapshotted transitively in this receipt.
+
+A per-directory exclusive lock prevents overlapping writers. A new attempt removes
+any old receipt before validation/rendering. Errors remove completion; readers
+refuse a live lock. A killed process may leave a lock: recovery must confirm no
+writer is alive before removing it and rerendering. There is no stale-lock timeout
+that could declare a running render complete. Normal CLI output uses a fresh run
+directory. Existing manifests without the new receipt require a new render; no
+post-hoc conversion fabricates completion for old or failed output.
+
+Verification re-reads the receipt, manifest and request snapshot; validates the
+complete inventory; fully decodes each PNG with pinned pngjs 7.0.0 and CRC verification; and checks
+order, digests and dimensions. Missing, changed, duplicate, corrupt, animated or
+path-escaping artifacts refuse admission. Symlink artifacts are refused. A receipt
+change or render lock detected at the end also refuses the observation.
+The observation and decision input also bind the verifier source, decoder, Zod schema library and Node
+versions. This is local byte integrity, not a signed producer attestation or visual verdict.
+
+## CLI
+
+```sh
+dt comic-slides-render --protocol=<slug> --format=linkedin-carousel
+dt comic-slides-observe --receipt=<run>/carousel.receipt.json \
+  --output=<new-packet.json> --json
+dt comic-slides-autonomy-decide --receipt=<run>/carousel.receipt.json \
+  --packet=<new-packet.json> --output=<new-decision.json> --json
+```
+
+Observe returns the decoded ordered inventory and receipt/output bindings. It
+emits no invented defect measurements. Observe success means byte admission only.
+Decide re-verifies the entire receipt, matches the packet’s ordered inventory
+and receipt digest, rejects a missing or stale `analyzerDigest` against the current
+receipt verifier digest, and uses
+the same AEC evaluator as videos. HOLD exits1; invalid files are environment
+errors (exit3). Output JSON files use exclusive creation. Neither command
+publishes, requests a human verdict, or executes repairs.
+
+The shared evaluator's `frameCount`/frame indices denote the slide count and
+zero-based delivery order for a deck, not seconds of video. The packet schema is
+`ducktyper-comic-slide-observation/1`, distinct from video observation. The existing
+`episode` binding field carries the protocol slug on this surface.
+
+## Trusted applicability
+
+The committed contract contains a complete mapping for both `episode-video` and
+`comic-slides`, with a reason for every static exemption. Selection comes from
+the verified receipt adapter, never a flag inside the judged packet. The episode
+adapter always selects video; a static-looking packet cannot remove its D9 gates.
+Unknown surfaces hold; missing policy entries are errors. Supplied measurements
+for exempt checks are refused instead of being silently used as passing evidence.
+The decision records all required/exempt entries under its policy digest.
+
+Videos retain all 52 checks. Static decks retain 24:
+
+- D1 painted/frame-safe containment; D2 overlap ratio; D3 mouth distance, crossings
+  and tail containment; D4 x-height/contrast; D5 visibility; D10 composition,
+  continuity and tangents; D11 delivery-label, font, asset and palette integrity.
+- Applicable craft: Q2 lighting consistency; Q3 declared depth count and far/near
+  contrast/saturation; Q4 palette and subject contrast; Q7 banding/aliasing.
+
+The other 28 checks require encoded motion, audio, dwell time or a camera
+trajectory, which static PNGs do not have. In particular, timed overlap duration,
+reading rate and line duration are not assigned an invented playback duration.
+User reading time is not a property measured from these PNG bytes. Tail and face
+checks are retained even for a page without dialogue: applicability by primitive
+presence must be established by a trusted inventory/collector, not packet claims.
+
+The initial static profile is `linkedin-carousel`, 1080x1080. Its safe-zone digest
+is unconfigured, so it holds. Other formats can render and get integrity receipts
+but cannot pass this profile. All checker qualifications, the primitive registry
+and the benchmark remain unqualified: even a byte-perfect deck cannot PUBLISH.
+The same applies to potential fallback decks.
+
+## Remaining qualification work
+
+Next: receipt-bound complete primitive inventory derived from captured inputs;
+per-check aggregation and clean/whole-mix attribution; class-specific seed
+minimums and corpus verification; independent static raster checkers and clean
+false-alarm measurement. Q3 depth requires declared-in-input plus raster-confirmed
+semantics before qualification. The existing all-raster label is not proof.
+Absolute phoneme/SFX offsets and far-divided-by-near ratios remain required when
+those metrics are calibrated. Slot ownership, reserve sizing, an attempt ledger
+and bounded evidence recollection belong to the later executor.
+
+## Accepted review and calibration obligations
+
+Steward accepted PR181 at `cdbc4f45` in org issue721 comment5766660733.
+The following remain prerequisites for qualification or the later executor:
+
+- Add a separate static-only text-overload metric (such as text-area share or
+  words per slide). Do not reinterpret the exempt video reading-rate metric.
+- For static decks, `D10.cutContinuityErrors` measures continuity between
+  consecutive slides, including character facing and screen direction.
+- Record the target display scale in the LinkedIn profile before calibrating
+  `D4.xHeight`; source-image pixels alone do not establish phone readability.
+- Before publication, copy verified slide bytes into a content-addressed store
+  at decision time. Upload only those exact bytes, never a later reread of the
+  mutable render directory.
+- Executor lock recovery needs host, PID and process start identity plus a
+  liveness check. It must not rely on a person or elapsed timeout. Until that
+  mechanism exists, abandon interrupted run directories and render fresh ones.
+- Independent raster checkers must not reuse receipt internals for their
+  quality verdicts. Shared receipt collection establishes byte integrity only.
+
+The steward approved pngjs 7.0.0; its 6.x type package needs drift monitoring.
+The verifier digest also binds the installed Zod version. This changes observation
+identity, so existing packets must be recollected before admission.
diff --git a/package-lock.json b/package-lock.json
index 80a2ec10..69f27359 100644
--- a/package-lock.json
+++ b/package-lock.json
@@ -9316,6 +9316,16 @@
         "undici-types": "~6.21.0"
       }
     },
+    "node_modules/@types/pngjs": {
+      "version": "6.0.5",
+      "resolved": "https://registry.npmjs.org/@types/pngjs/-/pngjs-6.0.5.tgz",
+      "integrity": "sha512-0k5eKfrA83JOZPppLtS2C7OUtyNAl2wKNxfyYl9Q5g9lPkgBl/9hNyAu6HuEH2J4XmIv2znEpkDd0SaZVxW6iQ==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "@types/node": "*"
+      }
+    },
     "node_modules/@types/react": {
       "version": "19.2.14",
       "resolved": "https://registry.npmjs.org/@types/react/-/react-19.2.14.tgz",
@@ -14150,6 +14160,15 @@
         "node": ">=4"
       }
     },
+    "node_modules/pngjs": {
+      "version": "7.0.0",
+      "resolved": "https://registry.npmjs.org/pngjs/-/pngjs-7.0.0.tgz",
+      "integrity": "sha512-LKWqWJRhstyYo9pGvgor/ivk2w94eSjE3RGVuzLGlr3NmD8bf7RcYGze1mNdEHRP6TRP6rMuDHk5t44hnTRyow==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=14.19.0"
+      }
+    },
     "node_modules/postcss": {
       "version": "8.5.14",
       "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.14.tgz",
@@ -24322,7 +24341,8 @@
         "pdf-lib": "^1.17.1",
         "remotion": "^4.0.0",
         "sharp": "^0.33.0",
-        "zod": "*"
+        "zod": "*",
+        "@sa/run-contract": "*"
       },
       "devDependencies": {
         "vitest": "^3.2.4",
@@ -33591,8 +33611,13 @@
     "packages/run-contract": {
       "name": "@sa/run-contract",
       "version": "0.1.0",
+      "dependencies": {
+        "pngjs": "7.0.0",
+        "zod": "*"
+      },
       "devDependencies": {
         "@types/node": "^22.0.0",
+        "@types/pngjs": "6.0.5",
         "typescript": "^5.8.3",
         "vitest": "^2.1.0"
       }
diff --git a/packages/cli/src/commands/autonomy.ts b/packages/cli/src/commands/autonomy.ts
index c9e8fd16..6d296235 100644
--- a/packages/cli/src/commands/autonomy.ts
+++ b/packages/cli/src/commands/autonomy.ts
@@ -1,3 +1,4 @@
+import { comicSlideAutonomyCommands } from "./comicSlideAutonomy.js";
 import { readFileSync, writeFileSync } from "node:fs";
 import {
   autonomousEpisodeContract,
@@ -77,6 +78,7 @@ export const autonomyCommands: CommandDefinition[] = [
         const decision = decideAutonomousEpisode(
           data,
           {
+            surface: "episode-video",
             runId: verified.runId,
             episode: verified.episode,
             receiptDigest: fileDigest(receipt.value),
@@ -102,4 +104,5 @@ export const autonomyCommands: CommandDefinition[] = [
       }
     },
   },
+  ...comicSlideAutonomyCommands,
 ];
diff --git a/packages/cli/src/commands/comicSlideAutonomy.ts b/packages/cli/src/commands/comicSlideAutonomy.ts
new file mode 100644
index 00000000..d38fd70a
--- /dev/null
+++ b/packages/cli/src/commands/comicSlideAutonomy.ts
@@ -0,0 +1,125 @@
+import { readFileSync, writeFileSync } from "node:fs";
+import {
+  contentHash,
+  decideAutonomousEpisode,
+  readComicSlideReceipt,
+} from "@sa/run-contract";
+import type { CommandDefinition } from "../types.js";
+import { flagString, requireFlag } from "../run.js";
+import { checkFailure, environmentError, ok } from "../outcome.js";
+
+function readPacket(
+  file: string,
+  outputDigest: string,
+  receiptDigest: string,
+  verifierDigest: string | undefined,
+): unknown {
+  const value: unknown = JSON.parse(readFileSync(file, "utf8"));
+  const packet = value as {
+    slides?: unknown;
+    receiptDigest?: unknown;
+    analyzerDigest?: unknown;
+  } | null;
+  if (
+    !packet ||
+    contentHash(packet.slides ?? null) !== outputDigest ||
+    packet.receiptDigest !== receiptDigest
+  )
+    throw new Error("Comic-slide packet inventory or receipt mismatch");
+  if (!verifierDigest || packet.analyzerDigest !== verifierDigest)
+    throw new Error(
+      "Comic-slide packet verifier mismatch; recollect observation",
+    );
+  return value;
+}
+
+export const comicSlideAutonomyCommands: CommandDefinition[] = [
+  false,
+  true,
+].map((decide) => ({
+  name: decide ? "comic-slides-autonomy-decide" : "comic-slides-observe",
+  summary: decide
+    ? "Evaluate a verified static deck against applicable autonomous checks; never publish"
+    : "Verify a completed carousel receipt and decode every ordered PNG; no visual qualification",
+  group: "comic",
+  flags: [
+    {
+      name: "receipt",
+      type: "path",
+      required: true,
+      description: "Exact carousel.receipt.json; every artifact is rechecked",
+    },
+    ...(decide
+      ? [
+          {
+            name: "packet",
+            type: "path" as const,
+            required: true,
+            description: "Comic-slide observation packet, not a CLI wrapper",
+          },
+          {
+            name: "attempts",
+            type: "int" as const,
+            default: 0,
+            description: "Repairs already spent",
+          },
+        ]
+      : []),
+    {
+      name: "output",
+      type: "path",
+      description: "New JSON file; refuses overwrite",
+    },
+  ],
+  examples: [
+    decide
+      ? "dt comic-slides-autonomy-decide --receipt=carousel.receipt.json --packet=packet.json --json"
+      : "dt comic-slides-observe --receipt=carousel.receipt.json --output=packet.json --json",
+  ],
+  related: ["comic-slides-render", "episode-autonomy-contract"],
+  tips: [
+    "Receipt integrity is not checker qualification. A static deck has no timed playback or audio.",
+  ],
+  handler: async (ctx) => {
+    const receipt = requireFlag(ctx, "receipt");
+    if (!receipt.ok) return receipt.outcome;
+    const packet = decide ? requireFlag(ctx, "packet") : undefined;
+    if (packet && !packet.ok) return packet.outcome;
+    if (ctx.global.dryRun)
+      return ok("Would verify the complete static deck; no publication");
+    try {
+      const verified = await readComicSlideReceipt(receipt.value);
+      const decision =
+        decide && packet?.ok
+          ? decideAutonomousEpisode(
+              readPacket(
+                packet.value,
+                verified.receipt.outputDigest,
+                verified.receiptDigest,
+                verified.binding.receiptVerifierDigest,
+              ),
+              verified.binding,
+              Number(ctx.args.attempts ?? 0),
+            )
+          : null;
+      const data = decision ?? verified.observation;
+      const output = flagString(ctx, "output");
+      if (output)
+        writeFileSync(output, JSON.stringify(data, null, 2) + "\n", {
+          flag: "wx",
+        });
+      return decision?.decision === "HOLD"
+        ? checkFailure("Comic slides held by autonomous policy", data)
+        : ok(
+            decision
+              ? "Policy eligibility only; nothing was published"
+              : "Deck bytes verified; visual checks remain unqualified",
+            data,
+          );
+    } catch (error) {
+      return environmentError(
+        error instanceof Error ? error.message : String(error),
+      );
+    }
+  },
+}));
diff --git a/packages/cli/tests/comic-slide-autonomy.test.ts b/packages/cli/tests/comic-slide-autonomy.test.ts
new file mode 100644
index 00000000..37862df3
--- /dev/null
+++ b/packages/cli/tests/comic-slide-autonomy.test.ts
@@ -0,0 +1,99 @@
+import { mkdtempSync, writeFileSync, readFileSync, rmSync } from "node:fs";
+import { tmpdir } from "node:os";
+import { join } from "node:path";
+import { expect, it } from "vitest";
+import { withComicSlideRun, writeComicSlideReceipt } from "@sa/run-contract";
+import { comicSlideAutonomyCommands } from "../src/commands/comicSlideAutonomy.js";
+import type { CommandContext } from "../src/types.js";
+it("observes exact PNG bytes, holds applicable checks and refuses replacement or changed media", async () => {
+  const root = mkdtempSync(join(tmpdir(), "comic-cli-"));
+  try {
+    writeFileSync(
+      join(root, "s0.png"),
+      Buffer.from(
+        "iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAACXBIWXMAAAPoAAAD6AG1e1JrAAAAP0lEQVR4nO3XsQ0AQAjDQO+/dH4LvrmCHgkIdqv9rDQwI8gS5gwniCaK84zyjgdIBskCpcHyEZNRs8hp53r+AFQN+GqpZAPAAAAAAElFTkSuQmCC",
+        "base64",
+      ),
+    );
+    writeFileSync(
+      join(root, "carousel.manifest.json"),
+      JSON.stringify({
+        protocol: "001",
+        slug: "fixture",
+        format: "linkedin-carousel",
+        slides: [{ id: 0, index: 0, type: "cover", filename: "s0.png" }],
+      }),
+    );
+    const receipt = await withComicSlideRun(root, () =>
+      writeComicSlideReceipt(root, [
+        { kind: "comic-slide", props: {}, width: 32, height: 32 },
+      ]),
+    );
+    const ctx: CommandContext = {
+      repoRoot: root,
+      positionals: [],
+      raw: [],
+      global: {
+        json: true,
+        tips: false,
+        dryRun: false,
+        noColor: true,
+        help: false,
+        version: false,
+      },
+      args: { receipt, output: join(root, "packet.json") },
+    };
+    const [observe, decide] = comicSlideAutonomyCommands;
+    const observed = await observe.handler(ctx);
+    expect(observed.kind).toBe("ok");
+    expect(JSON.parse(readFileSync(String(ctx.args.output), "utf8"))).toEqual(
+      observed.data,
+    );
+    expect((await observe.handler(ctx)).kind).toBe("environment-error");
+    ctx.args.packet = ctx.args.output;
+    ctx.args.output = join(root, "decision.json");
+    const held = await decide.handler(ctx);
+    expect(held.kind).toBe("check-failure");
+    expect(held.data).toMatchObject({
+      decision: "HOLD",
+      action: "file-held-finding",
+      publicationAction: "select-verified-fallback",
+      applicability: expect.arrayContaining([
+        expect.objectContaining({
+          checkId: "D9.loudness",
+          status: "not-applicable",
+        }),
+      ]) as unknown,
+    });
+    delete ctx.args.output;
+    expect((await decide.handler(ctx)).data).toEqual(held.data);
+    const currentPacket = readFileSync(String(ctx.args.packet), "utf8");
+    for (const analyzerDigest of [undefined, "sha256:" + "0".repeat(64)]) {
+      const stale = JSON.parse(currentPacket) as { analyzerDigest?: string };
+      stale.analyzerDigest = analyzerDigest;
+      writeFileSync(String(ctx.args.packet), JSON.stringify(stale));
+      ctx.args.output = join(root, "refused-decision.json");
+      const refused = await decide.handler(ctx);
+      expect(refused.kind).toBe("environment-error");
+      expect(refused.message).toContain(
+        "verifier mismatch; recollect observation",
+      );
+      expect(() => readFileSync(String(ctx.args.output))).toThrow();
+    }
+    writeFileSync(String(ctx.args.packet), currentPacket);
+    delete ctx.args.output;
+    expect((await decide.handler(ctx)).data).toEqual(held.data);
+    const changed = JSON.parse(
+      readFileSync(String(ctx.args.packet), "utf8"),
+    ) as { slides: { file: string }[] };
+    changed.slides[0].file = "another-run.png";
+    writeFileSync(String(ctx.args.packet), JSON.stringify(changed));
+    expect((await decide.handler(ctx)).message).toContain(
+      "inventory or receipt mismatch",
+    );
+    writeFileSync(join(root, "s0.png"), "not a PNG");
+    expect((await decide.handler(ctx)).kind).toBe("environment-error");
+  } finally {
+    rmSync(root, { recursive: true, force: true });
+  }
+});
diff --git a/packages/covers/package.json b/packages/covers/package.json
index f2fbffec..d994dfd0 100644
--- a/packages/covers/package.json
+++ b/packages/covers/package.json
@@ -48,7 +48,8 @@
     "pdf-lib": "^1.17.1",
     "remotion": "^4.0.0",
     "sharp": "^0.33.0",
-    "zod": "*"
+    "zod": "*",
+    "@sa/run-contract": "*"
   },
   "peerDependencies": {
     "react": "*",
diff --git a/packages/covers/src/protocolCarousel/render.ts b/packages/covers/src/protocolCarousel/render.ts
index 65063034..9e4a28f2 100644
--- a/packages/covers/src/protocolCarousel/render.ts
+++ b/packages/covers/src/protocolCarousel/render.ts
@@ -3,6 +3,7 @@
 // Playwright carousel ship path for comic slides (RULING-015).
 // Loops protocol.slides[] through @sa/image kind "comic-slide".
 
+import { withComicSlideRun, writeComicSlideReceipt } from "@sa/run-contract";
 import { mkdir, readFile, writeFile } from "node:fs/promises";
 import { join } from "node:path";
 
@@ -11,6 +12,7 @@ import {
   destroyRenderContext,
   renderComponent,
   type RenderComponentContext,
+  type RenderComponentOptions,
 } from "@sa/image/renderer/playwrightRenderer";
 import type { OutputFormat, RenderedImage } from "@sa/image/types";
 import { resolveFormat } from "@sa/image/formats/resolve";
@@ -469,7 +471,11 @@ export function assertOneStyleClassPerCharacter(
 
 export async function renderProtocolCarousel(
   opts: RenderProtocolCarouselOptions,
-): Promise<{
+) {
+  return withComicSlideRun(opts.outDir, () => renderCarousel(opts));
+}
+
+async function renderCarousel(opts: RenderProtocolCarouselOptions): Promise<{
   slides: CarouselSlideResult[];
   manifest: CarouselManifest;
   manifestPath: string;
@@ -484,6 +490,7 @@ export async function renderProtocolCarousel(
    *  outro, in real render order) assembled from the exact bytes already
    *  written above. See assembleCarouselPdf.ts's own header. */
   pdfPath: string;
+  receiptPath: string;
 }> {
   const parsed = protocolForCarouselSchema.safeParse(opts.protocol);
   if (!parsed.success) {
@@ -624,6 +631,15 @@ export async function renderProtocolCarousel(
 
   await mkdir(opts.outDir, { recursive: true });
 
+  const renderInputs: unknown[] = [];
+  const captureRender = async (request: RenderComponentOptions) => {
+    // Capture the exact serialized request passed to the browser, after resolution.
+    const captured = JSON.parse(
+      JSON.stringify(request),
+    ) as RenderComponentOptions;
+    renderInputs.push(captured);
+    return renderComponent(ctx, captured);
+  };
   const results: CarouselSlideResult[] = [];
   try {
     for (let slideIndex = 0; slideIndex < slides.length; slideIndex++) {
@@ -631,7 +647,7 @@ export async function renderProtocolCarousel(
       if (slide === undefined) {
         throw new Error(`Missing slide at index ${slideIndex}`);
       }
-      const rendered: RenderedImage = await renderComponent(ctx, {
+      const rendered: RenderedImage = await captureRender({
         kind: "comic-slide",
         props: {
           protocol: brandedProtocol,
@@ -674,7 +690,7 @@ export async function renderProtocolCarousel(
     // slides[] like every other real page in the deck.
     const lastSlide = slides.at(-1) as { id?: number } | undefined;
     const outroId = (lastSlide?.id ?? slides.length - 1) + 1;
-    const outroRendered: RenderedImage = await renderComponent(ctx, {
+    const outroRendered: RenderedImage = await captureRender({
       kind: "comic-outro",
       props: {
         width: fmt.width,
@@ -801,5 +817,13 @@ export async function renderProtocolCarousel(
   const pdfPath = join(opts.outDir, `${protocol.slug}.pdf`);
   await writeFile(pdfPath, pdfBytes);
 
-  return { slides: results, manifest, manifestPath, thumbnailPath, pdfPath };
+  const receiptPath = await writeComicSlideReceipt(opts.outDir, renderInputs);
+  return {
+    slides: results,
+    manifest,
+    manifestPath,
+    thumbnailPath,
+    pdfPath,
+    receiptPath,
+  };
 }
diff --git a/packages/run-contract/package.json b/packages/run-contract/package.json
index 500aec3b..d4fdfdef 100644
--- a/packages/run-contract/package.json
+++ b/packages/run-contract/package.json
@@ -21,7 +21,12 @@
   },
   "devDependencies": {
     "@types/node": "^22.0.0",
+    "@types/pngjs": "6.0.5",
     "typescript": "^5.8.3",
     "vitest": "^2.1.0"
+  },
+  "dependencies": {
+    "pngjs": "7.0.0",
+    "zod": "*"
   }
 }
diff --git a/packages/run-contract/src/autonomous-episode-contract.v0.json b/packages/run-contract/src/autonomous-episode-contract.v0.json
index caa5c0d4..e7fe65c7 100644
--- a/packages/run-contract/src/autonomous-episode-contract.v0.json
+++ b/packages/run-contract/src/autonomous-episode-contract.v0.json
@@ -751,5 +751,177 @@
     "benchmarkAvailability": "none-supplied",
     "cadence": "held-primary-must-use-qualified-fallback",
     "minimumReadyFallbacks": 1
+  },
+  "formatApplicability": {
+    "episode-video": {
+      "D1.outsidePixels": "required",
+      "D1.unsafePixels": "required",
+      "D2.overlapRatio": "required",
+      "D2.overlapDuration": "required",
+      "D3.mouthDistance": "required",
+      "D3.crossings": "required",
+      "D3.outsidePixels": "required",
+      "D4.xHeight": "required",
+      "D4.contrast": "required",
+      "D4.readingRate": "required",
+      "D4.lineDuration": "required",
+      "D5.visibleFraction": "required",
+      "D6.flashFrames": "required",
+      "D6.unauthoredPops": "required",
+      "D6.velocity": "required",
+      "D6.unauthoredFlicker": "required",
+      "D7.jerk": "required",
+      "D7.linearHeroFrames": "required",
+      "D7.deadInterval": "required",
+      "D8.phonemeOffset": "required",
+      "D9.loudness": "required",
+      "D9.truePeak": "required",
+      "D9.dialogueMusicRatio": "required",
+      "D9.silentInterval": "required",
+      "D9.clippedSamples": "required",
+      "D9.sfxOffset": "required",
+      "D10.unsafeSubjectPixels": "required",
+      "D10.cutContinuityErrors": "required",
+      "D10.tangents": "required",
+      "D11.deliveryLabelErrors": "required",
+      "D11.fallbackGlyphs": "required",
+      "D11.missingAssets": "required",
+      "D11.paletteDistance": "required",
+      "Q1.deadFrameFraction": "required",
+      "Q2.gradientAngleSpread": "required",
+      "Q3.depthPlanes": "required",
+      "Q3.parallaxRatio": "required",
+      "Q3.farNearContrast": "required",
+      "Q3.farNearSaturation": "required",
+      "Q4.paletteClusters": "required",
+      "Q4.subjectValueContrast": "required",
+      "Q5.organicArcFraction": "required",
+      "Q6.shotLength": "required",
+      "Q6.motivatedTransitionShare": "required",
+      "Q7.banding": "required",
+      "Q7.aliasing": "required",
+      "Q8.sfxCoverage": "required",
+      "Q8.musicMoodAgreement": "required",
+      "Q9.firstEvent": "required",
+      "Q9.narrationRate": "required",
+      "Q9.noveltyFloor": "required",
+      "Q9.lowNoveltyInterval": "required"
+    },
+    "comic-slides": {
+      "D1.outsidePixels": "required",
+      "D1.unsafePixels": "required",
+      "D2.overlapRatio": "required",
+      "D2.overlapDuration": {
+        "notApplicable": "Reading duration is user-controlled; static slides encode no dwell time."
+      },
+      "D3.mouthDistance": "required",
+      "D3.crossings": "required",
+      "D3.outsidePixels": "required",
+      "D4.xHeight": "required",
+      "D4.contrast": "required",
+      "D4.readingRate": {
+        "notApplicable": "Reading duration is user-controlled; static slides encode no dwell time."
+      },
+      "D4.lineDuration": {
+        "notApplicable": "Reading duration is user-controlled; static slides encode no dwell time."
+      },
+      "D5.visibleFraction": "required",
+      "D6.flashFrames": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D6.unauthoredPops": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D6.velocity": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D6.unauthoredFlicker": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D7.jerk": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D7.linearHeroFrames": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D7.deadInterval": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D8.phonemeOffset": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.loudness": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.truePeak": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.dialogueMusicRatio": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.silentInterval": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.clippedSamples": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D9.sfxOffset": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "D10.unsafeSubjectPixels": "required",
+      "D10.cutContinuityErrors": "required",
+      "D10.tangents": "required",
+      "D11.deliveryLabelErrors": "required",
+      "D11.fallbackGlyphs": "required",
+      "D11.missingAssets": "required",
+      "D11.paletteDistance": "required",
+      "Q1.deadFrameFraction": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q2.gradientAngleSpread": "required",
+      "Q3.depthPlanes": "required",
+      "Q3.parallaxRatio": {
+        "notApplicable": "Static PNG deck has no camera trajectory."
+      },
+      "Q3.farNearContrast": "required",
+      "Q3.farNearSaturation": "required",
+      "Q4.paletteClusters": "required",
+      "Q4.subjectValueContrast": "required",
+      "Q5.organicArcFraction": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q6.shotLength": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q6.motivatedTransitionShare": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q7.banding": "required",
+      "Q7.aliasing": "required",
+      "Q8.sfxCoverage": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q8.musicMoodAgreement": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q9.firstEvent": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q9.narrationRate": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q9.noveltyFloor": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      },
+      "Q9.lowNoveltyInterval": {
+        "notApplicable": "Static PNG deck has no encoded motion, audio or timed playback."
+      }
+    }
+  },
+  "comicSlideProfile": {
+    "id": "linkedin-carousel",
+    "width": 1080,
+    "height": 1080,
+    "safeZoneDigest": null
   }
 }
diff --git a/packages/run-contract/src/autonomous.ts b/packages/run-contract/src/autonomous.ts
index 033b47cd..dc8e4df7 100644
--- a/packages/run-contract/src/autonomous.ts
+++ b/packages/run-contract/src/autonomous.ts
@@ -24,6 +24,7 @@ export interface AutonomousCheck {
   };
   repair: string;
 }
+type Applicability = "required" | { notApplicable: string };
 export interface AutonomousContract {
   schemaVersion: "ducktyper-autonomous-episode-contract/0";
   status: "draft-unqualified" | "qualified";
@@ -42,6 +43,11 @@ export interface AutonomousContract {
     cadence: string;
     minimumReadyFallbacks: number;
   };
+  formatApplicability: Record<
+    "episode-video" | "comic-slides",
+    Record<string, Applicability>
+  >;
+  comicSlideProfile: AutonomousContract["profile"];
   benchmarkDigest: string | null;
   holdPolicy: "delay" | "verified-fallback" | null;
   repairBudget: number;
@@ -51,9 +57,12 @@ export interface AutonomousContract {
   checks: AutonomousCheck[];
 }
 export interface AutonomousRunBinding {
+  surface?: "episode-video" | "comic-slides";
+  format?: string;
   runId: string;
   episode: string;
   receiptDigest: string;
+  receiptVerifierDigest?: string;
   outputDigest: string;
   frameCount: number;
   width: number;
@@ -69,6 +78,8 @@ export interface AutonomousFinding {
   threshold: { min: number | null; max: number | null } | null;
   repair: string | null;
 }
+const COMIC_SLIDES = "comic-slides";
+const EPISODE_VIDEO = "episode-video";
 const THRESHOLD_FAILED = "threshold-failed";
 const SHA = /^sha256:[a-f0-9]{64}$/;
 const sha = (v: unknown): v is string => typeof v === "string" && SHA.test(v);
@@ -173,7 +184,10 @@ export function decideAutonomousEpisode(
     output = row(packet.output),
     evidence = row(packet.autonomy);
   if (
-    packet.schemaVersion !== "ducktyper-episode-observation/1" ||
+    packet.schemaVersion !==
+      (expected.surface === COMIC_SLIDES
+        ? "ducktyper-comic-slide-observation/1"
+        : "ducktyper-episode-observation/1") ||
     packet.runId !== expected.runId ||
     packet.episode !== expected.episode ||
     output.digest !== expected.outputDigest ||
@@ -187,6 +201,21 @@ export function decideAutonomousEpisode(
     evidence.outputDigest !== expected.outputDigest
   )
     add("packet", "missing-or-mismatched-autonomy-evidence");
+  const surface = expected.surface ?? EPISODE_VIDEO;
+  const table =
+    surface === EPISODE_VIDEO || surface === COMIC_SLIDES
+      ? policy.formatApplicability[surface]
+      : undefined;
+  if (!table) add("format", "unsupported-output-surface");
+  const applicability = policy.checks.map((check) => ({
+    checkId: check.id,
+    status:
+      !table || table[check.id] === "required" ? "required" : "not-applicable",
+    reason: applicabilityReason(table?.[check.id]),
+  }));
+  const required = policy.checks.filter(
+    (check) => !table || table[check.id] === "required",
+  );
   const primitives = list(evidence.primitives).map(row);
   if (
     primitives.length === 0 ||
@@ -204,11 +233,11 @@ export function decideAutonomousEpisode(
     )
       add("primitives", "unqualified-primitive");
   }
-  const ids = policy.checks.map((c) => c.id);
+  const ids = required.map((c) => c.id);
   const samples = list(evidence.checks).map(row);
   if (samples.some((s) => typeof s.id !== "string" || !ids.includes(s.id)))
     add("packet", "unknown-check-evidence");
-  for (const check of policy.checks)
+  for (const check of required)
     checkMeasurement(check, policy, expected, samples, primitives, add);
   const decision = findings.length ? "HOLD" : "PUBLISH";
   const body = {
@@ -225,6 +254,7 @@ export function decideAutonomousEpisode(
     repairBudget: policy.repairBudget,
     repairsRemaining: Math.max(0, policy.repairBudget - attemptsUsed),
     action: repairAction(decision, attemptsUsed, policy.repairBudget, findings),
+    applicability,
     findings,
   };
   return { ...body, decisionDigest: contentHash(body) };
@@ -249,6 +279,35 @@ function validatePolicy(policy: AutonomousContract) {
     if (!policy.checks.some((c) => c.group === group))
       throw new TypeError(`Missing AEC group ${group}`);
   }
+  validateApplicability(policy, ids);
+}
+function applicabilityReason(entry: Applicability | undefined): string {
+  if (!entry) return "Unknown surface cannot exempt checks";
+  return entry === "required" ? entry : entry.notApplicable;
+}
+function validApplicability(entry: unknown): boolean {
+  if (entry === "required") return true;
+  const value = row(entry);
+  return (
+    Object.keys(value).length === 1 &&
+    typeof value.notApplicable === "string" &&
+    value.notApplicable.trim().length > 0
+  );
+}
+function validateApplicability(policy: AutonomousContract, ids: string[]) {
+  for (const surface of [EPISODE_VIDEO, COMIC_SLIDES] as const) {
+    const table = policy.formatApplicability?.[surface];
+    if (
+      !table ||
+      Object.keys(table).length !== ids.length ||
+      ids.some((id) => !validApplicability(table[id]))
+    )
+      throw new TypeError(`Incomplete applicability table: ${surface}`);
+    if (surface === EPISODE_VIDEO && ids.some((id) => table[id] !== "required"))
+      throw new TypeError(
+        "Episode checks cannot be exempted by the static format table",
+      );
+  }
 }
 function checkConfiguration(
   policy: AutonomousContract,
@@ -256,11 +315,16 @@ function checkConfiguration(
   add: Report,
 ) {
   if (policy.status !== "qualified") add("policy", "contract-unqualified");
+  const profile =
+    expected.surface === COMIC_SLIDES
+      ? policy.comicSlideProfile
+      : policy.profile;
   if (
-    !policy.profile ||
-    !sha(policy.profile.safeZoneDigest) ||
-    policy.profile.width !== expected.width ||
-    policy.profile.height !== expected.height
+    !profile ||
+    !sha(profile.safeZoneDigest) ||
+    profile.width !== expected.width ||
+    profile.height !== expected.height ||
+    (expected.surface === COMIC_SLIDES && expected.format !== profile.id)
   )
     add("profile", "delivery-profile-unconfigured-or-mismatched");
   if (!sha(policy.benchmarkDigest))
diff --git a/packages/run-contract/src/comicSlideReceipt.ts b/packages/run-contract/src/comicSlideReceipt.ts
new file mode 100644
index 00000000..2767425f
--- /dev/null
+++ b/packages/run-contract/src/comicSlideReceipt.ts
@@ -0,0 +1,262 @@
+import { createHash, randomUUID } from "node:crypto";
+import { existsSync, lstatSync, readFileSync } from "node:fs";
+import { mkdir, open, rename, rm, writeFile } from "node:fs/promises";
+import { dirname, join, resolve } from "node:path";
+import { PNG } from "pngjs";
+import { createRequire } from "node:module";
+import { z } from "zod";
+import { contentHash } from "./canonical.js";
+
+const verifierDigest = contentHash({
+  source: readFileSync(new URL(import.meta.url), "utf8"),
+  decoder: (
+    createRequire(import.meta.url)("pngjs/package.json") as { version: string }
+  ).version,
+  schema: (
+    createRequire(import.meta.url)("zod/package.json") as { version: string }
+  ).version,
+  node: process.versions.node,
+});
+const RECEIPT = "carousel.receipt.json";
+const LOCK = ".carousel-render.lock";
+const INPUTS = "carousel.inputs.json";
+const MANIFEST = "carousel.manifest.json";
+const digest = z.string().regex(/^sha256:[a-f0-9]{64}$/);
+const filename = z.string().regex(/^[a-zA-Z0-9][a-zA-Z0-9_.-]*$/);
+const positive = z.number().int().positive();
+const manifestSchema = z.object({
+  protocol: z.string().min(1),
+  slug: z.string().min(1),
+  format: z.string().min(1),
+  slides: z
+    .array(
+      z.object({
+        id: z.number().int().nonnegative(),
+        index: z.number().int().nonnegative(),
+        type: z.string().min(1),
+        filename,
+      }),
+    )
+    .min(1)
+    .max(100),
+});
+const inputSchema = z
+  .array(
+    z.object({
+      kind: z.enum(["comic-slide", "comic-outro"]),
+      props: z.unknown(),
+      width: positive,
+      height: positive,
+      frame: z.number().int().nonnegative().optional(),
+      outputFormat: z.literal("png").optional(),
+    }),
+  )
+  .min(1)
+  .max(100);
+const slideSchema = z
+  .object({
+    id: z.number().int().nonnegative(),
+    index: z.number().int().nonnegative(),
+    type: z.string().min(1),
+    file: filename,
+    digest,
+    width: positive,
+    height: positive,
+  })
+  .strict();
+const receiptSchema = z
+  .object({
+    schemaVersion: z.literal("ducktyper-comic-slide-receipt/1"),
+    status: z.literal("complete"),
+    attestation: z.literal("local-integrity"),
+    runId: z.string().uuid(),
+    protocol: z.string().min(1),
+    format: z.string().min(1),
+    manifestDigest: digest,
+    inputsDigest: digest,
+    outputDigest: digest,
+    slides: z.array(slideSchema).min(1).max(100),
+  })
+  .strict();
+const hashBytes = (bytes: Buffer) =>
+  `sha256:${createHash("sha256").update(bytes).digest("hex")}`;
+function readLocal(root: string, file: string): Buffer {
+  filename.parse(file);
+  const target = join(root, file);
+  if (!lstatSync(target).isFile())
+    throw new Error("Carousel artifact must be a regular file");
+  return readFileSync(target);
+}
+function pngSize(bytes: Buffer): Promise<{ width: number; height: number }> {
+  if (
+    !bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))
+  )
+    throw new Error("Carousel requires static PNG bytes");
+  let offset = 8,
+    ended = false;
+  while (offset + 12 <= bytes.length) {
+    const length = bytes.readUInt32BE(offset),
+      type = bytes.toString("ascii", offset + 4, offset + 8);
+    if (type === "acTL") throw new Error("Animated PNG is not a static slide");
+    offset += 12 + length;
+    if (type === "IEND") {
+      ended = length === 0 && offset === bytes.length;
+      break;
+    }
+  }
+  if (!ended) throw new Error("Incomplete PNG");
+  if (
+    bytes.length < 33 ||
+    bytes.toString("ascii", 12, 16) !== "IHDR" ||
+    bytes.readUInt32BE(16) * bytes.readUInt32BE(20) > 64_000_000
+  )
+    throw new Error("PNG dimensions exceed the decoder limit");
+  return new Promise((resolveSize, reject) => {
+    new PNG({ checkCRC: true }).parse(bytes, (error, decoded) => {
+      if (error) reject(error);
+      else resolveSize({ width: decoded.width, height: decoded.height });
+    });
+  });
+}
+async function collect(root: string) {
+  const manifestBytes = readLocal(root, MANIFEST),
+    inputsBytes = readLocal(root, INPUTS);
+  const manifest = manifestSchema.parse(JSON.parse(manifestBytes.toString()));
+  const inputs = inputSchema.parse(JSON.parse(inputsBytes.toString()));
+  const rows = manifest.slides;
+  if (
+    rows.length !== inputs.length ||
+    new Set(rows.map((s) => s.id)).size !== rows.length ||
+    new Set(rows.map((s) => s.filename)).size !== rows.length
+  )
+    throw new Error("Carousel inventory must be complete and unique");
+  const slides: z.infer<typeof slideSchema>[] = [];
+  for (const [index, slide] of rows.entries()) {
+    if (slide.index !== index) throw new Error("Carousel order mismatch");
+    const bytes = readLocal(root, slide.filename),
+      size = await pngSize(bytes);
+    if (
+      inputs[index].width !== size.width ||
+      inputs[index].height !== size.height
+    )
+      throw new Error("Carousel dimensions mismatch");
+    slides.push({
+      id: slide.id,
+      index,
+      type: slide.type,
+      file: slide.filename,
+      digest: hashBytes(bytes),
+      ...size,
+    });
+  }
+  if (
+    slides.some(
+      (s) => s.width !== slides[0].width || s.height !== slides[0].height,
+    )
+  )
+    throw new Error("Carousel dimensions must be uniform");
+  return {
+    manifest,
+    manifestDigest: hashBytes(manifestBytes),
+    inputsDigest: hashBytes(inputsBytes),
+    slides,
+  };
+}
+
+/** Serialize writers and invalidate a previous completion before any new attempt. */
+export async function withComicSlideRun<T>(
+  outDir: string,
+  render: () => Promise<T>,
+): Promise<T> {
+  await mkdir(outDir, { recursive: true });
+  const lock = await open(join(outDir, LOCK), "wx");
+  try {
+    await rm(join(outDir, RECEIPT), { force: true });
+    return await render();
+  } catch (error) {
+    await rm(join(outDir, RECEIPT), { force: true });
+    throw error;
+  } finally {
+    await lock.close();
+    await rm(join(outDir, LOCK));
+  }
+}
+
+/** Called by the renderer only after the entire deck and exports have succeeded. */
+export async function writeComicSlideReceipt(
+  outDir: string,
+  renderInputs: unknown[],
+) {
+  if (!existsSync(join(outDir, LOCK)))
+    throw new Error("Carousel receipt requires active render lock");
+  await writeFile(
+    join(outDir, INPUTS),
+    JSON.stringify(renderInputs, null, 2) + "\n",
+  );
+  const collected = await collect(outDir);
+  const receipt = receiptSchema.parse({
+    schemaVersion: "ducktyper-comic-slide-receipt/1",
+    status: "complete",
+    attestation: "local-integrity",
+    runId: randomUUID(),
+    protocol: collected.manifest.slug,
+    format: collected.manifest.format,
+    manifestDigest: collected.manifestDigest,
+    inputsDigest: collected.inputsDigest,
+    slides: collected.slides,
+    outputDigest: contentHash(collected.slides),
+  });
+  const temporary = join(outDir, `receipt-${receipt.runId}.tmp`);
+  await writeFile(temporary, JSON.stringify(receipt, null, 2) + "\n", {
+    flag: "wx",
+  });
+  await rename(temporary, join(outDir, RECEIPT));
+  return join(outDir, RECEIPT);
+}
+
+/** Re-decode every PNG and bind the complete ordered deck, inputs and manifest. */
+export async function readComicSlideReceipt(receiptPath: string) {
+  const root = dirname(resolve(receiptPath));
+  if (resolve(receiptPath) !== join(root, RECEIPT))
+    throw new Error("Expected carousel.receipt.json");
+  if (existsSync(join(root, LOCK)))
+    throw new Error("Carousel render is in progress");
+  const bytes = readLocal(root, RECEIPT),
+    receipt = receiptSchema.parse(JSON.parse(bytes.toString()));
+  const collected = await collect(root);
+  if (
+    receipt.protocol !== collected.manifest.slug ||
+    receipt.format !== collected.manifest.format ||
+    receipt.manifestDigest !== collected.manifestDigest ||
+    receipt.inputsDigest !== collected.inputsDigest ||
+    receipt.outputDigest !== contentHash(collected.slides) ||
+    contentHash(receipt.slides) !== contentHash(collected.slides)
+  )
+    throw new Error("Carousel receipt bytes or inventory changed");
+  if (existsSync(join(root, LOCK)) || !readLocal(root, RECEIPT).equals(bytes))
+    throw new Error("Carousel changed during verification");
+  const receiptDigest = hashBytes(bytes);
+  const binding = {
+    surface: "comic-slides" as const,
+    format: receipt.format,
+    runId: receipt.runId,
+    episode: receipt.protocol,
+    receiptDigest,
+    receiptVerifierDigest: verifierDigest,
+    outputDigest: receipt.outputDigest,
+    frameCount: receipt.slides.length,
+    width: receipt.slides[0].width,
+    height: receipt.slides[0].height,
+  };
+  const observation = {
+    schemaVersion: "ducktyper-comic-slide-observation/1",
+    runId: receipt.runId,
+    episode: receipt.protocol,
+    frameCount: receipt.slides.length,
+    output: { digest: receipt.outputDigest, kind: "ordered-png-deck" },
+    receiptDigest,
+    analyzerDigest: verifierDigest,
+    slides: receipt.slides,
+  };
+  return { receipt, receiptDigest, binding, observation };
+}
diff --git a/packages/run-contract/src/index.ts b/packages/run-contract/src/index.ts
index 660b764a..f0678604 100644
--- a/packages/run-contract/src/index.ts
+++ b/packages/run-contract/src/index.ts
@@ -12,3 +12,4 @@ export * from "./release.js";
 export * from "./memory.js";
 
 export * from "./autonomous.js";
+export * from "./comicSlideReceipt.js";
diff --git a/packages/run-contract/test/autonomous.test.ts b/packages/run-contract/test/autonomous.test.ts
index 0fe4d931..11920482 100644
--- a/packages/run-contract/test/autonomous.test.ts
+++ b/packages/run-contract/test/autonomous.test.ts
@@ -1,3 +1,6 @@
+const LOUDNESS = "D9.loudness";
+const VISIBLE_FRACTION = "D5.visibleFraction";
+const OVERLAP_RATIO = "D2.overlapRatio";
 import { describe, expect, it } from "vitest";
 import {
   autonomousEpisodeContract,
@@ -207,9 +210,9 @@ describe("Autonomous Episode Contract v0", () => {
 
 describe("binding-side admission and repair eligibility", () => {
   it.each([
-    ["D2.overlapRatio", "max", 0.4],
-    ["D5.visibleFraction", "min", 0],
-    ["D9.loudness", "band", 0.5],
+    [OVERLAP_RATIO, "max", 0.4],
+    [VISIBLE_FRACTION, "min", 0],
+    [LOUDNESS, "band", 0.5],
   ] as const)("requires the meaningful bound for %s", (id, required, value) => {
     const f = fixture();
     const c = f.policy.checks.find((c) => c.id === id)!;
@@ -314,3 +317,115 @@ describe("binding-side admission and repair eligibility", () => {
     ).toBe(true);
   });
 });
+
+describe("trusted output applicability", () => {
+  function staticFixture() {
+    const f = fixture();
+    f.policy.comicSlideProfile = {
+      id: "linkedin-carousel",
+      width: 1080,
+      height: 1080,
+      safeZoneDigest: hash,
+    };
+    f.packet.schemaVersion = "ducktyper-comic-slide-observation/1";
+    f.packet.autonomy.checks = f.packet.autonomy.checks.filter(
+      (s) => f.policy.formatApplicability["comic-slides"][s.id] === "required",
+    );
+    f.packet.autonomy.contractDigest = contentHash(f.policy);
+    const staticBinding: AutonomousRunBinding = {
+      ...binding,
+      height: 1080,
+      surface: "comic-slides",
+      format: "linkedin-carousel",
+    };
+    return { ...f, staticBinding };
+  }
+  it("requires static safety and craft while explicitly excluding playback-only checks", () => {
+    const f = staticFixture();
+    const result = decideAutonomousEpisode(
+      f.packet,
+      f.staticBinding,
+      0,
+      f.policy,
+    );
+    expect(result.decision).toBe("PUBLISH"); // Synthetic policy mechanics only.
+    expect(
+      result.applicability.filter((c) => c.status === "required"),
+    ).toHaveLength(24);
+    expect(result.applicability).toContainEqual(
+      expect.objectContaining({
+        checkId: LOUDNESS,
+        status: "not-applicable",
+      }),
+    );
+    for (const id of [
+      "D1.outsidePixels",
+      OVERLAP_RATIO,
+      "D3.mouthDistance",
+      "D4.xHeight",
+      VISIBLE_FRACTION,
+      "D10.tangents",
+      "D11.fallbackGlyphs",
+      "Q4.paletteClusters",
+    ]) {
+      const missing = structuredClone(f.packet);
+      missing.autonomy.checks = missing.autonomy.checks.filter(
+        (c) => c.id !== id,
+      );
+      expect(
+        decideAutonomousEpisode(missing, f.staticBinding, 0, f.policy).findings,
+      ).toContainEqual(
+        expect.objectContaining({
+          checkId: id,
+          reason: "missing-or-duplicate-measurement",
+        }),
+      );
+    }
+  });
+  it("does not let a packet select static exemptions for a video receipt", () => {
+    const f = staticFixture();
+    const result = decideAutonomousEpisode(f.packet, binding, 0, f.policy);
+    expect(result.decision).toBe("HOLD");
+    expect(result.applicability.every((c) => c.status === "required")).toBe(
+      true,
+    );
+    expect(result.findings).toContainEqual(
+      expect.objectContaining({
+        checkId: LOUDNESS,
+        reason: "missing-or-duplicate-measurement",
+      }),
+    );
+  });
+  it("holds an unknown surface and a mismatched static profile", () => {
+    const f = staticFixture();
+    for (const change of [
+      { surface: "__proto__" },
+      { format: "instagram-post" },
+      { width: 99 },
+    ]) {
+      expect(
+        decideAutonomousEpisode(
+          f.packet,
+          { ...f.staticBinding, ...change } as AutonomousRunBinding,
+          0,
+          f.policy,
+        ).decision,
+      ).toBe("HOLD");
+    }
+  });
+  it("refuses incomplete policy tables and video exemptions", () => {
+    const f = fixture();
+    delete f.policy.formatApplicability["comic-slides"]["D1.outsidePixels"];
+    expect(() => verdict(f)).toThrow(/applicability/);
+    const g = fixture();
+    g.policy.formatApplicability["episode-video"][LOUDNESS] = {
+      notApplicable: "not needed",
+    };
+    expect(() => verdict(g)).toThrow(/cannot be exempted/);
+    const h = fixture();
+    Object.assign(h.policy.formatApplicability["comic-slides"], {
+      "D1.outsidePixels": "requird",
+    });
+    expect(() => verdict(h)).toThrow(/applicability/);
+  });
+});
diff --git a/packages/run-contract/test/comicSlideReceipt.test.ts b/packages/run-contract/test/comicSlideReceipt.test.ts
new file mode 100644
index 00000000..32b75914
--- /dev/null
+++ b/packages/run-contract/test/comicSlideReceipt.test.ts
@@ -0,0 +1,160 @@
+import {
+  mkdtempSync,
+  writeFileSync,
+  readFileSync,
+  rmSync,
+  existsSync,
+  symlinkSync,
+} from "node:fs";
+import { tmpdir } from "node:os";
+import { join } from "node:path";
+import { PNG } from "pngjs";
+import { afterEach, describe, expect, it } from "vitest";
+import {
+  readComicSlideReceipt,
+  withComicSlideRun,
+  writeComicSlideReceipt,
+} from "../src/comicSlideReceipt.js";
+const roots: string[] = [];
+afterEach(() =>
+  roots
+    .splice(0)
+    .forEach((root) => rmSync(root, { recursive: true, force: true })),
+);
+function solidPng(color: "red" | "blue" | "green") {
+  const png = new PNG({ width: 16, height: 12 });
+  const channel = color === "red" ? 0 : color === "green" ? 1 : 2;
+  for (let i = 0; i < png.data.length; i += 4) {
+    png.data[i + channel] = 255;
+    png.data[i + 3] = 255;
+  }
+  return PNG.sync.write(png);
+}
+async function fixture() {
+  const root = mkdtempSync(join(tmpdir(), "comic-receipt-"));
+  roots.push(root);
+  for (const [index, background] of ["red", "blue"].entries()) {
+    writeFileSync(
+      join(root, `s${index}.png`),
+      solidPng(background as "red" | "blue"),
+    );
+  }
+  const manifest = {
+    protocol: "001",
+    slug: "fixture",
+    format: "linkedin-carousel",
+    slides: [0, 1].map((index) => ({
+      id: index,
+      index,
+      type: index ? "outro" : "cover",
+      filename: `s${index}.png`,
+    })),
+  };
+  writeFileSync(join(root, "carousel.manifest.json"), JSON.stringify(manifest));
+  const inputs = [0, 1].map((index) => ({
+    kind: index ? "comic-outro" : "comic-slide",
+    props: {},
+    width: 16,
+    height: 12,
+  }));
+  const receipt = await withComicSlideRun(root, () =>
+    writeComicSlideReceipt(root, inputs),
+  );
+  return { root, receipt, manifest, inputs };
+}
+describe("completed static-deck receipt", () => {
+  it("decodes and binds the ordered deck and replays identically", async () => {
+    const f = await fixture();
+    const a = await readComicSlideReceipt(f.receipt);
+    expect(a.binding).toMatchObject({
+      surface: "comic-slides",
+      frameCount: 2,
+      width: 16,
+      height: 12,
+    });
+    expect(a.observation.slides.map((s) => s.index)).toEqual([0, 1]);
+    expect(a.observation.slides[0].digest).not.toBe(
+      a.observation.slides[1].digest,
+    );
+    expect(await readComicSlideReceipt(f.receipt)).toEqual(a);
+  });
+  it.each([
+    "changed",
+    "missing",
+    "truncated",
+    "swapped",
+    "symlink",
+    "manifest",
+    "inputs",
+    "dimensions",
+    "duplicate",
+    "traversal",
+  ])("refuses %s artifacts", async (kind) => {
+    const f = await fixture(),
+      file = join(f.root, "s0.png");
+    if (kind === "changed") writeFileSync(file, solidPng("green"));
+    if (kind === "missing") rmSync(file);
+    if (kind === "truncated")
+      writeFileSync(file, readFileSync(file).subarray(0, 45));
+    if (kind === "swapped")
+      writeFileSync(file, readFileSync(join(f.root, "s1.png")));
+    if (kind === "symlink") {
+      rmSync(file);
+      symlinkSync(join(f.root, "s1.png"), file);
+    }
+    if (kind === "manifest") f.manifest.slides.reverse();
+    if (kind === "inputs") f.inputs[0].props = { hidden: true };
+    if (kind === "dimensions") f.inputs[0].width = 32;
+    if (kind === "duplicate") f.manifest.slides[1].filename = "s0.png";
+    if (kind === "traversal") f.manifest.slides[0].filename = "../s0.png";
+    writeFileSync(
+      join(f.root, "carousel.manifest.json"),
+      JSON.stringify(f.manifest),
+    );
+    if (kind === "inputs" || kind === "dimensions")
+      writeFileSync(
+        join(f.root, "carousel.inputs.json"),
+        JSON.stringify(f.inputs),
+      );
+    await expect(readComicSlideReceipt(f.receipt)).rejects.toThrow();
+  });
+  it("does not present a failed attempt as a completed old run", async () => {
+    const f = await fixture();
+    await expect(
+      withComicSlideRun(f.root, () =>
+        Promise.reject(new Error("render failed")),
+      ),
+    ).rejects.toThrow("render failed");
+    expect(existsSync(f.receipt)).toBe(false);
+    await expect(readComicSlideReceipt(f.receipt)).rejects.toThrow();
+  });
+  it("refuses overlapping readers and writers without disturbing the first lock", async () => {
+    const f = await fixture();
+    await withComicSlideRun(f.root, async () => {
+      await expect(
+        withComicSlideRun(f.root, () => Promise.resolve(null)),
+      ).rejects.toThrow();
+      await expect(readComicSlideReceipt(f.receipt)).rejects.toThrow(
+        "in progress",
+      );
+      expect(existsSync(join(f.root, ".carousel-render.lock"))).toBe(true);
+      await writeComicSlideReceipt(f.root, f.inputs);
+    });
+    await expect(readComicSlideReceipt(f.receipt)).resolves.toBeDefined();
+  });
+  it("never issues completion for corrupt or animated image bytes", async () => {
+    const f = await fixture();
+    const bytes = readFileSync(join(f.root, "s0.png"));
+    const animation = Buffer.alloc(20);
+    animation.writeUInt32BE(8);
+    animation.write("acTL", 4);
+    writeFileSync(
+      join(f.root, "s0.png"),
+      Buffer.concat([bytes.subarray(0, 33), animation, bytes.subarray(33)]),
+    );
+    await expect(
+      withComicSlideRun(f.root, () => writeComicSlideReceipt(f.root, f.inputs)),
+    ).rejects.toThrow("Animated PNG");
+    expect(existsSync(f.receipt)).toBe(false);
+  });
+});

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
export interface AutonomousRunBinding {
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
    z.object({
      kind: z.enum(["comic-slide", "comic-outro"]),
      props: z.unknown(),
      width: positive,
      height: positive,
      frame: z.number().int().nonnegative().optional(),
      outputFormat: z.literal("png").optional(),
    }),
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
  const binding = {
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
  };
  return { receipt, receiptDigest, binding, observation };
}

```
