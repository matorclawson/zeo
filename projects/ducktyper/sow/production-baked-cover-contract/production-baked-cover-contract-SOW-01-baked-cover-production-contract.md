---
sow: production-baked-cover-contract
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: ff805f8f
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
done_when: "DuckTyper production-cover contract tests pass and all three production surfaces write a valid baked-cover manifest record"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-production-baked-cover-contract-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-production-baked-cover-contract-20260824
branch: stream/production-baked-cover-contract-20260824
last_host: matormini-01
last_head_sow_repo: 16357716
last_head_work_repo: beef3bff
issue_first: true
ledger:
  - claim: existing-cover-systems-reconciled-before-contract-design
    state: SHIPPED
    commit: 16357716
    check: "Read live bytes: HUD HudCover + coverTiming + TemplateRouter; episode EpisodeCover + render.mjs companion cover; comic-slides ComicFull + CLI carousel renderer. The finding is that HUD lead is currently 0 frames and thumbnail export is optional."
    gate: "recon-before-build"
open_questions: []
next_three_acts: ["land the pure contract and tests", "wire HUD one-second prepended cover and per-surface proof manifests", "gate and open one protected-trunk PR"]
restaufwand: 3
---

# SOW — production-baked-cover-contract · 01

## Goal

Make an approved, dedicated cover a production invariant rather than an operator memory
across HUD video, animated episode video, and comic-slide carousel output. A cover is not a
replacement frame: it is a separately budgeted one-second opening segment in a video and a
named first/thumbnail artifact in the carousel.

## Grounded design decision

The existing systems are retained, not replaced:

| Surface | Existing dedicated system | Contracted proof |
| --- | --- | --- |
| HUD | `HudCover` and `@sa/covers/videoCover` | frame-0 baked cover plus generated cover PNG provenance |
| Episode | `EpisodeCover` and `still-cover.mjs` | frame-0 baked cover plus same-run companion PNG |
| Comic slides | `ComicCover` / carousel thumbnail | first cover slide plus generated thumbnail copied into the run |

HUD currently defines `HUD_COVER_LEAD_FRAMES = 0`; this is the direct cause of the omission.
It will become 30 frames at 30fps. The template, voice, captions, and timing-sensitive visual
content shift by that lead, so authored content is not overwritten. The resulting duration is
one second longer unless a content author deliberately budgets it shorter.

The shared contract is deliberately narrow: a typed baked-cover requirement records surface,
opening duration, dedicated source, and proof artifact. The production command writes this
into its run manifest only after the cover proof has succeeded. A missing/zero-byte proof, or
an invalid cover declaration, rejects the run. It does not invent a new image generator, alter
content, or generate specific HUD media.

## Definition of done

1. Production RunSpec/artifact validation rejects a required baked cover without a valid proof.
2. HUD always has a 30-frame prepended `HudCover`; voice/captions/template begin after it.
3. HUD render produces its dedicated cover PNG even when callers omit old thumbnail options,
   and writes cover provenance with the MP4 run manifest.
4. Episode render records its existing 30-frame `EpisodeCover` and required companion PNG;
   comic-slide carousel records its existing cover-first output and thumbnail proof.
5. Unit tests cover valid and invalid requirements for MP4 and ordered-deck surfaces; no specific
   production media is rendered in this infrastructure stream.

## Must not

- Do not swap or silently choose an arbitrary content frame as a cover.
- Do not create new generated images or modify a current HUD/episode's creative content.
- Do not change canonical comic-slide production from its Playwright PNG carousel to legacy MP4.
