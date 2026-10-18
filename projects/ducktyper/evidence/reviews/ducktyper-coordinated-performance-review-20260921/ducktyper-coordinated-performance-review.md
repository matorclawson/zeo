# Ducktyper PR #168 — flat review packet for issue #721

Published for the elders at the operator's request. This is a single readable Markdown file: full implementation patch, contract, captured-state results, injected failures, reproduction, validation and limitations are included below. No encoded media or archive transfer is required.

- Scope: optional discrete-frame stance, nominal gaze, declared gesture/stress and carry/cut contracts, plus a voiced coordinated study through the ordinary pipeline.
- Code: [PR #168](https://github.com/rodriveracom/ducktyper/pull/168), exact head `b3a6f7bf99781f3c9a66ef65e5adba945a36ccee`, base `66a81b894a796d28aab45489941876c0719dcdbb`.
- Request: independent review of the contracts, admission, measurement semantics, evidence limits and implementation. No claim of natural-acting acceptance and no request to close #721.
- Local full verification, pre-push checks, 15 new tests and the real Studio browser journey passed. Hosted check state below is a separate live snapshot; the PR remains draft.

# Coordinated-performance review — 2026-09-21

The ordinary episode pipeline produced a 1080×1080, 30 fps movie with eight seconds of authored performance and the normal four-second outro. All 13 declared numeric contracts passed on the captured production trace. Natural acting, paint and listening acceptance remain UNKNOWN.

## Evidence identity and custody

The media itself is retained in the operator's vault, not attached to this Markdown file. Remote reviewers can assess the implementation, declarations and measurements below, but cannot independently judge pixels or listening from these numbers. No visual/listening acceptance is requested on that basis.

| Artifact | Identity |
| --- | --- |
| Implementation | `b3a6f7bf99781f3c9a66ef65e5adba945a36ccee` |
| Render directory | `20260921023409` |
| Render run ID | `e236b0ae-e324-4130-9d97-697164e9b7dd` |
| Movie | `sha256:820c7b7c879395ef6f6ea7102bcbd822865c660f2120ae13afcb0325bced1d1a` |
| Source | `sha256:b9da18a3683c884e5007d68ddec5785b9160d2241c62742d8f39cd788bc3a30d` |
| Materialized IR | `sha256:a7f41b09ca93fe17bd55e794b23f28453e6feef890bc23c4e6cb7341fd6b137c` |
| Trace | `sha256:dc544cc1bb5641877e0f95e31c6ee011149f7d6c04a8e1dda67744fc06c556ca` |
| Worktree | `sha256:08b0517e31e3893affffb32e51c51eed6c0b92dcf91fcef023491e0c20d2cd76` |
| Analyzer | `sha256:780e186c207fb6f9c1885f10da8fea27081fd6092ba0f6eec554f9854c236a6d` |
| Packet | `e1158d97ae3dab3bfc9f4e5d267a5f96f4b63b2465f323f270f40d15538d43eb` |

The production render binds main `66a81b89` plus the recorded dirty worktree. It predates the final test-only environment-helper change and analyzer wording clarification; the final packet records the analyzer's own digest. This is not a clean-commit render attestation. Local custody: `$SA_MEDIA_ROOT/recon/coordinated-performance-20260921/` and `$SA_MEDIA_ROOT/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921023409/`.

## Findings

The initial gesture boundary had zero position jump but a 7.458 px/s sampled velocity discontinuity. A 200 ms authored lead-in removed it without changing the 1 px/s tolerance. Declared feet stayed at fixed support points (0 px drift). The head direction matched the declared target (0° numerical error). The gesture excursion was 74.049 px with its apex at frame 150, inside the half-open stress window 147,154). All three carry boundaries had zero measured anchor jump and first-difference change.

| Moment | Contract | Result | Maximum distance (px), angle (°), offset (frames), or boundary jump (px) |
| --- | --- | --- | --- |
| plant-turn-02 | plant-left-sole | pass | 0 |
| plant-turn-02 | plant-right-sole | pass | 0 |
| plant-turn-02 | attend-mark | pass | 0 |
| plant-turn-02 | carry-pose | pass | 0 |
| gesture-03 | plant-left-sole | pass | 0 |
| gesture-03 | plant-right-sole | pass | 0 |
| gesture-03 | attend-mark | pass | 0 |
| gesture-03 | emphasize-here | pass | 0 |
| gesture-03 | carry-pose | pass | 0 |
| carry-04 | plant-left-sole | pass | 0 |
| carry-04 | plant-right-sole | pass | 0 |
| carry-04 | attend-mark | pass | 0 |
| carry-04 | carry-pose | pass | 0 |

The five labelled in-memory mutations detect 8 px foot drift, wrong head direction, an early 500 px gesture excursion, a 20 px pose jump, and a 60 px/s velocity change with zero boundary jump. Unit tests additionally refuse missing/duplicate samples, missing whole actors, flat gestures, invalid source declarations, and distinguish cuts from continuity passes. These injections do not alter the movie or establish pixel-level anomaly detection.

## Visual/audio limits

Decoded frames show the lifted wing and retained pose. This remains simple cutout geometry: fixed eyes, a crude overlaid mouth, rectangular wing segments, and square output whose inherited background furniture says 9×16. Head-axis geometry is not eye tracking. Stance checks cover planted moments, not the walking contact schedule. The spoken recording was generated locally with Samantha; exposed mouth states and stress timing were authored, not acoustically aligned. No listening/intelligibility verdict is claimed.

FFmpeg measured the final mixed audio at -25.03 LUFS integrated, -5.88 dBTP input true peak. These are measurements, not a delivery-target or stem-masking pass. Moving support, continuous-time C0/C1, acoustic/perceived stress, dynamic resource closure, painted bounds, rig-anchored captions and natural acting remain open under #721.

## Reproduction and validation

See `docs/COORDINATED_PERFORMANCE.md` in the PR for the authored schema and builder/render/observe commands. `render-final.log`, `observe-final.json`, `verify.log` and the eventual `push.log` retain command evidence. Media and the recording-bearing source are local vault artifacts and are not committed.

Studio Playwright evidence journey passed against the exact final packet at frame 150: reload, Back, source navigation, missing-frame refusal, packet reuse and 390px layout. Screenshots and raw timings are in [studio/ (local custody only). Inspected frames 150 and 180 have identical decoded hashes between the first and final movies.

Implementation commit: `b3a6f7bf99781f3c9a66ef65e5adba945a36ccee`. Full `dt verify` passed; pre-push validation follows in `push.log`.

Normal pre-push checks passed and the branch was pushed successfully.

## Contract and reproduction (inline)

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
| `stance`         | `frames`, `anchorRef`, fixed `support: [x,y]`, `maxDistancePixels`                                                  | Greatest Euclidean distance from the declared fixed support point and its frame. Unasserted travel is not foot slide.                                                                                                                                               |
| `gaze`           | `frames`, `originAnchorRef`, `directionAnchorRef`, fixed `target`, `maxAngleDegrees`                                | Greatest angle between the anchor-defined ray and the target ray. A collapsed ray/target is UNKNOWN. This is nominal head direction, not painted eye attention.                                                                                                     |
| `gesture-stress` | Search `frames`, `anchorRef`, nonzero `axis`, `stressFrames`, `maxOffsetFrames`, `minExcursionPixels`, `provenance` | Normalize the axis, project the anchor, find maximum and excursion. Every tied maximum (within 1e-6 px) must fit the stress window plus tolerance. Flat gestures fail minimum excursion. The window is an authored uncertainty range, not detected acoustic stress. |
| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and one-sided first differences from two frames on each side. These sampled bounds do not prove analytic C0/C1.                                                                                                             |
| `cut`            | Adjacent `fromMoment`, nonempty `reason`                                                                            | NOT-APPLICABLE for continuity; never a continuity pass.                                                                                                                                                                                                             |

For example, a two-second moment at 30 fps may declare:

```yaml
performance:
  - id: planted-left
    kind: stance
    actorRef: performer
    frames: [0, 60]
    anchorRef: left-sole
    support: [470, 784]
    maxDistancePixels: 0.5
```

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

## Actual captured production measurements (inline)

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
          "support": [
            470,
            784
          ],
          "maxDistancePixels": 0.5
        },
        "status": "pass",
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
          "support": [
            610,
            784
          ],
          "maxDistancePixels": 0.5
        },
        "status": "pass",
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
            932.026631,
            368.532268
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0,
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
        "scope": "Adjacent displayed positions and one-sided first differences; not analytic C0/C1"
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
        "sourceLine": 3203,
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
        "status": "pass",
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
        "sourceLine": 3203,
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
          "support": [
            610,
            784
          ],
          "maxDistancePixels": 0.5
        },
        "status": "pass",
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
        "sourceLine": 3203,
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
            932.026631,
            368.532268
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0,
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
        "sourceLine": 3203,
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
        "sourceLine": 3203,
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
        "scope": "Adjacent displayed positions and one-sided first differences; not analytic C0/C1"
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
        "sourceLine": 4912,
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
        "status": "pass",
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
        "sourceLine": 4912,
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
          "support": [
            610,
            784
          ],
          "maxDistancePixels": 0.5
        },
        "status": "pass",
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
        "sourceLine": 4912,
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
            932.026631,
            368.532268
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0,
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
        "sourceLine": 4912,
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
        "scope": "Adjacent displayed positions and one-sided first differences; not analytic C0/C1"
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

## Injected defects on copies of the production trace (inline)

```json
{
  "scope": "In-memory mutations of captured state; original movie and trace unchanged; not pixel defect qualification",
  "sourceRun": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921023409",
  "report": [
    {
      "kind": "stance",
      "frame": 60,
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
            "support": [
              470,
              784
            ],
            "maxDistancePixels": 0.5
          },
          "status": "fail",
          "maximumDistancePixels": 8,
          "worstFrame": 60,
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
              932.026631,
              368.532268
            ],
            "maxAngleDegrees": 1
          },
          "status": "fail",
          "maximumAngleDegrees": 58.46834331772566,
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
          "sourceLine": 3203,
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
          "sourceLine": 4912,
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
          "scope": "Adjacent displayed positions and one-sided first differences; not analytic C0/C1"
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
          "sourceLine": 4912,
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
          "scope": "Adjacent displayed positions and one-sided first differences; not analytic C0/C1"
        }
      ]
    }
  ]
}
```

## Studio browser evidence record (inline)

```json
{
  "episode": "993-fixture-coordinated-performance",
  "link": "#evidence=zero-employee/20260921023409/e1158d97ae3dab3bfc9f4e5d267a5f96f4b63b2465f323f270f40d15538d43eb/150",
  "loadMs": [
    2226.147167,
    882.287417,
    865.0004169999993
  ],
  "frameMs": [
    58.910499999999956,
    47.62970799999948,
    46.08549999999923,
    56.84804200000053,
    47.29808400000002
  ],
  "tabMs": [
    91.95737499999996,
    84.60350000000017,
    75.22262500000033,
    69.35187500000029,
    63.75520800000049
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
      "p50": 882.287417,
      "p95": 2226.147167
    },
    "frameMs": {
      "n": 5,
      "p50": 47.62970799999948,
      "p95": 58.910499999999956
    },
    "tabMs": {
      "n": 5,
      "p50": 75.22262500000033,
      "p95": 91.95737499999996
    }
  },
  "environment": "local Vite development, three document loads (first then warm), five frame/tab samples; not a production latency SLO"
}
```

## Hosted check snapshot

Read at 2026-09-21T01:45:46.184822+00:00.

```json
{
  "headRefOid": "b3a6f7bf99781f3c9a66ef65e5adba945a36ccee",
  "isDraft": true,
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T01:43:13Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/44/1"
    }
  ],
  "url": "https://github.com/rodriveracom/ducktyper/pull/168"
}
```

## Complete implementation patch

The patch below is the entire base-to-head diff, including source builder, tests and docs. Generated source contains a local recording and is intentionally excluded; the builder and source hash above provide its declared reproduction boundary.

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
index 00000000..bcb3b5b8
--- /dev/null
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -0,0 +1,104 @@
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
+| `stance`         | `frames`, `anchorRef`, fixed `support: [x,y]`, `maxDistancePixels`                                                  | Greatest Euclidean distance from the declared fixed support point and its frame. Unasserted travel is not foot slide.                                                                                                                                               |
+| `gaze`           | `frames`, `originAnchorRef`, `directionAnchorRef`, fixed `target`, `maxAngleDegrees`                                | Greatest angle between the anchor-defined ray and the target ray. A collapsed ray/target is UNKNOWN. This is nominal head direction, not painted eye attention.                                                                                                     |
+| `gesture-stress` | Search `frames`, `anchorRef`, nonzero `axis`, `stressFrames`, `maxOffsetFrames`, `minExcursionPixels`, `provenance` | Normalize the axis, project the anchor, find maximum and excursion. Every tied maximum (within 1e-6 px) must fit the stress window plus tolerance. Flat gestures fail minimum excursion. The window is an authored uncertainty range, not detected acoustic stress. |
+| `carry`          | `fromMoment`, `fromActor`, `anchorRefs`, `maxJumpPixels`, `maxVelocityDeltaPixelsPerSecond`                         | Compare last/first displayed positions, and one-sided first differences from two frames on each side. These sampled bounds do not prove analytic C0/C1.                                                                                                             |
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
+    support: [470, 784]
+    maxDistancePixels: 0.5
+```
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
index 00000000..2cef0c55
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
+      support: point,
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
index 00000000..e45966a4
--- /dev/null
+++ b/packages/episode-materializer/tests/support/coordinated-performance-fixture.ts
@@ -0,0 +1,146 @@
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
+    for (const [anchorRef, x] of [
+      ["left-sole", 470],
+      ["right-sole", 610],
+    ] as const)
+      performance.push({
+        id: `plant-${anchorRef}`,
+        kind: "stance",
+        actorRef: actorRef,
+        frames: [0, 60],
+        anchorRef,
+        support: [x, 784],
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
+      target: [932.026631, 368.532268],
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
index 00000000..50b44f3f
--- /dev/null
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -0,0 +1,197 @@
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
+  const errors = samples.map((s) =>
+    distance(point(s.actor, c.anchorRef), c.support),
+  );
+  const maximum = Math.max(...errors);
+  return {
+    status: maximum <= c.maxDistancePixels ? "pass" : "fail",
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
+      "Adjacent displayed positions and one-sided first differences; not analytic C0/C1",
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
index 00000000..7ba302cd
--- /dev/null
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -0,0 +1,174 @@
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
+  ["stance", 60, "left-sole", [8, 0]],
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
