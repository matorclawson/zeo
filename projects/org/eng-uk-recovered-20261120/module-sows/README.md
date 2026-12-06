# sovereign-agent v0.3 SOWs

This bundle contains everything needed to complete v0.3 of sovereign-agent,
across multiple Claude conversations if necessary. Read the documents in
this order:

## Read first (always)

1. **`WORKING_AGREEMENT.md`** — the contract between Rod and whichever
   Claude is building a module. Tarball format, carry-forwards from M1/M2,
   sandbox protocol, communication protocol. Non-negotiable.

## Then the module SOW for the work at hand

2. **`MODULE_3_plugin_registries.md`** — Plugin protocol + Registry[T].
   Depends on M1 + M2 (both shipped). **Currently the next module to build.**
3. **`MODULE_4a_worker_backend.md`** — WorkerBackend protocol; integrates
   v0.2 isolation primitives into the orchestrator's main path. Depends on M3.
4. **`MODULE_4b_liveness_monitor.md`** — stalled-session detection +
   heartbeat. Depends on M3; composes naturally with M4a but independent of
   it.
5. **`MODULE_5_duckdb_observability.md`** — DuckDB views over trace JSONL.
   Optional extra. Independent of M4a/M4b in code; depends conceptually on
   them stabilising the trace schema.
6. **`CHORE_release.md`** — version bump, CHANGELOG, RC, production tag.
   Depends on all of the above.

## Status as of this bundle

| Branch | Status | Notes |
|---|---|---|
| `feat/channels-adapter` (M1) | ✅ shipped + cleanup applied | 22 tests pass on macOS + Linux |
| `feat/engage-modes` (M2) | ✅ shipped + cleanup applied | 14 tests pass; M1 tests still green |
| `chore/src-layout` | ✅ merged | `src/sovereign_agent/` layout |
| `chore: lint-cleanup` | ✅ shipped | ruff clean |
| `feat/plugin-registries` (M3) | ⏳ next | SOW ready |
| `feat/worker-backend-integration` (M4a) | ⏳ queued | SOW ready |
| `feat/liveness-monitor` (M4b) | ⏳ queued | SOW ready |
| `feat/duckdb-observability` (M5) | ⏳ queued | SOW ready |
| `chore/release-0.3.0` | ⏳ final | SOW ready |

## For a fresh Claude picking up mid-work

You're not starting from zero. M1 + M2 are landed in Rod's repo. The
patterns established there are codified in `WORKING_AGREEMENT.md`.

Ask Rod for these specific things before designing anything:

1. The output of `git log --oneline -20` on the relevant branch
2. The output of `git status -s`
3. The output of `make ci`
4. The verbatim contents of every file the module SOW says you'll touch

Don't skip step 4. Every anchor bug in M1 and M2 came from designing against
my mental model instead of the actual file.

## Tarball naming

```
sovereign-agent-v0.3-module1.tar.gz   # M1 (shipped)
sovereign-agent-v0.3-module2.tar.gz   # M2 (shipped)
sovereign-agent-v0.3-lint-cleanup.tar.gz   # (shipped)
sovereign-agent-v0.3-module3.tar.gz   # M3
sovereign-agent-v0.3-module4a.tar.gz  # M4a
sovereign-agent-v0.3-module4b.tar.gz  # M4b
sovereign-agent-v0.3-module5.tar.gz   # M5
sovereign-agent-v0.3-release.tar.gz   # chore/release
```

## Module dependency graph

```
[M1 channels] ─┐
               ├─► [M3 registries] ─┬─► [M4a worker-backend]
[M2 engage]   ─┘                    │
                                    └─► [M4b liveness] ──┐
                                                          ├─► [M5 duckdb] ─► [release]
                                                          │
                                                          (independent)
```

M4a and M4b can ship in either order. M5 prefers M4a+M4b done because the
trace schema is more stable, but the SQL views are written against
existing event types so it could ship earlier if Rod wants.

## Conventions across all module SOWs

- **One tarball per module.** No multi-module tarballs.
- **One PR per module.** Easy to revert.
- **Branch from main (or the last merged module).** Not from another
  in-flight feature branch.
- **Module shipping = `make ci` passes in Rod's repo.** Not "the patcher
  worked." Not "the sandbox passed." The acceptance test is Rod's CI.
- **Carry-forward updates: WORKING_AGREEMENT.md.** When a module reveals a
  new pattern that future modules should adopt, the right move is to
  append to WORKING_AGREEMENT.md (and tell Rod) rather than rediscover it
  module-by-module.

End of bundle index.
