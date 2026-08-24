---
project: ducktyper
sow: comic-slides-release
rev: b
n: 2
schema_rev: 17
incarnation: 09cf09ee
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "operator directive 2026-08-24"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-comic-slides-release-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-comic-slides-release-20260824
branch: stream/comic-slides-release-20260824
last_host: matormini-01
last_head_sow_repo: 460119879c9ecbd8c8b6c684fb95574e42fb70ab
last_head_work_repo: 69db35ef327aa0f0768ef44c7571a96de3d60110
issue_first: true
restaufwand: 0
ledger:
  - claim: 004-companion-package-selected-with-byte-grounded-editorial-lineage
    state: SHIPPED
    commit: "zeroemployeeorg/org@4601198"
    check: "direct read: content/episodes/004-skill-tool-boundaries.md and content/briefs/004-skill-tool-boundaries.md name local/global tool scope plus shared-memory bank-call lesson; content/protocols/975-rasa-local-global-tools.md carries those same two lessons in the existing eight-beat carousel protocol"
  - claim: profrod-branded-companion-deck-rendered-with-cover-thumbnail-and-outro
    state: SHIPPED
    commit: "ducktyper@69db35ef"
    check: "dt comic-slides-render --protocol=975-rasa-local-global-tools --format=linkedin-carousel --brand=profrod -> 10 1080x1080 PNG slides, explicit thumbnail, PDF and carousel.manifest.json under SA_Media/renders/comic-slides/975-rasa-local-global-tools/20260824015824; manifest asserts requestedBrand=resolvedBrand=profrod, CTA profrod.ai, S0 and thumbnail byte-identical"
  - claim: all-live-cast-svg-transparency-is-gated-before-release
    state: SHIPPED
    commit: "ducktyper@69db35ef"
    check: "npm test -w @sa/assets -- cast-svg-promotion.test.ts -> 2/2 green, including Sharp raster alpha verification across all 139 promoted Mator/ProfRod/Quackster SVG assets"
  - claim: full-deck-human-review-packet-produced
    state: SHIPPED
    commit: "ducktyper@69db35ef"
    check: "none — full-deck contact sheet visually inspected at SA_Media/tmp/comic-slides-release/20260824015824/full-deck-contact-sheet.png; no black character rectangles remain, but operator eyes are the perceptual release verdict"
---

# SOW — comic-slides-release · SOW-02 · 004 companion ProfRod carousel publish packet

## Delivered package

The current 004 companion is a real ten-image ProfRod AI carousel, not an
unrelated demo or a video still substitute. It uses the pre-existing
`975-rasa-local-global-tools` protocol because it covers the exact same
local/global tool boundary and bank-style re-authentication / project-memory
lesson as 004's source brief and moment-format episode.

Publish package:

- `SA_Media/renders/comic-slides/975-rasa-local-global-tools/20260824015824/`
  - S0 cover through S8 content / CTA, S9 shared ProfRod outro
  - `rasa-local-global-tools_thumbnail.png` — byte-identical to S0
  - `rasa-local-global-tools.pdf` — ten-page deck
  - `carousel.manifest.json` — `requestedBrand` and `resolvedBrand` both
    `profrod`, CTA `profrod.ai`
- `SA_Media/tmp/comic-slides-release/20260824015824/full-deck-contact-sheet.png`
  — the full review sheet, in render order.

## Defect caught and reconciled

The first fresh run was correctly rejected despite a green renderer: visual
review exposed opaque black full-viewBox paths in the newly promoted Mator and
ProfRod SVGs. The failure was shared by episode and comic renders, so it was
not patched only in the carousel. DuckTyper commit `69db35ef` removes exactly
the exporter-generated full-canvas black paths from the affected live cast
assets and adds a Sharp raster alpha regression test over all 139 promoted
cast SVGs. The final carousel was rebuilt only after that commit and inspected
again; the black rectangles are gone.

## Scope and contracts

This surface is an image carousel, so it has no narration/music timeline and
does not manufacture an audio-ducking claim. Its dedicated carousel system
already provides the appropriate static-cover/post-thumbnail contract: S0 is
the cover and the explicit thumbnail is a copy of those same bytes; the shared
outro is appended as S9. The result is explicitly `--brand=profrod`; it does
not reuse ZeroEmployee Organization chrome, handle, or URL.

## Operator eyes requested

Please review the contact sheet and the actual S0 / S9 images before posting.
The specific question: does the deck read as one coherent ProfRod AI classroom
artifact, with clean character transparency and legible narrative flow, rather
than a generic carousel?

## Channel audit

All decisions and findings from this stream are filed in this SOW chain: yes.
