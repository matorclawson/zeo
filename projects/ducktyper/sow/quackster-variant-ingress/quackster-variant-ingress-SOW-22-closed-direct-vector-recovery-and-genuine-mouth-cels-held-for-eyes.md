---
sow: quackster-variant-ingress
n: 22
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: CLOSEOUT-RECORD
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
supersedes: 21
requested_by: 'operator directive 2026-08-24: Quackster must talk in Episode 004; clean the closed mouth and restore the complete genuine SVG family'
incarnation: 3a1aef0a
resume_cost: 1
restaufwand: 1
held_on: 'Master integration of DuckTyper 4af627d2 into the Episode 004 release branch, then operator eyes on the focused three-state proof and the integrated episode render'
standdown_cause: GATE-CLOSED
standdown_ground: 'the restoration stream owns no Episode 004 production render; all three cels and runtime registry wiring are ready, but the production branch has not yet integrated this commit'
next_three_acts:
  - 'Master cherry-picks or reconciles DuckTyper 4af627d2 into the corrected Episode 004 release branch after its music-fade fix'
  - 'the episode stream renders its real MP4 and proves Quackster dialogue frames resolve the restored mouth states'
  - 'operator reviews the focused proof and the integrated Episode 004 output before publication'
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-mouth-svg-restoration-20260824
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-mouth-svg-restoration-20260824
branch: stream/quackster-mouth-svg-restoration-20260824
last_host: matormini-01.local
last_head_sow_repo: 2c94a6a4
last_head_work_repo: 4af627d2
issue_first: true
done_when: 'DuckTyper 4af627d2 is integrated by Master and the operator accepts both the focused proof at SA_Media/tmp/quackster-mouth-svg-restoration/20260824121109/temporal-proof/quackster-mouth-cycle-proof.png and Quackster talking in the corrected Episode 004 MP4'
ledger:
  - claim: closed-mouth-direct-vector-recovery
    state: SHIPPED
    commit: ducktyper@4af627d2
    gate: 'exact source SHA, receipt-first provider ledger, genuine-SVG structure, useful-alpha, visual difference sheet, and direct image inspection'
    check: 'SA_Media/tmp/quackster-mouth-svg-restoration/20260824121109/mouth-closed-direct-vector/outcome.json records archived source SHA 183456e0, 10 units/$0.01, 646 paths, useful alpha, no image/foreignObject/data URI, and wrapper MAE 3.3671; review sheet has no residual corner blocks'
  - claim: three-genuine-mouth-cels-runtime-restoration
    state: SHIPPED
    commit: ducktyper@4af627d2
    gate: 'assets, registry, and active-speaker lip-sync behavioral tests'
    check: 'npm test -w @sa/assets -> 29 passed; npm test -w @sa/comic-primitives -> 426 passed including Quackster wide/mid/closed active-dialogue resolution; npm test -w @sa/cast-art-pipeline -> 86 passed'
---

# SOW-22: Closed direct-vector recovery and genuine mouth cels held for eyes

## Recovery decision, now executed

SOW-21 held all promotion because the initial cleanup pass was complete but its closed-mouth
background-removal output carried two opaque corner artifacts. The operator directed the recovery
needed for Quackster to talk in Episode 004. That is the exact bounded fork SOW-21 requested:
one vectorization-only call from the archived transparent wrapper render, never a second
background-removal call and never a generated replacement pose.

The source is the historical wrapper render already preserved below `SA_Media/tmp`, SHA-256
`183456e038c24aeeb457bd67c395453f56c698270e9d6e52d1716968d6cba2fb`. Its mask is therefore
part of the submitted image rather than being reconstructed or inferred by the provider.

## Spend and evidence

The one permitted replacement vectorization succeeded. Its receipt, persisted before SVG download,
records 10 units / $0.01 and provider id `bf599bc0-0fb6-42e2-b096-5b5771eda36e`:

`/Users/rodbot/Documents/SA_Media/tmp/quackster-mouth-svg-restoration/20260824121109/mouth-closed-direct-vector/provider-receipt.json`

The resulting closed cel is SHA-256
`f5ff4f5e555a18847de049378eee7f5e96ffd6f2a8ee47407a11971f5aaad3bb`, has 646 path elements,
contains useful alpha (545,478 transparent pixels), and contains no `image`, `foreignObject`,
data URI, script, event handler, or remote reference. Its archived-wrapper MAE is 3.3671, down
from SOW-21's rejected 11.9647. The review artifact makes the absence of the black corner blocks
directly inspectable:

`/Users/rodbot/Documents/SA_Media/tmp/quackster-mouth-svg-restoration/20260824121109/mouth-closed-direct-vector/closed-mouth-direct-vector-review.png`

Total confirmed family spend is now seven operations / 70 units / $0.07: the former six operations
at $0.06 plus this one direct-vector operation at $0.01. No uncertain charge and no further retry
occurred.

## Family promotion and real lip-sync trace

All three states now clear the same genuine-SVG gate and are distinct:

| State | Final SHA-256 | Wrapper MAE |
|---|---|---:|
| closed | `f5ff4f5e…aaad3bb` | 3.3671 |
| mid | `e03001a9…a2fd6a` | 4.6479 |
| wide | `81926432…e4f304` | 4.7027 |

DuckTyper `4af627d2` promotes only that complete family, adds the three semantic registry/type
keys, and keeps their provenance separate from the immutable 36-entry Quackster V4 ingress ledger.
`resolveActiveVariantForFrame` is tested through the actual active-speaker path: frame 0 of
“audio” selects wide, frame 5 selects mid, and frame 5 of “crypt” selects closed. The proof is
rendered from the promoted live SVG paths, not an old wrapper:

`/Users/rodbot/Documents/SA_Media/tmp/quackster-mouth-svg-restoration/20260824121109/temporal-proof/quackster-mouth-cycle-proof.png`

The only remaining verdict is perceptual and integration-specific: Master must carry the commit
into Episode 004, then the operator must see Quackster speak inside the actual video. This stream
does not modify episode, music, or zeppelin code.
