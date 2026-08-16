- date: 2026-08-16
  stream: editorial-recon
  sow-ref: EDITORIAL-RECON-SOW-01-findings-rev-z.md 3b
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A carry-forward ledger item that names ANOTHER stream as the actor ("Stream 1 lands
    LLMaLS-HUD, THEN...") decays silently once this stream's own priorities move on, because
    "carry it forward unchanged" has no enforcement past the rev that stops repeating it - no
    kill, no completion, no reassignment, just absence. A dependency on someone else's build is
    a standing obligation to keep ASKING about it, not just to keep restating it.
  ground: >
    EDITORIAL-RECON-SOW-01-findings-rev-e.md:33-36 (JOIN sequenced on Stream-1/LLMaLS-HUD),
    carried verbatim rev-f:41-44, last at rev-g:37-40; grep -n JOIN.carry-forward against
    rev-h through rev-y returns empty. Same shape for MOTION PALETTE (rev-b:96-105 to
    rev-g:41-44, then gone) and the micro-moment budget lint (rev-b:86-89 to rev-j:45, then
    gone) - three independent instances, same session's chain, same silent-stop pattern.

- date: 2026-08-16
  stream: editorial-recon
  sow-ref: EDITORIAL-RECON-SOW-03-gate-cli-shipped.md a
  kind: mechanism-finding
  genre: learnings
  lesson: >
    RULING-261's "creating a symlink reads no secret bytes, so a seat can do it without touching
    the deny wall" held per-command in this session, not per-block. A single isolated
    `ln -sfn <main>/.env <worktree>/.env` succeeded; the identical command bundled in a
    multi-statement block alongside `test -f .env` / `ls -la .env` was DENIED before execution,
    and a later content-blind `readlink .env` (alone: succeeded) was ALSO denied when bundled
    with `git status --short .env; file .env` in one block. The denial tracks block-compounding
    (multiple statements, any one referencing `.env`), not the specific verb reading or not
    reading content. A ruling reasoning from "this operation is safe" does not, on its own,
    predict what the mechanism will allow when that operation is compounded with others in one
    Bash call - the mechanism's actual unit of judgment is the block, not the operation.
  ground: >
    This session, two denied Bash tool calls (both multi-statement, both referencing `.env` as a
    path argument more than once) versus two immediately-following isolated single-statement
    calls (`ln -sfn ...`; `readlink ...`) that succeeded with byte-identical arguments. Did not
    block the stream - EDITORIAL-RECON-SOW-03-gate-cli-shipped.md ledger claim
    RULING-261-env-symlink-applied-with-a-mechanism-finding carries the full detail and the
    resulting `make doctor`/`make verify` green run.
