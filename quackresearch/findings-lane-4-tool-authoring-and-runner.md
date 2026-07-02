# findings-lane-4-tool-authoring-and-runner.md

**Lane:** 4 — Tool authoring + the runner
**Paths in scope:** `quack-core/src/quack_core/tools/` and `quack-runner/src/quack_runner/workflow/`
**Fills:** Act 2 §2 (shape + how it obtains integrations) and §5 (minimal manual run)
**Base:** live worktree, **detached at `c445ee0f`** (the tip of `feat/9-make-setup-work`, byte-identical to `feat/7` at the fork point — the branch carries no commits of its own).
**Status:** Q1 & Q2 VERIFIED on live bytes and ready to lean on. **Q3 (runner) is BLOCKED** — the runner cannot complete a single call on this branch.

> **Correction notice.** An earlier draft was written from the pasted directory cards (all stamped `git_commit: f4879df3`). **That commit does not exist on the live repo** — the real branch tip is `c445ee0f`. The card-based draft asserted the runner path was "ready to lean on." **Live execution proves that false.** Everything below traces to bytes read/run against `c445ee0f`; card-only claims were discarded.

---

## How this was verified (relay, live bytes)

Worktree off `feat/9` (detached, since the branch is already checked out in Lane 5's worktree). Base install `make env && make install-quackcore` — GREEN (`quack_core==0.1.0` editable, 17 deps, imports clean from any CWD). Every claim cites `file:line` from that checkout. The runner was exercised by a throwaway script under `_transient-files/` with `PYTHONPATH=quack-runner/src` (no repo edits) because — see Q3 — the runner is not installable.

---

## Q1 — The `BaseQuackTool` subclass contract — VERIFIED

Source: `tools/base.py`, `tools/context.py`.

**Subclass + identity** (`base.py`):
- `class BaseQuackTool(ABC)` — L28.
- Identity frozen: `_identity_frozen` declared L61, set `False` L82, `True` L107 — bracketing all of `__init__` (L63).
- Name resolution (L85–98): ctor arg wins; else class attribute; else `raise TypeError` (L87–95). A class attr `name = "quack-research"` → `QuackResearch()` needs no args (read at L87, `elif self.name is None`).
- Version (L101–103): arg if given, else class attr / default `"1.0.0"`.
- `__setattr__` guard (L109) raises **`AttributeError`** on setting `name`/`version` once frozen (L121–128); `_identity_frozen` self-exempt (L116); other attrs pass through (L130).

**Required method** (`base.py` L153–154): `@abstractmethod run(self, request: Any, ctx: "ToolContext") -> CapabilityResult[Any]`. Base hooks: `initialize(ctx)` (L135, default success), `is_available(ctx)` (L144, default True). **Runner calls `initialize`, not `is_available`.**

**`ToolContext`** (`context.py`, frozen pydantic model, `frozen=True` L163):
- Identity `run_id`/`tool_name`/`tool_version` (L48–50); required `logger`/`fs` (L53–54); `work_dir`/`output_dir` as `str` (L57–58); `services`/`metadata` Mappings (L61/L64).
- `require_logger()` L181, `require_fs()` L185, `get_service(name)->None-if-absent` L189, `require_service(name)` raises **`ValueError`** with available keys (L193, L201–205).

**`CapabilityResult`** (SIBLING `quack_core.contracts`; imports & constructs OK at runtime): `.ok(data=,msg=)`, `.fail_from_exc(msg=,code=,exc=)`; `.status` (vs `CapabilityStatus.success`/`.error`), `.data`, `.error`, `.logs`, `.metadata`; generic `[T]`.

**Verdict on Q1: ready.**

---

## Q2 — How a tool obtains integrations — VERIFIED

Tool does **not** construct or look up integrations; the runner injects them into `ctx.services`, the tool reads them out.
- `services` → `MappingProxyType` via `mode='before'` validator (`context.py` L85–106); with `frozen=True`, **services are fixed and immutable at construction.**
- Load-bearing consequence: **all three integrations (Lanes 1/2/3) must be built outside the tool and passed as `services=` at context build.** Inside `run()`: `ctx.require_service("mail")` etc. (or `IntegrationEnabledMixin.require_service(name, ctx)` for an isinstance check).
- Service **key names are a tool↔invoker convention**, not framework-enforced.
- Doctrine confirmed: `tools/__init__.py` (DON'T "Auto-create services" / "Import from quack_runner.*"), `mixins/integration_enabled.py` ("Services come from ToolContext.services").

**Verdict on Q2: ready** (mechanism); construction of each service is other lanes.

---

## Q3 — Runner invocation + minimal manual run — **BLOCKED**

Logic reads as expected, but the runner **cannot complete a single `run_on_file` call** on `c445ee0f`. Two independent blockers, both invisible in the cards, both found by executing:

### Blocker A — `quack-runner` is not an installable package
`quack-runner/` holds only `README.md`, `src/`, `tests/`. **No `pyproject.toml`/`setup.py`/`setup.cfg`/`.pth`** (verified via `fd`). `uv pip install -e quack-runner` → *"does not appear to be a Python project."* `make install-quackcore` installs `quack_core` only. So `from quack_runner.workflow import ToolRunner` fails in a clean venv; it imports only with `PYTHONPATH=quack-runner/src`. With that hack the import resolves cleanly (the `quack_core.contracts` cluster is satisfied) — so this is a packaging gap, not missing code.

### Blocker B — the runner reads a stale FS result contract (fatal at runtime)
Minimal end-to-end call (`EchoTool` returning `CapabilityResult.ok(data=...)` → `ToolRunner.run_on_file`) **errors on the first filesystem call**, no output:

```
AttributeError: 'FileInfoResult' object has no attribute 'data'
  tool_runner.py:486  ->  if file_info_result.success and file_info_result.data:
```

Root cause, pinned (`quack-core/src/quack_core/core/fs/results.py`):
- `FileInfoResult(OperationResult)` (L111) exposes payload **inline** — `exists`, `is_file`, `is_dir`, `size`, … (L113–123). **No `.data`.**
- `OperationResult` (L28) uses **`ok`** as the *canonical* success field (L40); `error` marked LEGACY. No plain `.data`.
- `tool_runner.py` reads `file_info_result.data` / `.data.exists` and `.success` — written against an **older FS contract** (`.success` + `.data`-wrapped). Live FS returns the **new** shape (`.ok` + inline). Runner breaks on the first `get_file_info`.
- **Error path shares the bug:** `_build_error_manifest` (L486) repeats the `.data` access, so the runner can't even build a clean failure manifest (original error masked by a second `AttributeError`).

Same migration seam that `tools/mixins/env_init.py` straddles with a `_normalize_fs_result` shim (`.data`→`.value` fallback, "DEADLINE v3.0"). **`tool_runner.py` has no shim.**

### Recorded constraint (not a bug)
FS **jails paths to the project root**: absolute `output_dir` outside the worktree → `QC_IO_MKDIR_ERROR … outside base directory … allow_absolute=False`. **QuackResearch `output_dir` (Act 2 §6) must be project-relative.**

### What the runner would do (logic confirmed by reading, once B fixed)
`run_on_file(input_path, request_builder, output_dir=, services=, metadata=)` (L121): make dirs → `generate_run_id()` → build `ToolContext` with injected `services` (L110–117) → `tool.initialize(ctx)`, abort if non-success (L187) → read file (bin/text) → `request = request_builder(content)` (L248) → optional `validate`/`pre_run` → `tool.run` → optional `post_run` → on success+non-None data, **runner writes** `output_dir/f"{input_path.stem}.{run_id}.json"` (L387, L416); success+`None` → no file, `metadata["no_output"]=True`.

**File-shape tension is real:** the runner reads a file and hands content to `request_builder`, but QuackResearch acquires from Gmail inside `run()`. Bridge with a tiny run-spec input file (date/label/audience-profile ref) that `request_builder` parses; newsletters come from Gmail inside `run()`. (Direct `tool.run` with hand-built context = throwaway fallback only.)

---

## §2 slot fill — QuackResearch skeleton (validated against live base/context)

```python
from quack_core.tools import (
    BaseQuackTool, ToolContext, IntegrationEnabledMixin, LifecycleMixin,
)
from quack_core.contracts import CapabilityResult

class QuackResearch(IntegrationEnabledMixin, LifecycleMixin, BaseQuackTool):
    name = "quack-research"          # class-attr name → QuackResearch() needs no args (verified)
    version = "0.1.0"

    def initialize(self, ctx: ToolContext) -> CapabilityResult[None]:
        for key in ("mail", "pandoc", "llm"):
            if ctx.get_service(key) is None:                 # fail-closed; runner aborts on non-success
                return CapabilityResult.fail_from_exc(
                    msg=f"required service '{key}' missing from ctx.services",
                    code="QC_RESEARCH_SERVICE_MISSING", exc=ValueError(key),
                )
        return CapabilityResult.ok(data=None, msg="quack-research initialized")

    def run(self, request, ctx: ToolContext) -> CapabilityResult:
        mail   = self.require_service("mail", ctx)     # Lane 2
        pandoc = self.require_service("pandoc", ctx)   # Lane 3
        llm    = self.require_service("llm", ctx)      # Lane 1
        # acquire -> reduce -> select/summarize -> build+validate DailyHudContent (pydantic)
        content = ...
        if content is None:
            return CapabilityResult.fail_from_exc(
                msg="content failed contract validation",
                code="QC_RESEARCH_VALIDATION", exc=ValueError("invalid"))
        return CapabilityResult.ok(data=content, msg="daily HUD content generated")
```
Do **not** write JSON in `run()` — return it as `data`; the runner writes it (once Blocker B fixed).

## §5 slot fill — minimal manual run — currently unrunnable; target + unblock

```python
from quack_runner.workflow import ToolRunner   # requires quack-runner packaged (Blocker A)
tool = QuackResearch()
manifest = ToolRunner(tool).run_on_file(
    input_path="_transient-files/run-spec.json",     # {date,label,audience_profile_ref}
    request_builder=lambda c: DailyHudRequest.model_validate_json(c),   # request model TBD
    output_dir="output",                             # PROJECT-RELATIVE (allow_absolute=False)
    services={"mail": mail_svc, "pandoc": pandoc_svc, "llm": llm_svc},
)
# -> writes output/run-spec.<run_id>.json  (once Blocker B fixed)
```

---

## Warts recorded (do NOT fix in Act 1 — §0.8)

1. **Runner unpackaged (Blocker A).** No `pyproject.toml` in `quack-runner/`. → flag Lane 5 / packaging.
2. **Runner ↔ FS contract break (Blocker B).** `tool_runner.py` reads `.success`/`.data`; live `FileInfoResult` is `.ok` + inline, no `.data`. Fatal on first FS call; error-manifest builder shares it. Strongly implies **quack-runner's own tests do not pass on this branch** (card-era tests also import the wrong root `quack_core.workflow.*`). → flag Lane 5 (FS migration) + runner owner.
3. **FS path jail:** `allow_absolute=False` — output paths must be project-relative (Act 2 §6).
4. **No request model** for QuackResearch — `DailyHudRequest` must be defined with the §3 content contract.
5. **Base branch carries no lane commits** — `feat/9 == c445ee0f`; Lane 5's work is present as fork-point files / lives in Lane 5's worktree, not as commits here.

---

## Verdict

**The tool-authoring half of Lane 4 is ready to lean on; the runner-invocation half is not.** Q1 and Q2 are verified against live bytes at `c445ee0f`: QuackResearch builds as `class QuackResearch(IntegrationEnabledMixin, LifecycleMixin, BaseQuackTool)` with a class-attr `name`, gets its three integrations from `ctx.services` (runner-injected, immutable), and returns `DailyHudContent` as `CapabilityResult.ok(data=...)`. But **Act 2 §5 — the first HUD from one manual run through `ToolRunner` — is BLOCKED today by two independent defects the cards concealed and only execution revealed:** (A) `quack-runner` has no packaging, so `ToolRunner` can't be imported by a normal install; and (B) even path-hacked in, `run_on_file` cannot complete a single call because it reads a stale FS result contract (`.data`/`.success`) that the live `FileInfoResult` (`.ok` + inline fields, no `.data`) does not satisfy — and `_build_error_manifest` carries the same fatal read. **Minimal unblock, in order:** (1) add a `pyproject.toml` to `quack-runner` declaring a `quack-core` dep; (2) update `tool_runner.py` and `_build_error_manifest` to the current FS contract (read `.exists`/`.ok` directly, drop `.data`), or route FS reads through the `_normalize_fs_result` shim `env_init.py` already uses; (3) keep tool output paths project-relative. Until (1)+(2) land, no tool — QuackResearch included — runs through the runner, and "the tests pass" cannot be treated as evidence the runner works. The hand-authored first-HUD path (§3 / Governance note) is unaffected and remains the right way to ship comic #1 while the runner is repaired.
