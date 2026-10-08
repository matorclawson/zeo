# The camera stays off derived head boxes (org#730 Amendment 10 P2 (ii))

Branch `codex/comic-head-box-guard-stacked` at `f8054942`, stacked on #205 (`38afe987`), which is stacked on #204. `dt verify` exits 0 at that head.

**What it does.** The Comic Chat bridge refuses a panel as `head-box-unverified` when any speaker's anchors are not `source: "hand"`, the anchors schema's existing word for hand-authored. The pre-camera solver path then renders the panel, and the refusal shows in the render's camera claim.

**Why stacked.** On plain main, sending these panels back to the solver re-exposes 975-S3's solver balloon overflow (119 px of D1), the parity defect that #204 and #205 fix. So the guard lands after them.

## Evidence (base: #205's run; decks 973, 975, 999, and 973 under `profrod`)

| Deck | Changed slides | D1 (all) | Non-character D1 | D3 | Side / neck / ankle band |
|---|---|---|---|---|---|
| 973 | S1: s 2.45 → `head-box-unverified` | 46028 → **0** | 0 | 0 | 0 / 0 / 0 |
| 975 | S2, S3 (both panels), S4, S6 → `head-box-unverified` | 86551 → **0** | 0 | 0 | 0 / 0 / 0 |
| 999 | none | 0 | 0 | 0 | 0 / 0 / 0 |
| 973 @profrod | S1 → `head-box-unverified` | 46028 → **0** | 0 | 0 | 0 / 0 / 0 |

- The D1 that disappears is the camera's intended character crop.
- With the camera off, no panel is framed until the P2 (i) boxes are approved and land.

Contact sheet: `contact-sheet.jpg` (base on the left, branch on the right). Per slide: `guard-r5.json`.
