# Ducktyper PR #168 — flat review v2: R1, R2 and N1

This single Markdown file supersedes the [v1 review](https://github.com/rodriveracom/org-zeroemployeeorg/blob/1e00113f280bd58f060bf98e04c8464db094f4e9/ducktyper-coordinated-performance-review.md). It contains the entire implementation patch, the revision-only patch, contract documentation, all production measurements, all eight mutation scenarios and browser/CI records inline. No local workspace or encoded transfer is needed to review the code and reported measurements.

- [PR #168](https://github.com/rodriveracom/ducktyper/pull/168), revised head `288a54ef372d5f9ec8ff917afa357cebe7c5c929`; base `66a81b894a796d28aab45489941876c0719dcdbb`.
- Responds to [Steward verdict msg_aeea5679-4033-4337-989f-8abbdb261bfb](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5754473351).
- Request: re-review R1/R2 fixes and their measurement semantics. PR remains draft; no merge, natural-acting, paint or listening acceptance is claimed.

## Required-fix disposition

**R1 implemented.** `support` now accepts either `"first-frame"` or the existing explicit point. First-frame mode compares every declared sample to the interval's first captured sample, reports `mode: "drift"`, the actual reference point and absolute reference frame. Explicit-point mode reports `mode: "placement"` and a null reference frame. This is a backward-compatible schema extension; existing point contracts retain their meaning. All six study stance contracts use drift (two feet × three planted moments).

An integration regression changes the authored root bind by 2.5 rig units, producing a 5 px delivery-space rest-pose shift through the real playback resolver. Drift remains 0 px/PASS while an explicit original placement yields 5 px/FAIL. Another regression accumulates 0.1 px per frame: 5.9 px drift/FAIL. A late interval starts from its own first sample, not the moment start. Missing initial or interior captures yield UNKNOWN, not a substituted baseline. The production feet are stationary and correctly still measure 0 px; no artificial movement or tolerance relaxation was introduced to force nonzero readings.

**R2 implemented.** The fixture authors the round scene mark `[930,370]` independently of the head ray. The existing head pose is unchanged. All three production gaze findings now measure **0.14922342859813517°**, under the unchanged 1° tolerance. A regression changes only the authored mark to `[930,450]` and all three gaze checks fail against unchanged captured head state. No scene object owns this mark in the current study, so it remains an explicit authored delivery-space point; no object-anchor binding or tracking is claimed.

**N1 implemented.** Carry findings now explicitly name backward differences on the outgoing side and forward differences on the incoming side. Documentation notes their different easing bias. The half-open stress window `[27,34)` maps to absolute apex frames 147–153; frame 154 costs one offset frame before applying tolerance. Both endpoint cases have regressions.

The earlier all-zero summary column collapsed different quantities and hid the nonzero 74.049 px gesture excursion. The table below reports meaningful quantities and units separately. Zero held-foot drift and held-pose differences remain valid observations; they are not general proof of natural acting.

## Production remeasurement

Normal `dt episode-render` and `dt episode-observe` completed. The new movie is 1080×1080 at 30 fps, 360 frames (8 seconds of study plus 4 seconds of ordinary outro). All 13 declared numeric contracts pass. All **360 full-resolution decoded frame hashes are identical** to v1; source intent and analyzer semantics changed, painted output did not.

| Moment | Contract | Result | Measurements |
| --- | --- | --- | --- |
| plant-turn-02 | plant-left-sole | pass | drift: 0.000 px; reference frame 60, point [470, 784]; tolerance 0.5 px |
| plant-turn-02 | plant-right-sole | pass | drift: 0.000 px; reference frame 60, point [610, 784]; tolerance 0.5 px |
| plant-turn-02 | attend-mark | pass | 0.149223429°; target [930, 370]; tolerance 1° |
| plant-turn-02 | carry-pose | pass | maximum jump 0.000 px; maximum velocity delta 0.000 px/s |
| gesture-03 | plant-left-sole | pass | drift: 0.000 px; reference frame 120, point [470, 784]; tolerance 0.5 px |
| gesture-03 | plant-right-sole | pass | drift: 0.000 px; reference frame 120, point [610, 784]; tolerance 0.5 px |
| gesture-03 | attend-mark | pass | 0.149223429°; target [930, 370]; tolerance 1° |
| gesture-03 | emphasize-here | pass | apex [150]; excursion 74.049 px; offset 0 frames |
| gesture-03 | carry-pose | pass | maximum jump 0.000 px; maximum velocity delta 0.000 px/s |
| carry-04 | plant-left-sole | pass | drift: 0.000 px; reference frame 180, point [470, 784]; tolerance 0.5 px |
| carry-04 | plant-right-sole | pass | drift: 0.000 px; reference frame 180, point [610, 784]; tolerance 0.5 px |
| carry-04 | attend-mark | pass | 0.149223429°; target [930, 370]; tolerance 1° |
| carry-04 | carry-pose | pass | maximum jump 0.000 px; maximum velocity delta 0.000 px/s |

## Identity and custody

| Artifact | Identity |
| --- | --- |
| Render directory | `20260921030921` |
| Render run ID | `91b6be53-162a-46ec-b12a-1bef05e22630` |
| Movie | `sha256:820c7b7c879395ef6f6ea7102bcbd822865c660f2120ae13afcb0325bced1d1a` |
| Source | `sha256:463e184b07f4b6b4d6c63e8cc8b0d25046902d1c4c78181a2ebb4f032a581a32` |
| Materialized IR | `sha256:03584ff7fb83f30a066a2e7e67c8842009a821ae76ec2feb3684503c68062710` |
| Trace | `sha256:9a09a1f5307bbd41c67972083bb2b784be35b5b5e0c1a1ee6b6a023ee918453c` |
| Render code revision | `b3a6f7bf99781f3c9a66ef65e5adba945a36ccee` (dirty worktree) |
| Render worktree digest | `sha256:878da5862a3fa15230c9d36e18b3ebf1f4700f779df3c69c0b8762613b3bd356` |
| Analyzer | `sha256:9601f64ccbfe37ad0ad450dade496e86524fc3de4405ef50dc01f9d2a63322ab` |
| Packet | `773ebe8c551b17ff62f4599ce4b3fb9c64ae29ed59853e9c885eb8145d302cbb` |

The render was executed before committing this revision. Its dirty-worktree receipt is the evidence identity; this is not a clean-head render claim. The recording-bearing source and media remain in the operator's vault. Custody: `$SA_MEDIA_ROOT/recon/coordinated-performance-20260921/revision-2/` and `$SA_MEDIA_ROOT/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921030921/`.

This file includes measurements and code, not remotely accessible movie/audio bytes. Elders can read-review the implementation and attestations here; independent painted or listening review still requires those media. No such acceptance is requested from numeric results alone.

## Validation and remaining limits

- 23 focused integration/regression cases passed (15 existing plus eight additional cases).
- Full `dt verify` and normal pre-push checks passed on the revised code.
- Revised production render, observation and all eight recorded mutation scenarios passed their expected outcomes.
- Studio Playwright exercised the exact revised packet, reload/Back, source navigation, missing-frame refusal, packet reuse and compact layout. It passed.
- Previous-head pipeline 44 failed because `rigging-24` hit `npm install` ECONNRESET before tests. `rigging-22`, `scene-cli`, `verify-ci`, `zeo`, `release-proof` and `retain-evidence` passed; the aggregate correctly failed. That is not a revised-head CI pass. Revised-head hosted state is captured below.

Fixed eyes, crude overlaid mouth shapes, rectangular wing segments and inherited 9×16 furniture on square output remain visible limitations. Source stress/exposures are authored, not acoustically aligned. Moving supports, walking-contact intent, continuous-time extrema/C0/C1, perceived attention, dynamic resource closure, painted bounds, listening/intelligibility and rig-anchored captions remain unqualified. Overall performance/artistic qualification stays UNKNOWN; #721 remains open.

## Contract and reproduction — inline

# Coordinated performance study

This slice of org #721 adds measurable authored intentions to the existing
experimental articulated episode path. A four-moment cutout scene travels,
plants, turns toward a declared mark, says “Right here.” with a raised gesture,
and carries its settled pose into the next moment. It remains a study, not an
accepted natural performance or production character rig.

## Contract

Optional `articulated.performance` travels unchanged from moments YAML into IR.
The compiler and direct IR admission reject duplicate contract IDs, unknown
actors/anchors, out-of-range intervals, invalid numbers and nonadjacent carry/cut
predecessors. Gesture stress requires the same actor's bound speech.

All intervals are **moment-local integer frames, start-inclusive/end-exclusive**
on the already admitted delivery clock. Points and tolerances are in delivery
pixels. These contracts neither retime animation nor add constraints to the rig.
The observer reads the renderer's captured anchors; it does not rerun a resolver.

| Kind             | Authored intent                                                                                                     | Measured result                                                                                                                                                                                                                                                     |
| ---------------- | ------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `stance`         | `frames`, `anchorRef`, `support: "first-frame"` or fixed `support: [x,y]`, `maxDistancePixels`                      | First-frame mode measures drift from the first captured sample of the interval; explicit-point mode measures placement. Results name the mode, reference point/frame and greatest distance. Unasserted travel is not foot slide.                                    |
| `gaze`           | `frames`, `originAnchorRef`, `directionAnchorRef`, fixed `target`, `maxAngleDegrees`                                | Greatest angle between the anchor-defined ray and the target ray. A collapsed ray/target is UNKNOWN. This is nominal head direction, not painted eye attention.                                                                                                     |
| `gesture-stress` | Search `frames`, `anchorRef`, nonzero `axis`, `stressFrames`, `maxOffsetFrames`, `minExcursionPixels`, `provenance` | Normalize the axis, project the anchor, find maximum and excursion. Every tied maximum (within 1e-6 px) must fit the stress window plus tolerance. Flat gestures fail minimum excursion. The window is an authored uncertainty range, not detected acoustic stress. |
| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and backward differences on the outgoing side versus forward differences on the incoming side (two frames each). These sampled bounds do not prove analytic C0/C1.                                                          |
| `cut`            | Adjacent `fromMoment`, nonempty `reason`                                                                            | NOT-APPLICABLE for continuity; never a continuity pass.                                                                                                                                                                                                             |

For example, a two-second moment at 30 fps may declare:

```yaml
performance:
  - id: planted-left
    kind: stance
    actorRef: performer
    frames: [0, 60]
    anchorRef: left-sole
    support: first-frame
    maxDistancePixels: 0.5
```

A half-open stress window `[27,34)` in a moment starting at absolute frame 120
has inclusive apex frames 147–153; an apex at 154 incurs a one-frame offset before
`maxOffsetFrames` is applied. Carry's outgoing backward and incoming forward
estimators may have different bias under easing; neither is an analytic derivative.

The study uses first-frame drift for all six stance contracts (two feet in each
of three planted moments). A uniform rest-pose translation therefore leaves drift
unchanged but fails an explicit placement contract. Its independently authored
scene mark is `[930,370]`, not a projection of the head ray: the existing head pose
misses it by approximately 0.149° under the unchanged 1° tolerance. No scene object
currently owns this mark; it is a delivery-space authored point, not a claim of
object tracking. Moving the declared mark without changing the captured head
fails the regression. Static planted feet can correctly retain zero measured drift.

Results live at `performance[].contracts[]` in the existing observation packet,
with the authored contract, moment ID, source path/line, absolute sampled frames,
measurements and pass/fail/unknown status. Reported sampled frame pairs are
inclusive endpoints; authored intervals remain half-open. Missing or duplicate
captures, missing anchors or whole absent actors remain UNKNOWN. Unasserted
actors/intervals have no numeric verdict. Overall performance/artistic and paint
qualification stays UNKNOWN even if every declared numeric check passes.

The observation key includes the performance analyzer modules' file digests, so
changing measurement code produces a new packet identity for the same movie.

## Reproduce through production

The tracked builder uses `996-fixture-agent-observation.md` as its base and
explicitly authors the new motion and contracts in
`packages/episode-materializer/tests/support/coordinated-performance-fixture.ts`.
The output is ordinary moments YAML. Supply a **two-second PCM WAVE saying
“Right here.”**, with intended emphasis around 0.9–1.133 seconds. This is an
authored recording/timing contract; the builder does not align arbitrary audio.

```sh
npx tsx packages/episode-materializer/scripts/coordinated-performance-fixture.ts /path/to/right-here.wav "$SA_MEDIA_ROOT"
npx dt episode-render --episode=993-fixture-coordinated-performance --ratio=1x1 --experimental-articulated
npx dt episode-observe --episode=993-fixture-coordinated-performance --receipt=<exact-run>/receipt.json --json
```

The builder refuses existing audio/source destinations. The local generated
source embeds the recording for the existing speech transport and is gitignored;
media remains in the vault. Its source hash and materialized IR are bound in the
render receipt. Tests use explicitly silent PCM and do not claim audible speech.
The recorded proof uses macOS Samantha saying “Right here.” at 150 words/minute,
with 500 ms lead-in and padding to 2 seconds at 24 kHz mono PCM. No voice provider
or alignment service is called for this bound recording.

## Review and limitations

The first measured study failed the plant→gesture boundary: 0 px position jump,
but 7.458 px/s first-difference change at frames 118–121 against a 1 px/s bound.
The repair adds a 200 ms gesture lead-in, preserving the tolerance. Travel also
settles for half a second before planting; the gesture settles at wing angle 0.4
and tip angle 0.2 rather than resetting before the carry moment.

The production proof and raw before-failure log are retained at
`$SA_MEDIA_ROOT/recon/coordinated-performance-20260921/`. See `REVIEW.md` there
for exact run/packet identity, decoded evidence and measurements. The movie
contains eight seconds of performance plus the normal four-second outro.

Focused tests compile and materialize the study, sample the admitted playback,
and check source-contract preservation. Injected captured-state changes prove
that support drift, wrong direction, a mistimed apex, a boundary jump and a
velocity discontinuity fail. Missing/duplicate samples and a missing whole actor
stay unknown. A flat gesture, bad source references and invalid intervals cannot
be promoted to a pass. These are labelled mutations of state, not altered movies
or claims of painted defect detection.

Decoded frames show a raised wing gesture and the retained next-moment pose.
The cutout has crude overlaid mouth shapes, fixed eyes, stylized rectangular wing
segments and a background frame labelled 9×16 even on this square delivery.
The nominal head-ray check does not establish eye contact. Walking contacts,
moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
listening/intelligibility, dynamic asset closure, painted support and natural
acting remain unqualified. Rig-anchored captions are still a separate contract;
legacy bubbles have not been restored.

## Production findings — inline

```json
[
  {
    "entity": "articulated:travel-01/performer",
    "frames": 60,
    "rootDistancePixels": 160,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 172.71258403755834,
        "peakSpeedPixelsPerSecond": 208.80613017821315
      },
      "right-sole": {
        "distancePixels": 180.92384255969125,
        "peakSpeedPixelsPerSecond": 189.73665961010437
      },
      "head-origin": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      },
      "head-forward": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      },
      "gesture-tip": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      }
    },
    "status": "unknown",
    "contracts": [],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:plant-turn-02/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 15.999790285993694,
        "peakSpeedPixelsPerSecond": 53.20241976888867
      },
      "gesture-tip": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 0,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 0,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            30,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 90,
        "toleranceDegrees": 1,
        "frames": [
          90,
          119
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "travel-01",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          58,
          59,
          60,
          61
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:gesture-03/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "gesture-tip": {
        "distancePixels": 140.78174214250046,
        "peakSpeedPixelsPerSecond": 204.78213534147443
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "gesture-03",
        "sourceLine": 3199,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 120,
        "maximumDistancePixels": 0,
        "worstFrame": 120,
        "tolerancePixels": 0.5,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "gesture-03",
        "sourceLine": 3199,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 120,
        "maximumDistancePixels": 0,
        "worstFrame": 120,
        "tolerancePixels": 0.5,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "gesture-03",
        "sourceLine": 3199,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            0,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 120,
        "toleranceDegrees": 1,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "emphasize-here",
        "kind": "gesture-stress",
        "momentId": "gesture-03",
        "sourceLine": 3199,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "emphasize-here",
          "actorRef": "performer",
          "kind": "gesture-stress",
          "frames": [
            0,
            60
          ],
          "anchorRef": "gesture-tip",
          "axis": [
            0,
            -1
          ],
          "stressFrames": [
            27,
            34
          ],
          "maxOffsetFrames": 2,
          "minExcursionPixels": 50,
          "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate"
        },
        "status": "pass",
        "apexFrames": [
          150
        ],
        "excursionPixels": 74.0494466630949,
        "maximumOffsetFrames": 0,
        "stressFrames": [
          147,
          154
        ],
        "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate",
        "scope": "Declared stress window; not measured acoustic or perceived stress",
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "gesture-03",
        "sourceLine": 3199,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "plant-turn-02",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          118,
          119,
          120,
          121
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:carry-04/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "gesture-tip": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "carry-04",
        "sourceLine": 4904,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 180,
        "maximumDistancePixels": 0,
        "worstFrame": 180,
        "tolerancePixels": 0.5,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "carry-04",
        "sourceLine": 4904,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 180,
        "maximumDistancePixels": 0,
        "worstFrame": 180,
        "tolerancePixels": 0.5,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "carry-04",
        "sourceLine": 4904,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            0,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 180,
        "toleranceDegrees": 1,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "carry-04",
        "sourceLine": 4904,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "gesture-03",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          178,
          179,
          180,
          181
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  }
]
```

## Eight labelled mutation scenarios — inline

```json
{
  "scope": "In-memory mutations of captured state or copied declared target; original movie/trace unchanged. Authored rest-pose change is additionally covered by the integration test.",
  "sourceRun": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921030921",
  "report": [
    {
      "kind": "stance",
      "frame": 75,
      "anchor": "left-sole",
      "delta": [
        8,
        0
      ],
      "findings": [
        {
          "id": "plant-left-sole",
          "kind": "stance",
          "momentId": "plant-turn-02",
          "sourceLine": 1641,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "plant-left-sole",
            "actorRef": "performer",
            "kind": "stance",
            "frames": [
              0,
              60
            ],
            "anchorRef": "left-sole",
            "support": "first-frame",
            "maxDistancePixels": 0.5
          },
          "status": "fail",
          "mode": "drift",
          "referencePoint": [
            470,
            784
          ],
          "referenceFrame": 60,
          "maximumDistancePixels": 8,
          "worstFrame": 75,
          "tolerancePixels": 0.5,
          "frames": [
            60,
            119
          ]
        }
      ]
    },
    {
      "kind": "gaze",
      "frame": 95,
      "anchor": "head-forward",
      "delta": [
        0,
        100
      ],
      "findings": [
        {
          "id": "attend-mark",
          "kind": "gaze",
          "momentId": "plant-turn-02",
          "sourceLine": 1641,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "attend-mark",
            "actorRef": "performer",
            "kind": "gaze",
            "frames": [
              30,
              60
            ],
            "originAnchorRef": "head-origin",
            "directionAnchorRef": "head-forward",
            "target": [
              930,
              370
            ],
            "maxAngleDegrees": 1
          },
          "status": "fail",
          "maximumAngleDegrees": 58.319119929890704,
          "worstFrame": 95,
          "toleranceDegrees": 1,
          "frames": [
            90,
            119
          ]
        }
      ]
    },
    {
      "kind": "gesture-stress",
      "frame": 125,
      "anchor": "gesture-tip",
      "delta": [
        0,
        -500
      ],
      "findings": [
        {
          "id": "emphasize-here",
          "kind": "gesture-stress",
          "momentId": "gesture-03",
          "sourceLine": 3199,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "emphasize-here",
            "actorRef": "performer",
            "kind": "gesture-stress",
            "frames": [
              0,
              60
            ],
            "anchorRef": "gesture-tip",
            "axis": [
              0,
              -1
            ],
            "stressFrames": [
              27,
              34
            ],
            "maxOffsetFrames": 2,
            "minExcursionPixels": 50,
            "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate"
          },
          "status": "fail",
          "apexFrames": [
            125
          ],
          "excursionPixels": 500,
          "maximumOffsetFrames": 22,
          "stressFrames": [
            147,
            154
          ],
          "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate",
          "scope": "Declared stress window; not measured acoustic or perceived stress",
          "frames": [
            120,
            179
          ]
        }
      ]
    },
    {
      "kind": "carry",
      "frame": 180,
      "anchor": "gesture-tip",
      "delta": [
        20,
        0
      ],
      "findings": [
        {
          "id": "carry-pose",
          "kind": "carry",
          "momentId": "carry-04",
          "sourceLine": 4904,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "carry-pose",
            "actorRef": "performer",
            "kind": "carry",
            "fromMoment": "gesture-03",
            "fromActor": "performer",
            "anchorRefs": [
              "left-sole",
              "right-sole",
              "head-forward",
              "gesture-tip"
            ],
            "maxJumpPixels": 0.5,
            "maxVelocityDeltaPixelsPerSecond": 1
          },
          "status": "fail",
          "frames": [
            178,
            179,
            180,
            181
          ],
          "measurements": [
            {
              "anchor": "left-sole",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "right-sole",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "head-forward",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "gesture-tip",
              "jumpPixels": 20,
              "velocityDeltaPixelsPerSecond": 600
            }
          ],
          "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
        }
      ]
    },
    {
      "kind": "carry",
      "frame": 181,
      "anchor": "gesture-tip",
      "delta": [
        2,
        0
      ],
      "findings": [
        {
          "id": "carry-pose",
          "kind": "carry",
          "momentId": "carry-04",
          "sourceLine": 4904,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "carry-pose",
            "actorRef": "performer",
            "kind": "carry",
            "fromMoment": "gesture-03",
            "fromActor": "performer",
            "anchorRefs": [
              "left-sole",
              "right-sole",
              "head-forward",
              "gesture-tip"
            ],
            "maxJumpPixels": 0.5,
            "maxVelocityDeltaPixelsPerSecond": 1
          },
          "status": "fail",
          "frames": [
            178,
            179,
            180,
            181
          ],
          "measurements": [
            {
              "anchor": "left-sole",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "right-sole",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "head-forward",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 0
            },
            {
              "anchor": "gesture-tip",
              "jumpPixels": 0,
              "velocityDeltaPixelsPerSecond": 60
            }
          ],
          "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
        }
      ]
    },
    {
      "case": "Constant 5px shift of copied captured sole positions",
      "drift": {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          475,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 0,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      },
      "placement": {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": [
            470,
            784
          ],
          "maxDistancePixels": 0.5
        },
        "status": "fail",
        "mode": "placement",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": null,
        "maximumDistancePixels": 5,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      }
    },
    {
      "case": "Cumulative 0.1px/frame slide of copied captured sole positions",
      "finding": {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1641,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "fail",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 5.899999999999977,
        "worstFrame": 119,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      }
    },
    {
      "case": "Move declared mark only; captured head unchanged",
      "findings": [
        {
          "id": "attend-mark",
          "kind": "gaze",
          "momentId": "plant-turn-02",
          "sourceLine": 1641,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "attend-mark",
            "actorRef": "performer",
            "kind": "gaze",
            "frames": [
              30,
              60
            ],
            "originAnchorRef": "head-origin",
            "directionAnchorRef": "head-forward",
            "target": [
              930,
              450
            ],
            "maxAngleDegrees": 1
          },
          "status": "fail",
          "maximumAngleDegrees": 11.752977837267192,
          "worstFrame": 90,
          "toleranceDegrees": 1,
          "frames": [
            90,
            119
          ]
        },
        {
          "id": "attend-mark",
          "kind": "gaze",
          "momentId": "gesture-03",
          "sourceLine": 3199,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "attend-mark",
            "actorRef": "performer",
            "kind": "gaze",
            "frames": [
              0,
              60
            ],
            "originAnchorRef": "head-origin",
            "directionAnchorRef": "head-forward",
            "target": [
              930,
              450
            ],
            "maxAngleDegrees": 1
          },
          "status": "fail",
          "maximumAngleDegrees": 11.752977837267192,
          "worstFrame": 120,
          "toleranceDegrees": 1,
          "frames": [
            120,
            179
          ]
        },
        {
          "id": "attend-mark",
          "kind": "gaze",
          "momentId": "carry-04",
          "sourceLine": 4904,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/993-fixture-coordinated-performance.md",
          "contract": {
            "id": "attend-mark",
            "actorRef": "performer",
            "kind": "gaze",
            "frames": [
              0,
              60
            ],
            "originAnchorRef": "head-origin",
            "directionAnchorRef": "head-forward",
            "target": [
              930,
              450
            ],
            "maxAngleDegrees": 1
          },
          "status": "fail",
          "maximumAngleDegrees": 11.752977837267192,
          "worstFrame": 180,
          "toleranceDegrees": 1,
          "frames": [
            180,
            239
          ]
        }
      ]
    }
  ]
}
```

## Decoded-frame comparison — inline

```json
{
  "beforePacket": "e1158d97ae3dab3bfc9f4e5d267a5f96f4b63b2465f323f270f40d15538d43eb",
  "afterPacket": "773ebe8c551b17ff62f4599ce4b3fb9c64ae29ed59853e9c885eb8145d302cbb",
  "frames": 360,
  "differingFrames": [],
  "hashListDigest": "sha256:aed5775ccd1e29f23c86644b5cd0fc8887909bef7ff1186e67d5655e8c11f7a7",
  "scope": "Byte-identical decoded full-resolution frame hashes across revised render; numeric source contracts changed, movie paint unchanged"
}
```

## Studio browser record — inline

```json
{
  "episode": "993-fixture-coordinated-performance",
  "link": "#evidence=zero-employee/20260921030921/773ebe8c551b17ff62f4599ce4b3fb9c64ae29ed59853e9c885eb8145d302cbb/150",
  "loadMs": [
    2241.35025,
    873.5809589999999,
    863.1435839999995
  ],
  "frameMs": [
    56.15537499999937,
    51.937582999999904,
    50.33324999999968,
    59.345375000000786,
    47.31133299999965
  ],
  "tabMs": [
    104.94362499999988,
    78.53233399999954,
    75.04112499999974,
    74.84287500000028,
    78.36924999999974
  ],
  "packetRequestsDuringFrameAndTabChanges": 0,
  "pageErrors": [],
  "compactWidth": 332,
  "pageOverflow": 0,
  "machine": {
    "platform": "darwin",
    "release": "25.6.0",
    "arch": "arm64",
    "cpu": "Apple M4 Pro",
    "logicalCpus": 12,
    "memoryBytes": 68719476736,
    "node": "v24.19.0",
    "chromium": "151.0.7922.34"
  },
  "percentiles": {
    "loadMs": {
      "n": 3,
      "p50": 873.5809589999999,
      "p95": 2241.35025
    },
    "frameMs": {
      "n": 5,
      "p50": 51.937582999999904,
      "p95": 59.345375000000786
    },
    "tabMs": {
      "n": 5,
      "p50": 78.36924999999974,
      "p95": 104.94362499999988
    }
  },
  "environment": "local Vite development, three document loads (first then warm), five frame/tab samples; not a production latency SLO"
}
```

## Hosted check snapshot at 2026-09-21T02:17:28.002039+00:00

```json
{
  "headRefOid": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "isDraft": true,
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T02:17:26Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/45/1"
    }
  ],
  "url": "https://github.com/rodriveracom/ducktyper/pull/168"
}
```

## Revision-only patch addressing the verdict

````diff
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index bcb3b5b8..0451c9df 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -20,10 +20,10 @@ The observer reads the renderer's captured anchors; it does not rerun a resolver
 
 | Kind             | Authored intent                                                                                                     | Measured result                                                                                                                                                                                                                                                     |
 | ---------------- | ------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
-| `stance`         | `frames`, `anchorRef`, fixed `support: [x,y]`, `maxDistancePixels`                                                  | Greatest Euclidean distance from the declared fixed support point and its frame. Unasserted travel is not foot slide.                                                                                                                                               |
+| `stance`         | `frames`, `anchorRef`, `support: "first-frame"` or fixed `support: [x,y]`, `maxDistancePixels`                      | First-frame mode measures drift from the first captured sample of the interval; explicit-point mode measures placement. Results name the mode, reference point/frame and greatest distance. Unasserted travel is not foot slide.                                    |
 | `gaze`           | `frames`, `originAnchorRef`, `directionAnchorRef`, fixed `target`, `maxAngleDegrees`                                | Greatest angle between the anchor-defined ray and the target ray. A collapsed ray/target is UNKNOWN. This is nominal head direction, not painted eye attention.                                                                                                     |
 | `gesture-stress` | Search `frames`, `anchorRef`, nonzero `axis`, `stressFrames`, `maxOffsetFrames`, `minExcursionPixels`, `provenance` | Normalize the axis, project the anchor, find maximum and excursion. Every tied maximum (within 1e-6 px) must fit the stress window plus tolerance. Flat gestures fail minimum excursion. The window is an authored uncertainty range, not detected acoustic stress. |
-| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and one-sided first differences from two frames on each side. These sampled bounds do not prove analytic C0/C1.                                                                                                             |
+| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and backward differences on the outgoing side versus forward differences on the incoming side (two frames each). These sampled bounds do not prove analytic C0/C1.                                                          |
 | `cut`            | Adjacent `fromMoment`, nonempty `reason`                                                                            | NOT-APPLICABLE for continuity; never a continuity pass.                                                                                                                                                                                                             |
 
 For example, a two-second moment at 30 fps may declare:
@@ -35,10 +35,24 @@ performance:
     actorRef: performer
     frames: [0, 60]
     anchorRef: left-sole
-    support: [470, 784]
+    support: first-frame
     maxDistancePixels: 0.5
 ```
 
+A half-open stress window `[27,34)` in a moment starting at absolute frame 120
+has inclusive apex frames 147–153; an apex at 154 incurs a one-frame offset before
+`maxOffsetFrames` is applied. Carry's outgoing backward and incoming forward
+estimators may have different bias under easing; neither is an analytic derivative.
+
+The study uses first-frame drift for all six stance contracts (two feet in each
+of three planted moments). A uniform rest-pose translation therefore leaves drift
+unchanged but fails an explicit placement contract. Its independently authored
+scene mark is `[930,370]`, not a projection of the head ray: the existing head pose
+misses it by approximately 0.149° under the unchanged 1° tolerance. No scene object
+currently owns this mark; it is a delivery-space authored point, not a claim of
+object tracking. Moving the declared mark without changing the captured head
+fails the regression. Static planted feet can correctly retain zero measured drift.
+
 Results live at `performance[].contracts[]` in the existing observation packet,
 with the authored contract, moment ID, source path/line, absolute sampled frames,
 measurements and pass/fail/unknown status. Reported sampled frame pairs are
diff --git a/packages/episode-ir/src/articulated-performance.ts b/packages/episode-ir/src/articulated-performance.ts
index 2cef0c55..dd886d5b 100644
--- a/packages/episode-ir/src/articulated-performance.ts
+++ b/packages/episode-ir/src/articulated-performance.ts
@@ -18,7 +18,7 @@ export const PerformanceContractSchema = z.discriminatedUnion("kind", [
       kind: z.literal("stance"),
       frames: interval,
       anchorRef: id,
-      support: point,
+      support: z.union([point, z.literal("first-frame")]),
       maxDistancePixels: positive,
     })
     .strict(),
diff --git a/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts b/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
index e45966a4..2e4e9c06 100644
--- a/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
+++ b/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
@@ -81,17 +81,14 @@ function contractsFor(
 ): PerformanceContract[] {
   const performance: PerformanceContract[] = [];
   if (index > 0)
-    for (const [anchorRef, x] of [
-      ["left-sole", 470],
-      ["right-sole", 610],
-    ] as const)
+    for (const anchorRef of ["left-sole", "right-sole"] as const)
       performance.push({
         id: `plant-${anchorRef}`,
         kind: "stance",
         actorRef: actorRef,
         frames: [0, 60],
         anchorRef,
-        support: [x, 784],
+        support: "first-frame",
         maxDistancePixels: 0.5,
       });
   if (index > 0)
@@ -102,7 +99,8 @@ function contractsFor(
       frames: [index === 1 ? 30 : 0, 60],
       originAnchorRef: headOrigin,
       directionAnchorRef: headForward,
-      target: [932.026631, 368.532268],
+      // Authored scene mark; deliberately independent of the rig/head ray.
+      target: [930, 370],
       maxAngleDegrees: 1,
     });
   if (index === 2)
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index 50b44f3f..bb6f1e7a 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -34,12 +34,17 @@ function intervalSamples(records, moment, fps, c) {
   });
 }
 function stance(samples, c) {
+  const relative = c.support === "first-frame";
+  const support = relative ? point(samples[0].actor, c.anchorRef) : c.support;
   const errors = samples.map((s) =>
-    distance(point(s.actor, c.anchorRef), c.support),
+    distance(point(s.actor, c.anchorRef), support),
   );
   const maximum = Math.max(...errors);
   return {
     status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+    mode: relative ? "drift" : "placement",
+    referencePoint: [...support],
+    referenceFrame: relative ? samples[0].frame : null,
     maximumDistancePixels: maximum,
     worstFrame: samples[errors.indexOf(maximum)].frame,
     tolerancePixels: c.maxDistancePixels,
@@ -148,7 +153,7 @@ function boundary(records, episode, moment, fps, c) {
     frames,
     measurements,
     scope:
-      "Adjacent displayed positions and one-sided first differences; not analytic C0/C1",
+      "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1",
   };
 }
 export function assessPerformanceContracts(
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
index 7ba302cd..50e69dcc 100644
--- a/packages/render-cli/src/performance-contracts.test.mjs
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -75,7 +75,7 @@ it("preserves source contracts through compile/materialize and passes the author
   ).toBe(true);
 });
 it.each([
-  ["stance", 60, "left-sole", [8, 0]],
+  ["stance", 75, "left-sole", [8, 0]],
   ["gaze", 95, "head-forward", [0, 100]],
   ["gesture-stress", 125, "gesture-tip", [0, -500]],
   ["carry", 180, "gesture-tip", [20, 0]],
@@ -172,3 +172,120 @@ it("detects a velocity discontinuity even when boundary positions match", () =>
   expect(tip.jumpPixels).toBe(0);
   expect(tip.velocityDeltaPixelsPerSecond).toBeCloseTo(60);
 });
+
+const plant = (results) =>
+  results.find(
+    (c) => c.momentId === "plant-turn-02" && c.id === "plant-left-sole",
+  );
+it("distinguishes first-frame slide from fixed-point placement after an authored rest-pose shift", async () => {
+  const shifted = structuredClone(episode);
+  const m = shifted.moments[1];
+  m.articulated.production.actors[0].rig.bones.find(
+    (b) => b.parent === null,
+  ).bind.translation[0] += 2.5;
+  CompiledEpisodeSchema.parse(shifted);
+  const player = await createArticulatedPlayback(m.articulated, m, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const changed = records.map((r) =>
+    r.entity === "articulated:plant-turn-02"
+      ? { ...r, data: { resolved: player.sample(r.frame).resolvedFrame } }
+      : r,
+  );
+  expect(plant(assess(changed))).toMatchObject({
+    status: "pass",
+    mode: "drift",
+    maximumDistancePixels: 0,
+    referenceFrame: 60,
+    referencePoint: [475, 784],
+  });
+  const e = structuredClone(episode);
+  e.moments[1].articulated.performance.find(
+    (c) => c.id === "plant-left-sole",
+  ).support = [470, 784];
+  CompiledEpisodeSchema.parse(e);
+  expect(plant(assess(changed, e))).toMatchObject({
+    status: "fail",
+    mode: "placement",
+    maximumDistancePixels: 5,
+    referenceFrame: null,
+    referencePoint: [470, 784],
+  });
+  expect(plant(assess(records, e))).toMatchObject({
+    status: "pass",
+    mode: "placement",
+    maximumDistancePixels: 0,
+  });
+});
+it("measures cumulative slide from the first sample rather than resetting the support each frame", () => {
+  const changed = structuredClone(records);
+  for (const r of changed.filter(
+    (r) => r.entity === "articulated:plant-turn-02",
+  ))
+    r.data.resolved.actors[0].anchors["left-sole"][0] += (r.frame - 60) * 0.1;
+  const result = plant(assess(changed));
+  expect(result).toMatchObject({
+    status: "fail",
+    mode: "drift",
+    referenceFrame: 60,
+    worstFrame: 119,
+  });
+  expect(result.maximumDistancePixels).toBeCloseTo(5.9);
+});
+it.each([60, 75])(
+  "does not substitute a later reference or omit missing stance frame %i",
+  (frame) => {
+    expect(plant(assess(records.filter((r) => r.frame !== frame))).status).toBe(
+      "unknown",
+    );
+  },
+);
+it("uses the declared interval's first sample, not the moment's first sample", () => {
+  const e = structuredClone(episode);
+  e.moments[1].articulated.performance.find(
+    (c) => c.id === "plant-left-sole",
+  ).frames = [15, 30];
+  expect(plant(assess(records, e))).toMatchObject({
+    status: "pass",
+    mode: "drift",
+    referenceFrame: 75,
+  });
+});
+it("measures nonzero gaze error against an independent mark and responds when that mark moves", () => {
+  const result = assess().filter((c) => c.kind === "gaze");
+  expect(result).toHaveLength(3);
+  for (const c of result) {
+    expect(c.contract.target).toEqual([930, 370]);
+    expect(c.maximumAngleDegrees).toBeGreaterThan(0.1);
+    expect(c.maximumAngleDegrees).toBeLessThan(0.2);
+    expect(c.status).toBe("pass");
+  }
+  const e = structuredClone(episode);
+  for (const m of e.moments)
+    for (const c of m.articulated.performance)
+      if (c.kind === "gaze") c.target = [930, 450];
+  CompiledEpisodeSchema.parse(e);
+  expect(
+    assess(records, e)
+      .filter((c) => c.kind === "gaze")
+      .every((c) => c.status === "fail"),
+  ).toBe(true);
+});
+it.each([
+  [153, 0],
+  [154, 1],
+])(
+  "charges the half-open stress-window edge correctly at apex frame %i",
+  (frame, offset) => {
+    const changed = structuredClone(records);
+    changed.find((r) => r.frame === frame).data.resolved.actors[0].anchors[
+      "gesture-tip"
+    ][1] -= 500;
+    const result = assess(changed).find((c) => c.kind === "gesture-stress");
+    expect(result.apexFrames).toEqual([frame]);
+    expect(result.maximumOffsetFrames).toBe(offset);
+  },
+);

````

## Complete PR patch for independent review

````diff
diff --git a/.gitignore b/.gitignore
index 75d8141a..69fe96ce 100644
--- a/.gitignore
+++ b/.gitignore
@@ -242,3 +242,8 @@ packages/image/assets/fonts
 /.episode-cache/995-fixture-articulated-speech.*.json
 /.episode-cache/fixture-articulated-speech.audio-report.json
 /packages/assets/public/episodes/995-fixture-articulated-speech.*.json
+# Local coordinated study embeds operator-supplied PCM; reproducible builder is tracked.
+/content/episodes/993-fixture-coordinated-performance.md
+/.episode-cache/993-fixture-coordinated-performance.*.json
+/packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
+/.episode-cache/fixture-coordinated-performance.audio-report.json
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
new file mode 100644
index 00000000..0451c9df
--- /dev/null
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -0,0 +1,118 @@
+# Coordinated performance study
+
+This slice of org #721 adds measurable authored intentions to the existing
+experimental articulated episode path. A four-moment cutout scene travels,
+plants, turns toward a declared mark, says “Right here.” with a raised gesture,
+and carries its settled pose into the next moment. It remains a study, not an
+accepted natural performance or production character rig.
+
+## Contract
+
+Optional `articulated.performance` travels unchanged from moments YAML into IR.
+The compiler and direct IR admission reject duplicate contract IDs, unknown
+actors/anchors, out-of-range intervals, invalid numbers and nonadjacent carry/cut
+predecessors. Gesture stress requires the same actor's bound speech.
+
+All intervals are **moment-local integer frames, start-inclusive/end-exclusive**
+on the already admitted delivery clock. Points and tolerances are in delivery
+pixels. These contracts neither retime animation nor add constraints to the rig.
+The observer reads the renderer's captured anchors; it does not rerun a resolver.
+
+| Kind             | Authored intent                                                                                                     | Measured result                                                                                                                                                                                                                                                     |
+| ---------------- | ------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
+| `stance`         | `frames`, `anchorRef`, `support: "first-frame"` or fixed `support: [x,y]`, `maxDistancePixels`                      | First-frame mode measures drift from the first captured sample of the interval; explicit-point mode measures placement. Results name the mode, reference point/frame and greatest distance. Unasserted travel is not foot slide.                                    |
+| `gaze`           | `frames`, `originAnchorRef`, `directionAnchorRef`, fixed `target`, `maxAngleDegrees`                                | Greatest angle between the anchor-defined ray and the target ray. A collapsed ray/target is UNKNOWN. This is nominal head direction, not painted eye attention.                                                                                                     |
+| `gesture-stress` | Search `frames`, `anchorRef`, nonzero `axis`, `stressFrames`, `maxOffsetFrames`, `minExcursionPixels`, `provenance` | Normalize the axis, project the anchor, find maximum and excursion. Every tied maximum (within 1e-6 px) must fit the stress window plus tolerance. Flat gestures fail minimum excursion. The window is an authored uncertainty range, not detected acoustic stress. |
+| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and backward differences on the outgoing side versus forward differences on the incoming side (two frames each). These sampled bounds do not prove analytic C0/C1.                                                          |
+| `cut`            | Adjacent `fromMoment`, nonempty `reason`                                                                            | NOT-APPLICABLE for continuity; never a continuity pass.                                                                                                                                                                                                             |
+
+For example, a two-second moment at 30 fps may declare:
+
+```yaml
+performance:
+  - id: planted-left
+    kind: stance
+    actorRef: performer
+    frames: [0, 60]
+    anchorRef: left-sole
+    support: first-frame
+    maxDistancePixels: 0.5
+```
+
+A half-open stress window `[27,34)` in a moment starting at absolute frame 120
+has inclusive apex frames 147–153; an apex at 154 incurs a one-frame offset before
+`maxOffsetFrames` is applied. Carry's outgoing backward and incoming forward
+estimators may have different bias under easing; neither is an analytic derivative.
+
+The study uses first-frame drift for all six stance contracts (two feet in each
+of three planted moments). A uniform rest-pose translation therefore leaves drift
+unchanged but fails an explicit placement contract. Its independently authored
+scene mark is `[930,370]`, not a projection of the head ray: the existing head pose
+misses it by approximately 0.149° under the unchanged 1° tolerance. No scene object
+currently owns this mark; it is a delivery-space authored point, not a claim of
+object tracking. Moving the declared mark without changing the captured head
+fails the regression. Static planted feet can correctly retain zero measured drift.
+
+Results live at `performance[].contracts[]` in the existing observation packet,
+with the authored contract, moment ID, source path/line, absolute sampled frames,
+measurements and pass/fail/unknown status. Reported sampled frame pairs are
+inclusive endpoints; authored intervals remain half-open. Missing or duplicate
+captures, missing anchors or whole absent actors remain UNKNOWN. Unasserted
+actors/intervals have no numeric verdict. Overall performance/artistic and paint
+qualification stays UNKNOWN even if every declared numeric check passes.
+
+The observation key includes the performance analyzer modules' file digests, so
+changing measurement code produces a new packet identity for the same movie.
+
+## Reproduce through production
+
+The tracked builder uses `996-fixture-agent-observation.md` as its base and
+explicitly authors the new motion and contracts in
+`packages/episode-materializer/tests/support/coordinated-performance-fixture.ts`.
+The output is ordinary moments YAML. Supply a **two-second PCM WAVE saying
+“Right here.”**, with intended emphasis around 0.9–1.133 seconds. This is an
+authored recording/timing contract; the builder does not align arbitrary audio.
+
+```sh
+npx tsx packages/episode-materializer/scripts/coordinated-performance-fixture.ts /path/to/right-here.wav "$SA_MEDIA_ROOT"
+npx dt episode-render --episode=993-fixture-coordinated-performance --ratio=1x1 --experimental-articulated
+npx dt episode-observe --episode=993-fixture-coordinated-performance --receipt=<exact-run>/receipt.json --json
+```
+
+The builder refuses existing audio/source destinations. The local generated
+source embeds the recording for the existing speech transport and is gitignored;
+media remains in the vault. Its source hash and materialized IR are bound in the
+render receipt. Tests use explicitly silent PCM and do not claim audible speech.
+The recorded proof uses macOS Samantha saying “Right here.” at 150 words/minute,
+with 500 ms lead-in and padding to 2 seconds at 24 kHz mono PCM. No voice provider
+or alignment service is called for this bound recording.
+
+## Review and limitations
+
+The first measured study failed the plant→gesture boundary: 0 px position jump,
+but 7.458 px/s first-difference change at frames 118–121 against a 1 px/s bound.
+The repair adds a 200 ms gesture lead-in, preserving the tolerance. Travel also
+settles for half a second before planting; the gesture settles at wing angle 0.4
+and tip angle 0.2 rather than resetting before the carry moment.
+
+The production proof and raw before-failure log are retained at
+`$SA_MEDIA_ROOT/recon/coordinated-performance-20260921/`. See `REVIEW.md` there
+for exact run/packet identity, decoded evidence and measurements. The movie
+contains eight seconds of performance plus the normal four-second outro.
+
+Focused tests compile and materialize the study, sample the admitted playback,
+and check source-contract preservation. Injected captured-state changes prove
+that support drift, wrong direction, a mistimed apex, a boundary jump and a
+velocity discontinuity fail. Missing/duplicate samples and a missing whole actor
+stay unknown. A flat gesture, bad source references and invalid intervals cannot
+be promoted to a pass. These are labelled mutations of state, not altered movies
+or claims of painted defect detection.
+
+Decoded frames show a raised wing gesture and the retained next-moment pose.
+The cutout has crude overlaid mouth shapes, fixed eyes, stylized rectangular wing
+segments and a background frame labelled 9×16 even on this square delivery.
+The nominal head-ray check does not establish eye contact. Walking contacts,
+moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
+listening/intelligibility, dynamic asset closure, painted support and natural
+acting remain unqualified. Rig-anchored captions are still a separate contract;
+legacy bubbles have not been restored.
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index 728c3e61..e32e88cf 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -66,9 +66,11 @@ and the state recorded during the render. It verifies served artifact digests.
 The reference is the org IR bible draft v4 §§14.4–14.5 and painted-bounds design
 §5.2 (2026-08-30). Numeric constraints, paint evidence and perception are distinct.
 Current rigging assertions include pointing, kinematic/registered contact and
-crop checks. They do **not** expose the bible's temporal-relation/stress or
-cross-moment C0/C1 assertion variants. World matrices cannot manufacture that
-missing authored contract.
+crop checks. Optional episode-level performance contracts now add discrete-frame
+stance, gaze, authored-stress timing and carry/cut measurements; see
+[Coordinated performance study](COORDINATED_PERFORMANCE.md). They do not establish
+the bible's continuous-time C0/C1 or perceived-stress qualification. World matrices
+cannot manufacture missing intent or paint evidence.
 
 `996-fixture-agent-observation` exercises four articulated moments through the
 ordinary compile/materialize/movie/cover path: travel with root/foot tracks,
@@ -128,8 +130,8 @@ still bind it in the receipt. Review that run in Studio's Evidence tab. The fixe
 exposures are a transport test, not alignment inferred from the supplied recording.
 
 Remaining qualification work under #721: complete dynamic resource identity,
-actual load attestation, authored stance
-and stress/continuity contracts, injected overlap/missing-asset/audio fixtures,
+actual load attestation, moving-support/continuous-time and acoustic-stress
+qualification, injected overlap/missing-asset/audio fixtures,
 production-vs-preview pixel gates, settled-preview receipts and representative
 latency budgets. Nothing here promotes UNKNOWN qualification.
 
@@ -316,3 +318,9 @@ association is not provenance between lab paint and movie pixels, synchronized
 playback, listening evidence, or acting qualification. See
 [Studio Labs](STUDIO_LABS.md#episode--related-comparison--episode) for the browser
 gate, measured timings and persistence boundaries.
+
+Optional authored stance, gaze, gesture/stress and carry/cut contracts now appear
+as source-linked numeric findings under `performance[].contracts`. See
+[Coordinated performance study](COORDINATED_PERFORMANCE.md) for the discrete-frame
+contract, reproduction and injected-violation evidence. Unasserted semantics and
+overall natural-acting/paint qualification remain UNKNOWN.
diff --git a/docs/IR_SPEC.md b/docs/IR_SPEC.md
index fa29b7ce..a79555a4 100644
--- a/docs/IR_SPEC.md
+++ b/docs/IR_SPEC.md
@@ -1106,4 +1106,11 @@ Remaining open:
 
 ---
 
-*End of IR_SPEC.md draft v3.*
\ No newline at end of file
+*End of IR_SPEC.md draft v3.*
+
+## Experimental articulated performance contracts
+
+Optional `articulated.performance` carries source-authored discrete-frame stance,
+gaze, gesture/stress and carry/cut intentions. See
+[Coordinated performance](COORDINATED_PERFORMANCE.md) for the schema, units,
+admission and observation semantics. Numeric results do not qualify natural acting.
diff --git a/docs/MOMENT_FORMAT_SPEC.md b/docs/MOMENT_FORMAT_SPEC.md
index 6eea2cae..5a245c55 100644
--- a/docs/MOMENT_FORMAT_SPEC.md
+++ b/docs/MOMENT_FORMAT_SPEC.md
@@ -1350,4 +1350,11 @@ The eight v1 questions are resolved in v2. The four v2 small questions are still
 
 ---
 
-*End of MOMENT_FORMAT_SPEC.md draft v3.*
\ No newline at end of file
+*End of MOMENT_FORMAT_SPEC.md draft v3.*
+
+## Experimental articulated performance contracts
+
+Optional `articulated.performance` carries source-authored discrete-frame stance,
+gaze, gesture/stress and carry/cut intentions. See
+[Coordinated performance](COORDINATED_PERFORMANCE.md) for the schema, units,
+admission and observation semantics. Numeric results do not qualify natural acting.
diff --git a/packages/episode-ir/src/articulated-performance.ts b/packages/episode-ir/src/articulated-performance.ts
new file mode 100644
index 00000000..dd886d5b
--- /dev/null
+++ b/packages/episode-ir/src/articulated-performance.ts
@@ -0,0 +1,119 @@
+import { z } from "zod";
+import type { AuthoredProduction } from "@sa/rigging";
+
+const id = z
+  .string()
+  .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
+  .max(160);
+const positive = z.number().finite().nonnegative();
+const point = z.tuple([z.number().finite(), z.number().finite()]);
+const frame = z.number().int().nonnegative().max(Number.MAX_SAFE_INTEGER);
+const interval = z.tuple([frame, frame]).refine(([a, b]) => b > a);
+const common = { id, actorRef: id };
+/** Explicit delivery-space, discrete-frame tests. Never artistic qualification. */
+export const PerformanceContractSchema = z.discriminatedUnion("kind", [
+  z
+    .object({
+      ...common,
+      kind: z.literal("stance"),
+      frames: interval,
+      anchorRef: id,
+      support: z.union([point, z.literal("first-frame")]),
+      maxDistancePixels: positive,
+    })
+    .strict(),
+  z
+    .object({
+      ...common,
+      kind: z.literal("gaze"),
+      frames: interval,
+      originAnchorRef: id,
+      directionAnchorRef: id,
+      target: point,
+      maxAngleDegrees: positive.max(180),
+    })
+    .strict(),
+  z
+    .object({
+      ...common,
+      kind: z.literal("gesture-stress"),
+      frames: interval,
+      anchorRef: id,
+      axis: point.refine(([x, y]) => Math.hypot(x, y) > 0),
+      stressFrames: interval,
+      maxOffsetFrames: frame,
+      minExcursionPixels: positive.positive(),
+      provenance: z.string().trim().min(1),
+    })
+    .strict(),
+  z
+    .object({
+      ...common,
+      kind: z.literal("carry"),
+      fromMoment: id,
+      fromActor: id,
+      anchorRefs: z.array(id).min(1),
+      maxJumpPixels: positive,
+      maxVelocityDeltaPixelsPerSecond: positive,
+    })
+    .strict(),
+  z
+    .object({
+      ...common,
+      kind: z.literal("cut"),
+      fromMoment: id,
+      reason: z.string().trim().min(1),
+    })
+    .strict(),
+]);
+export const PerformanceContractsSchema = z
+  .array(PerformanceContractSchema)
+  .max(128);
+export type PerformanceContract = z.infer<typeof PerformanceContractSchema>;
+
+export function admitPerformanceContracts(
+  contracts: PerformanceContract[] | undefined,
+  production: AuthoredProduction,
+  frameCount: number,
+  speechActor?: string,
+): void {
+  const seen = new Set<string>();
+  for (const contract of contracts ?? []) {
+    const actor = production.actors.find((a) => a.id === contract.actorRef);
+    const fail = (condition: unknown, message: string) => {
+      if (!condition)
+        throw new Error(
+          `ARTICULATED_PERFORMANCE_INVALID: ${contract.id}: ${message}`,
+        );
+    };
+    fail(!seen.has(contract.id), "duplicate contract id");
+    seen.add(contract.id);
+    fail(actor, "actor missing");
+    const anchors = new Set(actor?.rig.anchors.map((a) => a.id));
+    const refs =
+      "anchorRef" in contract
+        ? [contract.anchorRef]
+        : contract.kind === "gaze"
+          ? [contract.originAnchorRef, contract.directionAnchorRef]
+          : contract.kind === "carry"
+            ? contract.anchorRefs
+            : [];
+    fail(
+      refs.every((ref) => anchors.has(ref)),
+      "anchor missing",
+    );
+    if ("frames" in contract)
+      fail(contract.frames[1] <= frameCount, "interval outside moment");
+    if (contract.kind === "gesture-stress") {
+      fail(
+        speechActor === contract.actorRef,
+        "stress requires bound speech for actor",
+      );
+      fail(
+        contract.stressFrames[0] >= contract.frames[0] &&
+          contract.stressFrames[1] <= contract.frames[1],
+        "stress outside search interval",
+      );
+    }
+  }
+}
diff --git a/packages/episode-ir/src/articulated.ts b/packages/episode-ir/src/articulated.ts
index c770cb94..7e3d0929 100644
--- a/packages/episode-ir/src/articulated.ts
+++ b/packages/episode-ir/src/articulated.ts
@@ -26,6 +26,11 @@ import {
 
 import { verifyArticulatedAudioDuration } from "./articulated-audio";
 
+import {
+  PerformanceContractsSchema,
+  admitPerformanceContracts,
+} from "./articulated-performance";
+
 const inlineImage =
   /^data:image\/(png|jpeg|webp);base64,([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/;
 
@@ -38,6 +43,7 @@ export const MomentArticulatedSchema = z
     castOwnership: z.literal("whole-moment"),
     production: AuthoredProductionSchema,
     speech: ArticulatedSpeechSchema.optional(),
+    performance: PerformanceContractsSchema.optional(),
     rasterAssets: z
       .array(
         z
@@ -77,6 +83,38 @@ function requireValue(condition: unknown, code: string): asserts condition {
   if (!condition) throw new Error(code);
 }
 
+type PerformanceMoment = ArticulatedMomentTiming & {
+  id: string;
+  articulated?: unknown;
+};
+function admitPerformancePredecessors(
+  authored: MomentArticulated,
+  moment: PerformanceMoment,
+  moments: readonly PerformanceMoment[],
+) {
+  for (const contract of authored.performance ?? []) {
+    if (contract.kind !== "carry" && contract.kind !== "cut") continue;
+    const previous = moments.find((m) => m.id === contract.fromMoment);
+    requireValue(
+      previous && previous.endMs === moment.startMs,
+      `ARTICULATED_PERFORMANCE_PREDECESSOR_INVALID: ${moment.id}/${contract.id}`,
+    );
+    if (contract.kind === "carry") {
+      const prior = MomentArticulatedSchema.parse(previous.articulated);
+      const actor = prior.production.actors.find(
+        (a) => a.id === contract.fromActor,
+      );
+      requireValue(
+        actor &&
+          contract.anchorRefs.every((id) =>
+            actor.rig.anchors.some((a) => a.id === id),
+          ),
+        `ARTICULATED_PERFORMANCE_PREDECESSOR_ANCHOR_INVALID: ${moment.id}/${contract.id}`,
+      );
+    }
+  }
+}
+
 /** Global coverage checks for every entry point that can select an episode moment. */
 export function admitArticulatedEpisodeTimeline(episode: {
   meta: { totalDurationMs: number };
@@ -88,9 +126,8 @@ export function admitArticulatedEpisodeTimeline(episode: {
 }): void {
   for (const moment of episode.moments) {
     if (moment.articulated === undefined) continue;
-    const authored = z
-      .object({ speech: ArticulatedSpeechSchema.optional() })
-      .parse(moment.articulated);
+    const authored = MomentArticulatedSchema.parse(moment.articulated);
+    admitPerformancePredecessors(authored, moment, episode.moments);
     if (authored.speech)
       verifyArticulatedSpeechTimeline(
         authored.speech,
@@ -171,6 +208,12 @@ export function admitArticulatedMoment(
     firstFrame.den === 1n && frameCount.den === 1n,
     "ARTICULATED_FRAME_GRID_MISMATCH",
   );
+  admitPerformanceContracts(
+    moment.performance,
+    moment.production,
+    Number(frameCount.num),
+    moment.speech?.actorRef,
+  );
   requireValue(
     firstFrame.num + frameCount.num <= BigInt(Number.MAX_SAFE_INTEGER),
     "ARTICULATED_FRAME_RANGE_INVALID",
diff --git a/packages/episode-ir/src/index.ts b/packages/episode-ir/src/index.ts
index 8c0f237a..22dfaf82 100644
--- a/packages/episode-ir/src/index.ts
+++ b/packages/episode-ir/src/index.ts
@@ -14,3 +14,5 @@ export * from "./composition";
 export * from "./articulated";
 export * from "./articulated-speech";
 export * from "./articulated-scene";
+
+export * from "./articulated-performance";
diff --git a/packages/episode-materializer/scripts/coordinated-performance-fixture.ts b/packages/episode-materializer/scripts/coordinated-performance-fixture.ts
new file mode 100644
index 00000000..3c5c1cfd
--- /dev/null
+++ b/packages/episode-materializer/scripts/coordinated-performance-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { coordinatedSource } from "../tests/support/coordinated-performance-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/coordinated-performance-fixture.ts <two-second PCM WAVE saying Right here.> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = coordinatedSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/993-fixture-coordinated-performance/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/993-fixture-coordinated-performance.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts b/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
new file mode 100644
index 00000000..2e4e9c06
--- /dev/null
+++ b/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
@@ -0,0 +1,144 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated, PerformanceContract } from "@sa/episode-ir";
+import { speakingSource } from "./articulated-speech-fixture";
+
+/** Reproducible authored study. Supply a two-second PCM recording saying “Right here.” */
+export function coordinatedSource(source: string, wav: Buffer) {
+  source = speakingSource(source, wav, "Right here.");
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as Array<{
+    id: string;
+    articulated: MomentArticulated;
+  }>;
+  for (const [index, moment] of moments.entries()) {
+    const actor = moment.articulated.production.actors[0];
+    actor.rig.anchors.push(
+      { id: headOrigin, bone: "head", point: [0, 0] },
+      { id: headForward, bone: "head", point: [40, 0] },
+      { id: gestureTip, bone: "wing-tip", point: [0, 0] },
+    );
+    animate(actor, index);
+    moment.articulated.performance = contractsFor(
+      actor.id,
+      index,
+      moments[index - 1]?.id,
+    );
+  }
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "996"', 'id: "993"')
+    .replace(
+      "slug: fixture-agent-observation",
+      "slug: fixture-coordinated-performance",
+    )
+    .replaceAll(
+      "996-fixture-agent-observation/",
+      "993-fixture-coordinated-performance/",
+    )
+    .replace(
+      "Agent observation articulated transport audit",
+      "Coordinated travel, attention and spoken gesture study",
+    )
+    .replace(
+      "Speech and natural performance remain unqualified.",
+      "Numeric authored contracts are measurable; natural acting remains unqualified.",
+    );
+}
+
+type Actor = MomentArticulated["production"]["actors"][number];
+const headOrigin = "head-origin",
+  headForward = "head-forward",
+  gestureTip = "gesture-tip";
+function animate(actor: Actor, index: number) {
+  const tracks = actor.performances[0].tracks;
+  if (index === 0) animateTravel(tracks);
+  const gestureTracks = tracks.filter((track) =>
+    ["wave", "tip"].includes(track.id),
+  );
+  if (index >= 2)
+    for (const track of gestureTracks) {
+      const carry = track.id === "wave" ? 0.4 : 0.2;
+      track.keys.forEach((k, i) => {
+        k.value = [index === 3 ? carry : [0, 0.3, 1, carry, carry][i]];
+      });
+    }
+  if (index === 2)
+    for (const track of gestureTracks) {
+      track.keys.splice(1, 0, {
+        id: "gesture-lead-in",
+        tick: 9600,
+        value: [0],
+      });
+    }
+}
+function contractsFor(
+  actorRef: string,
+  index: number,
+  predecessor: string,
+): PerformanceContract[] {
+  const performance: PerformanceContract[] = [];
+  if (index > 0)
+    for (const anchorRef of ["left-sole", "right-sole"] as const)
+      performance.push({
+        id: `plant-${anchorRef}`,
+        kind: "stance",
+        actorRef: actorRef,
+        frames: [0, 60],
+        anchorRef,
+        support: "first-frame",
+        maxDistancePixels: 0.5,
+      });
+  if (index > 0)
+    performance.push({
+      id: "attend-mark",
+      kind: "gaze",
+      actorRef: actorRef,
+      frames: [index === 1 ? 30 : 0, 60],
+      originAnchorRef: headOrigin,
+      directionAnchorRef: headForward,
+      // Authored scene mark; deliberately independent of the rig/head ray.
+      target: [930, 370],
+      maxAngleDegrees: 1,
+    });
+  if (index === 2)
+    performance.push({
+      id: "emphasize-here",
+      kind: "gesture-stress",
+      actorRef: actorRef,
+      frames: [0, 60],
+      anchorRef: gestureTip,
+      axis: [0, -1],
+      stressFrames: [27, 34],
+      maxOffsetFrames: 2,
+      minExcursionPixels: 50,
+      provenance:
+        "Authored emphasis window for Here at 0.9–1.133 s; not an acoustic stress estimate",
+    });
+  if (index > 0)
+    performance.push({
+      id: "carry-pose",
+      kind: "carry",
+      actorRef: actorRef,
+      fromActor: actorRef,
+      fromMoment: predecessor,
+      anchorRefs: ["left-sole", "right-sole", headForward, gestureTip],
+      maxJumpPixels: 0.5,
+      maxVelocityDeltaPixelsPerSecond: 1,
+    });
+  return performance;
+}
+
+function animateTravel(tracks: Actor["performances"][number]["tracks"]) {
+  // Arrive before the boundary; the final half-second is a planted rest.
+  for (const track of tracks) {
+    if (track.id === "travel-root")
+      track.keys.forEach((k, i) => {
+        k.value = [[-80, -55, -25, 0, 0][i], 0];
+      });
+    if (track.id.startsWith("travel-") && track.id !== "travel-root")
+      track.keys.at(-2)!.value = [0, 0];
+  }
+}
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index d40e2fd8..c2f1851e 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -29,6 +29,15 @@ export interface ObservationPacket {
   performance: {
     entity: string;
     rootDistancePixels: number | null;
+    contracts?: {
+      id: string;
+      kind: string;
+      momentId: string;
+      sourcePath: string | null;
+      sourceLine: number | null;
+      status: "pass" | "fail" | "unknown" | "not-applicable";
+      [key: string]: unknown;
+    }[];
     status: string;
   }[];
   candidates: { frame: number; kind: string; status: string }[];
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index f2e072f0..a91eccff 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -169,7 +169,18 @@ async function buildObservation({
     intelligibility: "not-run",
     masking: "unknown",
   };
-  const analyzerDigest = fileDigest(fileURLToPath(import.meta.url));
+  const analyzerDigest = digest(
+    JSON.stringify(
+      [
+        "episode-observe.mjs",
+        "performance-observation.mjs",
+        "performance-contracts.mjs",
+      ].map((name) => [
+        name,
+        fileDigest(fileURLToPath(new URL(name, import.meta.url))),
+      ]),
+    ),
+  );
   const referenceDigest = referenceReceiptPath
     ? readRenderReceipt(referenceReceiptPath, { episode }).output.digest
     : null;
@@ -391,8 +402,8 @@ async function buildObservation({
       artisticQuality: "not-run",
       performanceQualification: "UNKNOWN",
       missingChecks: [
-        "contact continuity",
-        "speech-stress alignment",
+        "continuous-time and painted contact continuity",
+        "acoustic and perceived speech-stress alignment",
         "painted bounds",
         "audio stem attribution",
       ],
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
new file mode 100644
index 00000000..bb6f1e7a
--- /dev/null
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -0,0 +1,202 @@
+/** Assess authored intentions using captured delivery anchors, never a second resolver. */
+const distance = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);
+const point = (actor, id) => {
+  const p = actor?.anchors?.[id];
+  if (!p || p.length !== 2 || !p.every(Number.isFinite))
+    throw new Error(`Missing anchor ${id}`);
+  return p;
+};
+function sample(records, moment, actor, frame) {
+  const matches = records.filter(
+    (r) => r.entity === `articulated:${moment}` && r.frame === frame,
+  );
+  if (matches.length !== 1)
+    throw new Error(`Missing or duplicate capture at frame ${frame}`);
+  const actors = matches[0].data.resolved.actors.filter((a) => a.id === actor);
+  if (actors.length !== 1)
+    throw new Error(`Missing or duplicate actor at frame ${frame}`);
+  return actors[0];
+}
+function localFrames(moment, fps) {
+  const first = (moment.startMs * fps) / 1000;
+  const count = (moment.durationMs * fps) / 1000;
+  if (!Number.isSafeInteger(first) || !Number.isSafeInteger(count) || count < 1)
+    throw new Error("Moment is not on the discrete frame grid");
+  return { first, count };
+}
+function intervalSamples(records, moment, fps, c) {
+  const { first, count } = localFrames(moment, fps);
+  if (c.frames[0] < 0 || c.frames[1] > count)
+    throw new Error("Interval outside moment");
+  return Array.from({ length: c.frames[1] - c.frames[0] }, (_, i) => {
+    const frame = first + c.frames[0] + i;
+    return { frame, actor: sample(records, moment.id, c.actorRef, frame) };
+  });
+}
+function stance(samples, c) {
+  const relative = c.support === "first-frame";
+  const support = relative ? point(samples[0].actor, c.anchorRef) : c.support;
+  const errors = samples.map((s) =>
+    distance(point(s.actor, c.anchorRef), support),
+  );
+  const maximum = Math.max(...errors);
+  return {
+    status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+    mode: relative ? "drift" : "placement",
+    referencePoint: [...support],
+    referenceFrame: relative ? samples[0].frame : null,
+    maximumDistancePixels: maximum,
+    worstFrame: samples[errors.indexOf(maximum)].frame,
+    tolerancePixels: c.maxDistancePixels,
+  };
+}
+function gaze(samples, c) {
+  const errors = samples.map((s) => {
+    const a = point(s.actor, c.originAnchorRef),
+      b = point(s.actor, c.directionAnchorRef);
+    const u = [b[0] - a[0], b[1] - a[1]],
+      v = [c.target[0] - a[0], c.target[1] - a[1]];
+    const length = Math.hypot(...u) * Math.hypot(...v);
+    if (length < 1e-9) throw new Error("Undefined gaze direction or target");
+    return (
+      (Math.acos(
+        Math.max(-1, Math.min(1, (u[0] * v[0] + u[1] * v[1]) / length)),
+      ) *
+        180) /
+      Math.PI
+    );
+  });
+  const maximum = Math.max(...errors);
+  return {
+    status: maximum <= c.maxAngleDegrees ? "pass" : "fail",
+    maximumAngleDegrees: maximum,
+    worstFrame: samples[errors.indexOf(maximum)].frame,
+    toleranceDegrees: c.maxAngleDegrees,
+  };
+}
+function gesture(samples, c, first, speech) {
+  if (speech?.actorRef !== c.actorRef)
+    throw new Error("No bound speech for stress declaration");
+  const length = Math.hypot(...c.axis);
+  const values = samples.map((s) => {
+    const p = point(s.actor, c.anchorRef);
+    return (p[0] * c.axis[0] + p[1] * c.axis[1]) / length;
+  });
+  const maximum = Math.max(...values),
+    excursion = maximum - Math.min(...values);
+  // A plateau has an interval of maxima. Every maximum must meet the declared timing.
+  const apexFrames = samples
+    .filter((_, i) => maximum - values[i] <= 1e-6)
+    .map((s) => s.frame);
+  const offsets = apexFrames.map((f) =>
+    Math.max(
+      first + c.stressFrames[0] - f,
+      f - (first + c.stressFrames[1] - 1),
+      0,
+    ),
+  );
+  const offset = Math.max(...offsets);
+  return {
+    status:
+      excursion >= c.minExcursionPixels && offset <= c.maxOffsetFrames
+        ? "pass"
+        : "fail",
+    apexFrames,
+    excursionPixels: excursion,
+    maximumOffsetFrames: offset,
+    stressFrames: c.stressFrames.map((f) => first + f),
+    provenance: c.provenance,
+    scope: "Declared stress window; not measured acoustic or perceived stress",
+  };
+}
+function boundary(records, episode, moment, fps, c) {
+  const previous = episode.moments.find((m) => m.id === c.fromMoment);
+  if (!previous || previous.endMs !== moment.startMs)
+    throw new Error("Predecessor missing or not adjacent");
+  if (c.kind === "cut") return { status: "not-applicable", reason: c.reason };
+  const a = localFrames(previous, fps),
+    b = localFrames(moment, fps);
+  if (a.count < 2 || b.count < 2)
+    throw new Error("Boundary needs two captured frames on each side");
+  const frames = [
+    a.first + a.count - 2,
+    a.first + a.count - 1,
+    b.first,
+    b.first + 1,
+  ];
+  const actors = frames.map((f, i) =>
+    sample(
+      records,
+      i < 2 ? previous.id : moment.id,
+      i < 2 ? c.fromActor : c.actorRef,
+      f,
+    ),
+  );
+  const measurements = c.anchorRefs.map((id) => {
+    const p = actors.map((actor) => point(actor, id));
+    const jumpPixels = distance(p[1], p[2]);
+    const velocityDeltaPixelsPerSecond =
+      Math.hypot(
+        p[3][0] - p[2][0] - (p[1][0] - p[0][0]),
+        p[3][1] - p[2][1] - (p[1][1] - p[0][1]),
+      ) * fps;
+    return { anchor: id, jumpPixels, velocityDeltaPixelsPerSecond };
+  });
+  return {
+    status: measurements.every(
+      (m) =>
+        m.jumpPixels <= c.maxJumpPixels &&
+        m.velocityDeltaPixelsPerSecond <= c.maxVelocityDeltaPixelsPerSecond,
+    )
+      ? "pass"
+      : "fail",
+    frames,
+    measurements,
+    scope:
+      "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1",
+  };
+}
+export function assessPerformanceContracts(
+  records,
+  fps,
+  episode,
+  moment,
+  actorId,
+) {
+  const contracts =
+    moment?.articulated?.performance?.filter((c) => c.actorRef === actorId) ??
+    [];
+  return contracts.map((c) => {
+    const context = {
+      id: c.id,
+      kind: c.kind,
+      momentId: moment.id,
+      sourceLine: moment.sourceLine ?? null,
+      sourcePath: episode.meta?.sourcePath ?? null,
+      contract: c,
+    };
+    try {
+      let result;
+      if (c.kind === "carry" || c.kind === "cut")
+        result = boundary(records, episode, moment, fps, c);
+      else {
+        const samples = intervalSamples(records, moment, fps, c);
+        if (!samples.length) throw new Error("No captured interval");
+        if (c.kind === "stance") result = stance(samples, c);
+        else if (c.kind === "gaze") result = gaze(samples, c);
+        else if (c.kind === "gesture-stress")
+          result = gesture(
+            samples,
+            c,
+            localFrames(moment, fps).first,
+            moment.articulated.speech,
+          );
+        else throw new Error("Unknown contract kind");
+        result.frames = [samples[0].frame, samples.at(-1).frame];
+      }
+      return { ...context, ...result };
+    } catch (error) {
+      return { ...context, status: "unknown", reason: error.message };
+    }
+  });
+}
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
new file mode 100644
index 00000000..50e69dcc
--- /dev/null
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -0,0 +1,291 @@
+import { afterAll, beforeAll, expect, it, vi } from "vitest";
+import { readFile, writeFile, mkdtemp, rm, mkdir } from "node:fs/promises";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { compile } from "@sa/episode-compiler";
+import {
+  CompiledEpisodeSchema,
+  createArticulatedPlayback,
+} from "@sa/episode-ir";
+import { materialize } from "@sa/episode-materializer";
+import { coordinatedSource } from "../../episode-materializer/tests/support/coordinated-performance-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "coordinated-study-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "993-fixture-coordinated-performance.md");
+  await writeFile(filePath, coordinatedSource(source, silentWave()));
+  const result = await compile({ filePath, now: "2026-09-21T00:00:00Z" });
+  expect(result.diagnostics.filter((d) => d.level === "error")).toEqual([]);
+  const compiled = CompiledEpisodeSchema.parse(result.episode);
+  const speech = compiled.moments[2].articulated.speech;
+  const file = path.join(root, speech.audioFile);
+  await mkdir(path.dirname(file), { recursive: true });
+  await writeFile(file, silentWave());
+  vi.stubEnv("SA_MEDIA_ROOT", root);
+  episode = CompiledEpisodeSchema.parse(
+    (await materialize(compiled, { skipMusicBed: true })).episode,
+  );
+  expect(episode.moments.map((m) => m.articulated.performance)).toEqual(
+    compiled.moments.map((m) => m.articulated.performance),
+  );
+  records = [];
+  for (const m of episode.moments) {
+    const player = await createArticulatedPlayback(m.articulated, m, {
+      width: 1080,
+      height: 1080,
+      fps: 30,
+      experimentalArticulated: true,
+    });
+    for (
+      let frame = (m.startMs * 30) / 1000;
+      frame < (m.endMs * 30) / 1000;
+      frame++
+    )
+      records.push({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      });
+  }
+}, 30000);
+afterAll(async () => {
+  vi.unstubAllEnvs();
+  if (root) await rm(root, { recursive: true, force: true });
+});
+const assess = (r = records, e = episode) =>
+  measurePerformance(r, 30, e).flatMap((m) => m.contracts);
+it("preserves source contracts through compile/materialize and passes the authored discrete study", () => {
+  const result = assess();
+  expect(result).toHaveLength(13);
+  expect(result.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(result.every((c) => c.sourceLine > 0 && c.sourcePath)).toBe(true);
+  expect(
+    measurePerformance(records, 30, episode).every(
+      (m) => m.status === "unknown",
+    ),
+  ).toBe(true);
+});
+it.each([
+  ["stance", 75, "left-sole", [8, 0]],
+  ["gaze", 95, "head-forward", [0, 100]],
+  ["gesture-stress", 125, "gesture-tip", [0, -500]],
+  ["carry", 180, "gesture-tip", [20, 0]],
+])(
+  "detects injected %s failure in captured state",
+  (kind, frame, anchor, delta) => {
+    const changed = structuredClone(records);
+    const p = changed.find((r) => r.frame === frame).data.resolved.actors[0]
+      .anchors[anchor];
+    p[0] += delta[0];
+    p[1] += delta[1];
+    expect(
+      assess(changed).some((c) => c.kind === kind && c.status === "fail"),
+    ).toBe(true);
+  },
+);
+it("does not certify missing, duplicate or degenerate captures", () => {
+  for (const changed of [
+    records.filter((r) => r.frame !== 95),
+    [...records, records[95]],
+  ])
+    expect(
+      assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
+    ).toBe(true);
+  const changed = structuredClone(records);
+  const a = changed[95].data.resolved.actors[0];
+  a.anchors["head-forward"] = a.anchors["head-origin"];
+  expect(
+    assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
+  ).toBe(true);
+});
+it("refuses a flat gesture even when a plateau overlaps the stress window", () => {
+  const changed = structuredClone(records);
+  for (const r of changed.filter((r) => r.entity === "articulated:gesture-03"))
+    r.data.resolved.actors[0].anchors["gesture-tip"] = [10, 10];
+  expect(assess(changed).find((c) => c.kind === "gesture-stress").status).toBe(
+    "fail",
+  );
+});
+it("declared cuts do not pass continuity and absent contracts stay unassessed", () => {
+  const e = structuredClone(episode);
+  e.moments[3].articulated.performance = [
+    {
+      id: "intentional-cut",
+      actorRef: "performer",
+      kind: "cut",
+      fromMoment: "gesture-03",
+      reason: "Editorial cut",
+    },
+  ];
+  expect(
+    assess(records, e).find((c) => c.id === "intentional-cut").status,
+  ).toBe("not-applicable");
+  for (const m of e.moments) delete m.articulated.performance;
+  expect(assess(records, e)).toEqual([]);
+});
+it.each(["anchor", "interval", "speech", "predecessor", "duplicate"])(
+  "rejects invalid authored %s contracts",
+  (kind) => {
+    const e = structuredClone(episode);
+    const m = e.moments[2],
+      c = m.articulated.performance;
+    if (kind === "anchor") c[0].anchorRef = "missing";
+    if (kind === "interval") c[0].frames = [0, 61];
+    if (kind === "speech") delete m.articulated.speech;
+    if (kind === "predecessor") c.at(-1).fromMoment = "travel-01";
+    if (kind === "duplicate") c.push(c[0]);
+    expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+  },
+);
+
+it("reports missing whole actors instead of silently dropping their contracts", () => {
+  const result = assess(
+    records.filter((r) => r.entity !== "articulated:gesture-03"),
+  );
+  expect(result.filter((c) => c.momentId === "gesture-03")).toHaveLength(5);
+  expect(
+    result
+      .filter((c) => c.momentId === "gesture-03")
+      .every((c) => c.status === "unknown"),
+  ).toBe(true);
+});
+
+it("detects a velocity discontinuity even when boundary positions match", () => {
+  const changed = structuredClone(records);
+  changed.find((r) => r.frame === 181).data.resolved.actors[0].anchors[
+    "gesture-tip"
+  ][0] += 2;
+  const result = assess(changed).find(
+    (c) => c.kind === "carry" && c.momentId === "carry-04",
+  );
+  expect(result.status).toBe("fail");
+  const tip = result.measurements.find((m) => m.anchor === "gesture-tip");
+  expect(tip.jumpPixels).toBe(0);
+  expect(tip.velocityDeltaPixelsPerSecond).toBeCloseTo(60);
+});
+
+const plant = (results) =>
+  results.find(
+    (c) => c.momentId === "plant-turn-02" && c.id === "plant-left-sole",
+  );
+it("distinguishes first-frame slide from fixed-point placement after an authored rest-pose shift", async () => {
+  const shifted = structuredClone(episode);
+  const m = shifted.moments[1];
+  m.articulated.production.actors[0].rig.bones.find(
+    (b) => b.parent === null,
+  ).bind.translation[0] += 2.5;
+  CompiledEpisodeSchema.parse(shifted);
+  const player = await createArticulatedPlayback(m.articulated, m, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const changed = records.map((r) =>
+    r.entity === "articulated:plant-turn-02"
+      ? { ...r, data: { resolved: player.sample(r.frame).resolvedFrame } }
+      : r,
+  );
+  expect(plant(assess(changed))).toMatchObject({
+    status: "pass",
+    mode: "drift",
+    maximumDistancePixels: 0,
+    referenceFrame: 60,
+    referencePoint: [475, 784],
+  });
+  const e = structuredClone(episode);
+  e.moments[1].articulated.performance.find(
+    (c) => c.id === "plant-left-sole",
+  ).support = [470, 784];
+  CompiledEpisodeSchema.parse(e);
+  expect(plant(assess(changed, e))).toMatchObject({
+    status: "fail",
+    mode: "placement",
+    maximumDistancePixels: 5,
+    referenceFrame: null,
+    referencePoint: [470, 784],
+  });
+  expect(plant(assess(records, e))).toMatchObject({
+    status: "pass",
+    mode: "placement",
+    maximumDistancePixels: 0,
+  });
+});
+it("measures cumulative slide from the first sample rather than resetting the support each frame", () => {
+  const changed = structuredClone(records);
+  for (const r of changed.filter(
+    (r) => r.entity === "articulated:plant-turn-02",
+  ))
+    r.data.resolved.actors[0].anchors["left-sole"][0] += (r.frame - 60) * 0.1;
+  const result = plant(assess(changed));
+  expect(result).toMatchObject({
+    status: "fail",
+    mode: "drift",
+    referenceFrame: 60,
+    worstFrame: 119,
+  });
+  expect(result.maximumDistancePixels).toBeCloseTo(5.9);
+});
+it.each([60, 75])(
+  "does not substitute a later reference or omit missing stance frame %i",
+  (frame) => {
+    expect(plant(assess(records.filter((r) => r.frame !== frame))).status).toBe(
+      "unknown",
+    );
+  },
+);
+it("uses the declared interval's first sample, not the moment's first sample", () => {
+  const e = structuredClone(episode);
+  e.moments[1].articulated.performance.find(
+    (c) => c.id === "plant-left-sole",
+  ).frames = [15, 30];
+  expect(plant(assess(records, e))).toMatchObject({
+    status: "pass",
+    mode: "drift",
+    referenceFrame: 75,
+  });
+});
+it("measures nonzero gaze error against an independent mark and responds when that mark moves", () => {
+  const result = assess().filter((c) => c.kind === "gaze");
+  expect(result).toHaveLength(3);
+  for (const c of result) {
+    expect(c.contract.target).toEqual([930, 370]);
+    expect(c.maximumAngleDegrees).toBeGreaterThan(0.1);
+    expect(c.maximumAngleDegrees).toBeLessThan(0.2);
+    expect(c.status).toBe("pass");
+  }
+  const e = structuredClone(episode);
+  for (const m of e.moments)
+    for (const c of m.articulated.performance)
+      if (c.kind === "gaze") c.target = [930, 450];
+  CompiledEpisodeSchema.parse(e);
+  expect(
+    assess(records, e)
+      .filter((c) => c.kind === "gaze")
+      .every((c) => c.status === "fail"),
+  ).toBe(true);
+});
+it.each([
+  [153, 0],
+  [154, 1],
+])(
+  "charges the half-open stress-window edge correctly at apex frame %i",
+  (frame, offset) => {
+    const changed = structuredClone(records);
+    changed.find((r) => r.frame === frame).data.resolved.actors[0].anchors[
+      "gesture-tip"
+    ][1] -= 500;
+    const result = assess(changed).find((c) => c.kind === "gesture-stress");
+    expect(result.apexFrames).toEqual([frame]);
+    expect(result.maximumOffsetFrames).toBe(offset);
+  },
+);
diff --git a/packages/render-cli/src/performance-observation.mjs b/packages/render-cli/src/performance-observation.mjs
index ce4e0a2e..4e328d04 100644
--- a/packages/render-cli/src/performance-observation.mjs
+++ b/packages/render-cli/src/performance-observation.mjs
@@ -1,3 +1,4 @@
+import { assessPerformanceContracts } from "./performance-contracts.mjs";
 /** Measurements from render-emitted geometry only. No rig resolver is invoked here. */
 export function measurePerformance(records, fps, episode) {
   const groups = new Map();
@@ -9,6 +10,11 @@ export function measurePerformance(records, fps, episode) {
       groups.get(key).push({ frame: record.frame, actor });
     }
   }
+  for (const moment of episode.moments)
+    for (const actor of moment.articulated?.production.actors ?? []) {
+      const key = `articulated:${moment.id}/${actor.id}`;
+      if (!groups.has(key)) groups.set(key, []);
+    }
   return [...groups].map(([entity, samples]) => {
     samples.sort((a, b) => a.frame - b.frame);
     const anchors = {};
@@ -16,12 +22,12 @@ export function measurePerformance(records, fps, episode) {
       "articulated:".length,
       entity.lastIndexOf("/"),
     );
-    const actorId = samples[0].actor.id;
+    const actorId = entity.slice(entity.lastIndexOf("/") + 1);
     const rootBone = episode.moments
       .find((moment) => moment.id === momentId)
       ?.articulated?.production.actors.find((actor) => actor.id === actorId)
       ?.rig.bones.find((bone) => bone.parent === null)?.id;
-    let rootDistance = rootBone ? 0 : null;
+    let rootDistance = rootBone && samples.length ? 0 : null;
     for (let i = 1; i < samples.length; i++) {
       const before = samples[i - 1],
         after = samples[i];
@@ -54,13 +60,20 @@ export function measurePerformance(records, fps, episode) {
       rootDistancePixels: rootDistance,
       anchorTravel: anchors,
       status: "unknown",
+      contracts: assessPerformanceContracts(
+        records,
+        fps,
+        episode,
+        episode.moments.find((m) => m.id === momentId),
+        actorId,
+      ),
       scope:
         "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
-      missingContracts: [
-        "declared stance intervals and support reference",
-        "gaze target and tolerances",
-        "speech stress uncertainty",
-        "cross-moment C0/C1 quantity and derivative method",
+      unqualified: [
+        "unasserted intervals and anchors",
+        "painted gaze and perceived attention",
+        "acoustic stress and natural acting",
+        "continuous-time C0/C1 and painted support",
       ],
     };
   });

````
