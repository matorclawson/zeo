---
sow: sa-media-artifact-relocation
n: 1
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: "SHA-256 comparison prints MATCH for the episode plus 13 HUD files, every specified source is absent, and the cast-art proof remains at its original path."
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-sa-media-artifact-relocation-20260823
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-sa-media-artifact-relocation-20260823
branch: stream/sa-media-artifact-relocation-20260823
last_host: matormini-01.local
last_head_sow_repo: 9e6a391
last_head_work_repo: 9e6a391
issue_first: true
requested_by: "operator directive 2026-08-23"
standdown_cause: DOD-MET
standdown_ground: "all 14 specified copies matched SHA-256; the sources were moved to Trash and their source paths are absent"
next_three_acts: ["run the recorded SHA-256 verification if any destination is questioned", "restore only a named artifact from Trash if the operator directs", "start a new stream for any additional artifact relocation"]
---

# SOW-01: Relocate Rasa episode and HUD renders into SA_Media layout

## Closeout

The operator identified that the Rasa episode render and HUD renders were outside the canonical `SA_Media/renders` structure. This stream relocated only the named sources: one episode PNG; three HUD PNGs; and the ten PNGs in `hud-footer-paired-proof-frames/`. No source in the surrounding temporary directory is in scope.

## Verified result

The episode render is at `/Users/rodbot/Documents/SA_Media/renders/episodes/906-fixture-text-effects-coverage/20260823110957/rasa-906-profrod-location.png`. The HUD renders are at `/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-22/20260823110957/`, retaining filenames and the proof-frame subdirectory.

Copy preceded removal. SHA-256 comparison reported `MATCH` for all 14 source/destination pairs, then the explicitly enumerated originals were moved to Trash. The original source paths are absent. The cast-art proof was deliberately not moved and remains at `/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/quackster-default-vector-review.png` with SHA-256 `a01c5e6190565f07e1e571bc4c7ca6f6dbb559b6e8add94e5bd99a1aa2323b87`.

## Scope boundary

The three named HUD files, the `hud-footer-paired-proof-frames/` directory, and `/private/tmp/rasa-906-profrod-location.png` were the entire removal set. The parent directory `/Users/rodbot/Documents/SA_Media/tmp/ducktyper-master-session-20260822/` remains with ten unrelated direct files.

## Check

`shasum -a 256` was run against every named source and its copied destination before removal; every comparison matched. Post-removal `test -e` checks confirmed each specified source path is absent, and a fresh SHA-256 of the retained cast-art proof returned the hash recorded above. No perceptual claim is made; the result is a file-layout and byte-identity operation.

## Channel audit

All decisions and findings for this session are recorded in this SOW chain: yes.
