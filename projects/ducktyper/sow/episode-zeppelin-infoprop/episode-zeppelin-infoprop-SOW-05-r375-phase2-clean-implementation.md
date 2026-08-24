---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 5
rev: e
schema_rev: 17
incarnation: 055218e9
resume_cost: 4
created: 2026-08-24
updated: 2026-08-24
supersedes: d
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-phase2-codex-20260824
branch: stream/episode-zeppelin-phase2-codex-20260824
last_host: matormini-01
last_head_sow_repo: bfb8392607d4abc28e42a843f6ce0aee637f8ca0
last_head_work_repo: 89436570d358f2260b02bf6d7f1c61806eb79d80
issue_first: true
abweichung: DISCOVERED-WORK
done_when: "Renderer-real Phase 2 tests pass from the clean worktree and a tmp-only contact-sheet packet proves the frozen real-SVG screen, fixed anchor, safe margins, collision envelope, readable one-line text, and blank-settle/clear timing."
restaufwand: 5
next_three_acts:
  - "copy and re-audit only the approved final SVG, binding its frozen screen region to SHA 360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c"
  - "implement the R375 data-surface compositor and fixed lower-anchor resolver on this clean origin/main branch"
  - "render tmp-only Phase 2 evidence and hand its exact integration contract to the Episode 004 release stream"
ledger:
  - claim: "r375-phase2-restarted-from-clean-main"
    state: SHIPPED
    commit: self
    check: "git -C /private/tmp/ducktyper-episode-zeppelin-phase2-codex-20260824 status --short -> empty; git rev-parse HEAD -> 89436570; git merge-base --is-ancestor origin/main HEAD -> 0"
    gate: "clean-base and R375 phase-boundary gate"
---

# SOW — Episode 004 zeppelin information prop · R375 Phase 2 clean implementation

## Purpose and correction carried forward

RULING-375 is controlling. The operator has approved the genuine zeppelin SVG
and requires the information display before Episode 004 can go live. This
successor begins the permitted Phase 2 work, not Phase 1: it uses only the
approved genuine SVG, freezes a real screen region against its hash, composites
one concise scene-owned takeaway after settle, and proves a fixed clear anchor.

The otherwise similarly named Phase 2 worktree was dirty with the excluded
`062e4a65` implementation attempt. Its bytes are forensic context only. This
work uses the independently created clean branch
`stream/episode-zeppelin-phase2-codex-20260824` at DuckTyper
`origin/main@89436570d358f2260b02bf6d7f1c61806eb79d80`.

## Frozen source contract

The sole live-art candidate is
`/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final.svg`,
SHA-256 `360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c`.
It is provenance-bound to the operator-supplied wrapper source SHA
`44f79b52c68b70d91c26edd7682b5a3daf0be8836809711215397b270f247888` in its
existing proof file. The wrapper stays forbidden live. The final copy will be
re-audited for no image/data URI/foreign object/remote reference before it can
enter the asset registry.

## Bounded build and proof

The implementation must provide the actual data-surface compositor, not merely
a debug rectangle. It must choose exactly one lower-middle/left/right anchor
once for the complete blank-settle/display/clear window, considering the
maximum hover envelope, characters, final baked bubbles, resolved InfoProps,
foreground teaching surfaces, and social-safe margins. If none is legal it
omits with named diagnostics. It may display a single, measured no-wrap,
maximum-42-grapheme line owned by `explain-10`, and must remain blank before
settlement and after clearing. The named visual layer is beneath bubbles and
InfoProps. No traversal is included in this pass.

All proof MP4s, frame masks, logs, and contact sheets go under `SA_Media/tmp`.
This stream deliberately does not touch music, audio fades, Quackster mouth
assets, or make a production Episode 004 render. The release integration stream
will receive a cherry-pickable commit plus its exact source hash, renderer data
contract, test results, and evidence paths only after the proof gates pass.

## Resume / operator-eye packet

Before any production rerender, operator eyes must review the tmp motion proof
at normal speed and 0.5x for in-world identity, screen readability, no visible
solver hopping, physical hover, crowding, and collision clearance. Side
traversal remains held until separately proven against the real SVG swept path.
