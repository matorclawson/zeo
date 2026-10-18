**One PR in place of #152, #153, #154 and #155, as the operator asked, plus the Woodpecker fix.** It is five changes, each one already qualified on its own. They are merged here unchanged, and the Woodpecker change is new. ZEO-RT-SOW-32 and R-35c.

**Org CI has been down since 12:28Z.** Here is why, and how each change answers it.

1. **Woodpecker kept an orphaned pipeline "running" (new here).**
   - What happened: a self-deploy stopped the org worker one second after #152's pipeline 140 was dispatched to it. Woodpecker still shows 140 running on the stopped agent. The next worker and its reconcile both refuse, and only a human could cancel it.
   - The fix: when a worker proves quiescence with its executor stopped, at shutdown and in `zeo ci worker reconcile`, it first proves the agent's MainPID is 0 and no container runs in its guest. Then a pipeline the provider still shows on **its own** agent is an orphan: it cancels it (`POST /api/repos/<id>/pipelines/<n>/cancel`, with the credential it already uses to pause its agent), records `phase=worker.orphan_cancel`, and proves quiescence again.
   - It never cancels another agent's work, nor anything while its executor may run. A refused cancel leaves the worker blocked, as before.
   - Tests (`worker_orphan_test.go`): cancels its own orphan; nothing is cancelled while the executor may run; never touches another agent's pipeline; a refused cancel blocks; a quiescent worker cancels nothing.
2. **The worker could not read the org repo's pipeline listing (#155, `8dff1ee5`).**
   - What happened: the first page is 1,096,416 bytes, and every provider response was capped at 1 MiB. So every start, stop and reconcile of the org worker failed on size alone.
   - The fix: the inventory reads are now bounded at 32 MiB, through `authorityjson.DecodeProjectionBounded`, which keeps every other strict rule. Other provider calls keep 1 MiB.
   - Proved read-only against the live provider.
3. **Drain before switch (#154, `24f70734`).**
   - The engine asks a worker to drain and switches it only once that worker reports `drained`: its agent is paused, nothing of its own is pending or running, and no container runs.
   - A busy or blocked worker defers the deploy (`waiting_on_drain`, not a failure).
   - A recovered worker reports `serving`, not a sticky `blocked`.
4. **`zeo stream up` (#152, `1b6d6d08`, R-35c).** One idempotent command launches a stream from its manifest. Records go only to the owning org's records repo (R-35a).
5. **`zeo seat pane-env` (#153, `8cbc9bc3`, R-35c).** The Go replacement for `zeo-tmux-seats.py shell-env` and `git-author-env-v1.zsh`.

Release notes: `.release/ci-worker-cancels-orphaned-pipeline.md`, `ci-worker-inventory-limit.md`, `ci-self-deploy-drain-worker.md`, `stream-up-r35c.md`, `seat-pane-env-r35c.md`.

**Qualification.**
- Each part passed zeoci on its own head: `8dff1ee5` (`88193584…`), `24f70734` (`729946b6…`), `1b6d6d08` (`8edca64f…`) and `8cbc9bc3` (`a7664ec6…`).
- This combined head passed its own isolated zeoci run: request `d2177b392374a4701a294aeaca2b6d66a23eb2048133e29284886445ba5a3a1d`, plan `ci-review-e2649560-v1` (`e79f5cc4…`), base `c5f539ee`, 2026-09-24T17:40:58Z–17:52:46Z, log `7c98191c…`, retired receipt `ac80b889…`.
- That run included `make verify GREEN` and the focused tests of all five changes, repeated under race.
- The branch was pushed through `zeo publish`, bound to that receipt.

**How it lands. `ci/zeo/runtime` cannot run here: the org worker it needs is the one this PR fixes.**
1. **Operator:** approve this head, and merge it without the required check (a ruleset bypass).
2. **ZEO-RT (automatic):** builds the merge on zeoci with the pinned deploy build plan, proves it against the signed log, and fills in `repin-3.sh` (SOW-32 package).
3. **Operator, in Terminal at the screen:** runs `repin-3.sh`.
   - The org worker gets the fixed bytes, then the reconcile, which cancels pipeline 140 itself, then ENABLED. **Org CI is back.**
   - deploy-watch then gets the drain engine.
   - Six scenarios pass in the sandbox. **No freeze and no manual cancel are needed.**
4. Main's CI passes on the merge. deploy-watch deploys it to the six jobs, draining every worker that supports it. The DuckTyper worker still runs an older build and is switched once without a drain.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
