- date: 2026-08-16
  stream: gov-master
  sow-ref: gov-master-SOW-20-archaeology-recon.md / GOV-MASTER-SOW-21-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A shared filing directory can host two board-visible identities distinguished ONLY by
    `sow:` field casing, since STATE.md groups by the literal string. A numerically-later
    CLOSEOUT under one casing then visually sits above an earlier RULING-REQUESTED under the
    sibling casing without resolving it (grepped: GOV-MASTER-SOW-19 cites neither RULING-216
    nor SOW-18). Third instance of shared-dir/split-identity found in this archaeology pass
    (docs-sort/quackverse-cto-relay; llmals-hud/llmals-ls; gov-master/GOV-MASTER) - recurrence
    territory. This instance adds a wrinkle: the split is VOID at the learnings/ layer -
    `gov-master` and `GOV-MASTER` resolve to the same directory on this case-insensitive
    filesystem, so a case-only board split cannot carry a case-only diary split.
  ground: >
    STATE.md:13 (`GOV-MASTER | 19 | CLOSEOUT`) vs STATE.md:42 (`gov-master | 18 |
    RULING-REQUESTED`), two separate board rows for one physical dir; `stat -f "%i"` on
    `learnings/gov-master` and `learnings/GOV-MASTER` both return inode 1322592.
