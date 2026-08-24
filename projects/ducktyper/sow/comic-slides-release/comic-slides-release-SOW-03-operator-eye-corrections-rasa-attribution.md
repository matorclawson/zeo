---
project: ducktyper
sow: comic-slides-release
rev: c
n: 3
schema_rev: 17
incarnation: 09cf09ee
created: 2026-08-24
updated: 2026-08-24
supersedes: b
requested_by: "operator eye 2026-08-24"
status: PROGRESS
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-comic-slides-release-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-comic-slides-release-20260824
branch: stream/comic-slides-release-20260824
last_host: matormini-01
last_head_sow_repo: cd42e30994ee93367e95959b6b3018c163cf99b0
last_head_work_repo: 69db35ef327aa0f0768ef44c7571a96de3d60110
issue_first: true
done_when: "corrected 975 carousel render has S4 contained, every left spine literally @profrodai, S1 scene label contained, restrained provenance-recorded Rasa attribution in S9, and new full deck/thumbnail/PDF/manifest/contact sheet for operator eyes"
restaufwand: 5
abweichung: DISCOVERED-WORK
next_three_acts:
  - "read existing ComicFrame, S4 solver/layout and Outro config before changing content or shared chrome"
  - "ingest the supplied official Rasa SVG with URL, SHA-256, licensing/provenance record and no-raster inspection"
  - "render and inspect the entire corrected deck, then file the next terminal SOW and update the already-open review PR"
ledger:
  - claim: operator-eye-release-defects-recorded
    state: PROGRESS
    check: "none — operator visual review identified S4 right-edge bleed, missing every-slide literal handle, S1 frame collision and inappropriate commercial sponsor placeholder; each is separately enumerated below"
---

# SOW — comic-slides-release · SOW-03 · operator-eye corrections and Rasa attribution

## Self-correction

SOW-02 was too early to call a publish packet. The render was mechanically
complete and alpha-clean, but operator eyes found four visual/product defects:

1. S4's speech bubble bleeds beyond the right frame edge.
2. The deck does not carry literal `@profrodai` on every left spine.
3. S1's scene-setting label overlaps / bleeds into the frame.
4. The outro renders a commercial-looking empty sponsor slot. This source is
   based on a Rasa office-hours lesson and needs only a modest, factual Rasa
   attribution below “Made possible by,” using the supplied official square
   black SVG—not invented endorsement language.

## Corrective contract

The entire deck will be rebuilt, not patched as individual release images.
S4 and S1 receive source/layout containment fixes and regression coverage.
The frame chrome gains a bounded literal handle rendering rule verified against
all slides. The Rasa SVG is external-source data: store its raw downloaded
bytes only under `SA_Media`/a machine-local vault path, with URL, retrieval
date, SHA-256 and SVG/no-embedded-raster inspection in a committed public-safe
provenance record. No external binary or secret is committed to the repo.

The ProfRod brand descriptor remains source of the CTA and identity; this
attribution does not change the brand or imply sponsorship/endorsement. The
carousel’s S0/explicit-thumbnail cover contract and alpha gate remain binding.

## Resume pointer

Read the render bytes and components before mutation. Download the exact SVG
URL once, hash and inspect it, then apply only the minimal schema/render/data
changes required to make a restrained S9 attribution render. Render a new
timestamped complete deck and request operator eyes with paths.
