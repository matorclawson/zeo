---
sow: booster-jet-tv-prop
project: ducktyper
rev: 2
n: 2
schema_rev: 17
created: 2026-08-27
updated: 2026-08-27
supersedes: 1
requested_by: "operator directive 2026-08-27"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-booster-jet-tv-prop-20260827
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-booster-jet-tv-prop-20260827
branch: stream/booster-jet-tv-prop-20260827
last_host: matormini-01
last_head_sow_repo: 130384d1
last_head_work_repo: 8aa0b684
issue_first: true
cites: [RULING-381, RULING-382, RULING-383]
done_when: "Operator approves or rejects the four-state source/clean/SVG/difference contact sheet; only approval permits a successor registry-promotion stream."
restaufwand: 2
held_on: "Operator visual review is required before any asset copy, registry mapping, data-region measurement, or live consumer."
ledger:
  - claim: staging-loader-repaired-without-secret-exposure
    state: SHIPPED
    commit: ducktyper@8aa0b684
    check: "Boolean-only diagnosis: primary env key present=true; fresh worktree .env symlink=false and target=false; direct tsx process key present=false. The staging script now finds a registered worktree .env only when process env is absent and loads RECRAFT_API_KEY into process memory without writing/logging it. @sa/cast-art-pipeline typecheck and strict lint pass."
  - claim: four-genuine-svg-staging-results-proven-pending-eyes
    state: SHIPPED
    commit: ducktyper@8aa0b684
    check: "SA_Media/tmp/booster-jet-tv/recraft-vectorize-20260827221045/provenance.json records four source/clean/vector/difference rows. Structural gate: state paths=110,135,118,144 respectively; all containsEmbeddedRaster=false and containsImageElement=false. Focused BoosterJetTvProp test passes 3 assertions."
    gate: "provider structural evidence plus focused component test; not a production render gate"
next_three_acts:
  - "Operator: review /Users/rodbot/Documents/SA_Media/tmp/booster-jet-tv/recraft-vectorize-20260827221045/booster-jet-tv-vector-contact-sheet.png and explicitly approve or reject the four states."
  - "If approved: a successor promotion stream copies exact reviewed SVGs into the asset source, runs no-embedded-raster/hash tests, maps a prop role, and separately measures/freeze-locks the TV screen region."
  - "If rejected: keep all artifacts staged under SA_Media/tmp and identify the exact state/defect; do not map opaque source filenames into the live registry."
---

# SOW-02 — Recraft vector proof awaiting operator eyes

> **Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** HELD

SOW-01's credential hold was an integration defect, not a missing operator
credential. The primary registered environment contained the required key, but
the fresh worktree had no env symlink because renderer boot refused Node 26
before provisioning. Direct `tsx` then propagated no env. Commit `8aa0b684`
repairs only this staging entrypoint: it locates an existing registered
worktree env and loads the key into the process only when absent. It neither
writes nor prints the key.

The resumed provider run produced four background-removed and genuine-vector
staged results. The contact sheet is:

`/Users/rodbot/Documents/SA_Media/tmp/booster-jet-tv/recraft-vectorize-20260827221045/booster-jet-tv-vector-contact-sheet.png`

Its provenance includes every original source hash, measured raster hash,
background-removal receipt, SVG hash, path-element count, and difference image.
All four SVGs have paths and no embedded or external raster image element.
This is structural evidence only. The output remains staged under `SA_Media/tmp`;
there is no live asset registration, no Prop registry mapping, no frozen screen
region, and no production use until the operator accepts the sheet.

All decisions and findings from this stream are filed in this SOW chain: yes.
