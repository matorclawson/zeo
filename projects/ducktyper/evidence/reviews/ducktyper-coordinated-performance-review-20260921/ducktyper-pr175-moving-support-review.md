# PR175: moving-support stance contracts and production study

PR: https://github.com/rodriveracom/ducktyper/pull/175
Exact head: 9fd15745515f81790c832325ab9cbdfa5a28aa9f
Main base: 6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606
Parent dependency: PR170 f6ed705fe06e4cac28f93eb4d0579464fde96c1c. This PR includes that trace-index commit; the complete diff from main appears below. It does not include the other overnight PRs.

## Result

An external bone support is now explicit authored intent: `support: { kind: bone, actorRef: platform, boneRef: root }`. Admission rejects missing actor/bone and same-actor references. Existing point/first-frame contracts retain their exact behavior.

The observer inversely maps the first captured foot point into the support bone's local coordinates, carries that initial offset through each captured affine matrix and measures maximum Euclidean error in delivery pixels. Translation, rotation, scale and reflection are covered by numeric tests. Captured matrices are consumed directly; no second rig resolution is performed by observation. Missing or duplicate captures/actors, invalid matrices and absolute determinant below 1e-12 remain UNKNOWN.

A generated 991 study adds a visible platform to the coordinated study. The platform and rider travel 160 pixels together in the first two seconds, then hold through the existing attention, speech/gesture and carry sequence. Both new support contracts and all thirteen retained contracts pass in the real movie. Maximum relative drift: left 5.684341886080802e-14 px, right 0 px, versus a 0.5 px tolerance. Both roots travel 160 px. An authored negative test fixes rider root translation at -80 rig units while leaving the platform motion; both stance checks fail by more than 150 delivery pixels.

## Validation and identities

39 focused tests passed after aligning to PR170's indexed capture input: 9 affine/refusal tests, 5 compile/materialize/admission/negative-fixture tests and 25 retained performance tests. Full dt verify and normal pre-push checks passed. Initial full verification correctly failed two cognitive-complexity warnings; helper extraction fixed them, and subsequent full gates passed. No warning suppression or skipped hook.

Content lint and density gate passed. The canonical initial dirty movie was 991-fixture-moving-support/20260921052218. The final clean movie is **991-fixture-moving-support/20260921053516**, exact head 9fd15745 and dirty:false. Both include companion covers. Observation compares all 360 decoded frames: none changed. Both carry 15 passing contracts. The final packet is **41763f4e875c82ec9be58b7038279b4bfac75587f3c8d0564ac502f6b907805d**.

The decoded initial midpoint at frame30 was inspected: both feet appear over the deck. A real Studio browser journey against the clean movie exercised deep link, frame changes, tab changes, reload/Back, source navigation and compact layout: no page errors, overflow or extra packet requests during frame/tab changes. The reviewed desktop screenshot correctly identifies historical frame59 and source. Raw measurements below are local Vite development samples under concurrent work, not a production latency SLO.

The standard experimental midpoint command is fixed independently in PR171. The local combined candidate rendered all four midpoint stills at 20260921053146 and visibly shows PR172's 1×1 footer. Those are **separate integration executions**, not PR175 movie pixels or PR175-only still evidence. The PR175 movie retains the known old 9×16 square footer because PR172 is not included. A separate combined-candidate report will cover compatibility.

## Limits

This is drift relative to an initial offset, not proof that the foot starts on painted support. It does not qualify painted contact area, balance, friction, weight transfer, continuous-time contact, integrated slip distance or natural gait. It is deliberately a carried pose. Rotation/scale/reflection are numeric-test coverage; the production study demonstrates translation. The visible face and body remain a simple cutout performance. Audio reuses the existing supplied two-second Right here PCM; no voice provider was called. Listening quality remains unassessed. Local pixels and audio are not remotely visible through these Markdown paths.

Generated source/IR/audio/movie remain outside committed artifacts. Reproduction is included in the added documentation and generator script. Local evidence: SA_Media/recon/overnight-20260921/moving-support; movie receipts under SA_Media/renders/zero-employee/episodes/991-fixture-moving-support/<run>/receipt.json. Hosted CI and independent review are pending at filing.

## Production measurements
```json
{
  "packetKey": "41763f4e875c82ec9be58b7038279b4bfac75587f3c8d0564ac502f6b907805d",
  "movie_code": {
    "revision": "9fd15745515f81790c832325ab9cbdfa5a28aa9f",
    "dirty": false,
    "excludedGeneratedPaths": [
      ".episode-cache/",
      ".content-collections/generated/",
      "packages/assets/public/episodes/"
    ],
    "worktreeDigest": "sha256:230bec15ae8cb82aaa67ddea8a7ea1aa368c725d56137ad65c9a9a3622d0491b"
  },
  "comparison": {
    "status": "pass",
    "changedFrames": [],
    "referenceDigest": "sha256:787ddd19046c649edffdc9bf7f452b6e9310c9b27deb3eb174496181147f954e",
    "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
  },
  "frameCount": 360,
  "findings": [
    {
      "entity": "articulated:travel-01/platform",
      "rootDistancePixels": 160,
      "contracts": []
    },
    {
      "entity": "articulated:travel-01/performer",
      "rootDistancePixels": 160,
      "contracts": [
        {
          "id": "ride-left-sole",
          "kind": "stance",
          "momentId": "travel-01",
          "sourceLine": 26,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
          "contract": {
            "id": "ride-left-sole",
            "actorRef": "performer",
            "kind": "stance",
            "frames": [
              0,
              60
            ],
            "anchorRef": "left-sole",
            "support": {
              "kind": "bone",
              "actorRef": "platform",
              "boneRef": "root"
            },
            "maxDistancePixels": 0.5
          },
          "status": "pass",
          "mode": "support-relative-drift",
          "referencePoint": [
            310,
            784
          ],
          "referenceLocalPoint": [
            -35,
            8
          ],
          "referenceFrame": 0,
          "maximumDistancePixels": 5.684341886080802e-14,
          "worstFrame": 37,
          "tolerancePixels": 0.5,
          "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
          "frames": [
            0,
            59
          ]
        },
        {
          "id": "ride-right-sole",
          "kind": "stance",
          "momentId": "travel-01",
          "sourceLine": 26,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
          "contract": {
            "id": "ride-right-sole",
            "actorRef": "performer",
            "kind": "stance",
            "frames": [
              0,
              60
            ],
            "anchorRef": "right-sole",
            "support": {
              "kind": "bone",
              "actorRef": "platform",
              "boneRef": "root"
            },
            "maxDistancePixels": 0.5
          },
          "status": "pass",
          "mode": "support-relative-drift",
          "referencePoint": [
            450,
            784
          ],
          "referenceLocalPoint": [
            35,
            8
          ],
          "referenceFrame": 0,
          "maximumDistancePixels": 0,
          "worstFrame": 0,
          "tolerancePixels": 0.5,
          "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
          "frames": [
            0,
            59
          ]
        }
      ]
    },
    {
      "entity": "articulated:plant-turn-02/platform",
      "rootDistancePixels": 0,
      "contracts": []
    },
    {
      "entity": "articulated:plant-turn-02/performer",
      "rootDistancePixels": 0,
      "contracts": [
        {
          "id": "plant-left-sole",
          "kind": "stance",
          "momentId": "plant-turn-02",
          "sourceLine": 1789,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 1789,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 1789,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 1789,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
      ]
    },
    {
      "entity": "articulated:gesture-03/platform",
      "rootDistancePixels": 0,
      "contracts": []
    },
    {
      "entity": "articulated:gesture-03/performer",
      "rootDistancePixels": 0,
      "contracts": [
        {
          "id": "plant-left-sole",
          "kind": "stance",
          "momentId": "gesture-03",
          "sourceLine": 3438,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 3438,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 3438,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 3438,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 3438,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
      ]
    },
    {
      "entity": "articulated:carry-04/platform",
      "rootDistancePixels": 0,
      "contracts": []
    },
    {
      "entity": "articulated:carry-04/performer",
      "rootDistancePixels": 0,
      "contracts": [
        {
          "id": "plant-left-sole",
          "kind": "stance",
          "momentId": "carry-04",
          "sourceLine": 5234,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 5234,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 5234,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
          "sourceLine": 5234,
          "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/content/episodes/991-fixture-moving-support.md",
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
      ]
    }
  ]
}
```

## Studio journey
```json
{
  "episode": "991-fixture-moving-support",
  "link": "#evidence=zero-employee/20260921053516/41763f4e875c82ec9be58b7038279b4bfac75587f3c8d0564ac502f6b907805d/30",
  "loadMs": [
    2568.844209,
    870.4947500000003,
    987.5217920000005
  ],
  "frameMs": [
    72.70899999999983,
    52.26670800000011,
    48.25670799999989,
    29.698957999999948,
    47.676791999999296
  ],
  "tabMs": [
    180.75654200000008,
    84.29820800000016,
    65.18254199999956,
    71.0247500000005,
    67.9842920000001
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
      "p50": 987.5217920000005,
      "p95": 2568.844209
    },
    "frameMs": {
      "n": 5,
      "p50": 48.25670799999989,
      "p95": 72.70899999999983
    },
    "tabMs": {
      "n": 5,
      "p50": 71.0247500000005,
      "p95": 180.75654200000008
    }
  },
  "environment": "local Vite development, three document loads (first then warm), five frame/tab samples; not a production latency SLO"
}
```

## Complete diff from main (includes PR170 dependency)
```diff
diff --git a/.gitignore b/.gitignore
index 69fe96ce..b919fc40 100644
--- a/.gitignore
+++ b/.gitignore
@@ -247,3 +247,8 @@ packages/image/assets/fonts
 /.episode-cache/993-fixture-coordinated-performance.*.json
 /packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
 /.episode-cache/fixture-coordinated-performance.audio-report.json
+
+# Locally generated moving-support study; generator and contracts are committed.
+content/episodes/991-fixture-moving-support.md
+.episode-cache/*moving-support*
+packages/assets/public/episodes/991-fixture-moving-support.*
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index 0451c9df..af55a9a6 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -64,6 +64,20 @@ qualification stays UNKNOWN even if every declared numeric check passes.
 The observation key includes the performance analyzer modules' file digests, so
 changing measurement code produces a new packet identity for the same movie.
 
+Contract lookup indexes each invocation's captured records by entity and frame.
+Every matching record is retained: duplicate captures still yield UNKNOWN, and
+missing frames or duplicate actors are not replaced or collapsed. The index is
+rebuilt for each analysis, so changed evidence cannot reuse a stale lookup. This
+removes a whole-trace scan per contract sample without changing measurements.
+
+A local synthetic probe on Node 24.19.0 (Apple M4 Pro) used six stance contracts,
+1,800 sampled frames and 18,000 trace records. Three calls before indexing took
+1,485/1,476/1,478 ms; indexed calls took 4.73/2.13/3.78 ms. These are analyzer-only
+measurements, not episode-render or full observation-packet latency guarantees.
+Replaying the retained 960-record production trace for the four-moment study
+produced identical results for all four groups and thirteen contracts. The new
+analyzer digest still produces a distinct packet identity.
+
 ## Reproduce through production
 
 The tracked builder uses `996-fixture-agent-observation.md` as its base and
@@ -116,3 +130,42 @@ moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
 listening/intelligibility, dynamic asset closure, painted support and natural
 acting remain unqualified. Rig-anchored captions are still a separate contract;
 legacy bubbles have not been restored.
+
+## Moving supports
+
+A stance may use `support: { kind: bone, actorRef: platform, boneRef: root }`.
+The named bone must belong to a different actor in the same production; missing
+actors/bones and self-support are rejected during admission. Existing point and
+`first-frame` supports retain their behavior.
+
+The observer takes the foot's first captured delivery point, maps it into the
+support bone's local coordinates with the inverse first-frame affine matrix, then
+carries that fixed offset through each captured support matrix. The maximum
+Euclidean difference from the actual foot is measured in **delivery pixels**, using
+the existing `maxDistancePixels` tolerance. This handles translated, rotated,
+scaled and reflected support frames; subtracting world-space translations alone
+would not handle rotating supports. All matrices and anchors come from the render
+trace; the observer does not resolve the rig again.
+
+Missing/duplicate support actors or captures, invalid matrices and matrices with
+absolute determinant below `1e-12` yield UNKNOWN. This is drift relative to an
+initial offset, not proof that the foot began on a painted surface. It does not
+establish contact area, friction, weight transfer, balance or continuous-time
+motion. Maximum drift is not integrated slip distance.
+
+The generated `991-fixture-moving-support` study carries the performer 160 pixels
+on a visible platform in its first two seconds, then retains the existing plant,
+turn, speech/gesture and continuity study. Both feet have support-relative stance
+contracts. The platform remains present in later moments. It is deliberately a
+carried pose, not walking. Removing the rider's root motion while retaining the
+platform's motion makes both support contracts fail by more than 150 pixels.
+
+```sh
+npx tsx packages/episode-materializer/scripts/moving-support-fixture.ts <two-second-right-here.wav> "$SA_MEDIA_ROOT"
+npx dt content-lint --path=content/episodes/991-fixture-moving-support.md
+npx dt episode-render --episode=991-fixture-moving-support --ratio=1x1 --quality=social --experimental-articulated
+npx dt episode-observe --episode=991-fixture-moving-support --receipt=<exact-run>/receipt.json --json
+```
+
+The generator refuses existing output files and embeds only supplied PCM; it does
+not invoke a speech provider. Generated source, IR and movie bytes remain local.
diff --git a/packages/episode-ir/src/articulated-performance.ts b/packages/episode-ir/src/articulated-performance.ts
index dd886d5b..af277487 100644
--- a/packages/episode-ir/src/articulated-performance.ts
+++ b/packages/episode-ir/src/articulated-performance.ts
@@ -18,7 +18,13 @@ export const PerformanceContractSchema = z.discriminatedUnion("kind", [
       kind: z.literal("stance"),
       frames: interval,
       anchorRef: id,
-      support: z.union([point, z.literal("first-frame")]),
+      support: z.union([
+        point,
+        z.literal("first-frame"),
+        z
+          .object({ kind: z.literal("bone"), actorRef: id, boneRef: id })
+          .strict(),
+      ]),
       maxDistancePixels: positive,
     })
     .strict(),
@@ -102,6 +108,7 @@ export function admitPerformanceContracts(
       refs.every((ref) => anchors.has(ref)),
       "anchor missing",
     );
+    admitSupport(contract, production, fail);
     if ("frames" in contract)
       fail(contract.frames[1] <= frameCount, "interval outside moment");
     if (contract.kind === "gesture-stress") {
@@ -117,3 +124,25 @@ export function admitPerformanceContracts(
     }
   }
 }
+
+function admitSupport(
+  contract: PerformanceContract,
+  production: AuthoredProduction,
+  fail: (condition: unknown, message: string) => void,
+) {
+  if (contract.kind !== "stance") return;
+  const reference = contract.support;
+  if (typeof reference !== "object" || Array.isArray(reference)) return;
+  const support = production.actors.find(
+    (actor) => actor.id === reference.actorRef,
+  );
+  fail(
+    reference.actorRef !== contract.actorRef,
+    "support must belong to a distinct actor",
+  );
+  fail(support, "support actor missing");
+  fail(
+    support?.rig.bones.some((bone) => bone.id === reference.boneRef),
+    "support bone missing",
+  );
+}
diff --git a/packages/episode-materializer/scripts/moving-support-fixture.ts b/packages/episode-materializer/scripts/moving-support-fixture.ts
new file mode 100644
index 00000000..93734626
--- /dev/null
+++ b/packages/episode-materializer/scripts/moving-support-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { movingSupportSource } from "../tests/support/moving-support-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/moving-support-fixture.ts <two-second PCM WAVE saying Right here.> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = movingSupportSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/991-fixture-moving-support/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/991-fixture-moving-support.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/tests/support/moving-support-fixture.ts b/packages/episode-materializer/tests/support/moving-support-fixture.ts
new file mode 100644
index 00000000..c92c9552
--- /dev/null
+++ b/packages/episode-materializer/tests/support/moving-support-fixture.ts
@@ -0,0 +1,82 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+/** A carried stance, not walking or a physics simulation. Uses supplied two-second PCM. */
+export function movingSupportSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as {
+    id: string;
+    articulated: MomentArticulated;
+  }[];
+  for (const [index, moment] of moments.entries()) {
+    const actor = moment.articulated.production.actors[0];
+    const rootTrack = actor.performances[0].tracks.find(
+      (track) => track.id === "travel-root",
+    );
+    if (index === 0) plantFeet(actor);
+    const platform = structuredClone(actor);
+    platform.id = "platform";
+    delete platform.visuals;
+    platform.rig.id = "support-platform";
+    platform.rig.morphology = "platform";
+    platform.rig.bones = platform.rig.bones.filter(
+      (bone) => bone.id === "root",
+    );
+    platform.rig.rotationChannels = [];
+    platform.rig.anchors = [{ id: "deck", bone: "root", point: [0, 8] }];
+    platform.rig.parts = [
+      {
+        id: "deck",
+        role: "deck",
+        kind: "rigid-polygon",
+        bone: "root",
+        attachment: [1, 0, 0, 1, 0, 0],
+        visible: true,
+        fill: "#526b78",
+        drawOrder: 0,
+        vertices: [
+          [-90, 8],
+          [90, 8],
+          [90, 22],
+          [-90, 22],
+        ],
+      },
+    ];
+    platform.performances[0].tracks = rootTrack
+      ? [structuredClone(rootTrack)]
+      : [];
+    platform.performances[0].constraints = [];
+    moment.articulated.production.actors.unshift(platform);
+    if (index === 0)
+      moment.articulated.performance = ["left-sole", "right-sole"].map(
+        (anchorRef) => ({
+          id: `ride-${anchorRef}`,
+          kind: "stance",
+          actorRef: actor.id,
+          anchorRef,
+          frames: [0, 60],
+          support: { kind: "bone", actorRef: platform.id, boneRef: "root" },
+          maxDistancePixels: 0.5,
+        }),
+      );
+  }
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "991"')
+    .replaceAll("fixture-coordinated-performance", "fixture-moving-support")
+    .replaceAll("993-fixture-moving-support/", "991-fixture-moving-support/")
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Moving support and carried stance study",
+    );
+}
+
+function plantFeet(actor: MomentArticulated["production"]["actors"][number]) {
+  for (const track of actor.performances[0].tracks)
+    if (track.id.startsWith("travel-") && track.id !== "travel-root")
+      for (const key of track.keys) key.value = [0, 0];
+}
diff --git a/packages/render-cli/src/moving-support-fixture.test.mjs b/packages/render-cli/src/moving-support-fixture.test.mjs
new file mode 100644
index 00000000..d6cee310
--- /dev/null
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -0,0 +1,113 @@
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
+import { movingSupportSource } from "../../episode-materializer/tests/support/moving-support-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "moving-support-study-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "991-fixture-moving-support.md");
+  await writeFile(filePath, movingSupportSource(source, silentWave()));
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
+it("preserves external support intent through compile and materialize and passes the captured study", () => {
+  const findings = assess();
+  expect(findings).toHaveLength(15);
+  expect(findings.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(
+    findings.filter((c) => c.mode === "support-relative-drift"),
+  ).toHaveLength(2);
+});
+it.each(["missing-actor", "missing-bone", "self-support"])(
+  "rejects authored %s references",
+  (kind) => {
+    const e = structuredClone(episode);
+    const support = e.moments[0].articulated.performance[0].support;
+    if (kind === "missing-actor") support.actorRef = "missing";
+    if (kind === "missing-bone") support.boneRef = "missing";
+    if (kind === "self-support") support.actorRef = "performer";
+    expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+  },
+);
+it("detects authored rider slip when the platform still moves", async () => {
+  const e = structuredClone(episode),
+    m = e.moments[0];
+  const track = m.articulated.production.actors
+    .find((a) => a.id === "performer")
+    .performances[0].tracks.find((t) => t.id === "travel-root");
+  for (const key of track.keys) key.value = [-80, 0];
+  const player = await createArticulatedPlayback(m.articulated, m, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const changed = records.map((record) =>
+    record.entity === `articulated:${m.id}`
+      ? {
+          ...record,
+          data: { resolved: player.sample(record.frame).resolvedFrame },
+        }
+      : record,
+  );
+  const findings = assess(changed, e).filter(
+    (c) => c.mode === "support-relative-drift",
+  );
+  expect(findings).toHaveLength(2);
+  expect(
+    findings.every((c) => c.status === "fail" && c.maximumDistancePixels > 150),
+  ).toBe(true);
+});
diff --git a/packages/render-cli/src/moving-support.test.mjs b/packages/render-cli/src/moving-support.test.mjs
new file mode 100644
index 00000000..d9c3a800
--- /dev/null
+++ b/packages/render-cli/src/moving-support.test.mjs
@@ -0,0 +1,92 @@
+import { expect, it } from "vitest";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
+const contract = {
+  id: "ride",
+  kind: "stance",
+  actorRef: "rider",
+  anchorRef: "sole",
+  frames: [0, 3],
+  support: { kind: "bone", actorRef: "platform", boneRef: "root" },
+  maxDistancePixels: 0.01,
+};
+const moment = {
+  id: "ride",
+  startMs: 0,
+  durationMs: 100,
+  articulated: { performance: [contract] },
+};
+const episode = { moments: [moment] };
+const matrices = [
+  [1, 0, 0, 1, 20, 30],
+  [0, 2, -3, 0, 50, 60],
+  [-2, 0, 0, 0.5, 80, 90],
+];
+const captures = () =>
+  matrices.map((m, frame) => ({
+    frame,
+    entity: "articulated:ride",
+    data: {
+      resolved: {
+        actors: [
+          {
+            id: "rider",
+            anchors: {
+              sole: [m[0] * 4 + m[2] * 5 + m[4], m[1] * 4 + m[3] * 5 + m[5]],
+            },
+          },
+          { id: "platform", boneMatrices: { root: m } },
+        ],
+      },
+    },
+  }));
+const assess = (records, m = moment) =>
+  assessPerformanceContracts(
+    indexPerformanceRecords(records),
+    30,
+    episode,
+    m,
+    "rider",
+  )[0];
+it("measures drift relative to translated, rotated, scaled and reflected support in delivery pixels", () => {
+  const result = assess(captures());
+  expect(result.status).toBe("pass");
+  expect(result.referenceLocalPoint).toEqual([4, 5]);
+  expect(result.maximumDistancePixels).toBe(0);
+  const world = structuredClone(moment);
+  world.articulated.performance[0].support = "first-frame";
+  expect(assess(captures(), world).status).toBe("fail");
+  const records = captures();
+  records[1].data.resolved.actors[0].anchors.sole[0] += 2;
+  expect(assess(records)).toMatchObject({
+    status: "fail",
+    maximumDistancePixels: 2,
+    worstFrame: 1,
+  });
+});
+it.each([
+  "missing-actor",
+  "duplicate-actor",
+  "missing-matrix",
+  "singular-first",
+  "singular-later",
+  "non-finite",
+  "duplicate-capture",
+  "missing-capture",
+])("keeps %s support evidence UNKNOWN", (kind) => {
+  const records = captures();
+  const actors = records[1].data.resolved.actors;
+  if (kind === "missing-actor") actors.pop();
+  if (kind === "duplicate-actor") actors.push(actors[1]);
+  if (kind === "missing-matrix") actors[1].boneMatrices = {};
+  if (kind === "singular-first")
+    records[0].data.resolved.actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "singular-later")
+    actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "non-finite") actors[1].boneMatrices.root = [NaN, 0, 0, 1, 0, 0];
+  if (kind === "duplicate-capture") records.push(records[1]);
+  if (kind === "missing-capture") records.splice(1, 1);
+  expect(assess(records).status).toBe("unknown");
+});
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index bb6f1e7a..f59305f0 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -1,5 +1,18 @@
 /** Assess authored intentions using captured delivery anchors, never a second resolver. */
 const distance = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);
+/** Index this invocation's captures without resolving or deduplicating evidence. */
+export function indexPerformanceRecords(records) {
+  const entities = new Map();
+  for (const record of records) {
+    if (!record.entity.startsWith("articulated:")) continue;
+    let frames = entities.get(record.entity);
+    if (!frames) entities.set(record.entity, (frames = new Map()));
+    let captures = frames.get(record.frame);
+    if (!captures) frames.set(record.frame, (captures = []));
+    captures.push(record);
+  }
+  return entities;
+}
 const point = (actor, id) => {
   const p = actor?.anchors?.[id];
   if (!p || p.length !== 2 || !p.every(Number.isFinite))
@@ -7,9 +20,7 @@ const point = (actor, id) => {
   return p;
 };
 function sample(records, moment, actor, frame) {
-  const matches = records.filter(
-    (r) => r.entity === `articulated:${moment}` && r.frame === frame,
-  );
+  const matches = records.get(`articulated:${moment}`)?.get(frame) ?? [];
   if (matches.length !== 1)
     throw new Error(`Missing or duplicate capture at frame ${frame}`);
   const actors = matches[0].data.resolved.actors.filter((a) => a.id === actor);
@@ -50,6 +61,55 @@ function stance(samples, c) {
     tolerancePixels: c.maxDistancePixels,
   };
 }
+function movingStance(records, moment, samples, c) {
+  const matrices = samples.map(({ frame }) => {
+    const matrix = sample(records, moment.id, c.support.actorRef, frame)
+      .boneMatrices?.[c.support.boneRef];
+    if (
+      !Array.isArray(matrix) ||
+      matrix.length !== 6 ||
+      !matrix.every(Number.isFinite)
+    )
+      throw new Error("Missing or invalid support bone matrix");
+    const determinant = matrix[0] * matrix[3] - matrix[1] * matrix[2];
+    if (!Number.isFinite(determinant) || Math.abs(determinant) < 1e-12)
+      throw new Error("Singular support bone matrix");
+    return matrix;
+  });
+  const initial = point(samples[0].actor, c.anchorRef),
+    m = matrices[0];
+  const dx = initial[0] - m[4],
+    dy = initial[1] - m[5];
+  const determinant = m[0] * m[3] - m[1] * m[2];
+  const local = [
+    (m[3] * dx - m[2] * dy) / determinant,
+    (-m[1] * dx + m[0] * dy) / determinant,
+  ];
+  const errors = samples.map((s, i) => {
+    const matrix = matrices[i];
+    const expected = [
+      matrix[0] * local[0] + matrix[2] * local[1] + matrix[4],
+      matrix[1] * local[0] + matrix[3] * local[1] + matrix[5],
+    ];
+    const error = distance(point(s.actor, c.anchorRef), expected);
+    if (!Number.isFinite(error))
+      throw new Error("Non-finite support-relative distance");
+    return error;
+  });
+  const maximum = Math.max(...errors);
+  return {
+    status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+    mode: "support-relative-drift",
+    referencePoint: [...initial],
+    referenceLocalPoint: local,
+    referenceFrame: samples[0].frame,
+    maximumDistancePixels: maximum,
+    worstFrame: samples[errors.indexOf(maximum)].frame,
+    tolerancePixels: c.maxDistancePixels,
+    scope:
+      "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
+  };
+}
 function gaze(samples, c) {
   const errors = samples.map((s) => {
     const a = point(s.actor, c.originAnchorRef),
@@ -182,7 +242,11 @@ export function assessPerformanceContracts(
       else {
         const samples = intervalSamples(records, moment, fps, c);
         if (!samples.length) throw new Error("No captured interval");
-        if (c.kind === "stance") result = stance(samples, c);
+        if (c.kind === "stance")
+          result =
+            typeof c.support === "object" && !Array.isArray(c.support)
+              ? movingStance(records, moment, samples, c)
+              : stance(samples, c);
         else if (c.kind === "gaze") result = gaze(samples, c);
         else if (c.kind === "gesture-stress")
           result = gesture(
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
index 50e69dcc..21780fdf 100644
--- a/packages/render-cli/src/performance-contracts.test.mjs
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -107,6 +107,38 @@ it("does not certify missing, duplicate or degenerate captures", () => {
     assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
   ).toBe(true);
 });
+it("keeps interleaved entities and shuffled capture order from changing contract findings", () => {
+  const interleaved = records
+    .flatMap((r) => [
+      { frame: r.frame, entity: "bubble:unrelated", data: {} },
+      { ...r, entity: "articulated:unrelated" },
+      r,
+    ])
+    .reverse();
+  const sorted = (findings) =>
+    findings.sort((a, b) =>
+      `${a.momentId}/${a.id}`.localeCompare(`${b.momentId}/${b.id}`),
+    );
+  expect(sorted(assess(interleaved))).toEqual(sorted(assess()));
+});
+it("keeps duplicate actors unknown and rebuilds capture lookup after input changes", () => {
+  const changed = structuredClone(records);
+  const record = changed.find((r) => r.frame === 95);
+  record.data.resolved.actors.push(record.data.resolved.actors[0]);
+  const gaze = (findings) =>
+    findings.find((c) => c.kind === "gaze" && c.momentId === "plant-turn-02");
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate actor at frame 95",
+  });
+  record.data.resolved.actors.pop();
+  expect(gaze(assess(changed)).status).toBe("pass");
+  changed.splice(changed.indexOf(record), 1);
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 95",
+  });
+});
 it("refuses a flat gesture even when a plateau overlaps the stress window", () => {
   const changed = structuredClone(records);
   for (const r of changed.filter((r) => r.entity === "articulated:gesture-03"))
diff --git a/packages/render-cli/src/performance-observation.mjs b/packages/render-cli/src/performance-observation.mjs
index 4e328d04..14bbb6a7 100644
--- a/packages/render-cli/src/performance-observation.mjs
+++ b/packages/render-cli/src/performance-observation.mjs
@@ -1,6 +1,10 @@
-import { assessPerformanceContracts } from "./performance-contracts.mjs";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
 /** Measurements from render-emitted geometry only. No rig resolver is invoked here. */
 export function measurePerformance(records, fps, episode) {
+  const captures = indexPerformanceRecords(records);
   const groups = new Map();
   for (const record of records) {
     if (!record.entity.startsWith("articulated:")) continue;
@@ -61,7 +65,7 @@ export function measurePerformance(records, fps, episode) {
       anchorTravel: anchors,
       status: "unknown",
       contracts: assessPerformanceContracts(
-        records,
+        captures,
         fps,
         episode,
         episode.moments.find((m) => m.id === momentId),

```
