---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: 055218e9
resume_cost: 3
created: 2026-08-24
updated: 2026-08-24
supersedes: b
requested_by: "operator directive 2026-08-24, ruling/RULING-375-episode-004-zeppelin-infoprop-placement-placeholder-motion.md"
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-infoprop-20260824
branch: stream/episode-zeppelin-infoprop-20260824
last_host: matormini-01
last_head_sow_repo: 22a7a61cb2085bc74c79122a9f46088503858da4
last_head_work_repo: 062e4a651a194c8968333ed3744d7dab085ca603
issue_first: true
abweichung: SCOPE-CHANGED
standdown_cause: GATE-CLOSED
standdown_ground: "RULING-375 at org@695629fa confines Phase 1 to an art-free diagnostic and holds SVG registry/dataRegion/production integration for Phase 2."
next_three_acts:
  - "Start a separate Phase 1 diagnostic-only implementation from current origin/main; it may not use zeppelin art, a prop registry id, or a frozen dataRegion."
  - "File a distinct Phase 2 implementation successor that records the operator-approved genuine SVG provenance, freezes and proves its screen region, then implements its production contract."
  - "After a compliant implementation, render only the required diagnostic packet to SA_Media/tmp and route motion/readability to operator eyes before production acceptance."
ledger:
  - claim: "r375-phase-boundary-and-source-provenance-reconciled-forward"
    state: SHIPPED
    commit: self
    check: "git show 695629fa:ruling/RULING-375-episode-004-zeppelin-infoprop-placement-placeholder-motion.md; sha256sum /Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final.svg -> 360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c"
    gate: "R375 phase-boundary receipt"
  - claim: "current-worktree-media-link-repaired-to-canonical-vault-root"
    state: SHIPPED
    commit: self
    check: "cd /private/tmp/ducktyper-episode-zeppelin-infoprop-20260824 && node packages/cli/bin/dt.mjs link-media && test \"$(readlink packages/assets/public/media)\" = /Users/rodbot/Documents/SA_Media"
    gate: "DuckTyper vault link contract"
---

# SOW — Episode 004 zeppelin information prop · R375 correction and compliant Phase 2 plan

## Correction record

SOW-02 misread the R375 phase boundary. The exact controlling ruling is
[`ruling/RULING-375-episode-004-zeppelin-infoprop-placement-placeholder-motion.md`](../../../ruling/RULING-375-episode-004-zeppelin-infoprop-placement-placeholder-motion.md)
at org commit `695629fa` on `sparring/hud-variation-system-20260824` (PR #43).
It authorizes an **art-free diagnostic** in Phase 1 only. It expressly holds
true-SVG promotion, `PROP_ASSETS`, a prop id, a frozen `dataRegion`, traversal,
and ordinary production integration for Phase 2.

Accordingly, DuckTyper commit `062e4a651a194c8968333ed3744d7dab085ca603`
is a nonconformant implementation attempt. It must remain out of the integration
branch and must not be submitted for merge. It copied genuine artwork, introduced
a registry id and data region, and mounted production code before the R375 Phase 2
contract had been opened. This successor corrects the record forward; it does not
rewrite SOW-02 or discard the commit by destructive history alteration.

## Corrected media-link finding

The prior missing-media diagnosis was also wrong. DuckTyper's canonical contract
is `packages/assets/public/media -> $SA_MEDIA_ROOT`, the vault root; it is not
`$SA_MEDIA_ROOT/media`. `dt link-media` now repairs this worktree to
`/Users/rodbot/Documents/SA_Media`. No `SA_Media/media` directory was created,
populated, or targeted. A focused prop render must be retried only from a
compliant diagnostic implementation; rendering `062e4a65` would present a known
R375 violation as evidence.

## Phase 1, re-opened correctly

The correct Phase 1 successor begins from current `origin/main` and implements a
fixture-gated, code-native schematic diagnostic screen only. It is absent under
ordinary Episode 004 production inputs and cannot resemble the zeppelin, use the
accepted SVG, introduce a prop id, add a registry entry, or claim geometry for
future art. It may prove the following narrowly:

* beat ownership and one-per-moment timing;
* one trimmed, normalized line of at most 42 grapheme clusters, measured no-wrap
  at the approved type floor;
* fixed-anchor selection over the complete settle/display/clear presence window;
* shared InfoProp occupancy resolution, final baked bubble/character/foreground
  obstacles, named omission on exhaustion, and explicit layer ownership below
  bubbles; and
* blank settle, bounded deterministic hover/tilt, reveal, clear, and cut/fade.

Its MP4, contact sheets, masks, and logs stay in `SA_Media/tmp`. It is not a
production Episode 004 render or proof the real object fits.

## Operator-approved Phase 2 entry and plan

The operator subsequently gave explicit approval to start using the converted
zeppelin genuine SVG on 2026-08-24. That approval opens planning for **Phase 2**;
it does not retroactively reinterpret R375 Phase 1.

The only Phase 2 source candidate currently recorded is:

* supplied wrapper: `/Users/rodbot/Documents/SA_Media/information_displayers_props/zeppelin-1x1.svg`, SHA-256 `44f79b52c68b70d91c26edd7682b5a3daf0be8836809711215397b270f247888` — embedded-raster wrapper, never live;
* approved genuine vector: `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final.svg`, SHA-256 `360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c` — audit: 87 `<path>` elements and zero `<image>`, raster data URI, `foreignObject`, script, or remote reference; and
* provenance proof: `.../proof.json`, which binds the wrapper/input chain, alpha evidence, and final vector hash. It records alpha-inclusive difference MAE `1.561`.

The Phase 2 successor must perform these ordered acts before any production
render:

1. Re-audit and copy only the above hash-bound genuine SVG into the asset home,
   retaining source/proof/difference provenance without using the raster wrapper.
2. Debug-render the actual screen area, measure it, and freeze normalized
   `dataRegion` against that final SVG SHA. A re-export invalidates the region.
3. Implement the actual compositor and a production failure mode: absent registry,
   hash, region, or compositor is a hard error, never a warn-and-invisible prop.
4. Extract one pure shared InfoProp occupancy resolver. Define lower-middle,
   lower-left, and lower-right envelope candidates in one resolver and select one
   anchor once against the union of the whole blank-settle/display/clear window.
   Obstacles include character motion envelopes, baked bubbles, shared InfoProps,
   all foreground teaching surfaces, social safe area, and the prop's maximum
   hover envelope. Exhaustion omits with named diagnostics; no frame-by-frame
   hopping is allowed.
5. Bind at most one ≤42-grapheme, measured, no-wrap takeaway to a real owner beat.
   `PROJECT MEMORY → FACTS THAT TRAVEL` belongs to `explain-10`, not
   `explain-11`. The prop remains blank until settled and clears before departure.
6. Prove alpha, brand, one-line fit, state timing, layer order, collision envelope,
   and deterministic placement in renderer-real tests. Render a normal-speed and
   0.5x diagnostic MP4 plus full-duration contact sheet in `SA_Media/tmp` for
   operator eyes. Only then decide whether to add separately-proven traversal and
   whether a full production Episode 004 rerender is warranted.

Traversal remains a later Phase 2 subdivision: its off-frame-to-settle-to-exit
swept envelope needs its own proof after real geometry is frozen. The screen stays
blank while travelling. It may be omitted or redesigned if neither side clears;
it must never clip through a character, bubble, label, screen, or safe boundary.

## Resume condition

This stream is intentionally **HELD** at the R375 boundary. Resume only on a new
Phase 1 diagnostic branch or a new Phase 2 implementation successor that cites
this correction and the explicit operator approval. Do not integrate, render for
operator acceptance, or otherwise reuse `062e4a65`.
