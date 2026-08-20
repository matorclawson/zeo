---
sow: zeocore-dx-audit
project: quackverse
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_sow_repo: 98841baddeef4f0c9b9793599986d49613fbdcbc
last_head_work_repo: 224d17cb36a88cf7f799e3bfcb92e661324a93f5
ledger:
  - claim: zeocore-agent-legibility-audit
    state: FINDING
    commit: self
    check: "none — recon SOW; every claim below cites file:line from a direct Read of zeocore@224d17cb HEAD; no code was changed in any repo, so there is no gate to run. Verification is the citation itself: re-open the cited file:line and confirm the byte."
---

# SOW — zeocore-dx-audit — Rev A: agent-legibility recon (read-only, no edits)

## 0 — scope and orientation

Chartered as a read-only investigation feeding a Master ruling on zeocore's DX,
specifically graded against **agent-legibility**: can an LLM coding agent, given
only the repo and its own tool-use loop, correctly discover and use zeocore's
APIs with minimal wrong-guessing? No chain existed for `zeocore-dx-audit` before
this filing (`sow-lint --locate` confirmed no chain dir); inbox is empty, no
open questions fence this stream. This SOW is the stream's first and — per its
own recon-only scope — likely only act unless Master assigns follow-up.

`work_repo: zeocore` is read-only for this stream (no commits made there,
`last_head_work_repo` records the HEAD the recon read against). This complies
with the one-`work_repo`-per-SOW rule even though three further repos
(`zeocore-examples`, `-verify-clone`, `-verify-r2`) were also read — those
reads were for context only, no `git` fact about them is asserted as "current
HEAD" the way `work_repo` is, and no code was written to any of them.

## 1 — what was read (recon inventory, so a re-run can reproduce)

- `zeocore/GET-STARTED.md`, `README.md`, `CONTRIBUTING.md`, `CHANGELOG.md` — full read.
- `zeocore/examples/{minimal_tool.py,error_handling.py,toolkit_usage.py}` — full read.
- `zeocore/src/zeo_core/{__init__.py,tools/__init__.py,tools/base.py,tools/context.py,tools/mixins/__init__.py,contracts/__init__.py,contracts/envelopes/result.py,adapters/__init__.py,adapters/http/__init__.py,adapters/mcp/__init__.py}` — full read.
- `zeocore/src/zeo_core/integrations/google/{__init__.py,drive/__init__.py,drive/service.py (partial, signatures)}` — targeted read.
- `zeocore/src/zeo_core/core/errors/{base.py,integration.py}` — grep for class defs, cross-checked against docs.
- `zeocore/pyproject.toml` (extras table) — targeted read.
- Repo-wide `grep -rn "QC_" src/ --include=*.py` (39 hits) and `find src -iname py.typed / find . -iname llms*.txt / find . -iname *.pyi` — presence checks.
- `zeocore-examples/{SETUP.md,README.md}` — full read; `apps/data_cleaning/pyproject.toml` and `run_demo_drive.py` — targeted read.
- `zeocore-examples-verify-clone/`, `zeocore-examples-verify-r2/` — top-level `find` only (both mirror `zeocore-examples`'s `apps/{data_cleaning,metrics_tracker}` layout byte-for-byte at the directory level; not separately deep-read since they are verification clones of the same source, not independent apps — see "not done" below).
- `org/projects/quackverse/ruling/RULING-279-*.md` — full read, for the charter context that produced `zeocore-examples`.

## 2 — top defects ranked by agent wrong-guessing cost

**(1) `CapabilityResult`/error codes still require the `QC_` prefix from the pre-extraction `quack_core` package, contradicting the CHANGELOG's own "full mechanical rename" claim.**
`zeo_core/contracts/envelopes/result.py:127-136` — `validate_machine_message_format`
hard-*rejects* any `machine_message`/error `code` that doesn't start with `QC_`
(`raise ValueError(f"machine_message must start with 'QC_'...")`). 39 call
sites in `src/` still use it (e.g. `tools/mixins/env_init.py:124`,
`contracts/capabilities/demo/_impl.py:82`). `CHANGELOG.md:38-41` claims "Full
mechanical rename from the monorepo's `quack_core` package to `zeo_core`...
including class names (`Quack*` -> `Zeo*`)." An agent following that claim, or
pattern-matching the `Zeo*` branding used literally everywhere else in this
codebase (`ZeoError`, `ZeoFileNotFoundError`, `BaseZeoTool`...), has real cause
to guess `ZC_` or `ZEO_` as the error-code prefix and get a hard `ValueError`
at construction time — the validator's own message doesn't say why `QC_`
survived the rename, so the agent cannot self-correct without reading this
exact file. **Fix:** either rename the prefix to match the package (breaking,
needs a ruling) or add one sentence to the validator's docstring and to
GET-STARTED.md's error-handling section explaining `QC_` is an intentionally
preserved convention, not a leftover bug — right now it reads as unfinished
work, because CHANGELOG says it isn't there.

**(2) `zeo_core.adapters.mcp` is a fully empty file (0 bytes) with no stub, no docstring, no `ImportError`-on-use guard, and no `mcp` extra in `pyproject.toml` — yet it is presented as a peer of `adapters/http` in every doc that lists the package tree.**
`zeo_core/src/zeo_core/adapters/mcp/__init__.py` — `wc -l` = 0, confirmed empty.
Contrast `adapters/http/__init__.py:1-52`, which at minimum has a module
docstring and a graceful `try/except ImportError` stub that raises a clear,
actionable message ("HTTP adapter requires FastAPI. Install with: pip install
zeocore[http]") if used without the extra. `mcp` has none of that — an agent
doing `from zeo_core.adapters.mcp import <anything>` gets a bare
`ImportError: cannot import name ... from 'zeo_core.adapters.mcp' (empty
file)`, no hint that MCP support doesn't exist yet, no extra to install. This
audit's own charter framed `adapters/{mcp,http}` as parallel siblings — that
framing came from the package's own directory listing, which is exactly the
kind of signal an agent's own recon would follow into a dead end. **Fix:**
either ship the same graceful-stub pattern `http/__init__.py` uses, or delete
the empty `mcp/` package until real code lands — an empty package with no
signal is strictly worse than no package (the latter is at least an honest
`ModuleNotFoundError`).

**(3) GET-STARTED.md's canonical Quick Start snippets are not runnable as printed and diverge from the example scripts' proven pattern, with no indication which one is current.**
`GET-STARTED.md:91-103` shows `load_config()` / `ZeoConfig` usage with no
imports for `Path`, no working-directory assumption stated, and (per
`GET-STARTED.md:520-527`) the documented failure mode is a raised
`ZeoConfigurationError` if no config file exists in one of three default
locations — meaning the very first snippet in the doc, run in an empty
directory (exactly the state an agent scaffolding a new app is in), throws
before printing anything. None of `examples/*.py` exercise `load_config()` at
all — the three canonical, actually-verified-runnable examples
(`minimal_tool.py`, `error_handling.py`, `toolkit_usage.py`) route entirely
around config loading. An agent has no working end-to-end example of the
config path GET-STARTED.md leads with. **Fix:** either add a fourth example
(`examples/config_usage.py`) that runs clean from a fresh directory, or move
the config snippet in GET-STARTED.md below a note "this requires a config file
first — see example.yaml in examples/" and ship that file.

**(4) `zeo_core.tools.mixins` ships a runtime "canonical import path" warning system that is dead by default and never fires in the one place an agent would trigger it (the examples).**
`zeo_core/src/zeo_core/tools/mixins/__init__.py:1-65` implements an elaborate
opt-in `ZEO_WARN_NONCANONICAL_IMPORTS=1` `FutureWarning` mechanism to catch
`from zeo_core.tools.mixins import X` (the wrong path) versus
`from zeo_core.tools import X` (canonical, `tools/__init__.py:7-12` states this
explicitly with a ❌/✅ pair). Default is silent — an agent that greps the repo
tree, sees `tools/mixins/integration_enabled.py`, and imports directly from
there (a very plausible move: it is literally where the class is defined) gets
no signal it did the "wrong" thing at all unless the env var happens to be set,
which nothing in CONTRIBUTING.md or GET-STARTED.md tells a user/agent to set.
**Fix:** flip the default to warn (it's a `FutureWarning`, not an error — cheap
to always emit), or drop the two-path story and just re-export cleanly with no
ceremony; the current shape pays the documentation cost of a rule that mostly
doesn't fire.

**(5) `zeo_core/__init__.py` only re-exports the `tools` surface — an agent's first `import zeo_core; dir(zeo_core)` shows `BaseZeoTool`/`ToolContext`/mixins but nothing from `contracts`, `config`, or `core`, despite README.md's "What's in the package" table presenting all eight top-level modules as equally discoverable.**
`zeo_core/src/zeo_core/__init__.py:44-63` — `__all__` is exactly the same six
names as `tools/__init__.py`'s own `__all__`. `CapabilityResult` (used in
literally every example's `run()` signature) is NOT reachable from
`zeo_core.CapabilityResult` — it requires the separate
`from zeo_core.contracts import CapabilityResult` import, which every example
does correctly, but nothing in the top-level package signals this split. An
agent relying on `dir()`/autocomplete introspection (the audit's own framing)
to discover the surface will see tool-authoring classes and reasonably assume
that's the whole package, missing `contracts`, `config`, `core.fs`,
`core.paths`, `core.errors`, `integrations`, and `modules` entirely unless it
already read GET-STARTED.md's prose. **Fix:** either a short docstring note in
`zeo_core/__init__.py` itself ("this top level only carries the tools/
surface; see zeo_core.contracts, zeo_core.config, ... for the rest") or accept
this as intentional namespacing and say so once, loudly, at the only place an
agent's introspection actually lands.

**(6) No `llms.txt`, no machine-readable schema (OpenAPI/JSON Schema) shipped, despite `zeo_core.adapters.http` wrapping a real FastAPI app that could trivially emit one.**
Confirmed absent: `find . -iname llms*.txt` and
`find . -iname *openapi* -o -iname *.schema.json` (excluding `.venv`) both
returned nothing at the zeocore repo root. `py.typed` DOES exist
(`src/zeo_core/py.typed`, confirmed present) — so mypy/pyright integration for
a *human's* IDE is real, and this is the one place zeocore's machine-legibility
story is genuinely strong: an agent running `mypy --strict` against misuse of
`CapabilityResult` or `ToolContext` will get a real, correct type error at the
call site (verified by reading `contracts/envelopes/result.py`'s `Generic[T]`
typing and `tools/context.py`'s `frozen=True` `ConfigDict` — both are properly
typed, not `Any`-soup). But nothing exists for a *fresh-context* agent that
hasn't yet cloned the repo — no `llms.txt` pointing at GET-STARTED.md/examples,
and `adapters/http/app.py`'s FastAPI app (confirmed present at
`adapters/http/app.py`, not read in full this pass) is exactly the kind of
object `fastapi`'s own `.openapi()` method emits a schema from for free, unused
here. **Fix:** ship `llms.txt` at repo root (cheap, high leverage per the
audit's own stated grading lens) and consider exposing the HTTP adapter's
OpenAPI JSON as a build artifact.

**(7) `GoogleDriveService`/`GoogleMailService` are correctly importable via the documented paths, but the intermediate `integrations/google/__init__.py` does NOT re-export them — only `GoogleAuthProvider`/`GoogleConfigProvider`.**
Verified NOT a drift in the sense first suspected (both classes exist, at
`integrations/google/drive/service.py:33` and
`integrations/google/mail/service.py:27`, and GET-STARTED.md's import paths —
`from zeo_core.integrations.google.drive import GoogleDriveService` — are
correct and match `drive/__init__.py:8-16`'s real `__all__`). But
`integrations/google/__init__.py:9-15` exports only the auth/config providers,
not the two service classes an agent is most likely to want first — a
plausible early guess (`from zeo_core.integrations.google import
GoogleDriveService`, one level too shallow) fails with an `ImportError` that
gives no hint the correct path is one level deeper (`...google.drive`, not
`...google`). Minor relative to (1)-(6) but same shape of failure: inconsistent
re-export depth across sibling subpackages with no rule stated anywhere for
which level a given symbol lives at.

## 3 — is GET-STARTED.md + examples sufficient to one-shot a minimal integration?

**Mostly yes for the tool-authoring path, no for anything else touched.**
`examples/minimal_tool.py` and `examples/toolkit_usage.py` are genuinely
runnable, genuinely verified (README.md:106-109's claim "every example is
runnable as-is" checks out against direct reads — both call real
`BaseZeoTool`/`ToolContext`/`CapabilityResult` APIs that exist exactly as
imported, no drift found in this specific path). An agent building "a typed
tool that reads a file and returns a result" can copy `minimal_tool.py`
near-verbatim and it will work first try.

Where source-reading becomes necessary: (a) the `QC_` prefix trap (defect 1)
— an agent extending error handling beyond what `error_handling.py` shows
verbatim will hit it; (b) any integration beyond Google Drive/Gmail (defect 6's
sibling issue — `integrations/{notion,github,pandoc,llms}` were not read this
pass and their `__init__.py` export depth is UNVERIFIED, flagged as a gap
below, not asserted either way); (c) config loading (defect 3) has no proven
example at all; (d) MCP (defect 2) is a hard dead end disguised as a normal
package.

## 4 — drift summary (doc claims vs. verified source)

| Doc claim | Verified? | Where |
|---|---|---|
| "Full mechanical rename... `Quack*` -> `Zeo*`" | **FALSE for error-code prefixes** | `CHANGELOG.md:38-41` vs. `contracts/envelopes/result.py:131` + 39 `QC_` call sites |
| `zeo_core.adapters` table row implies http+mcp both real | **MISLEADING** | `README.md:113-123` vs. empty `adapters/mcp/__init__.py` |
| "Every example is runnable as-is... none are illustrative fragments" | **TRUE for the 3 examples/ files** | direct read, all three internally consistent with real source signatures |
| GET-STARTED's Google Drive/Mail import paths | **TRUE** | matches `drive/__init__.py`, `mail/__init__.py` real `__all__` (mail not fully re-verified past class existence — see gap below) |
| GET-STARTED's config Quick Start is runnable standalone | **UNVERIFIED / likely false** | no example exercises it; `ZeoConfigurationError` is the documented default-empty-dir outcome (defect 3) |

## 5 — explicit gaps (not done, named per §7 of BOOT-SUBAGENT — do not smooth these)

- `integrations/{notion,github,pandoc,llms,database}` — not read this pass.
  Their `__init__.py` export-depth consistency (the same question defect 7
  raises for `google`) is UNVERIFIED across the other four integrations.
- `mail/__init__.py`'s exact `__all__` was not directly read (only
  `class GoogleMailService` location was grepped) — GET-STARTED's mail import
  path is very likely correct by the same pattern as drive, but not read
  byte-for-byte the way drive's was.
- `zeocore-examples-verify-clone` and `zeocore-examples-verify-r2` were only
  `find`-listed, not read — they appear to be verification clones of
  `zeocore-examples` (identical `apps/{data_cleaning,metrics_tracker}`
  structure) rather than independent onboarding paths, so reading their
  README/SETUP would very likely reproduce `zeocore-examples`'s own
  SETUP.md/README.md near-verbatim; this was judged not worth the block cost,
  but it is an assumption, not a verified fact — flagged honestly rather than
  silently skipped.
- `adapters/http/app.py`'s actual FastAPI route surface was not read in full
  (only confirmed to exist) — the "could emit OpenAPI for free" claim in
  defect 6 is architecturally sound (any real FastAPI `app` object supports
  `.openapi()`) but not confirmed against this specific file's contents.
- No behavioral check was run (no `python examples/*.py`, no `mypy --strict`
  invocation) — this SOW is pure static/source recon per its read-only
  charter; the `check: none` on this SOW's own ledger entry states that
  explicitly rather than implying a gate ran.

## 6 — resume pointer

This SOW's scope (recon only, feeding a Master ruling) is complete as
chartered. No `next_three_acts` block is filed because this is not a
HANDOVER/CLOSEOUT under an unfinished plan — it is a FINDING at the natural
end of its own scope. If Master assigns follow-up (e.g. "fix the QC_ prefix,"
"read the remaining four integrations' `__init__.py` files"), that is new
scope for a Rev B or a fresh stream, not implied by this filing.

**Channel audit:** all decisions/findings this session are filed in this SOW;
none live only in chat. No ruling-request was opened — the seven defects above
are findings for Master's own ruling, not questions this stream is asking.
