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
