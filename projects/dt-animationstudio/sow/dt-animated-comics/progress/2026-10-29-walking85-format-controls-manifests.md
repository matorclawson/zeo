# Walking85 format-control data manifests, 2026-10-29

sow: dt-animated-comics-SOW-01 rev3

contribution sow: pomar-SOW-87 rev43

This data-only record follows Architect msg-architect-arch-dtac-md-manifest-20261029T184750Z. It preserves six JSON documents and the checksum lines verbatim. Script bodies remain on their Pomar fork branch and are not embedded here. Historical 1aa/c9 snapshots are not current execution authority. Current c46 is deliberately NON_RUNNABLE with ENTRY_FIT open; no control, formatter, test or native run is implied.

## 2026-10-29-walking85-format-controls-1aa407c-packet.json

Original source filename: format-packet.json. Bytes: 2467.

SHA256: 84a4629987c767d53fc2b89aa8024d919b9e32a56d2d61b6fbeb364ef2e551b0

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "schema": "dtac-fixed-source-format-packet-v1",
  "head": "fd20fb2f18ea4d04ea035c2a16641b8ff1838d8e",
  "files": {
    "invoke-format.py": {
      "local_name": "invoke-format.py",
      "bytes": 4639,
      "sha256": "678c50e97fc28c60eea8c0b7382f4bb7cfa8593b38cd911596eeb62a8804d154"
    },
    "format-phase.py": {
      "local_name": "format-phase.py",
      "bytes": 4517,
      "sha256": "103949e70ede9f44db597149c954ca55e409aa41c8db0b6923204a5fbe7869a4"
    },
    "sealed-source-data.json": {
      "local_name": "sealed-source-data.json",
      "bytes": 55943,
      "sha256": "11f896c1b4f74d259089f0a26d2785a0e6cc831264e39be3b560236380a6a9c2"
    },
    "source.bundle": {
      "local_name": "pomar-fd20fb2-shallow-source.bundle",
      "bytes": 1085765,
      "sha256": "ab084d2c302c972b4728b0d1053015fee6fef5bb6d68b5016d3c44da64fbd479"
    }
  },
  "outside": {
    "local_name": "dispatch-format.py",
    "bytes": 7895,
    "sha256": "014df0614be44653dbc017bd88dd7033b2046181b5bfae0bcfe6654d6de6abe8"
  },
  "authority": "Architect ans_fdc37db378394be4 17:29Z",
  "basis": "Fixed operator ingress/return follows App dispatch-original fdf93d3e; qualified control pair unchanged. New source-specific phase only formats EXACT2 and retains postimages. No compiler/test/native driver executed.",
  "selectionRequiredFields": [
    "id",
    "whole_seconds=300",
    "case",
    "source_head",
    "repository",
    "repository_exclusion_ref",
    "entry_from_epoch",
    "entry_until_epoch",
    "max_end",
    "packet_sha256"
  ],
  "limits": {
    "wholeSeconds": 300,
    "rssMiB": 1024,
    "diskMiB": 256,
    "rawBytes": 4194304,
    "graceSeconds": 10,
    "reserveSeconds": 20,
    "readySeconds": 5,
    "pollSeconds": 0.25,
    "nice": 10,
    "loadStrictLessThan": 12
  },
  "protocol": "First supplied T0 before any script imports beyond outside watchdog arming; SAME E=T0+300 through all SSH/scp, materialization, format, standard drain/TMP removal/archive/hash readback and outside return. No retry/newID; unknown preserves original. Fresh disposable G private0700, no host credentials/network/real remotes. No source code in mail.",
  "staticCorrection": "Before execution: selection pins exact packet bytes; packet pins actual outside/phase/input files; native caller asserts original T0/E join; outside receipt fsyncs containing directory. No script executed/tested and no original started."
}
```

## 2026-10-29-walking85-format-controls-1aa407c-code.json

Original source filename: control-code-publication-verified.json. Bytes: 2041.

SHA256: 7f789845bf0d0003dedcc51b4e1d70a15112052a61a7ccce6919ff1e0ab90383

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "authority": "Architect ans_71902c18e8cdbc82",
  "repository": "matorclawson/pomar",
  "branch": "dt-animated-comics/format-controls-20261029",
  "commit": "1aa407c71fe74cdce0ae5901c074c6d7804a72cc",
  "tree": "c18cf1772582efb98695f1b9a1c659f1019519ef",
  "base": "d115cca68238cef853bb524ba3ae57d3cb1f59a3",
  "publication": "VERIFIED_OWN_FORK_BRANCH_ONLY_NO_PR_NO_RUN",
  "files": [
    {
      "path": "qualification/walking85-format-controls-20261029/dispatch-format.py",
      "bytes": 7895,
      "sha256": "014df0614be44653dbc017bd88dd7033b2046181b5bfae0bcfe6654d6de6abe8",
      "blob": "69292e4b6fbdd56eafe5c8a6f30c1206f872510a",
      "url": "https://github.com/matorclawson/pomar/blob/1aa407c71fe74cdce0ae5901c074c6d7804a72cc/qualification/walking85-format-controls-20261029/dispatch-format.py"
    },
    {
      "path": "qualification/walking85-format-controls-20261029/invoke-format.py",
      "bytes": 4639,
      "sha256": "678c50e97fc28c60eea8c0b7382f4bb7cfa8593b38cd911596eeb62a8804d154",
      "blob": "68da9abc2c13d3e259cfde818e02950677cc08fa",
      "url": "https://github.com/matorclawson/pomar/blob/1aa407c71fe74cdce0ae5901c074c6d7804a72cc/qualification/walking85-format-controls-20261029/invoke-format.py"
    },
    {
      "path": "qualification/walking85-format-controls-20261029/format-phase.py",
      "bytes": 4517,
      "sha256": "103949e70ede9f44db597149c954ca55e409aa41c8db0b6923204a5fbe7869a4",
      "blob": "bf77c40b53b5450411015d4e26cb732ae5b3d637",
      "url": "https://github.com/matorclawson/pomar/blob/1aa407c71fe74cdce0ae5901c074c6d7804a72cc/qualification/walking85-format-controls-20261029/format-phase.py"
    }
  ],
  "formatPacket": {
    "bytes": 2467,
    "sha256": "84a4629987c767d53fc2b89aa8024d919b9e32a56d2d61b6fbeb364ef2e551b0"
  },
  "productSource": "fd20fb2 unchanged/unformatted/untested; not contained in this control branch",
  "reviewOwner": "zeoreviewer before execution; Pomar owning compatibility; Scheduler one-use selection"
}
```

## 2026-10-29-walking85-format-controls-c9f3556-packet.json

Original source filename: format-packet.json. Bytes: 3824.

SHA256: c305011f7f4a5da318d449903751ed581cd9bc11cac3b54b6b4d2cc951df533d

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "schema": "dtac-fixed-source-format-packet-v2",
  "head": "fd20fb2f18ea4d04ea035c2a16641b8ff1838d8e",
  "files": {
    "invoke-format.py": {
      "local_name": "invoke-format.py",
      "bytes": 7661,
      "sha256": "b2bfc4e3abd7e461c1f69970f7ef5f344f4b7cac88f8eeadcdd7cc95aabb687a"
    },
    "format-phase.py": {
      "local_name": "format-phase.py",
      "bytes": 4794,
      "sha256": "59ac932b9e655cf1dc05d131acdab646713b5d71ba9c9c608b9476a8a528fd47"
    },
    "sealed-source-data.json": {
      "local_name": "/Volumes/ZeoWorkCS/dt-animated-comics-maintainer/qualification-contract-20261029/source-fd20fb2/sealed-source-data.json",
      "bytes": 55943,
      "sha256": "11f896c1b4f74d259089f0a26d2785a0e6cc831264e39be3b560236380a6a9c2"
    },
    "source.bundle": {
      "local_name": "/Volumes/ZeoWorkCS/dt-animated-comics-maintainer/qualification-contract-20261029/source-fd20fb2/pomar-fd20fb2-shallow-source.bundle",
      "bytes": 1085765,
      "sha256": "ab084d2c302c972b4728b0d1053015fee6fef5bb6d68b5016d3c44da64fbd479"
    }
  },
  "outside": {
    "local_name": "dispatch-format.py",
    "bytes": 10178,
    "sha256": "20f4ce19bf67a3b0c5a7606055d56bd3ea46b635722ea155e7799864ac4abc08"
  },
  "authority": "Architect18:01 one-off branch route;18:04 operator one-off choice;18:08 duration/monotonic correction",
  "basis": "Fixed operator ingress/return follows App dispatch-original fdf93d3e; qualified control pair unchanged. New source-specific phase only formats EXACT2 and retains postimages. No compiler/test/native driver executed.",
  "selectionRequiredFields": [
    "id",
    "whole_seconds=300",
    "case",
    "source_head",
    "repository",
    "repository_exclusion_ref",
    "entry_from_epoch",
    "entry_until_epoch",
    "max_end",
    "packet_sha256"
  ],
  "limits": {
    "wholeSeconds": 300,
    "rssMiB": 1024,
    "diskMiB": 256,
    "rawBytes": 4194304,
    "graceSeconds": 10,
    "reserveSeconds": 20,
    "readySeconds": 5,
    "pollSeconds": 0.25,
    "nice": 10,
    "loadStrictLessThan": 12
  },
  "protocol": "Outside caller establishes first T0 and one300-second monotonic end on entry before ingress. Only remaining duration minus fixed10-second transport margin and20-second outside-return reserve crosses hosts; first remote lease acknowledgement RTT must be at most10seconds or candidate never starts. All ENG helpers and phase consume that same persisted ENG monotonic end, never an outside epoch or a fresh duration. Unchanged83a9/b899 receive only an ENG-local compatibility epoch. Independent monotonic owned work/controller group fences prevent wall rollback extending execution. Exact original/postimage/raw/receipts/archive and verified outside return still finish under outside original monotonic end. Unknown/late retains original/no retry. No cold/fault/script/source execution performed.",
  "staticCorrection": "Caller timing, helper timing, fixed work subprocess limits and parent controller fences use monotonic remaining budgets; source/format/input seals and standard control bytes unchanged. New exact packet SHA must be selected; old84a46299 not current.",
  "codeCommit": "c9f3556ff757e91740b904bfafe0493ea8405b6e",
  "previousCodeCommit": "1aa407c71fe74cdce0ae5901c074c6d7804a72cc",
  "previousPacketSHA256": "84a4629987c767d53fc2b89aa8024d919b9e32a56d2d61b6fbeb364ef2e551b0",
  "finding": "DTAC-FORMAT-CROSSHOST-E-01; correction authored, independent successor review pending; not a closure claim",
  "outsideInvocation": {
    "interpreter": "/usr/bin/python3",
    "arguments": [
      "-I",
      "dispatch-format.py",
      "ACTUAL_ONE_USE_SELECTION_JSON"
    ],
    "firstT0": "Established at fixed caller entry, not passed as a foreign wall timestamp",
    "execution": "NOT_STARTED"
  }
}
```

## 2026-10-29-walking85-format-controls-c9f3556-code.json

Original source filename: control-code-publication-verified.json. Bytes: 1556.

SHA256: d9a42e45a60f5641ec2c842dae691f4879d5c614be1bd278ffbefeef298887bd

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "commit": "c9f3556ff757e91740b904bfafe0493ea8405b6e",
  "parent": "1aa407c71fe74cdce0ae5901c074c6d7804a72cc",
  "tree": "a76baecf2649006d84aa166dd73d145d5d90b3e2",
  "url": "https://github.com/matorclawson/pomar/tree/c9f3556ff757e91740b904bfafe0493ea8405b6e/qualification/walking85-format-controls-20261029",
  "state": "VERIFIED_FORK_BRANCH_SUCCESSOR_BEFORE_INDEPENDENT_REVIEW_NO_EXECUTION",
  "files": [
    {
      "name": "dispatch-format.py",
      "path": "qualification/walking85-format-controls-20261029/dispatch-format.py",
      "bytes": 10178,
      "sha256": "20f4ce19bf67a3b0c5a7606055d56bd3ea46b635722ea155e7799864ac4abc08",
      "blob": "b52ad651f0a63a550c12108d39a3023be4681cf6"
    },
    {
      "name": "invoke-format.py",
      "path": "qualification/walking85-format-controls-20261029/invoke-format.py",
      "bytes": 7661,
      "sha256": "b2bfc4e3abd7e461c1f69970f7ef5f344f4b7cac88f8eeadcdd7cc95aabb687a",
      "blob": "4f0b485098b689ab3669d804e66bc10bc3026f9b"
    },
    {
      "name": "format-phase.py",
      "path": "qualification/walking85-format-controls-20261029/format-phase.py",
      "bytes": 4794,
      "sha256": "59ac932b9e655cf1dc05d131acdab646713b5d71ba9c9c608b9476a8a528fd47",
      "blob": "eb754bb1ad3b0ea75d67afaf9102c6c2e5e55151"
    }
  ],
  "formatPacketBytes": 3824,
  "formatPacketSHA256": "c305011f7f4a5da318d449903751ed581cd9bc11cac3b54b6b4d2cc951df533d",
  "finding": "DTAC-FORMAT-CROSSHOST-E-01 successor static review requested, no closure claimed"
}
```

## 2026-10-29-walking85-format-controls-c46de6c-packet.json

Original source filename: format-packet.json. Bytes: 3897.

SHA256: 659d47a114ca812012a658632ab779e7179f77a991ebd598a816737dee85b792

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "schema": "dtac-fixed-source-format-packet-v2",
  "head": "fd20fb2f18ea4d04ea035c2a16641b8ff1838d8e",
  "files": {
    "invoke-format.py": {
      "local_name": "invoke-format.py",
      "bytes": 8178,
      "sha256": "c2f48924466cda0ee22ed0c38bf0feec8db59f176d4577c84f177740e349c167"
    },
    "format-phase.py": {
      "local_name": "format-phase.py",
      "bytes": 4794,
      "sha256": "59ac932b9e655cf1dc05d131acdab646713b5d71ba9c9c608b9476a8a528fd47"
    },
    "sealed-source-data.json": {
      "local_name": "/Volumes/ZeoWorkCS/dt-animated-comics-maintainer/qualification-contract-20261029/source-fd20fb2/sealed-source-data.json",
      "bytes": 55943,
      "sha256": "11f896c1b4f74d259089f0a26d2785a0e6cc831264e39be3b560236380a6a9c2"
    },
    "source.bundle": {
      "local_name": "/Volumes/ZeoWorkCS/dt-animated-comics-maintainer/qualification-contract-20261029/source-fd20fb2/pomar-fd20fb2-shallow-source.bundle",
      "bytes": 1085765,
      "sha256": "ab084d2c302c972b4728b0d1053015fee6fef5bb6d68b5016d3c44da64fbd479"
    }
  },
  "outside": {
    "local_name": "dispatch-format.py",
    "bytes": 11941,
    "sha256": "7054689607a0cc615b1404228507db5f047acf9c4320c26b31702dc3fdf74352"
  },
  "authority": "Architect18:01 one-off branch route;18:04 operator one-off choice;18:08 duration/monotonic correction",
  "basis": "Fixed operator ingress/return follows App dispatch-original fdf93d3e; qualified control pair unchanged. New source-specific phase only formats EXACT2 and retains postimages. No compiler/test/native driver executed.",
  "selectionRequiredFields": [
    "id",
    "whole_seconds=300",
    "case",
    "source_head",
    "repository",
    "repository_exclusion_ref",
    "entry_from_epoch",
    "entry_until_epoch",
    "max_end",
    "packet_sha256"
  ],
  "limits": {
    "wholeSeconds": 300,
    "rssMiB": 1024,
    "diskMiB": 256,
    "rawBytes": 4194304,
    "graceSeconds": 10,
    "reserveSeconds": 20,
    "readySeconds": 5,
    "pollSeconds": 0.25,
    "nice": 10,
    "loadStrictLessThan": 12
  },
  "protocol": "Original outside300s monotonic duration/10s boundedRTT margin/20s return reserve and one persisted ENG monotonic end retained. Native controller AND separately sessioned work mode arm minimal owned-group expiry from that captured end BEFORE extra imports/Path/lease I/O. Subsequent helper guards receive captured ENG-local monotonic end directly, cross-check file data only after fence. All fixed input/return bytes flow through same-lease-fenced data-only SSH receivers/sender; no unguarded SFTP process. Qualified83a9/b899 and source seals unchanged. Explicit pre-ingress NO_START while actual maintained memory/current-exclusion receiving is unavailable; no selection bool or snapshot bypass. No execution, fault/cold tests or source qualification.",
  "staticCorrection": "Coherent partial same3-script repair, not a functioning/adopted preentry FIT operation, general runner or current execution clearance.",
  "codeCommit": "c46de6c40bdfa15ba05bce79ce5711f8da763e31",
  "previousCodeCommit": "c9f3556ff757e91740b904bfafe0493ea8405b6e",
  "previousPacketSHA256": "c305011f7f4a5da318d449903751ed581cd9bc11cac3b54b6b4d2cc951df533d",
  "finding": "EARLY_EXPIRY and raw-SFTP I/O fixes authored; independent exact-head disposition pending. ENTRY_FIT remains OPEN and forces NO_START before ingress.",
  "outsideInvocation": {
    "interpreter": "/usr/bin/python3",
    "arguments": [
      "-I",
      "dispatch-format.py",
      "ACTUAL_ONE_USE_SELECTION_JSON"
    ],
    "firstT0": "Established at fixed caller entry, not passed as a foreign wall timestamp",
    "execution": "NOT_STARTED"
  },
  "state": "NON_RUNNABLE_NO_START_ENTRY_FIT_OPERATION_UNAVAILABLE",
  "sourceTransport": "Fixed own-group monotonic-fenced SSH data receivers/sender; no SCP/SFTP transfer in successor."
}
```

## 2026-10-29-walking85-format-controls-c46de6c-code.json

Original source filename: control-code-publication-verified.json. Bytes: 1738.

SHA256: 2aa14c015e660ecf56297658a02d5dfdf47a0cd717eaff31a917895b4c2f30d1

```json
{
  "sow": "pomar-SOW-87 rev43 / DTAC01rev3",
  "commit": "c46de6c40bdfa15ba05bce79ce5711f8da763e31",
  "parent": "c9f3556ff757e91740b904bfafe0493ea8405b6e",
  "tree": "dc8e9cfcbf1585b2beb92dd788940316fff2232e",
  "url": "https://github.com/matorclawson/pomar/tree/c46de6c40bdfa15ba05bce79ce5711f8da763e31/qualification/walking85-format-controls-20261029",
  "state": "NON_RUNNABLE_NO_START_ENTRY_FIT_OPERATION_UNAVAILABLE",
  "publication": "FORK_BRANCH_VERIFIED_NOT_EXECUTED_NOT_REVIEW_ACCEPTED",
  "files": [
    {
      "name": "dispatch-format.py",
      "path": "qualification/walking85-format-controls-20261029/dispatch-format.py",
      "bytes": 11941,
      "sha256": "7054689607a0cc615b1404228507db5f047acf9c4320c26b31702dc3fdf74352",
      "blob": "1c60a419b61cdc952fdeacf162b0c3895632ab3b"
    },
    {
      "name": "invoke-format.py",
      "path": "qualification/walking85-format-controls-20261029/invoke-format.py",
      "bytes": 8178,
      "sha256": "c2f48924466cda0ee22ed0c38bf0feec8db59f176d4577c84f177740e349c167",
      "blob": "bf1fdffd12bd6db074f1a9ea4f690234f5c10f7d"
    },
    {
      "name": "format-phase.py",
      "path": "qualification/walking85-format-controls-20261029/format-phase.py",
      "bytes": 4794,
      "sha256": "59ac932b9e655cf1dc05d131acdab646713b5d71ba9c9c608b9476a8a528fd47",
      "blob": "eb754bb1ad3b0ea75d67afaf9102c6c2e5e55151"
    }
  ],
  "formatPacketBytes": 3897,
  "formatPacketSHA256": "659d47a114ca812012a658632ab779e7179f77a991ebd598a816737dee85b792",
  "entryFIT": "OPEN: actual maintained operation unavailable, explicit refusal before ingress",
  "oldSelection181701": "UNUSED_NO_START; never retargeted",
  "sourceProduct": "fd20/seals unchanged/unformatted/untested"
}
```

## 2026-10-29-walking85-format-controls-SHA256SUMS.txt

Bytes: 732.

SHA256: 9191d9cb8232db7897b5f20dd056392d767ca0d3f1a8915a4249e239193a82de

```text
84a4629987c767d53fc2b89aa8024d919b9e32a56d2d61b6fbeb364ef2e551b0  2026-10-29-walking85-format-controls-1aa407c-packet.json
7f789845bf0d0003dedcc51b4e1d70a15112052a61a7ccce6919ff1e0ab90383  2026-10-29-walking85-format-controls-1aa407c-code.json
c305011f7f4a5da318d449903751ed581cd9bc11cac3b54b6b4d2cc951df533d  2026-10-29-walking85-format-controls-c9f3556-packet.json
d9a42e45a60f5641ec2c842dae691f4879d5c614be1bd278ffbefeef298887bd  2026-10-29-walking85-format-controls-c9f3556-code.json
659d47a114ca812012a658632ab779e7179f77a991ebd598a816737dee85b792  2026-10-29-walking85-format-controls-c46de6c-packet.json
2aa14c015e660ecf56297658a02d5dfdf47a0cd717eaff31a917895b4c2f30d1  2026-10-29-walking85-format-controls-c46de6c-code.json
```
