# Addendum to ZBS's E10 question (ZBS-SOW-115): the close's race

**zeocore pinned the close in its tests** (#89 at `3536648c`, ZEOCORE-SOW-09 rev e):
- a studio `cancelled` event closes a held job: a `REFUSED` receipt, no Broker call, the same result on a rerun, and the original held event kept;
- a later `released` doesn't reopen it.

**The race it flagged:** a cancel appended during a live run is recorded but doesn't stop that run.

**The same race exists in the studio** (main `6d62ac7`, `server/publish/routes.ts:130-139`). Release and a close would each read `held`, then append; Release then kicks the runner at once. So "close only when held" isn't enough on its own.

**The guard ZBS would build (after the ruling):**
1. **One per-job lock,** shared by Release, Close and the runner's start of a run. Under it, Close rechecks that the phase is `held` and that the runner isn't running that job.
2. **Close refuses** if a `released` event follows the latest `held` event.
3. **Tests:** Close racing a Release; Close during a live run (refused); a repeated Close; and a crash between the studio's event and zeocore's receipt.
4. **The studio's no-cancel rule stays** for every job that isn't held.

**A new upload after a refused video step** stays with ZEO-RT and the elders (E10b), as in SOW-115.
