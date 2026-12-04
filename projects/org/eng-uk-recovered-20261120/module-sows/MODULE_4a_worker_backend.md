# SOW — Module 4a: `feat/worker-backend-integration`

> **Read `WORKING_AGREEMENT.md` first.** Then this. Then ask Rod for the files.

## Scope summary

Wire the v0.2 worker isolation primitives (Landlock on Linux, `sandbox-exec`
on macOS) into the orchestrator's main dispatch path. v0.2 shipped these as
demonstrable capabilities in `examples/isolated_worker/`. M4a makes them a
first-class deployment option: any session can run its loop half in a
worker subprocess under sandbox, with no example-level boilerplate.

## Didactic frame

README decision 6 — *"lock at the session level"* — is the structural
constraint. M4a extends it: **the lock generalises to a process boundary
when the operator wants stronger isolation.** Same serialisation guarantees;
different blast radius for compromised tools.

The pedagogical move: the v0.2 example showed *that* it could be done. M4a
shows *what changes structurally when you compose the worker with the
orchestrator's existing queue and watcher.* The reader sees: nothing about
the session API changes. The boundary moves; the contract is the same.

## Design decisions (lock these in via design conversation with Rod before
patching)

These need clarification before the design memo. Questions to ask Rod:

1. **Per-session opt-in or global config?** Two options:
   - `Config.worker_backend: Literal["inline", "subprocess", "docker"] = "inline"`
     — global, simplest, matches `engage_mode` pattern from M2.
   - Per-session via session metadata at `create_session(..., worker_backend="subprocess")`
     — finer control, more complex.
   **SOW default: global config knob.** Per-session can come later if needed.
2. **What does "subprocess" mean for non-Linux/non-macOS?** Three options:
   - Fail at startup if no sandbox primitive available.
   - Fall back to unsandboxed subprocess with a `log.warning`.
   - Fall back to `inline` with a `log.warning`.
   **SOW default: warn-and-degrade to inline.** Sovereign means the operator
   chooses; we don't refuse to run on Windows.
3. **Docker backend in scope?** v0.2 example shipped a stub. The SOW assumes
   **out of scope for M4a** — `feat/docker-worker` is a follow-up.

## Files to deliver

### New files

| Path | Purpose | Approx LoC |
|---|---|---|
| `src/sovereign_agent/orchestrator/worker_backend.py` | The `WorkerBackend` Protocol + `InlineWorker`, `SubprocessWorker` | ~250 |
| `src/sovereign_agent/orchestrator/worker_entrypoint.py` | `python -m sovereign_agent.orchestrator.worker_entrypoint` — the subprocess entry point | ~80 |
| `tests/test_worker_backend_protocol.py` | `WorkerBackend` Protocol satisfaction | ~80 |
| `tests/test_worker_backend_inline.py` | `InlineWorker` end-to-end against a real session | ~150 |
| `tests/test_worker_backend_subprocess.py` | `SubprocessWorker` end-to-end (gated on platform) | ~200 |

### Modified files

| Path | Patches | Notes |
|---|---|---|
| `src/sovereign_agent/config.py` | 1 | Add `worker_backend` field |
| `src/sovereign_agent/orchestrator/main.py` | 2-3 | Instantiate backend in `__init__`, route `process_session` through it |
| `src/sovereign_agent/__init__.py` | 1 | Re-export `WorkerBackend`, `InlineWorker`, `SubprocessWorker` |

### Reused (untouched) files

`src/sovereign_agent/orchestrator/worker.py` (v0.2's `advance_session_once`)
and whatever sandbox-primitive modules v0.2 left behind. M4a is integration,
not reimplementation.

## API surface

### `WorkerBackend` Protocol

```python
@runtime_checkable
class WorkerBackend(Protocol):
    """Advances a session by one step. May be in-process or out-of-process."""
    name: str   # "inline", "subprocess", "docker"

    async def advance(self, session_id: str, session_dir: Path,
                      *, config: Config) -> WorkerOutcome:
        """Run `advance_session_once` in whatever container this backend
        provides. Returns the same WorkerOutcome shape regardless of
        backend — caller can't tell the difference."""
```

### `InlineWorker`

Wraps `advance_session_once` with no isolation. The v0.2 behavior. Default.

### `SubprocessWorker`

Spawns `python -m sovereign_agent.orchestrator.worker_entrypoint <session_id>
<session_dir>` under the platform's sandbox primitive:
- Linux ≥5.13: Landlock LSM
- macOS: `sandbox-exec` with a profile that restricts to the session dir
- Other: warn + fall through to InlineWorker

Communication: the child writes its `WorkerOutcome` as JSON to
`ipc/worker_outcome_<step_id>.json` (session-relative); parent reads it via
atomic rename watch. **No stdin/stdout RPC** — files are the source of truth.

## Integration into `Orchestrator.process_session`

```python
async def process_session(self, session_id: str) -> bool:
    # ...load session, state-machine logic unchanged...
    outcome = await self._worker_backend.advance(session_id, session.directory,
                                                  config=self.config)
    # ...handle outcome.next_action exactly as today...
```

The dispatch logic in `_dispatch_loop_half` moves into the backend
indirection. The orchestrator's state machine doesn't change.

## Backwards compatibility

- Default `worker_backend = "inline"` means **v0.2 behavior bit-identical.**
- `Orchestrator(config)` with no backend specified picks the inline default.
- Existing tests (303 in the suite) must continue to pass.

## Tests

### `test_worker_backend_protocol.py` (~80 LoC)
- `InlineWorker` satisfies `WorkerBackend`
- `SubprocessWorker` satisfies `WorkerBackend`
- A bad mock missing `advance` does NOT satisfy

### `test_worker_backend_inline.py` (~150 LoC)
- `InlineWorker.advance(session_id, dir, config)` returns a `WorkerOutcome`
- Outcome shape matches v0.2's `advance_session_once` output
- A session that's already terminal returns `terminal=True, advanced=False`
- A session in `planning` advances to `executing` (or terminates)

### `test_worker_backend_subprocess.py` (~200 LoC, platform-gated)
- `@pytest.mark.skipif(sys.platform not in ("linux", "darwin"))`
- Subprocess advances a real session, writes outcome file, parent reads it
- Tampering: subprocess cannot write outside session_dir (test by attempting
  to write to `/tmp/escape_attempt` and asserting failure)
- Cleanup: subprocess exits cleanly; no zombie processes
- Timeout: parent kills subprocess after `config.worker_timeout_s` and
  produces a `SovereignError`-shaped outcome

## Sandbox primitives — verification matrix

| Platform | Primitive | Test gating |
|---|---|---|
| Linux ≥5.13 | Landlock | `@pytest.mark.skipif(not has_landlock())` |
| macOS | `sandbox-exec` | `@pytest.mark.skipif(sys.platform != "darwin")` |
| Other | Inline fallback | Test the warning path |

`has_landlock()` is a 5-line helper that tries `prctl(PR_SET_NO_NEW_PRIVS)`
+ `landlock_create_ruleset(LANDLOCK_CREATE_RULESET_VERSION)`. If v0.2 already
ships this, reuse it.

## What `make ci` will check

- Same lint + test + drift + examples as M3.
- `test-examples` includes `examples/isolated_worker/` — must still pass.

## Out of scope (explicit)

- **Docker backend.** Stub the Protocol; don't implement.
- **Liveness monitoring** — that's M4b.
- **Multi-worker pools.** One worker per session, fanout already serialised by
  the session queue.
- **Per-tool sandbox profiles.** The sandbox is per-session, period.

## Acceptance criteria

1. Tarball idempotent (`./install.sh` twice produces "0 applied, N skipped").
2. `make ci` passes.
3. `Config(worker_backend="inline")` is the default and matches v0.2.
4. On Linux ≥5.13: `Config(worker_backend="subprocess")` runs a session under
   Landlock. Tool attempts to read `/etc/passwd` fail.
5. On macOS: same with `sandbox-exec`.
6. On Windows: `Config(worker_backend="subprocess")` warns once and falls back
   to inline. Tests don't fail.
7. The dissolved failure: documented in commit message as
   *"v0.2 demonstrated the primitive; M4a makes it a deployment option."*

## Files Rod needs to provide before patcher design

- `src/sovereign_agent/orchestrator/main.py` (post-M2+cleanup state)
- `src/sovereign_agent/orchestrator/worker.py` (v0.2's `advance_session_once`)
- `src/sovereign_agent/config.py` (post-M2+cleanup state)
- Whatever sandbox-primitive module v0.2 ships under `examples/isolated_worker/`
  (paths TBD — ask Rod)
- Output of `git log -- examples/isolated_worker/` so we know what's actually
  in there

## Branch + commit

- Branch: `feat/worker-backend-integration`
- Base: `feat/plugin-registries` (after M3 merged) or main

Suggested commit:
```
feat(workers): WorkerBackend protocol + inline / subprocess implementations

Move v0.2's worker isolation primitives (Landlock, sandbox-exec) from
example-only into a first-class deployment option. Introduce Config.worker_
backend with three values: inline (default, v0.2 behavior), subprocess
(sandboxed), docker (stub for v0.4).

The session API is unchanged. The orchestrator's state machine is unchanged.
What changes is where `advance_session_once` actually runs — the lock
boundary from decision 6 now extends across a process boundary when the
operator opts in.

Refs: v0.3 SOW Module 4a.
```

End of Module 4a SOW.
