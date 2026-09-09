# Master proposal halted at pre-push — inherited ZEO_RELAY_ROOT contaminates the test corpus

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Corrected-by:** `runtime-master-advance-prepush-block-v2.md` — C1 defect classification, C2 force-with-lease probe, C3 env-unset run vs push retry. Content below is preserved as filed.
**Seat:** Master console `zeoruntime-master-g4`, GitHub identity `matorclawson` (guarded `gh api user`)
**Work repo:** `rodriveracom/zero-employee` · **Assigned branch:** `master/zeoruntime-repo2`
**Head:** `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4` — unchanged, clean, not pushed
**Charter:** SOW-11, Master-originated delivery proposal

## Disposition

**PR NOT opened. Branch NOT pushed.** The push was refused by the repository pre-push hook,
which runs the Python suite. The suite red is **environmental, not a defect in the candidate**.
No source was edited. Halted on Principal instruction pending a test-only candidate.

## Preconditions — all verified before the attempt

- `git rev-parse HEAD` = `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4` (exact, as required)
- `git rev-parse --abbrev-ref HEAD` = `master/zeoruntime-repo2`
- `git status --porcelain` = empty (clean)
- guarded `gh api user` → `"login":"matorclawson"` (id 261499607)
- PR body `projects/zero-employee/review/runtime-master-advance-pr-body-v1.md` present and
  committed at `1c087916`

## Original failure summary

`git push origin master/zeoruntime-repo2` → pre-push hook ran the suite and failed.
Derived from the captured progress bar: **1166 collected, 24 failed, 1 skipped, 1141 passed.**
(The 1166 collected and the single skip match SOW-11's reported gate17 shape of 1165 passes
plus one documented skip — so the delta against the accepted gate is exactly the 24 failures.)

Named failures visible in the untruncated portion, all in the relay surface:

- `tests/test_codex_runtime.py::test_tick_delivers_to_existing_thread`
- `tests/test_codex_runtime.py::test_canary_master_sparring_relay`
- `tests/test_relay.py::test_should_not_spawn_when_sparring_registered`
- `tests/test_relay.py::test_exclusive_seat_refuses_second_active`

Every one raises the same error, and the error names **live consoles**:

```
zero_employee.relay.RelayError: active master instance already registered:
  zeoruntime-master-g4 (retire it before registering another)
```

A `tmp_path` fixture corpus cannot contain `zeoruntime-master-g4`. That is the tell.

## Cause — textual

`src/zero_employee/relay.py:54-72`:

```python
def relay_root(corpus: Path) -> Path:
    configured = os.environ.get("ZEO_RELAY_ROOT")
    if configured:
        ...
        return root
    return Path(corpus) / "executions" / "relay"
```

When `ZEO_RELAY_ROOT` is set, `relay_root()` **discards its `corpus` argument entirely**.
`instances_dir()`, `instance_path()` and `list_instances()` all route through it. This console
session exports `ZEO_RELAY_ROOT=/Users/.../projects/zeoruntime/relay` — the live managed
registry. So every test that builds a `tmp_path` corpus and touches the relay read and wrote
**production state**. `tests/conftest.py` does not clear the inherited variable.

## Cause — behavioural (the proof, not the inference)

Same two files, same head, variable unset for the run only:

```
env -u ZEO_RELAY_ROOT uv run pytest tests/test_relay.py tests/test_codex_runtime.py -q
→ 21 passed in 0.19s
```

Textual reading explains the mechanism; this run is what proves it. The candidate at `4bacf1a`
is not implicated.

## Contamination — one artifact, written into the live registry

`tests/test_relay.py:148` registers `instance_id="stream-1"`, seat `stream`. `stream` is **not**
an exclusive seat, so the peer check did not raise — the write went through, into the live root:

`.../projects/zeoruntime/relay/instances/stream-1.json`, `registered_at`
`2026-09-09T10:59:35.740404Z`, `runtime: "codex"`, `status: "active"` — matching the fixture
exactly, and timestamped to this session's pre-push run.

**The six console instances were not corrupted.** `zeoruntime-{master,sparring}-{g2,g3,g4}.json`
carry mtimes tracking `last_heartbeat` (e.g. master-g4 at `11:01:31.795446Z`) with coherent live
content — daemon heartbeats, not test writes. The exclusive-seat guard raised *before* writing,
which is why the failures happened at all. The guard that broke the suite is the same guard that
limited the damage to one non-exclusive record.

Not removed by this seat: mutating the live registry is outside a Master seat's scope and was
not chartered. Principal is preserving and removing it.

## What this seat did not do

- No source edit; `4bacf1a` unchanged and clean at halt.
- No push, forced or otherwise; no remote branch created; no PR opened.
- **No push or gate run under a modified environment.** Two read-only guard controls were run
  under `env -u` before the halt instruction — `git remote -v` and
  `git push origin master/zeoruntime-repo2 --force-with-lease` — both returned
  `zeo: seatprofile.tool_arguments_refused`, confirming the seat guard is independent of
  `ZEO_RELAY_ROOT`. Neither mutated anything. The intended `env -u` retry was **not** performed.
- No hook bypass. No `--no-verify`.

## Blocking question for Principal

The pre-push hook runs the full suite inside a console session that always exports
`ZEO_RELAY_ROOT`. Until the suite is isolated from it, **no Master seat can push from a managed
console** — the hook will red for every seat, on every branch, regardless of the candidate. That
makes this a gate on the Master-originated delivery path in SOW-11, not a one-off.

Principal is preparing a test-only candidate adding conftest isolation plus a subprocess
regression. That candidate needs independent delta review before this proposal resumes.

## Resume condition

Once the test-only candidate lands and the suite is isolated, re-verify head/clean/identity,
push `master/zeoruntime-repo2`, and open the single PR to `main` with the committed body. The
proposal itself is unchanged and still ready.
