# SOW — Module 3: `feat/plugin-registries`

> **Read `WORKING_AGREEMENT.md` before this document.** Carry-forwards are
> non-negotiable. Don't relearn them by hitting the same bugs.

## Scope summary

Generalize the M1 `ChannelRegistry` and the v0.2 `ToolRegistry` into a single
generic `Registry[T]` pattern, named via a `Plugin` protocol. Introduce
process-level singleton registries that the rest of the codebase looks up by
name. Dissolve the duplication that the M1 `ChannelRegistry` docstring already
admits to ("at that point this class becomes a thin compatibility shim").

This is **a teaching module first.** The chapter slot is Chapter 8
(generalisation across four cases). The reader has felt the duplication of
similar-looking registries; Module 3 dissolves it by naming the contract.

## Didactic frame

Tie this to README decision 8 — *"register tools explicitly. Prompts are
advisory; the registry is physics."* — and extend it: **the same physics
generalises to every kind of plugin.** A channel adapter, a tool, a half, an
observability judge — all share the same contract:

- They have a `name` an operator types in a config file.
- They have a `kind` the orchestrator uses to apply per-kind policy
  (sandboxing, rate limits, audit).
- They're discovered, registered, and looked up the same way.

The `Plugin[T]` protocol names that contract. `Registry[T]` is its only
implementation. **This is what "registries are physics" means at scale.**

## Design decisions (locked in via design conversation)

- **Plugin protocol + Registry[T]** — option 2 from the design discussion.
  - `Plugin` is a `@runtime_checkable` `Protocol` with two attrs: `name: str`,
    `kind: str`.
  - `Registry[T]` is `Generic[T]` where `T: Plugin`. One class, parameterised.
- **`ChannelRegistry` becomes a thin shim** — `class ChannelRegistry(Registry
  [ChannelAdapter]): ...` — for backwards compatibility with M1 code.
- **`ToolRegistry` gets shimmed similarly** — but only if it can be made to fit
  without breaking the parallel-tool-dispatch logic in v0.2. Otherwise leave
  it alone and document why.
- **Singletons live at module level**, not class level:
  - `sovereign_agent.channels.CHANNEL_REGISTRY: Registry[ChannelAdapter]`
  - `sovereign_agent.tools.TOOL_REGISTRY: Registry[Tool]`
  - Future modules add `HALF_REGISTRY`, `JUDGE_REGISTRY`, etc.
- **Discovery scope: in-process only.** No `importlib.metadata` entry-points
  in M3 — that's a "v0.4 plugin packaging" concern. M3 is about the *pattern*,
  not the *distribution*.

## Files to deliver

### New files

| Path | Purpose | Approx LoC |
|---|---|---|
| `src/sovereign_agent/registries/__init__.py` | Re-exports `Plugin`, `Registry` | ~10 |
| `src/sovereign_agent/registries/protocol.py` | `Plugin` Protocol | ~40 |
| `src/sovereign_agent/registries/registry.py` | `Registry[T]` Generic | ~120 |
| `tests/test_registries_protocol.py` | Plugin protocol satisfaction tests | ~80 |
| `tests/test_registries_registry.py` | Generic Registry behavior | ~200 |
| `tests/test_registries_integration.py` | Channel + tool registries as Registry[T] | ~150 |

### Modified files (anchored patches)

| Path | Patches | Notes |
|---|---|---|
| `src/sovereign_agent/channels/registry.py` | 1 | Replace body with `class ChannelRegistry(Registry[ChannelAdapter]): kind_filter = "channel"` shim |
| `src/sovereign_agent/channels/adapter.py` | 1 | Add `kind: ClassVar[str] = "channel"` to `ChannelAdapter` Protocol |
| `src/sovereign_agent/channels/__init__.py` | 1 | Export `CHANNEL_REGISTRY` singleton |
| `src/sovereign_agent/tools/registry.py` | 1-2 | Make `ToolRegistry` a Registry[Tool] shim OR document why not |
| `src/sovereign_agent/tools/__init__.py` | 1 | Export `TOOL_REGISTRY` singleton |
| `src/sovereign_agent/__init__.py` | 1 | Re-export `Plugin`, `Registry` (`X as X` form) |

**Anchors must be verified against the user's actual post-cleanup files
before the patcher is finalized.** See `WORKING_AGREEMENT.md` §3.1.

## API surface (locked)

### `Plugin` protocol

```python
from typing import ClassVar, Protocol, runtime_checkable

@runtime_checkable
class Plugin(Protocol):
    """The contract every pluggable thing satisfies.

    Two handles:
      - `name`: how a config file or operator names this plugin instance
      - `kind`: how the orchestrator sorts the registry into buckets at
                process start ('channel', 'tool', 'half', 'judge', ...)

    `kind` is a class variable. Every Telegram channel adapter has kind
    'channel'; every Tool has kind 'tool'. `name` is an instance attribute
    because two channels of the same kind have different names.
    """
    name: str
    kind: ClassVar[str]
```

### `Registry[T]`

```python
from typing import Generic, TypeVar
T = TypeVar("T", bound=Plugin)

class Registry(Generic[T]):
    """Name-keyed, ordered collection of plugins.

    The thin replacement for both ChannelRegistry and ToolRegistry. Same
    surface in both cases (register/get/list); the type parameter T binds
    what 'kind' of plugin lives here.
    """
    def __init__(self, *, kind_filter: str | None = None) -> None: ...

    def register(self, plugin: T) -> None:
        """Add. Raises ValidationError if a plugin with that name exists,
        or if `kind_filter` is set and plugin.kind doesn't match."""

    def unregister(self, name: str) -> None:
        """Remove by name. Silent if not registered."""

    def get(self, name: str) -> T:
        """Fetch by name. Raises ValidationError if absent."""

    def get_or_none(self, name: str) -> T | None: ...

    def for_kind(self, kind: str) -> list[T]:
        """All plugins of a given kind, in registration order."""

    def list(self) -> list[T]:
        """All plugins, in registration order."""

    def names(self) -> list[str]: ...

    def __contains__(self, name: str) -> bool: ...
    def __len__(self) -> int: ...
    def __iter__(self) -> Iterator[T]: ...
```

### `kind_filter` semantics

A `Registry[T]` constructed with `kind_filter="channel"` rejects any plugin
whose `kind` attribute is not `"channel"`. This makes the singleton registries
safe: `CHANNEL_REGISTRY.register(some_tool)` is a clear error at registration
time, not a confusing failure later.

### Singletons

```python
# in sovereign_agent/channels/__init__.py
CHANNEL_REGISTRY: Registry[ChannelAdapter] = Registry(kind_filter="channel")

# in sovereign_agent/tools/__init__.py
TOOL_REGISTRY: Registry[Tool] = Registry(kind_filter="tool")
```

These are **module-level**, not class-level. Two reasons:
1. Easier to mock in tests (`monkeypatch.setattr(channels, "CHANNEL_REGISTRY", ...)`)
2. Discoverable: `python -c "from sovereign_agent.channels import CHANNEL_REGISTRY; print(CHANNEL_REGISTRY.names())"` is the operator's primary introspection.

## Backwards compatibility

- **`ChannelRegistry`** continues to exist as a subclass. M1 code calling
  `ChannelRegistry()` still works. The Orchestrator's existing
  `self.channels = ChannelRegistry()` is unchanged.
- **The `for_channel_type` method** stays on `ChannelRegistry` (it's
  channel-specific, not generic). The generic `Registry[T]` has `for_kind`
  which is what other plugins use.
- **`ToolRegistry`** — investigate. If its `register` accepts callables or has
  special validation, the shim won't work cleanly. Document the decision in
  the README. If we leave it alone, that's fine — but say so.

## Tests

### `test_registries_protocol.py` — ~80 LoC, 6 tests
- A class with `name` and `kind` satisfies `Plugin`
- A class missing `kind` does NOT satisfy `Plugin`
- A class missing `name` does NOT satisfy `Plugin`
- `Plugin` is `runtime_checkable` (`isinstance(obj, Plugin)` works)
- `kind` is read as a `ClassVar` (not an instance attr requirement)
- `Plugin.kind` can be the empty string but that's flagged in tests as bad practice

### `test_registries_registry.py` — ~200 LoC, ~12 tests
- `Registry().register(plugin)` adds it
- Duplicate names raise `ValidationError`
- `kind_filter` rejects wrong-kind plugins at registration
- `kind_filter=None` accepts any plugin
- `get(name)` returns the plugin
- `get(missing)` raises `ValidationError`
- `get_or_none(missing)` returns `None`
- `for_kind(kind)` returns matching plugins in order
- `unregister(name)` removes; silent if missing
- `list()` returns in registration order
- `__contains__`, `__len__`, `__iter__` work
- Re-registering after unregister works (no ghost name)

### `test_registries_integration.py` — ~150 LoC, ~6 tests
- `CHANNEL_REGISTRY` exists and is a `Registry[ChannelAdapter]`
- `TOOL_REGISTRY` exists and is a `Registry[Tool]` (if shim applied)
- `ChannelRegistry()` still works for backwards compat
- A channel adapter registered via `CHANNEL_REGISTRY.register(...)` is
  visible via `ChannelRegistry()` if both wrap the same store (note: this is
  one of the design choices — single store vs separate; SOW says **separate**
  by default; document why)
- `Orchestrator(adapters=[adapter])` still works (M1 API unchanged)
- Registry round-trip: register, list, unregister, list

## What `make ci` will check

- `format-check`: ruff format clean on all new + modified files
- `lint`: ruff check clean
- `test`: all new tests pass + no regression in existing 303 tests
- `drift`: no chapter solution mismatches (Chapter 6 / 8 may need updates;
  scope says we DO NOT modify chapters in M3 — chapter updates land in a
  separate `docs/` PR, not in this feature branch)
- `test-examples`: existing 9 example integration tests still pass

## Out of scope (explicit)

- Entry-point discovery (`importlib.metadata`) — v0.4 concern
- Configuration loading from TOML naming registry plugins — v0.4
- Plugin schema export (Discovery module already does this)
- `HALF_REGISTRY` or `JUDGE_REGISTRY` — those modules don't exist yet
- Chapter updates — separate PR

## Acceptance criteria

1. Tarball extracts cleanly into Rod's repo, no manual fixup.
2. `./install.sh` exits 0 with "7 patches applied, 0 skipped" (numbers may
   vary; report what you see in the sandbox).
3. `./install.sh` re-run reports "0 applied, N skipped" — idempotent.
4. `make ci` passes.
5. `Orchestrator(config, adapters=[cli_adapter])` still works (M1 API).
6. `python -c "from sovereign_agent import Registry, Plugin; print(Plugin)"`
   succeeds.
7. The dissolved failure mode is documented in the commit message:
   *"we had two similar registries with no shared contract; now we have one
   contract instantiated twice."*

## Files Rod needs to provide before patcher design

- `src/sovereign_agent/channels/registry.py` (post-cleanup state — Rod already
  pasted this; verify it's still current)
- `src/sovereign_agent/channels/adapter.py` (need to add `kind` to `ChannelAdapter` Protocol)
- `src/sovereign_agent/channels/__init__.py` (need to add `CHANNEL_REGISTRY`)
- `src/sovereign_agent/tools/registry.py` (decide on shim feasibility)
- `src/sovereign_agent/tools/__init__.py` (need to add `TOOL_REGISTRY`)
- `src/sovereign_agent/discovery.py` (read-only — to know if Discovery
  conflicts with this design; if it does, renegotiate scope)
- `src/sovereign_agent/__init__.py` (post-cleanup state — to add Plugin / Registry exports)

## Sandbox composition

The sandbox needs:
- Real channels/adapter.py, registry.py
- Real tools/registry.py and any `Tool` base class
- Real session/directory.py (for the integration test's `create_session`)
- Stubbed `executor.py`, `halves/`, `planner/`, `ipc/`, `scheduler/` —
  signatures from Rod's repo, bodies no-op

Reuse the pattern from `/tmp/m2_e2e.sh` — start there, swap in the M3-relevant
files, add the new tests.

## Branch + commit

- Branch: `feat/plugin-registries`
- Base: `feat/engage-modes` (after M2 merged) or `chore/src-layout` (during
  active development)

Suggested commit:
```
feat(registries): generic Plugin protocol + Registry[T]

Generalise ChannelRegistry (M1) and ToolRegistry (v0.2) into a single
Registry[T] generic, named via a Plugin protocol. Introduce process-level
singletons CHANNEL_REGISTRY and TOOL_REGISTRY. ChannelRegistry becomes a
thin compatibility shim — the v0.2 promise made by its M1 docstring.

The Plugin contract:
  - name: str        — what operators type in configs
  - kind: ClassVar   — how the orchestrator applies per-kind policy

This generalises decision 8 from the README: "register tools explicitly;
prompts are advisory; registries are physics." The same physics now applies
to every kind of plugin a sovereign agent loads.

Refs: v0.3 SOW Module 3.
```

## Expected output table for the installer

```
Repository root: /Users/.../sovereign-agent
Package layout:  src layout
Already on branch 'feat/plugin-registries' (this looks like a re-run).  # or "Creating branch..."

Writing new files:
  +  src/sovereign_agent/registries/__init__.py
  +  src/sovereign_agent/registries/protocol.py
  +  src/sovereign_agent/registries/registry.py
  +  tests/test_registries_protocol.py
  +  tests/test_registries_registry.py
  +  tests/test_registries_integration.py

Patching existing files in src/sovereign_agent (idempotent):
  + channels/registry.py: shim over Registry[ChannelAdapter]  [applied]
  + channels/adapter.py: add `kind` ClassVar to ChannelAdapter  [applied]
  + channels/__init__.py: export CHANNEL_REGISTRY singleton  [applied]
  + tools/registry.py: <decision>  [applied]
  + tools/__init__.py: export TOOL_REGISTRY singleton  [applied]
  + __init__.py: re-export Plugin, Registry  [applied]

Syntax check: ok.
Canonicalizing with ruff: ok — ruff clean.
Tests: 24 passed in 0.5s.
```

End of Module 3 SOW.
