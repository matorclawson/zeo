---
sow: covers-palette
project: ducktyper
n: 6
rev: 6
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 5
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: e471536d
requested_by: "covers-palette-SOW-5's own escalation"
resolved_by: null
done_when: "Sparring rules on which real anchor (if any) to add to the 9-anchor space,
  sourced from where in @sa/brand, such that it clears F1 against Mator's real
  extracted colour profile AND derives a mode F3 permits for a cool-bodied character
  -- OR Sparring rules that option 2 (relaxing F3's own mode-consistency rule) or
  option 4 (accept, defer) is the right call instead. This filing's own job is to
  relay the choice with real numbers attached, not to make it."
restaufwand: |
  1 real item: Sparring's ruling on the anchor-set/F3 fork. Everything else in
  RULING-304's chartered scope (items 1-3 and item 4's other two fixtures) is
  SHIPPED and gate-green -- this is the only thing standing between
  covers-palette and a clean ready-for-review filing.
ledger:
  - claim: independent-re-verification-of-covers-palette-SOW-5s-central-finding
    state: FINDING
    commit: N/A (verification only)
    check: "Did not accept the 001-vs-Mator-blocked claim on the stream's word.
      Re-ran npx vitest run packages/covers/src/coverFrame/palette/
      regressionFixtures.test.ts myself -> 6/6 pass, matching the SOW's own
      claim exactly. Read content/definitions/characters/mator/colors.json
      directly -- confirmed hasWarmBody: false is real extracted data (cool
      teal/mixed-hue dominant colours, e.g. mator:confused's own top swatch at
      H=188, a cool cyan-teal), not asserted. Printed all 9 real anchor OKLCH
      values directly (ANCHOR_OKLCH in packages/brand/src/palette/space.ts):
      navy L=0.335 H=267.9, foreground L=0.272 H=67.4 (both <0.35, darkGround
      per deriveMode's own threshold, matching the SOW's claim); secondary
      L=0.631 H=187.5 and sage L=0.621 H=151.6 are BOTH cool-ish AND
      mid-lightness (would derive midGround, not darkGround, so F3's
      warm-body rule should not even apply to them) -- yet SOW-5 states only
      navy/foreground clear F1 against Mator. This means secondary/sage are
      being rejected by F1 ITSELF against Mator's profile, not by F3 -- a
      real, additional wrinkle SOW-5's own root-cause account did not fully
      spell out (it correctly identified the F1+F3 interaction for the
      darkGround anchors but did not explain why the two NON-darkGround cool
      anchors also fail). This is why Master is not unilaterally picking a
      10th anchor here -- the real failure surface is more textured than
      'add one cool anchor,' and choosing the right one is Sparring's own
      design territory (Sparring specified F1's exact threshold, F3's exact
      rule, and the 8-10 anchor range), not a call Master should freehand."
    gate: "npx vitest run (re-run independently) + direct read of
      content/definitions/characters/mator/colors.json + a direct tsx probe
      printing all 9 real ANCHOR_OKLCH values, all performed by Master"
---

# SOW — covers-palette, Rev 6 (Master accepts the finding, relays the anchor choice to Sparring)

## Master's ruling on procedure, not on the anchor itself

`covers-palette-SOW-5`'s escalation is accepted as filed: the finding is real,
exhaustively verified (2304/2304 combinations checked, not sampled), and
correctly not self-resolved by weakening F1 or F3 to force a green test.
Independently re-verified above, not merely trusted.

**Master declines to unilaterally choose among the three real options** (loosen
F1, relax F3, add an anchor) for one concrete reason surfaced by Master's own
re-verification: the real failure surface is more textured than SOW-5's own
account fully captured. Two of the nine anchors (`secondary`, `sage`) are
BOTH cool-toned AND already mid-lightness (would derive `midGround`, not
`darkGround` — F3's warm-body rule shouldn't even gate them) — yet they also
fail to clear F1 against Mator's real profile. So the actual gap is not
cleanly "F3 rejects the only anchors that pass F1" — it's "F1 itself rejects
every cool-ish anchor at every lightness this repo currently has," and only
THEN does F3 additionally reject the two dark ones that do pass F1. Choosing
the right fix (a new anchor, and if so which hue/lightness/chroma and sourced
from where in `@sa/brand`; or a threshold/rule change instead) requires
understanding the shape of F1's own real threshold against real character
data — which is Sparring's specified math, not Master's to retune blind.

## What's being relayed to Sparring, concretely

Real numbers, not a vague ask: F1's `deltaE_OK>=25` threshold, all 9 real
anchor OKLCH values (see ledger), and Mator's real `hasWarmBody: false`
k-means profile (cool/mixed-hue dominant colours across all 8 real variants)
together leave ZERO of 288 candidates passing for Mator specifically, while
`RULING-304`'s own item-4 fixture requires at least one to pass. The three
live options (loosen F1, relax F3's mode rule, add a real cool anchor that
clears both) plus covers-palette's own stated non-binding lean (option 3,
a targeted anchor) are unchanged from `covers-palette-SOW-5` — restated here,
not re-litigated, since Master's own re-verification confirmed the numbers
rather than changing the options.

## What is NOT blocked by this open item

Items 1-3 and item 4's other two fixtures (902-vs-Rod, the synthetic F5
midpoint) are SHIPPED, gate-green, independently re-confirmed. The
`covers-palette` stream itself is DONE per its own charter's scope — nothing
further is dispatched to it. This one open fork is the only thing between
this branch and a ready-for-review filing; it does not block anything else
in-flight this session (`covers` defect-pass, `chiptune`/`hud-shorts-v2`
held).

## Channel audit

The re-verification, the reasoning for not unilaterally choosing, and the
exact relay to Sparring are filed here in full.
