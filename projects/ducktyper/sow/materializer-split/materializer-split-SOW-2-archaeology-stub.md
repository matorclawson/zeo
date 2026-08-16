---
sow: materializer-split
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: materializer-split-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb
last_head_work_repo: 87703cb
carry_forward:
  - "07-emit-actions-json disputed scope: raised SOW-phase-ms-materializer-status-rev-A.md:52/491-497, still OPEN at SOW-Phase-MS-Materializer-Split-Implementation-Guide.md:250/263 ('confirm with operator'), never mentioned again — no confirmation, no ruling, no retraction"
  - "MS-10 immutable hand-off: raised SOW-phase-ms-materializer-status-rev-A.md:50/516, still OPEN at SOW-Phase-MS-Materializer-Split-Implementation-Guide.md:244/261, never mentioned in Rev C or Rev D despite Rev D's rev-D-closeout.md:213 'nothing... is outstanding'"
  - "Heavy-nested-schema field dump (ResolvedVisual/ResolvedCharacter/CoverConfig/CtaConfig/DebugSummary): assigned SOW-phase-ms-materializer-status-rev-A.md:538-541, scripted SOW-Phase-MS-Materializer-Split-Implementation-Guide.md:290-301, never reported run or retracted in Rev C/Rev D (the strict-fixture problem it targeted was instead patched a different way, SOW-phase-ms-materializer-split-master.md:26)"
  - "OV 8->9 resolve-overlays portability (sourceCard? on OverlayVisualEventSchema): live and open at chain tail, SOW-phase-ms-materializer-split-rev-D-closeout.md:228-232, explicitly independent of the split, still unshipped"
  - "video-human live fixture (recordings/rod/intro.mp4 + closing.mp4): the one item carried unbroken across all 4 files (rev-A.md:506, Implementation-Guide.md:201/234/264/303, master.md:30-31, rev-D-closeout.md:233/269), still missing at the tail, blocks the video-overlay warm-cache proof only"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep materializer-split"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — materializer-split (`phase-ms-materializer-split`, Rev A → Implementation Guide → Rev C → Rev D closeout)

The chain was a 4-file engineering program (one status/handoff, one master implementation guide
functionally-but-not-titularly "Rev B," one master guide "Rev C," one closeout "Rev D") that split
`@sa/episode-compiler` into a pure compiler and a new effectful `@sa/episode-materializer` package —
moving every TTS/ASR/ffmpeg/music/translate side effect behind an injected-port stage contract,
without changing the IR except one deliberate, coordinated schema bump. See
`materializer-split-SOW-1-archaeology-recon.md` for the full findings (birth order established from
content since git birth-commit order carries zero information on this chain — all 4 files share the
same two bulk-import commits — dropped ideas, unchecked claims, and the ruling trail).

Status is **CLOSEOUT**, not HELD/BLOCKED/STALE: the chain's own tail (Rev D) states the split is
"finished, structural, and enforced" and backs the claim with a live-gate run on the operator's
tree — `make episode-materialize episode=001-memory-architecture` observed 0 API / 0 ffmpeg calls,
byte-identical timing, and all invariants green (`SOW-phase-ms-materializer-split-rev-D-closeout.md`
§3) — not merely asserted. This is a genuine completion on the chain's own stated, narrow DoD (the
compiler/materializer boundary). It is not a clean CLOSEOUT in every respect, though: the recon
found two previously-named-OPEN decisions (`07-emit-actions-json` scope, `MS-10` immutable
hand-off) and one assigned groundwork task (the heavy-schema field dump) that silently drop out of
the record between the Implementation Guide and Rev C without any rev confirming, deferring, or
retiring them — Rev D's completion claim is filed without acknowledging that gap. Two further items
remain explicitly open and independent of the split itself (OV 8→9 portability, the video-human live
fixture) and are carried forward rather than closed.
