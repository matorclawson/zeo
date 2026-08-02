# hud-recovery - harvested 2026-07-14 by DOCS-SORT-5 (SOW-56 corpus analysis, RULING-004 DIARY-SEED)
# harvested_from: postmortem/HUD-RECOVERY-POSTMORTEM-learnings.md (frozen, never rewritten)

- date: 2026-07-14
  stream: hud-recovery
  sow-ref: HUD-RECOVERY-SOW-01 rev-c d6e4fed
  kind: craft
  genre: learnings
  lesson: One dispositive check beats ten corroborating ones - look for the check that makes whole branches of the hypothesis tree impossible.
  ground: git log --oneline --all -- <file> returned two commits, falsifying unmerged-branch AND merged-then-reverted simultaneously. --all (every ref) is what made it dispositive.

- date: 2026-07-14
  stream: hud-recovery
  sow-ref: HUD-RECOVERY-SOW-01 rev-c
  kind: craft
  genre: learnings
  lesson: never-built has a sharp refinement - never-built-FOR-THIS vs never-built-at-all. Check creation dates against the effort dates.
  ground: The modernization shipped fully; the target component was BORN 2026-07-05, after the arc, and never recomposed. Birth order looked like loss. Changes recovery from cherry-pick to forward-port.

- date: 2026-07-14
  stream: hud-recovery
  sow-ref: HUD-RECOVERY-SOW-01
  kind: craft
  genre: learnings
  lesson: Follow the render to the component; do not trust the chain name for it.
  ground: Charter said read sow/hud. The component was owned by llmals and in NO chain. grep on the rendered string found the real file; git log THAT path answered it.

- date: 2026-07-14
  stream: hud-recovery
  sow-ref: HUD-RECOVERY-SOW-01 rev-d da83539
  kind: craft
  genre: learnings
  lesson: Document an intentional chain gap; do not leave it unexplained.
  ground: The filed chain skips rev-b (a-c-d) because two attempts never reached the tree and a DRAFT was withdrawn. Naming the gap turned a landmine into a walkable record. (Later load-bearing: it decided SOW-53 Option B.)

