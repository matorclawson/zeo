**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE

# Operator decision, 2026-10-23 at about 03:0xZ: ZeoWork must not fill; ENG-UK's 4 TB takes the heavy and transitory load

## The operator's words

> "remember that in eng-uk we have 4tb of space, we can't afford to lose zeowork"

## Context

At 02:52Z, ZeoWork (the 1.8 TB SanDisk on the Mac mini) was at 97%, with 68 GiB free, and losing about 3 GiB an hour. ZeoWork holds the mailbox, the evidence store and the seats' work. If it fills, mail and records break.

## Decided

1. **ZeoWork is protected.** New heavy runs (gates, renders, clones, caches, venvs, model files) go to ENG-UK, not ZeoWork.
2. **Bulk transitory data moves to ENG-UK** by its owner. That means render outputs, old gate clones, build and test caches, and old run logs.
   - It's copied, the copy is verified, and only then is the ZeoWork original removed.
   - Nothing that's someone else's live worktree is touched.
   - Mail, evidence records and signatures stay on ZeoWork.
3. **A floor:** below 100 GiB free, ZeoWork gets no new heavy writes. zeo-rt owns a watcher that warns the Architect, and each seat checks free space before a heavy run.

## Owners

| Part | Owner |
|---|---|
| The measurement, the move plan, the ENG-UK target paths and the watcher | zeo-rt (Runtime, hosts) |
| ENG-UK's disk and its pomar environments | pomar |
| Moving their own outputs, once the plan names the target | each seat |
| Tracking | the Architect |
