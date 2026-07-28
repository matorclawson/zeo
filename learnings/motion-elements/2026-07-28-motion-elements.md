# learnings - motion-elements - 2026-07-28

- date: 2026-07-28
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-1 (block ME-SWEEP-04)
  kind: gotcha
  genre: learnings
  lesson: >
    Quote every glob-bearing flag in a pasted grep. Unquoted `--include=*.ts` is
    glob-expanded by zsh against the cwd, and with nomatch on (the default) the
    command ABORTS before grep runs. CLAUDE.md section 2's env-trap list does not
    yet name this one.
  ground: >
    Block ME-SWEEP-04 lost four of eleven sections (J6-J9) to
    `zsh: no matches found: --include=*.ts`; every section without a glob flag
    survived. The `;` separator is what saved the block - under `&&` the same
    failure would have killed K0/K1 and lost a 117-line ruling read as well,
    which is CLAUDE.md section 2's diagnostic-block exception paying for itself
    in exactly the case it was written for. Fix: `--include='*.ts'`.

- date: 2026-07-28
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-1 (block ME-VERIFY-10)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A project-context copy of a governance doc is an INSTRUMENT, not the ground.
    Grep the live header off disk before citing a Rev or authoring against a
    schema - a boot-supplied snapshot can sit a whole Rev behind the repo.
  ground: >
    This stream drafted a SOW section telling the PROFROD Master that four
    authoring skills were STALE at Rev 15 and owed a re-sync. Disk said Rev 16
    on all eight governance docs, and the live sow-authoring skill carried a
    `seat:` field the snapshot lacked. sow-lint 0.11.0 caught it because it
    grades governance currency FIRST, before the target file - the gate fired
    while the SOW was still uncommitted. The false finding never filed.

- date: 2026-07-28
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-2, block ME-VERIFY-15 section 4
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A check must PRINT the count it asserts. A number written into prose is not
    verified by the block that produced it, and it drifts silently because no
    reader can tell an assertion from a measurement.
  ground: >
    Two independent recons of one repo at one pin both stated the sibling-worktree
    count in prose, and both were wrong in opposite directions: the engine map said
    twelve sibling dirs, the voided classroom map said 14. Printed truth from block
    ME-VERIFY-15 section 4: 13 entries equals 1 primary plus 11 sovereignagents-*
    plus 1 worktrees/assets. Two payers, one incident, and no reader of either map
    could have caught it from the map alone.
