# Combined overnight production, observation and fault/repair evidence

Local combined commit: **d7894c53919b9d97cd43cd0536302afda09392f0**. Main remains **6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606**. The combined commit is local and is not a merge to main or a hosted qualification. Its complete 27-file diff is included below.

Inputs: PR169 9c20fda557343bb9946c9be7a5ca33a67d562e71; PR170 f6ed705fe06e4cac28f93eb4d0579464fde96c1c; PR171 5aadfd74b027b3be2346fd40464b5361b5204922; PR172 de01b92d210c325c1d6322104ff3fbe4db068bf7; PR173 ec6790056732a5752123bf437fbd8e0dcc161367; PR174 027e77da288830437e8135a1b243b2dcdf9af654; PR175 9fd15745515f81790c832325ab9cbdfa5a28aa9f (already includes170). PR170 is now superseded by175; 173/174 consolidation is being validated. Pinned inputs here remain unchanged.

## Combined checks

All 51 focused tests and full dt verify passed on this combination. The only textual conflict was .gitignore; both generated-study exclusions were retained. No renderer or contract behavior was manually changed to force integration. The standard midpoint command with articulated opt-in produced four stills at 991/20260921053146; the reviewed travel still shows the platform and correct 1×1 footer. These are independent still executions.

The clean combined platform movie is **991-fixture-moving-support/20260921053800**: 360 decoded frames, 15 passing contracts, 31 selected inspection PNGs. After removing only the differing worktree sourcePath metadata, every performance field matches the standalone clean PR175 movie. Raw JSON is not byte-identical because the source lives in a different worktree. A real Studio journey passed deep-link/reload/Back/source/compact checks with no page errors, overflow or extra packet requests during frame/tab changes.

The clean combined walking movie is **992-fixture-walking-contact/20260921054438**: all 18 contracts pass, 46 selected PNGs. Both clean movies bind d7894c53, dirty:false. The integration retains experimental/UNKNOWN qualification.

## Pixel comparison limit

Against their prior independent candidates, both combined movies change frames2–248 due to the added footer-ratio fix. The platform midpoint was inspected and reads1×1. A stronger proposed check—exact pixel equality outside footer rectangle[670,1020,300,60]—**did not pass**: small differences remain outside it. Across all360 frames, decoded luma absolute difference outside that masked area peaks at4/255, with maximum frame-mean0.042049 and overall frame-mean0.002328. This is consistent with encoding variation, an inference, not a proof of lossless source-pixel parity. No outside-region exact-parity claim is made. The initial diagnostic omitted video-only stream mapping and failed its count assertion; corrected diagnostics explicitly use stream0:v:0 and360 frames. No diagnostic changed delivered media.

## Real authored fault → render → observation → repair

Only the first-moment rider root translation keys were set to[-80,0]; platform motion, feet, contracts, speech and other moments were preserved. This was a deliberate negative control. The original authored source was saved byte-for-byte outside git.

- Negative movie: **991/20260921054658**. Platform root travel160px; rider0px. The normal observation command reports exactly **3 FAIL,12 PASS**: left/right support-relative drift160px each, and the next moment's carry jump160px for all four anchors. Decoded frame59 was inspected: the left foot visibly extends beyond the deck. A completed render command is not a passing motion qualification.
- The original source was restored byte-for-byte, then compiled/materialized/rendered again through dt.
- Repaired movie: **991/20260921054901**. **15 PASS**, and all360 decoded frames exactly match the original combined positive movie20260921053800. The engine stays at clean d7894c53 throughout; the recorded source hashes distinguish the injected fault from the restored source.

This validates the actual authored-source/movie/packet/repair path, beyond resolver-only unit tests. It does not establish painted contact area, friction, balance, integrated slip distance, natural acting or listening quality. Audio reused the supplied local two-second PCM and invoked no provider.

## UI finding and follow-up

This negative control exposed a real observability gap: the old Studio view did not render packet.performance/contracts, so the three authored failures were available to the agent but absent from the UI. A baseline browser probe confirmed zero check summaries. A separate UI-only change is being filed: counts, failure-first findings, recorded values/limits and current-source links, with UNKNOWN qualification retained. That frontend change is **not** in d7894c53 or these movie identities. Its tests and before/after browser proof will be in its own flat packet.

Local evidence: SA_Media/recon/overnight-20260921/integration. Local pixels/audio are not remotely accessible through these paths; this flat document carries exact identities, findings, limits and source diff. No media binaries or embedded PCM are committed/published here. Hosted status and remaining independent review are tracked in the separate CI status attachment.

## Exact result records
```json
{
  "platform": {
    "packetKey": "2f7b1b1d570d44396e66f5f4bd4349b6fda913b7d73b2b7ae25f82117520eabd",
    "code": {
      "revision": "d7894c53919b9d97cd43cd0536302afda09392f0",
      "dirty": false,
      "excludedGeneratedPaths": [
        ".episode-cache/",
        ".content-collections/generated/",
        "packages/assets/public/episodes/"
      ],
      "worktreeDigest": "sha256:02ddf68990216d6a6325509f37f48f0f36af3d8615c4ffa302e627fbc662e65a"
    },
    "sourceHash": "sha256:4a3e276db17adf93ccc50dffbab77926431a57abd2b5ccf5931171dc2961debc",
    "frameCount": 360,
    "selectedFrameCount": 31,
    "statuses": {
      "pass": 15,
      "fail": 0,
      "unknown": 0,
      "not-applicable": 0
    },
    "failures": [],
    "comparison": {
      "status": "fail",
      "changedFrames": [
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        50,
        51,
        52,
        53,
        54,
        55,
        56,
        57,
        58,
        59,
        60,
        61,
        62,
        63,
        64,
        65,
        66,
        67,
        68,
        69,
        70,
        71,
        72,
        73,
        74,
        75,
        76,
        77,
        78,
        79,
        80,
        81,
        82,
        83,
        84,
        85,
        86,
        87,
        88,
        89,
        90,
        91,
        92,
        93,
        94,
        95,
        96,
        97,
        98,
        99,
        100,
        101,
        102,
        103,
        104,
        105,
        106,
        107,
        108,
        109,
        110,
        111,
        112,
        113,
        114,
        115,
        116,
        117,
        118,
        119,
        120,
        121,
        122,
        123,
        124,
        125,
        126,
        127,
        128,
        129,
        130,
        131,
        132,
        133,
        134,
        135,
        136,
        137,
        138,
        139,
        140,
        141,
        142,
        143,
        144,
        145,
        146,
        147,
        148,
        149,
        150,
        151,
        152,
        153,
        154,
        155,
        156,
        157,
        158,
        159,
        160,
        161,
        162,
        163,
        164,
        165,
        166,
        167,
        168,
        169,
        170,
        171,
        172,
        173,
        174,
        175,
        176,
        177,
        178,
        179,
        180,
        181,
        182,
        183,
        184,
        185,
        186,
        187,
        188,
        189,
        190,
        191,
        192,
        193,
        194,
        195,
        196,
        197,
        198,
        199,
        200,
        201,
        202,
        203,
        204,
        205,
        206,
        207,
        208,
        209,
        210,
        211,
        212,
        213,
        214,
        215,
        216,
        217,
        218,
        219,
        220,
        221,
        222,
        223,
        224,
        225,
        226,
        227,
        228,
        229,
        230,
        231,
        232,
        233,
        234,
        235,
        236,
        237,
        238,
        239,
        240,
        241,
        242,
        243,
        244,
        245,
        246,
        247,
        248
      ],
      "referenceDigest": "sha256:787ddd19046c649edffdc9bf7f452b6e9310c9b27deb3eb174496181147f954e",
      "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
    }
  },
  "walking": {
    "packetKey": "08a59942296a548b370ea2799ae5d7c64abef0f3463d2bba0a9e545cdd027e4c",
    "code": {
      "revision": "d7894c53919b9d97cd43cd0536302afda09392f0",
      "dirty": false,
      "excludedGeneratedPaths": [
        ".episode-cache/",
        ".content-collections/generated/",
        "packages/assets/public/episodes/"
      ],
      "worktreeDigest": "sha256:02ddf68990216d6a6325509f37f48f0f36af3d8615c4ffa302e627fbc662e65a"
    },
    "sourceHash": "sha256:0cb06cd31130a7faa01336cd90f80f9df65c6335f40dea9faf2a00ed708f8e54",
    "frameCount": 360,
    "selectedFrameCount": 46,
    "statuses": {
      "pass": 18,
      "fail": 0,
      "unknown": 0,
      "not-applicable": 0
    },
    "failures": [],
    "comparison": {
      "status": "fail",
      "changedFrames": [
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        50,
        51,
        52,
        53,
        54,
        55,
        56,
        57,
        58,
        59,
        60,
        61,
        62,
        63,
        64,
        65,
        66,
        67,
        68,
        69,
        70,
        71,
        72,
        73,
        74,
        75,
        76,
        77,
        78,
        79,
        80,
        81,
        82,
        83,
        84,
        85,
        86,
        87,
        88,
        89,
        90,
        91,
        92,
        93,
        94,
        95,
        96,
        97,
        98,
        99,
        100,
        101,
        102,
        103,
        104,
        105,
        106,
        107,
        108,
        109,
        110,
        111,
        112,
        113,
        114,
        115,
        116,
        117,
        118,
        119,
        120,
        121,
        122,
        123,
        124,
        125,
        126,
        127,
        128,
        129,
        130,
        131,
        132,
        133,
        134,
        135,
        136,
        137,
        138,
        139,
        140,
        141,
        142,
        143,
        144,
        145,
        146,
        147,
        148,
        149,
        150,
        151,
        152,
        153,
        154,
        155,
        156,
        157,
        158,
        159,
        160,
        161,
        162,
        163,
        164,
        165,
        166,
        167,
        168,
        169,
        170,
        171,
        172,
        173,
        174,
        175,
        176,
        177,
        178,
        179,
        180,
        181,
        182,
        183,
        184,
        185,
        186,
        187,
        188,
        189,
        190,
        191,
        192,
        193,
        194,
        195,
        196,
        197,
        198,
        199,
        200,
        201,
        202,
        203,
        204,
        205,
        206,
        207,
        208,
        209,
        210,
        211,
        212,
        213,
        214,
        215,
        216,
        217,
        218,
        219,
        220,
        221,
        222,
        223,
        224,
        225,
        226,
        227,
        228,
        229,
        230,
        231,
        232,
        233,
        234,
        235,
        236,
        237,
        238,
        239,
        240,
        241,
        242,
        243,
        244,
        245,
        246,
        247,
        248
      ],
      "referenceDigest": "sha256:9068971d95162665494ad17e1b6355dc91455a789dc1e3cc628692e2bb34ac4a",
      "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
    }
  },
  "negative": {
    "packetKey": "e824ee0b8c1f382cccfdd87e8d08aaf7648e00944e330dc6042ae0e3596bcf5e",
    "code": {
      "revision": "d7894c53919b9d97cd43cd0536302afda09392f0",
      "dirty": false,
      "excludedGeneratedPaths": [
        ".episode-cache/",
        ".content-collections/generated/",
        "packages/assets/public/episodes/"
      ],
      "worktreeDigest": "sha256:02ddf68990216d6a6325509f37f48f0f36af3d8615c4ffa302e627fbc662e65a"
    },
    "sourceHash": "sha256:a880204fe962b5a639173e932f2512d74fd80d8ac76975cff69d89885e5557a8",
    "frameCount": 360,
    "selectedFrameCount": 32,
    "statuses": {
      "pass": 12,
      "fail": 3,
      "unknown": 0,
      "not-applicable": 0
    },
    "failures": [
      {
        "id": "ride-left-sole",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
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
        "status": "fail",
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
        "maximumDistancePixels": 160,
        "worstFrame": 45,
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
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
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
        "status": "fail",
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
        "maximumDistancePixels": 160,
        "worstFrame": 45,
        "tolerancePixels": 0.5,
        "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
        "frames": [
          0,
          59
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "plant-turn-02",
        "sourceLine": 1789,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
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
        "status": "fail",
        "frames": [
          58,
          59,
          60,
          61
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 160,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 160,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 160,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 160,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "comparison": {
      "status": "fail",
      "changedFrames": [
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        50,
        51,
        52,
        53,
        54,
        55,
        56,
        57,
        58,
        59,
        60,
        61,
        62,
        63,
        64,
        65,
        66,
        67,
        68,
        69,
        70,
        71,
        72,
        73,
        74,
        75,
        76,
        77,
        78,
        79,
        80,
        81,
        82,
        83,
        84,
        85,
        86,
        87,
        88,
        89,
        90,
        91,
        92,
        93,
        94,
        95,
        96,
        97,
        98,
        99,
        100,
        101,
        102,
        103,
        104,
        105,
        106,
        107,
        108,
        109,
        110,
        111,
        112,
        113,
        114,
        115,
        116,
        117,
        118,
        119,
        120,
        121,
        122,
        123,
        124,
        125,
        126,
        127,
        128,
        129,
        130,
        131,
        132,
        133,
        134,
        135,
        136,
        137,
        138,
        139,
        140,
        141,
        142,
        143,
        144,
        145,
        146,
        147,
        148,
        149,
        150,
        151,
        152,
        153,
        154,
        155,
        156,
        157,
        158,
        159,
        160,
        161,
        162,
        163,
        164,
        165,
        166,
        167,
        168,
        169,
        170,
        171,
        172,
        173,
        174,
        175,
        176,
        177,
        178,
        179,
        180,
        181,
        182,
        183,
        184,
        185,
        186,
        187,
        188,
        189,
        190,
        191,
        192,
        193,
        194,
        195,
        196,
        197,
        198,
        199,
        200,
        201,
        202,
        203,
        204,
        205,
        206,
        207,
        208,
        209,
        210,
        211,
        212,
        213,
        214,
        215,
        216,
        217,
        218,
        219,
        220,
        221,
        222,
        223,
        224,
        225,
        226,
        227,
        228,
        229,
        230,
        231,
        232,
        233,
        234,
        235,
        236,
        237,
        238,
        239,
        240,
        241,
        242,
        243,
        244,
        245,
        246,
        247,
        248
      ],
      "referenceDigest": "sha256:8b759758c9bc919d0b8088b1e87d5d1a21ec2971854846f169ac02e7b98419ea",
      "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
    }
  },
  "repaired": {
    "packetKey": "22b3a69e6b513795457ca5e8ece970b0b1f50a9bc0f8a25d9c6443cd8b55d4db",
    "code": {
      "revision": "d7894c53919b9d97cd43cd0536302afda09392f0",
      "dirty": false,
      "excludedGeneratedPaths": [
        ".episode-cache/",
        ".content-collections/generated/",
        "packages/assets/public/episodes/"
      ],
      "worktreeDigest": "sha256:02ddf68990216d6a6325509f37f48f0f36af3d8615c4ffa302e627fbc662e65a"
    },
    "sourceHash": "sha256:4a3e276db17adf93ccc50dffbab77926431a57abd2b5ccf5931171dc2961debc",
    "frameCount": 360,
    "selectedFrameCount": 31,
    "statuses": {
      "pass": 15,
      "fail": 0,
      "unknown": 0,
      "not-applicable": 0
    },
    "failures": [],
    "comparison": {
      "status": "pass",
      "changedFrames": [],
      "referenceDigest": "sha256:8b759758c9bc919d0b8088b1e87d5d1a21ec2971854846f169ac02e7b98419ea",
      "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
    }
  }
}
```

## Outside-footer diagnostic
```json
{
  "frames": 360,
  "metric": "8-bit decoded luma absolute difference after replacing the same footer rectangle in both inputs; not RGB or lossless-source parity",
  "masked_rectangle": [
    670,
    1020,
    300,
    60
  ],
  "maximum_frame_mean_luma_delta": 0.042049,
  "mean_frame_mean_luma_delta": 0.002328032252777778,
  "maximum_luma_delta": 4.0,
  "frames_with_nonzero_outside_difference": 247
}
```

## Studio journey on combined platform packet
```json
{
  "episode": "991-fixture-moving-support",
  "link": "#evidence=zero-employee/20260921053800/2f7b1b1d570d44396e66f5f4bd4349b6fda913b7d73b2b7ae25f82117520eabd/30",
  "loadMs": [
    2019.8647919999999,
    913.262917,
    881.2916249999998
  ],
  "frameMs": [
    59.85279099999934,
    51.63624999999956,
    62.273332999999184,
    57.6234170000007,
    51.57316700000047
  ],
  "tabMs": [
    93.39341700000023,
    103.41170899999997,
    83.52254099999936,
    85.91249999999945,
    76.70983299999989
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
      "p50": 913.262917,
      "p95": 2019.8647919999999
    },
    "frameMs": {
      "n": 5,
      "p50": 57.6234170000007,
      "p95": 62.273332999999184
    },
    "tabMs": {
      "n": 5,
      "p50": 85.91249999999945,
      "p95": 103.41170899999997
    }
  },
  "environment": "local Vite development, three document loads (first then warm), five frame/tab samples; not a production latency SLO"
}```

## Exact fault injection (authored keys only)
```json
{
  "scope": "Only first-moment performer root translation keys; platform, contracts and all other moments preserved",
  "before": [
    {
      "id": "key-0",
      "tick": 0,
      "value": [
        -80,
        0
      ]
    },
    {
      "id": "key-1",
      "tick": 24000,
      "value": [
        -55,
        0
      ]
    },
    {
      "id": "key-2",
      "tick": 48000,
      "value": [
        -25,
        0
      ]
    },
    {
      "id": "key-3",
      "tick": 72000,
      "value": [
        0,
        0
      ]
    },
    {
      "id": "key-4",
      "tick": 96000,
      "value": [
        0,
        0
      ]
    }
  ],
  "after": [
    {
      "id": "key-0",
      "tick": 0,
      "value": [
        -80,
        0
      ]
    },
    {
      "id": "key-1",
      "tick": 24000,
      "value": [
        -80,
        0
      ]
    },
    {
      "id": "key-2",
      "tick": 48000,
      "value": [
        -80,
        0
      ]
    },
    {
      "id": "key-3",
      "tick": 72000,
      "value": [
        -80,
        0
      ]
    },
    {
      "id": "key-4",
      "tick": 96000,
      "value": [
        -80,
        0
      ]
    }
  ]
}
```

## Complete combined diff from main
```diff
diff --git a/.gitignore b/.gitignore
index 69fe96ce..d3f4a87b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -247,3 +247,13 @@ packages/image/assets/fonts
 /.episode-cache/993-fixture-coordinated-performance.*.json
 /packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
 /.episode-cache/fixture-coordinated-performance.audio-report.json
+# Local walking-contact study uses the same vault-only speech transport.
+/content/episodes/992-fixture-walking-contact.md
+/.episode-cache/992-fixture-walking-contact.*.json
+/packages/assets/public/episodes/992-fixture-walking-contact.*.json
+/.episode-cache/fixture-walking-contact.audio-report.json
+
+# Locally generated moving-support study; generator and contracts are committed.
+content/episodes/991-fixture-moving-support.md
+.episode-cache/*moving-support*
+packages/assets/public/episodes/991-fixture-moving-support.*
diff --git a/ci/run.sh b/ci/run.sh
index 1a7a9fd1..1aefa725 100755
--- a/ci/run.sh
+++ b/ci/run.sh
@@ -22,6 +22,10 @@ git cat-file -e "$base^{commit}"
 job=$(mktemp -d "${TMPDIR:-/tmp}/ducktyper-${lane}.XXXXXXXX")
 export DT_CI_HEAD=$head DT_CI_BASE=$base
 export HOME="$job/home" npm_config_cache="$job/npm-cache"
+# Retry idempotent registry reads inside this execution, never test commands or
+# whole pipelines. Four retries wait 10/20/40/80 seconds; lane timeouts still bind.
+export npm_config_fetch_retries=4 npm_config_fetch_retry_factor=2
+export npm_config_fetch_retry_mintimeout=10000 npm_config_fetch_retry_maxtimeout=120000
 mkdir -p "$HOME" "$job/evidence"
 git clone --quiet --no-hardlinks --no-local "$source_root" "$job/source"
 cd "$job/source"
diff --git a/docs/CI_WOODPECKER.md b/docs/CI_WOODPECKER.md
index 82f35b96..a2081f13 100644
--- a/docs/CI_WOODPECKER.md
+++ b/docs/CI_WOODPECKER.md
@@ -49,6 +49,23 @@ credentials. The existing trusted controller independently observes every
 required leaf, configuration digest, worker identity and execution result.
 `ci/report.mjs` is an additional consistency check, not publication authority.
 
+Registry reads use npm's bounded transport retry policy: four retries, factor 2,
+10-second minimum delay and 120-second maximum delay (10/20/40/80 seconds between
+attempts). These settings cover idempotent registry reads on network failures or
+HTTP 5xx responses, as specified by [npm's fetch configuration](https://docs.npmjs.com/cli/v10/using-npm/config/#fetch-retries).
+They do not retry tests, lifecycle scripts or whole CI executions. Existing lane
+timeouts still bound total runtime; exhausted installation failures fail the lane.
+Caches remain isolated per job. Persistent caches and registry mirrors require a
+separate provisioning change.
+
+The trusted verifier rejects Woodpecker restarts with a nonzero `rerun_count`,
+even when all steps pass. After investigating a failed execution, use the
+installed controller's `zeo ci server request --runtime-root <root> --policy <id>
+--pull <number> --generation <attempt-name>` to request a fresh execution bound
+to the current head and base. Preserve the failed run's evidence. Do not use an
+empty commit or loosen the verifier to qualify a restart. The controller selects
+and binds source; the caller does not supply replacement source or policy bytes.
+
 A failed, cancelled, missing or skipped required leaf must remain unsuccessful.
 `ci/retain.mjs` emits render evidence and the release proof bundle into
 controller-retained logs without upload credentials. The normal artifact budget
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
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..ec170654 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -18,7 +18,23 @@ and explicit unknown/not-run checks. Frame candidates use downsampled 96×96
 luma and a median/MAD threshold; small local defects can escape that heuristic.
 Full-sequence reference comparison checks every frame. Neither comparison is
 an aesthetic verdict. Reveal-aware hold selection is shared with the existing
-midpoint command.
+midpoint command. Selected PNGs are extracted in one decoding pass with frame
+synchronization disabled, then mapped from extraction order to actual movie-frame
+filenames. Missing requested frames refuse the packet; partial temporary files are
+removed. The extractor's bytes participate in the analyzer digest.
+
+Declared performance windows also contribute decoded inspection frames: their
+first, middle and last displayed samples plus adjacent context inside the moment.
+Gesture contracts include the authored stress window; carry/cut boundaries include
+two displayed samples on each side where the movie permits. These are inspection
+candidates, not new measurements or acoustic/paint qualification. Contract samples
+are deduplicated and capped at 64 per packet, evenly distributed through their
+sorted timeline when over budget. Existing moment/hold and temporal-outlier frames
+remain additional samples; the cap does not limit total packet frames. A moment
+filter limits contract selection to those moments (carry context may include its
+predecessor). Invalid/off-grid intervals add no invented frames; contract assessment
+retains its independent UNKNOWN behavior. The full movie and per-moment excerpts
+remain necessary for motion review; sampled stills do not prove complete coverage.
 
 ## Binding and trace
 
diff --git a/docs/WALKING_CONTACT_STUDY.md b/docs/WALKING_CONTACT_STUDY.md
new file mode 100644
index 00000000..94422461
--- /dev/null
+++ b/docs/WALKING_CONTACT_STUDY.md
@@ -0,0 +1,90 @@
+# Walking-contact study
+
+This experimental follow-up to [the coordinated study](COORDINATED_PERFORMANCE.md)
+authors stance during root travel, not only after arrival. It reuses the existing
+rig, source format, compiler/materializer, renderer and first-frame drift contract.
+It does not introduce an IK solver or qualify a natural gait.
+
+The root moves 160 delivery pixels in the first 45 frames, then holds. Foot-local
+translation counters that motion during each declared stance. The other foot
+swings up by 30 delivery pixels between contacts. The last foot lands at frame 55,
+leaving a stationary interval before the next moment's carry check. This is a
+stylized cutout step with piecewise-linear tracks and a level body.
+
+## Authored contact windows
+
+All windows below are local to the 60-frame travel moment at 30 fps and half-open.
+Landing frames belong to both adjoining support windows where appropriate.
+
+| Contract | Anchor | Frames | Maximum drift |
+| --- | --- | --- | --- |
+| left-first-step | left-sole | [0,16) | 0.5 px |
+| right-first-step | right-sole | [15,31) | 0.5 px |
+| left-second-step | left-sole | [30,46) | 0.5 px |
+| right-arrival | right-sole | [45,60) | 0.5 px |
+| left-arrival | left-sole | [55,60) | 0.5 px |
+
+Every displayed travel frame has at least one declared support foot. These are
+stationary nominal sole anchors, not certified contact with a painted ground or
+a moving support. Swing intervals do not acquire stance verdicts.
+
+All five use `support: first-frame`. The source builder explicitly authors the
+root and local-foot paths; measurements come from the captured world anchors.
+Removing the two authored foot counter-motion tracks while retaining root travel
+makes the first three contracts fail. This distinguishes a translated pose from
+the declared planted-foot step without inferring that either looks natural.
+Missing captured samples remain UNKNOWN.
+
+The subsequent plant/turn, speech/gesture and pose-carry moments are preserved
+from the coordinated study, including its independent gaze mark and tolerances.
+The scene has eighteen contracts in total.
+
+## Reproduction
+
+Supply the same two-second PCM WAVE saying “Right here.” described by the
+coordinated study. The recording and generated source stay outside git.
+
+```sh
+npx tsx packages/episode-materializer/scripts/walking-contact-fixture.ts /path/to/right-here.wav "$SA_MEDIA_ROOT"
+npx dt doctor
+npx dt content-lint --path=content/episodes/992-fixture-walking-contact.md
+npx dt episode-render --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+npx dt episode-observe --episode=992-fixture-walking-contact --receipt=<exact-run>/receipt.json --json
+npx dt episode-midpoints --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+```
+
+The builder refuses existing source/audio destinations. The ordinary renderer
+performs compile, materialization and export; the observer consumes that exact
+movie's trace. `episode-midpoints` now forwards the same explicit articulated
+opt-in to the still renderer. Its default remains off. Experimental stills use
+`midpoints-articulated-experimental` and a distinct props filename; they are a
+separate render execution, not decoded proof of the movie. Hold/reveal selection
+is unchanged. Decoded movie frames and the movie's captured anchors remain the
+evidence for the movie.
+
+The focused gate is:
+
+```sh
+npm test -w @sa/render-cli -- src/walking-contact.test.mjs
+npm test -w @ducktyper/cli -- tests/episode-midpoints.test.ts
+```
+
+It checks source-contract preservation through compilation/materialization,
+support coverage and swing height, failure after removing authored foot motion,
+missing-capture refusal and explicit/default-off still opt-in forwarding. Tests
+use silent PCM; they make no audible-speech claim.
+
+## Qualification limits
+
+Natural gait, weight transfer, knees/hips, acceleration smoothness, friction,
+moving supports, painted contact and physical balance remain unqualified. Foot
+and body shapes can overlap; fixed eyes and the crude mouth are unchanged.
+The existing square render still carries the frame's 9×16 label. Neither a
+numeric pass nor a still image establishes convincing walking, intelligibility
+or overall artistic acceptance. The authored stress window remains a declaration,
+not an acoustic measurement.
+
+Review evidence is retained in `$SA_MEDIA_ROOT/recon/overnight-20260921/walking-contact/`
+and published as a flat Markdown review on org issue #721. The packet identifies
+the exact source, run, movie and analyzer, including whether the render's code
+revision was clean or dirty.
diff --git a/packages/cli/src/commands/episode.ts b/packages/cli/src/commands/episode.ts
index 1117d2d4..d5a8d68e 100644
--- a/packages/cli/src/commands/episode.ts
+++ b/packages/cli/src/commands/episode.ts
@@ -401,6 +401,13 @@ export const episodeCommands: CommandDefinition[] = [
         default: "9x16",
         description: "Aspect ratio",
       },
+      {
+        name: "experimental-articulated",
+        type: "boolean",
+        default: false,
+        description:
+          "Opt into articulated stills with UNKNOWN paint qualification.",
+      },
     ],
     examples: ["dt episode-midpoints --episode=foo"],
     related: ["episode-render"],
@@ -432,7 +439,13 @@ export const episodeCommands: CommandDefinition[] = [
             ctx,
             "episode-midpoints",
             "packages/comic-episodes/src/render/still-midpoints.mts",
-            [`--episode=${ep.value}`, `--ratio=${ratio}`],
+            [
+              `--episode=${ep.value}`,
+              `--ratio=${ratio}`,
+              ...(ctx.args["experimental-articulated"]
+                ? ["--experimental-articulated"]
+                : []),
+            ],
             { cwd: path.join(ctx.repoRoot, "packages/comic-episodes") },
           ),
       ]);
diff --git a/packages/cli/tests/episode-midpoints.test.ts b/packages/cli/tests/episode-midpoints.test.ts
new file mode 100644
index 00000000..849389c0
--- /dev/null
+++ b/packages/cli/tests/episode-midpoints.test.ts
@@ -0,0 +1,46 @@
+import path from "node:path";
+import { afterEach, expect, it, vi } from "vitest";
+import { episodeCommands } from "../src/commands/episode";
+import * as run from "../src/run";
+import { ok } from "../src/outcome";
+import type { CommandContext } from "../src/types";
+
+afterEach(() => vi.restoreAllMocks());
+it.each([false, true])(
+  "forwards articulated still opt-in only when explicitly enabled (%s)",
+  async (enabled) => {
+    const materialize = episodeCommands.find(
+      (command) => command.name === "episode-materialize",
+    )!;
+    vi.spyOn(materialize, "handler").mockResolvedValue(ok());
+    const invoke = vi.spyOn(run, "runTsx").mockResolvedValue(ok());
+    const ctx: CommandContext = {
+      repoRoot: path.resolve("../.."),
+      positionals: [],
+      raw: [],
+      args: {
+        episode: "992-fixture-walking-contact",
+        ratio: "1x1",
+        "experimental-articulated": enabled,
+      },
+      global: {
+        json: true,
+        tips: false,
+        dryRun: true,
+        noColor: true,
+        help: false,
+        version: false,
+      },
+    };
+    const outcome = await episodeCommands
+      .find((command) => command.name === "episode-midpoints")!
+      .handler(ctx);
+    expect(outcome.kind).toBe("ok");
+    expect(invoke).toHaveBeenCalledOnce();
+    expect(invoke.mock.calls[0][3]).toEqual([
+      "--episode=992-fixture-walking-contact",
+      "--ratio=1x1",
+      ...(enabled ? ["--experimental-articulated"] : []),
+    ]);
+  },
+);
diff --git a/packages/comic-episodes/src/EpisodeComposition.tsx b/packages/comic-episodes/src/EpisodeComposition.tsx
index 2b894957..b32b288e 100644
--- a/packages/comic-episodes/src/EpisodeComposition.tsx
+++ b/packages/comic-episodes/src/EpisodeComposition.tsx
@@ -357,7 +357,11 @@ export const EpisodeComposition: React.FC<EpisodeProps> = ({
         {/* Frame chrome. */}
         {frame >= COVER_FRAMES &&
         frame < durationInFrames - OUTRO_DURATION_F ? (
-          <EpisodeBrandFrame width={width} height={height} />
+          <EpisodeBrandFrame
+            width={width}
+            height={height}
+            aspectRatio={ratio}
+          />
         ) : null}
         <EpisodeCover
           episode={episode}
diff --git a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
index e36dbd63..c9f4f8c7 100644
--- a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
+++ b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
@@ -1,22 +1,25 @@
 import React from "react";
 import { AbsoluteFill } from "remotion";
+import type { AspectRatio } from "@sa/comic-primitives";
 import { infoPropChrome } from "@sa/comic-primitives/brand/active";
 import { brandIdentity } from "./descriptor";
 
 export interface EpisodeBrandFrameProps {
   width: number;
   height: number;
+  aspectRatio: AspectRatio;
 }
 
 /** Persistent franchise grammar around authored episode content. */
 export const EpisodeBrandFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) =>
   infoPropChrome.treatment === "schematic" ? (
-    <SchematicFrame width={width} height={height} />
+    <SchematicFrame width={width} height={height} aspectRatio={aspectRatio} />
   ) : (
-    <InstrumentFrame width={width} height={height} />
+    <InstrumentFrame width={width} height={height} aspectRatio={aspectRatio} />
   );
 
 const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
@@ -77,6 +80,7 @@ const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
 const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) => {
   const inset = width * 0.026;
   return (
@@ -96,7 +100,7 @@ const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
         top={height * 0.018}
       />
       <FrameLabel
-        text="LIVE FIELD · 9×16"
+        text={`LIVE FIELD · ${aspectRatio.replace("x", "×")}`}
         left={width * 0.63}
         top={height * 0.955}
       />
diff --git a/packages/comic-episodes/src/render/still-midpoints.mts b/packages/comic-episodes/src/render/still-midpoints.mts
index b9a0f49d..d30c0b1b 100644
--- a/packages/comic-episodes/src/render/still-midpoints.mts
+++ b/packages/comic-episodes/src/render/still-midpoints.mts
@@ -47,6 +47,7 @@ import console from "node:console";
 import { fileURLToPath } from "node:url";
 import {
   arg,
+  flag,
   assertRenderOutput,
   ensureRemotionRuntimeReady,
   resolveMediaRootSoft,
@@ -68,12 +69,13 @@ const REPO_ROOT = path.resolve(COMIC_ROOT, "..", "..");
 
 const slug = arg("episode");
 const ratio = arg("ratio", "9x16");
+const experimentalArticulated = flag("experimental-articulated");
 const brand = arg("brand", null);
 if (brand) process.env.SA_ACTIVE_BRAND = brand;
 const { brandId: activeBrandId } = resolveActiveBrand();
 if (!slug) {
   console.error(
-    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5]",
+    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5] [--experimental-articulated]",
   );
   process.exit(1);
 }
@@ -248,7 +250,13 @@ const mirrorSafeByKey = resolveEpisodeMirrorSafeByKey(stagedAbs);
 // Props JSON — same shape render.mjs writes.
 const cacheDir = path.join(REPO_ROOT, ".episode-cache");
 fs.mkdirSync(cacheDir, { recursive: true });
-const propsFile = path.join(cacheDir, `${slug}.${ratio}.midpoints.props.json`);
+const experimentalSuffix = experimentalArticulated
+  ? "-articulated-experimental"
+  : "";
+const propsFile = path.join(
+  cacheDir,
+  `${slug}.${ratio}.midpoints${experimentalSuffix}.props.json`,
+);
 fs.writeFileSync(
   propsFile,
   JSON.stringify(
@@ -257,6 +265,7 @@ fs.writeFileSync(
       actionsPath: stagedRel.replace(".ir.json", ".actions.json"),
       aspectRatio: ratio,
       mirrorSafeByKey,
+      ...(experimentalArticulated ? { experimentalArticulated: true } : {}),
     },
     null,
     2,
@@ -274,7 +283,7 @@ const mediaRoot = resolveMediaRootSoft();
 const baseOut = mediaRoot
   ? nestedBrandRunOutDir(mediaRoot, activeBrandId, "episodes", slug, nowStamp())
   : path.join(REPO_ROOT, "renders", activeBrandId, "episodes", slug);
-const outDir = path.join(baseOut, "midpoints");
+const outDir = path.join(baseOut, `midpoints${experimentalSuffix}`);
 fs.mkdirSync(outDir, { recursive: true });
 
 console.log(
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
diff --git a/packages/episode-materializer/scripts/walking-contact-fixture.ts b/packages/episode-materializer/scripts/walking-contact-fixture.ts
new file mode 100644
index 00000000..8a51b3f5
--- /dev/null
+++ b/packages/episode-materializer/scripts/walking-contact-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { walkingContactSource } from "../tests/support/walking-contact-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/walking-contact-fixture.ts <two-second Right here PCM WAVE> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = walkingContactSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/992-fixture-walking-contact/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/992-fixture-walking-contact.md",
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
diff --git a/packages/episode-materializer/tests/support/walking-contact-fixture.ts b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
new file mode 100644
index 00000000..ff9ef97f
--- /dev/null
+++ b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
@@ -0,0 +1,83 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated, PerformanceContract } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+
+/** Alternating ground contacts during travel; not a natural-gait qualification. */
+export function walkingContactSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as Array<{
+    id: string;
+    articulated: MomentArticulated;
+  }>;
+  const travel = moments[0].articulated;
+  const actor = travel.production.actors[0];
+  const paths: Record<string, Array<[number, number, number]>> = {
+    // Frame, local x, local y. Root travel is -80/-55/-25/0 at 0/15/30/45.
+    // In stance, the foot's local counter-motion holds its world-space mark.
+    "travel-left-foot": [
+      [0, 0, 0],
+      [15, -25, 0],
+      [22.5, -12.5, -15],
+      [30, 0, 0],
+      [45, -25, 0],
+      [50, -12.5, -15],
+      [55, 0, 0],
+      [60, 0, 0],
+    ],
+    "travel-right-foot": [
+      [0, 0, 0],
+      [7.5, 10, -15],
+      [15, 20, 0],
+      [30, -10, 0],
+      [37.5, -5, -15],
+      [45, 0, 0],
+      [60, 0, 0],
+    ],
+  };
+  for (const track of actor.performances[0].tracks) {
+    const keys = paths[track.id];
+    if (!keys) continue;
+    track.keys = keys.map(([frame, x, y], i) => ({
+      id: `contact-key-${i}`,
+      tick: frame * 1600,
+      value: [x, y],
+    }));
+  }
+  const contacts: Array<[string, string, [number, number]]> = [
+    ["left-first-step", "left-sole", [0, 16]],
+    ["right-first-step", "right-sole", [15, 31]],
+    ["left-second-step", "left-sole", [30, 46]],
+    ["right-arrival", "right-sole", [45, 60]],
+    ["left-arrival", "left-sole", [55, 60]],
+  ];
+  travel.performance = contacts.map(
+    ([id, anchorRef, frames]): PerformanceContract => ({
+      id,
+      kind: "stance",
+      actorRef: actor.id,
+      frames,
+      anchorRef,
+      support: "first-frame",
+      maxDistancePixels: 0.5,
+    }),
+  );
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "992"')
+    .replace(
+      "slug: fixture-coordinated-performance",
+      "slug: fixture-walking-contact",
+    )
+    .replaceAll(
+      "993-fixture-coordinated-performance/",
+      "992-fixture-walking-contact/",
+    )
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Alternating walking contacts and spoken gesture study",
+    );
+}
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index c2f1851e..cee1d397 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -63,3 +63,20 @@ export function temporalCandidates(distances: number[]): {
   kind: string;
 }[];
 export function compareFrameHashes(before: string[], after: string[]): number[];
+
+export function performanceInspectionFrames(
+  moments: {
+    startMs: number;
+    durationMs: number;
+    articulated?: {
+      performance?: {
+        kind: string;
+        frames?: number[];
+        stressFrames?: number[];
+      }[];
+    };
+  }[],
+  fps: number,
+  frameCount: number,
+  limit?: number,
+): number[];
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index a91eccff..8f76f1a4 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -1,3 +1,4 @@
+import { extractObservationFrames } from "./observation-frames.mjs";
 import { observeFailedEpisode } from "./render-failure.mjs";
 import { fileURLToPath } from "node:url";
 import { measurePerformance } from "./performance-observation.mjs";
@@ -43,6 +44,76 @@ export function compareFrameHashes(before, after) {
     (_, frame) => frame,
   ).filter((frame) => before[frame] !== after[frame]);
 }
+/** Inspection samples, not qualification: authored intervals are half-open. */
+export function performanceInspectionFrames(
+  moments,
+  fps,
+  frameCount,
+  limit = 64,
+) {
+  if (
+    !Number.isFinite(fps) ||
+    fps <= 0 ||
+    !Number.isSafeInteger(frameCount) ||
+    frameCount < 1 ||
+    !Number.isSafeInteger(limit) ||
+    limit < 2
+  )
+    throw new Error("Invalid inspection frame grid or limit");
+  const selected = new Set();
+  const add = (frame) => {
+    if (Number.isSafeInteger(frame) && frame >= 0 && frame < frameCount)
+      selected.add(frame);
+  };
+  for (const moment of moments) {
+    const first = (moment.startMs * fps) / 1000;
+    const count = (moment.durationMs * fps) / 1000;
+    if (
+      !Number.isSafeInteger(first) ||
+      !Number.isSafeInteger(count) ||
+      count < 1
+    )
+      continue;
+    const interval = (window) => {
+      if (!Array.isArray(window) || window.length !== 2) return;
+      const [start, end] = window;
+      if (
+        !Number.isSafeInteger(start) ||
+        !Number.isSafeInteger(end) ||
+        start < 0 ||
+        end <= start ||
+        end > count
+      )
+        return;
+      for (const local of [
+        start - 1,
+        start,
+        Math.floor((start + end - 1) / 2),
+        end - 1,
+        end,
+      ])
+        if (local >= 0 && local < count) add(first + local);
+    };
+    for (const contract of moment.articulated?.performance ?? []) {
+      if (contract.kind === "carry" || contract.kind === "cut") {
+        // Adjacent displayed samples on both sides, including velocity context.
+        for (const frame of [first - 2, first - 1, first, first + 1])
+          add(frame);
+      } else {
+        interval(contract.frames);
+        if (contract.kind === "gesture-stress") interval(contract.stressFrames);
+      }
+    }
+  }
+  const frames = [...selected].sort((a, b) => a - b);
+  // Spread a bounded extraction budget across the full timeline, preserving ends.
+  return frames.length <= limit
+    ? frames
+    : Array.from(
+        { length: limit },
+        (_, i) => frames[Math.round((i * (frames.length - 1)) / (limit - 1))],
+      );
+}
 async function buildObservation({
   receiptPath,
   episode,
@@ -173,6 +244,7 @@ async function buildObservation({
     JSON.stringify(
       [
         "episode-observe.mjs",
+        "observation-frames.mjs",
         "performance-observation.mjs",
         "performance-contracts.mjs",
       ].map((name) => [
@@ -304,26 +376,14 @@ async function buildObservation({
       selected.add(frame);
     }
   }
+  for (const frame of performanceInspectionFrames(moments, fps, frameCount))
+    selected.add(frame);
   for (const finding of candidates.slice(0, 24)) selected.add(finding.frame);
+  const selectedFrames = [...selected].sort((a, b) => a - b);
+  await extractObservationFrames(receipt.outputPath, directory, selectedFrames);
   const frames = [];
-  for (const frame of [...selected].sort((a, b) => a - b)) {
+  for (const frame of selectedFrames) {
     const name = `frame-${String(frame).padStart(6, "0")}.png`;
-    await exec(
-      "ffmpeg",
-      [
-        "-v",
-        "error",
-        "-y",
-        "-i",
-        receipt.outputPath,
-        "-vf",
-        `select=eq(n\\,${frame})`,
-        "-frames:v",
-        "1",
-        path.join(directory, name),
-      ],
-      options,
-    );
     frames.push({
       frame,
       file: name,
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
diff --git a/packages/render-cli/src/observation-frames.mjs b/packages/render-cli/src/observation-frames.mjs
new file mode 100644
index 00000000..647671d8
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.mjs
@@ -0,0 +1,57 @@
+import fs from "node:fs";
+import path from "node:path";
+import { execFile } from "node:child_process";
+import { promisify } from "node:util";
+const exec = promisify(execFile);
+/** Decode selected movie frames once; publish only a complete numbered sequence. */
+export async function extractObservationFrames(movie, directory, frames) {
+  if (
+    frames.some(
+      (frame, i) =>
+        !Number.isSafeInteger(frame) ||
+        frame < 0 ||
+        (i > 0 && frame <= frames[i - 1]),
+    )
+  )
+    throw new Error(
+      "Inspection frames must be sorted unique nonnegative integers",
+    );
+  if (!frames.length) return;
+  const temporary = fs.mkdtempSync(path.join(directory, ".frames-"));
+  try {
+    await exec(
+      "ffmpeg",
+      [
+        "-v",
+        "error",
+        "-i",
+        movie,
+        "-vf",
+        `select=${frames.map((frame) => `eq(n\\,${frame})`).join("+")}`,
+        "-vsync",
+        "0",
+        "-start_number",
+        "0",
+        path.join(temporary, "frame-%06d.png"),
+      ],
+      { maxBuffer: 256 * 1024 * 1024, timeout: 180000 },
+    );
+    const names = fs.readdirSync(temporary).sort();
+    if (
+      names.length !== frames.length ||
+      names.some(
+        (name, i) => name !== `frame-${String(i).padStart(6, "0")}.png`,
+      )
+    )
+      throw new Error(
+        `Decoded inspection frame count ${names.length} differs from requested ${frames.length}`,
+      );
+    for (let i = 0; i < frames.length; i++)
+      fs.renameSync(
+        path.join(temporary, names[i]),
+        path.join(directory, `frame-${String(frames[i]).padStart(6, "0")}.png`),
+      );
+  } finally {
+    fs.rmSync(temporary, { recursive: true, force: true });
+  }
+}
diff --git a/packages/render-cli/src/observation-frames.test.mjs b/packages/render-cli/src/observation-frames.test.mjs
new file mode 100644
index 00000000..4d913ae7
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.test.mjs
@@ -0,0 +1,80 @@
+import { it, expect } from "vitest";
+import fs from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { execFileSync } from "node:child_process";
+import { extractObservationFrames } from "./observation-frames.mjs";
+
+it("preserves exact sparse decoded pixels and their movie-frame filenames without duplicate frames", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-"),
+  );
+  try {
+    const movie = path.join(directory, "movie.mkv");
+    execFileSync("ffmpeg", [
+      "-v",
+      "error",
+      "-f",
+      "lavfi",
+      "-i",
+      "testsrc=size=32x32:rate=30:duration=0.3",
+      "-c:v",
+      "ffv1",
+      movie,
+    ]);
+    const selected = [0, 2, 8];
+    await extractObservationFrames(movie, directory, selected);
+    for (const frame of selected) {
+      const expected = path.join(directory, "expected.png");
+      execFileSync("ffmpeg", [
+        "-v",
+        "error",
+        "-y",
+        "-i",
+        movie,
+        "-vf",
+        `select=eq(n\\,${frame})`,
+        "-frames:v",
+        "1",
+        expected,
+      ]);
+      expect(
+        fs.readFileSync(
+          path.join(directory, `frame-${String(frame).padStart(6, "0")}.png`),
+        ),
+      ).toEqual(fs.readFileSync(expected));
+    }
+    expect(
+      fs.readdirSync(directory).filter((name) => name.startsWith("frame-")),
+    ).toHaveLength(3);
+    expect(
+      fs.readdirSync(directory).some((name) => name.startsWith(".frames-")),
+    ).toBe(false);
+    const missing = path.join(directory, "missing");
+    fs.mkdirSync(missing);
+    await expect(
+      extractObservationFrames(movie, missing, [0, 99]),
+    ).rejects.toThrow("differs from requested");
+    expect(fs.readdirSync(missing)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+});
+it("refuses ambiguous frame order and cleans a failed decoder's temporary output", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-invalid-"),
+  );
+  try {
+    for (const frames of [[2, 0], [1, 1], [-1], [0.5]])
+      await expect(
+        extractObservationFrames("missing.mp4", directory, frames),
+      ).rejects.toThrow("sorted unique");
+    await expect(
+      extractObservationFrames("missing.mp4", directory, [0]),
+    ).rejects.toThrow();
+    await extractObservationFrames("missing.mp4", directory, []);
+    expect(fs.readdirSync(directory)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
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
diff --git a/packages/render-cli/src/performance-inspection.test.mjs b/packages/render-cli/src/performance-inspection.test.mjs
new file mode 100644
index 00000000..82ddbcef
--- /dev/null
+++ b/packages/render-cli/src/performance-inspection.test.mjs
@@ -0,0 +1,55 @@
+import { describe, expect, it } from "vitest";
+import { performanceInspectionFrames } from "./episode-observe.mjs";
+const moment = (performance, startMs = 2000) => ({
+  startMs,
+  durationMs: 2000,
+  articulated: { performance },
+});
+describe("performance inspection samples", () => {
+  it("samples narrow half-open stance and stress windows with surrounding context at the global offset", () => {
+    const frames = performanceInspectionFrames(
+      [
+        moment([
+          { kind: "stance", frames: [15, 31] },
+          { kind: "gesture-stress", frames: [0, 60], stressFrames: [27, 34] },
+        ]),
+      ],
+      30,
+      180,
+    );
+    expect(frames).toEqual([60, 74, 75, 82, 86, 87, 89, 90, 91, 93, 94, 119]);
+    expect(frames).not.toContain(120);
+  });
+  it("includes both displayed sides of a carry and clips at the movie boundary", () => {
+    expect(
+      performanceInspectionFrames([moment([{ kind: "carry" }])], 30, 61),
+    ).toEqual([58, 59, 60]);
+    expect(
+      performanceInspectionFrames([moment([{ kind: "cut" }], 0)], 30, 60),
+    ).toEqual([0, 1]);
+  });
+  it("deduplicates and spreads a bounded budget through late moments", () => {
+    const moments = Array.from({ length: 100 }, (_, i) =>
+      moment([{ kind: "stance", frames: [0, 60] }], i * 2000),
+    );
+    const frames = performanceInspectionFrames(moments, 30, 6000);
+    expect(frames).toHaveLength(64);
+    expect(new Set(frames).size).toBe(64);
+    expect(frames[0]).toBe(0);
+    expect(frames.at(-1)).toBe(5999);
+    expect(frames).toEqual([...frames].sort((a, b) => a - b));
+  });
+  it("does not manufacture frames for invalid intervals or off-grid moments", () => {
+    expect(
+      performanceInspectionFrames(
+        [
+          moment([{ kind: "stance", frames: [-1, 80] }]),
+          moment([{ kind: "stance", frames: [0, 10] }], 1),
+        ],
+        30,
+        180,
+      ),
+    ).toEqual([]);
+    expect(() => performanceInspectionFrames([], 0, 180)).toThrow();
+  });
+});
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
diff --git a/packages/render-cli/src/walking-contact.test.mjs b/packages/render-cli/src/walking-contact.test.mjs
new file mode 100644
index 00000000..2ed2fcba
--- /dev/null
+++ b/packages/render-cli/src/walking-contact.test.mjs
@@ -0,0 +1,127 @@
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
+import { walkingContactSource } from "../../episode-materializer/tests/support/walking-contact-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "walking-contact-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "992-fixture-walking-contact.md");
+  await writeFile(filePath, walkingContactSource(source, silentWave()));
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
+const assess = (r = records, e = episode) => measurePerformance(r, 30, e);
+const travel = (result) =>
+  result.find((g) => g.entity === "articulated:travel-01/performer");
+it("preserves five travel contacts and all existing arrival, attention and gesture contracts", () => {
+  const groups = assess();
+  const contracts = groups.flatMap((g) => g.contracts);
+  expect(contracts).toHaveLength(18);
+  expect(contracts.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(travel(groups).contracts).toHaveLength(5);
+  expect(travel(groups).rootDistancePixels).toBeCloseTo(160);
+  expect(
+    travel(groups).contracts.every((c) => c.maximumDistancePixels < 1e-9),
+  ).toBe(true);
+});
+it("declares support every displayed travel frame while the other foot swings", () => {
+  const contracts = episode.moments[0].articulated.performance;
+  for (let frame = 0; frame < 60; frame++)
+    expect(
+      contracts.some((c) => c.frames[0] <= frame && frame < c.frames[1]),
+    ).toBe(true);
+  const anchor = (frame, id) =>
+    records.find((r) => r.frame === frame).data.resolved.actors[0].anchors[id];
+  for (const [frame, id] of [
+    [7, "right-sole"],
+    [22, "left-sole"],
+    [37, "right-sole"],
+    [50, "left-sole"],
+  ])
+    expect(anchor(frame, id)[1]).toBeLessThan(anchor(0, id)[1] - 20);
+});
+it("fails moving-root stance when authored foot counter-motion is removed", async () => {
+  const changed = structuredClone(episode);
+  const moment = changed.moments[0];
+  for (const track of moment.articulated.production.actors[0].performances[0]
+    .tracks)
+    if (["travel-left-foot", "travel-right-foot"].includes(track.id))
+      for (const key of track.keys) key.value = [0, 0];
+  CompiledEpisodeSchema.parse(changed);
+  const player = await createArticulatedPlayback(moment.articulated, moment, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const translated = records.map((r) =>
+    r.entity === "articulated:travel-01"
+      ? { ...r, data: { resolved: player.sample(r.frame).resolvedFrame } }
+      : r,
+  );
+  const finding = travel(assess(translated, changed));
+  expect(finding.rootDistancePixels).toBeCloseTo(160);
+  expect(
+    finding.contracts.filter((c) => c.status === "fail").map((c) => c.id),
+  ).toEqual(["left-first-step", "right-first-step", "left-second-step"]);
+});
+it("keeps an incomplete contact interval unknown", () => {
+  const result = travel(assess(records.filter((r) => r.frame !== 22)));
+  expect(
+    result.contracts.find((c) => c.id === "right-first-step"),
+  ).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 22",
+  });
+});

```
