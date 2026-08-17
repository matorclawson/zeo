---
sow: covers
project: ducktyper
rev: charter
n: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "projects/ducktyper/sow/covers/COVERS-DESIGN-01-why-covers-look-the-same.md's
  own NOT DECIDING HERE line, naming this as a separate, single-obvious-answer bug"
landing_commit: self
done_when: "the real HUD-format standalone-thumbnail generation path
  (packages/hud-sm-shorts/src/render/still.mjs's --thumbnail flag and/or the working
  packages/image PNG cover generators already wired via Makefile:1023-1041) is reachable from
  the actual, normally-used render path (the Makefile target(s) real operators/CI invoke for
  HUD content, not only a manual/undocumented one) -- confirmed by a real invocation producing
  a real, non-empty PNG file on disk for at least 2 different HUD posts/formats; all 4
  standard gates green"
restaufwand: 0
genre: charter
---

# Charter — wire the HUD standalone-thumbnail path into the real render path

## 0 — provenance

Found during the COVERS-DESIGN-01 investigation (2026-08-17): the HUD-format standalone
thumbnail generation machinery is real and functional
(`packages/hud-sm-shorts/src/render/still.mjs`'s `--thumbnail` flag,
`packages/image`'s `generate-hud-sm-shorts-cover`/`generate-animated-comic-cover` PNG
generators, wired via `Makefile:1023-1041` at time of writing) — but is never invoked from
the actual render path real operators/CI use day to day
(`Makefile:935-947`'s `hud-sm-shorts-render`, which never passes `--thumbnail`). Disk-confirmed:
`SA_Media/generated/hud-sm-shorts-thumbs/` and `generated/covers/` both empty, untouched since
May 11 — this machinery has apparently never actually run in normal practice despite being
correctly built.

Unlike the sibling `COVERS-DESIGN-01`/charter (episode covers deriving from IR), this is
explicitly NOT a forked decision — the design filing's own `NOT DECIDING HERE` names it as a
single-obvious-answer wiring gap: the fix is closing the gap between machinery that already
works standalone and a render path that never calls it, not choosing between real
alternatives. It gets its own charter, directly, per the design skill's own "an obvious call
still just becomes a charter directly" guidance.

## 1 — what this authorizes

Make the real HUD thumbnail-generation machinery reachable from the render path that is
actually used. Concretely, one of (implementation call for the stream, state which was
chosen and why in the closing SOW):

(a) Add `--thumbnail` (or equivalent) invocation into the normal `hud-sm-shorts-render`
Makefile target/flow, so a thumbnail is produced automatically alongside the normal render; or

(b) If (a) is structurally awkward (e.g. thumbnail generation genuinely belongs as a distinct
step, not bundled into the main render), instead make the ALREADY-WORKING
`image-hud-sm-shorts-thumb-one`/`-all-posts` Makefile targets part of the standard/documented
HUD publishing flow (referenced from the top-level `make` help/README, invoked by whatever
orchestrates a normal HUD post's full publish sequence) rather than leaving them as
correctly-built-but-never-actually-invoked side targets.

Either way, the DoD is behavioural: a real invocation of whatever the normal/documented HUD
render flow is now produces a real, non-empty PNG thumbnail file on disk, for at least 2
different HUD posts/formats, without requiring a human to remember an extra manual step.

## 2 — what this does not authorize

- No change to the actual thumbnail COMPOSITION/design logic (`HUDHeadline.tsx` and friends)
  — that machinery already varies correctly per post; this charter is purely about wiring
  invocation, not about visual design.
- Not the episode-cover fix — that is the sibling charter
  (`Charter-covers-derive-from-ir-and-export-companion-png.md`), a different content type
  (numbered episodes vs. HUD daily posts) with a genuinely forked decision behind it. Keep
  these two streams' ledger claims separate even if the same stream happens to touch both.

## 3 — governance

File the closing SOW under `projects/ducktyper/sow/covers/`, next sequence number in that
directory. Cite this charter and `COVERS-DESIGN-01`'s `NOT DECIDING HERE` line as
authorization. `commit:` stays PLACEHOLDER_COMMIT / not-yet-merged until a Master lands it via
the standard merge ritual.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
