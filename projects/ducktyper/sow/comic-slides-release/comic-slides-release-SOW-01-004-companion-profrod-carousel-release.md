---
project: ducktyper
sow: comic-slides-release
rev: a
n: 1
schema_rev: 17
incarnation: 09cf09ee
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-comic-slides-release-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-comic-slides-release-20260824
branch: stream/comic-slides-release-20260824
last_host: matormini-01
last_head_sow_repo: 70cd3e1ce33f33cfc09e77a706199c4916c251ef
last_head_work_repo: 618db0582071750565c7542a37cd01aa049eb990
issue_first: true
done_when: "dt comic-slides-render --protocol=975-rasa-local-global-tools --brand=profrod -> genuine ProfRod-branded S0-S9 PNG deck, explicit thumbnail, PDF and manifest; manifest requestedBrand=resolvedBrand=profrod; inspect full contact sheet and file closeout"
restaufwand: 4
next_three_acts:
  - "run current main's comic-slides production bootstrap so the dedicated worktree has the shared media/fonts dependencies"
  - "render the already-authored 975 companion package with --brand=profrod and inspect its manifest plus every slide in a contact sheet"
  - "file evidence-backed closeout and open a narrowly scoped review PR; do not alter active episode or HUD code"
ledger:
  - claim: 004-companion-package-selected-with-byte-grounded-editorial-lineage
    state: PROGRESS
    check: "direct read: content/episodes/004-skill-tool-boundaries.md and content/briefs/004-skill-tool-boundaries.md name the local/global-tool plus shared-memory bank-call lesson; content/protocols/975-rasa-local-global-tools.md carries the same two lessons in an existing eight-beat carousel protocol"
---

# SOW — comic-slides-release · SOW-01 · 004 companion ProfRod carousel

## Decision

Release the existing `975-rasa-local-global-tools` carousel as the comic-slide
companion to episode 004. This is a grounded selection, not a newly invented
topic: 004's brief and moment source teach local-versus-global tool scope and
project memory through the repeated bank-authentication example; 975 already
contains those same two factual lessons as a hand-finished eight-beat
comic-slide protocol.

The previous 975 proof is not publishable evidence for this release. Its latest
manifest at `SA_Media/renders/comic-slides/975-rasa-local-global-tools/
20260821183147/carousel.manifest.json` records `requestedBrand` and
`resolvedBrand` as `zero-employee`, with `zeroemployee.org` CTA. This release
must render `--brand=profrod`, whose descriptor supplies ProfRod AI chrome,
`profrod.ai`, and `@profrodai` identity. The render manifest is the mechanical
brand receipt.

## Existing production system confirmed

`dt comic-slides-render` is the canonical Playwright PNG carousel path
(`packages/cli/src/commands/render.ts`, comic-slides-render). Its production
renderer `packages/covers/src/protocolCarousel/render.ts` synthesizes S0 cover,
renders all authored slides, appends the shared outro, exports an explicit
`<slug>_thumbnail.png`, and assembles the PDF. That means comic slides have a
dedicated cover system, rather than borrowing the video 1--2-frame chapter
contract. The release proof is S0 plus the explicit thumbnail's byte identity
and the rendered deck manifest; no MP4 or still substitute is claimed.

## Scope boundary

This stream owns the release wiring/evidence for the already-authored companion
only. It does not alter active episode 004 or HUD source. It will use the live
true-SVG cast resolver by rendering current `origin/main`, and it will not map
or generate any new assets. Comic slides are images: the episode/HUD audio
ducking contract does not invent audio where this surface has none.

## Required release evidence

1. A timestamped deck under
   `SA_Media/renders/comic-slides/975-rasa-local-global-tools/<timestamp>/`.
2. S0 cover, all narrative slides, and shared outro in manifest order; an
   explicit thumbnail export; PDF; all image outputs genuine, non-empty PNGs.
3. `requestedBrand=resolvedBrand=profrod`, ProfRod descriptor hash, and no
   ZeroEmployee URL/handle in the release manifest.
4. A full-deck contact sheet under `SA_Media/tmp` inspected before the review
   request. The human perceptual verdict remains operator eyes.

## Resume pointer

Provision this new worktree using the existing DuckTyper production bootstrap;
do not manually guess media/font links. Then render 975 with explicit
`--brand=profrod`, keep temporary diagnostics/contact sheets under
`SA_Media/tmp`, and file the closeout once output and manifest claims are
independently checked.
