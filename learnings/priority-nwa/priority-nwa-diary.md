# priority-nwa - diary

- date: 2026-08-17
  stream: priority-nwa
  sow-ref: PRIORITY-NWA-SOW-5
  kind: gotcha
  genre: learnings
  lesson: >
    zero-employee's own `.githooks/pre-push` hook runs the FULL pytest suite as a
    subprocess of `git push`, and a subset of that suite's own tests
    (test_ruling220_ref_disclosure.py, test_ruling220_a1_mint_value_honesty.py,
    test_promote_engine.py, test_resync_apply.py, test_n_collision_reassign.py and
    siblings) spin up their OWN tmp `git init`/`git commit` fixtures. Under the
    push-hook invocation specifically (not under a direct `uv run pytest` or `make
    verify` run in the same shell), some of those fixture git-subprocess calls
    landed their "seed" commits on the REAL worktree's branch instead of their own
    isolated tmp repo - 20+ fixture commits (author `t <t@t>`, messages like "seed",
    "seed, disk says 44", "seed, no remote") overwrote my real commit at HEAD. A
    green `make verify` run does not prove a `git push` invocation of the identical
    test suite is safe - the invocation CONTEXT (subprocess-of-git-push vs.
    direct-shell) changed the outcome, and the failure mode was not merely a false
    RED, it was git-metadata corruption of the pushing worktree's own branch.
  ground: >
    `make verify` and `uv run python -m pytest -q` both ran clean at 679
    passed/1 skipped, twice, from my worktree
    (/Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a2dcaeff296fbf141).
    `git push -u origin worktree-agent-a2dcaeff296fbf141` then ran the SAME
    suite via `.githooks/pre-push` and produced 23 failed/27 errors, then a
    SECOND retry corrupted HEAD outright: `git log` showed `6e0b574 "seed, no
    remote"` instead of my commit `36acb28`, with `git reflog show
    worktree-agent-a2dcaeff296fbf141` showing the real commit still reachable at
    `@{246}` beneath 20+ interposed fixture "seed" commits. Repaired via
    `git update-ref refs/heads/worktree-agent-a2dcaeff296fbf141 36acb28` (ref-only,
    non-destructive) + `git reset 36acb28` (mixed, index-only - working-tree files
    were never actually touched, only the index/HEAD view of them). Re-verified
    `git diff 36acb28 --stat` empty and `make verify` green post-repair. Did NOT
    retry the push a third time - recorded and escalated instead of re-triggering a
    demonstrated corruption path. origin/main and local main were confirmed
    unaffected (the corruption never reached a shared ref).
