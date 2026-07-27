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
