---
name: ffgraph ambitious rewrite
overview: "Greenfield FFmpeg library (working name `ffgraph`) combining ffmpeg-python’s filter DAG with pyffmpeg’s zero-install DX: Pydantic IR, Typer CLI, optional LGPL binaries, and a full agentic surface (MCP + Cursor skill + Claude Code plugin)."
todos:
  - id: scaffold
    content: "Greenfield src/ffgraph package: uv, pyproject, ruff, ty, CI, Apache-2.0, working name ffgraph"
    status: completed
  - id: ir-compiler-run
    content: Pydantic Graph IR, argv compiler (incl. auto-split), async runner with cancel/progress, typed probe + convenience fields, port compile tests
    status: completed
  - id: fluent-catalog-recipes
    content: Fluent builder, convert() one-liner, live catalog, recipes (incl. album art), session workdir / mkdir / overwrite policy
    status: completed
  - id: binary-provider
    content: Binary discovery (env, PATH, optional extra) + get_ffmpeg_bin/get_ffprobe_bin; LGPL download or platform extras, never GPL-in-Apache wheel
    status: completed
  - id: typer-cli
    content: "Typer CLI: probe, compile, run, recipe, catalog, JSON I/O"
    status: completed
  - id: agentic-surface
    content: MCP extra + Cursor skill + Claude Code plugin (skills, .mcp.json, media subagent)
    status: completed
  - id: docs-pypi
    content: Docs, examples rewrite, confirm PyPI name, uv publish
    status: completed
isProject: false
---

# ffgraph: ambitious FFmpeg library rewrite

**Working name:** `ffgraph` (import `ffgraph`, CLI `ffgraph`, PyPI `ffgraph`). Confirm at implementation; `ffmpeg-python` is already taken by upstream. Alternative if the name is gone: `ffmpegx`.

This is **not a fork cleanup**. Keep the current `[ffmpeg/](ffmpeg/)` tree as a read-only reference while we replace the product with a new `src/ffgraph/` package, then delete legacy Py2-era code, stale CI, and upstream-facing docs.

Inspiration:

- [kkroening/ffmpeg-python](https://github.com/kkroening/ffmpeg-python) — fluent filter DAGs compiled to `ffmpeg`
- [deuteronomy-works/pyffmpeg](https://github.com/deuteronomy-works/pyffmpeg) — “it just works” DX (bundled binary, `convert()`, probe convenience, `get_ffmpeg_bin()`)

We take pyffmpeg’s *product* lessons and none of its implementation (string argv, fake ffprobe, GPL-in-Apache wheels).

## Product thesis

Three consumers, **one core**:

```mermaid
flowchart LR
  subgraph consumers [Consumers]
    PyAPI[Python API]
    CLI[Typer CLI]
    MCP[MCP server]
  end
  subgraph core [ffgraph core]
    IR[Pydantic Graph IR]
    Compile[Arg compiler]
    Run[Async runner]
    Probe[ffprobe models]
    Catalog[Live ffmpeg catalog]
  end
  PyAPI --> IR
  CLI --> IR
  MCP --> IR
  IR --> Compile --> Run
  Probe --> IR
  Catalog --> IR
```



- **Classic Python:** fluent + declarative graphs, `asyncio` first, sync wrappers.
- **CLI:** same operations as the library, JSON in/out for agents and scripts.
- **Agents (Cursor / Claude Code):** MCP tools + skills + a Claude Code plugin (and a Cursor skill) so an agent can *load this capability*, not just copy FFmpeg flags.

Honest performance story: we will not beat `ffmpeg` itself. We will beat `ffmpeg-python` on **compile correctness**, **process control**, **concurrency**, **probe typing**, and **agent round-trips**. We will beat `pyffmpeg` on **graphs**, **real ffprobe JSON**, **progress**, **licensing**, and **quoting/safety**.

## Lessons from pyffmpeg (steal the DX, not the guts)

[pyffmpeg](https://github.com/deuteronomy-works/pyffmpeg) is a thin `Popen` wrapper whose downloads come from shipping an OS-specific `ffmpeg` (lzma+base64 Python modules extracted to `~/.pyffmpeg/bin`). That is why people use it. The library otherwise concatenates CLI strings, simulates ffprobe by running `ffmpeg -i … -f null` and regexing logs, and reports progress by polling the output file with another probe in a daemon thread.

**Adopt (done properly):**

- **Zero-install path for agents and apps.** Discovery order: `FFMPEG_BINARY` / `FFPROBE_BINARY` → PATH → optional provider (see Binary provider). Expose `get_ffmpeg_bin()` **and** `get_ffprobe_bin()` (pyffmpeg has no ffprobe binary; it fakes probe with ffmpeg).
- **`convert(src, dst)` one-liner** that returns the output path. Implemented as a recipe over Graph IR, not a second subprocess path. CLI: `ffgraph convert in.mp4 out.mp3`.
- **Session workdir** for relative outputs; **`create_folders=True`** by default; typed **overwrite policy** (`always` / `never` — never interactive prompt, which breaks agents).
- **Convenience probe fields** on `ProbeResult`: `duration_seconds: float`, `fps`, `width`, `height`, `video_codec`, `audio_codec`, `has_video`, `has_audio`, `bitrate_bps`. Parse from **real ffprobe JSON**, not log scraping. pyffmpeg’s `duration` as `00:04:32:32` is the anti-pattern.
- **`loglevel`** on the runner (`quiet`…`trace`), default `error` (pyffmpeg defaults `fatal` and hides useful failures).
- **Graceful cancel:** send `q` on stdin / kill process group; `asyncio` cancellation maps to this. pyffmpeg’s `quit()` is the right *API*; we implement it without `shell=True`.
- **Interoperability:** other tools (imageio, MCP, QuackVideo) can ask for the resolved binary path.
- **Attached pictures / album art** as a first-class recipe (`extract_cover`).
- **HTTP/HTTPS inputs** as explicit `Input` with ffmpeg protocols allowed — pyffmpeg repeatedly broke “online files” via slash-fixing.

**Reject (and document why we are better):**

- Embedding **GPL** BtbN builds inside an **Apache-2.0** wheel (pyffmpeg’s `download_binaries.py` pulls `ffmpeg-master-latest-*-gpl.zip`). If we bundle, use **LGPL/essentials** static builds and spell the FFmpeg license in README.
- Encoding binaries as Python source (`contents = b64…`). Use platform wheels or a checksummed first-run download into `XDG_CACHE_HOME` / `~/.cache/ffgraph`.
- `shell=True` on Windows, `shlex` on a single string, success = `"Output #0" in stderr`. Always argv lists; success = returncode.
- Fake ffprobe via ffmpeg + regex (`pseudo_ffprobe.py`). Slow, lossy, and the reason `duration` bugs pile up.
- Progress by re-probing the growing output file. Use `-progress pipe:1`.
- Import-time file logging to `~/.<pkg>/pyffmpeg.log`. Logging is opt-in; MCP logs only to stderr.
- `none-any` wheels that then fail on import (CentOS/manylinux history). If binaries ship, they get **correct platform tags**.

```mermaid
flowchart TB
  subgraph pyffmpeg_bad [pyffmpeg today]
    Convert1[convert string argv]
    FakeProbe[ffmpeg minus f null plus regex]
    Poll[thread re-probe output]
  end
  subgraph ffgraph_good [ffgraph]
    Convert2[convert recipe to Graph IR]
    RealProbe[ffprobe JSON to Pydantic]
    Progress[progress pipe]
    Bins[env PATH optional LGPL provider]
  end
  Convert2 --> IR[Graph IR]
  IR --> Argv[argv list]
  RealProbe --> IR
  Bins --> Argv
  Argv --> AsyncRun[asyncio subprocess]
  Progress --> AsyncRun
```

## Tooling (Astral)

Replace the half-migrated hatch/mypy/`future` stack in `[pyproject.toml](pyproject.toml)`:

- **uv** for env, lockfile (`uv.lock`), scripts, publish
- **ruff** format + lint (keep pyupgrade/bugbear/pylint-ish set; switch quotes to double unless you strongly prefer the current single-quote ruff config)
- **ty** (Astral type checker) as primary; drop unused mypy+pydantic plugin unless ty cannot cover Pydantic models
- **hatchling** + `src/` layout
- **pytest** + pytest-asyncio; coverage on `ffgraph` (fail-under starts realistic, then 90%)
- Python `**>=3.12**` on PyPI, local/CI **3.13** (broader install base than current 3.13-only pin)
- Runtime deps: `pydantic>=2`, `typer`
- Optional extras: `mcp` (official `mcp` SDK / FastMCP), `bin` (binary provider), `dev`, later `av` (PyAV) for numpy frame I/O — **not** in core v1
- Entry points: `ffgraph` (CLI), `ffgraph-mcp` (stdio MCP)

License stays **Apache-2.0** for *our* code. New copyright Ducktyper; README credits ffmpeg-python (DAG idea) and pyffmpeg (zero-install DX). FFmpeg binaries, if provided, are a **separate license surface** (LGPL preferred) documented in `NOTICE` / README.

## Core architecture

### 1. Graph IR (Pydantic) — the agent lingua franca

Immutable, JSON-serializable models, not hash-soup `DagNode` classes:

- `Input`, `Filter`, `Output`, `GlobalArgs`, `Graph`
- Stream selectors (`0:v`, `0:a`, labeled pads)
- Explicit multi-output pads; **auto-insert `split`/`asplit`** (fixes the upstream TODO in `[ffmpeg/_run.py](ffmpeg/_run.py)`)
- Round-trip: `Graph.model_dump_json()` / `Graph.model_validate_json()` — MCP, CLI, and Python all speak this

Fluent API is a thin builder that *emits* this IR. Also ship the pyffmpeg-shaped 80% API on the same IR:

```python
from ffgraph import input, convert, ProbeResult, probe

# one-liner (pyffmpeg convert, but returns a typed result)
result = convert("in.mp4", "out.mp3", overwrite="always")

# graph
out = (
    input("in.mp4")
    .video.trim(start=1, end=5)
    .filter("scale", w=1280, h=720)
    .output("out.mp4", video_codec="libx264")
    .overwrite()
)
graph = out.build()
await graph.run()

info: ProbeResult = probe("in.mp4")
info.duration_seconds  # float, not a display string
```

No `from __future__ import unicode_literals`, no `future`/`past.builtins`.

### 2. Compiler + runner

- Compile IR → argv (`compile()` / `get_args()`), then `asyncio.create_subprocess_exec` with **argv lists only** (no `shell=True`)
- Sync `run()` = thin wrapper around the async path
- **Binary discovery** (see below)
- Session `cwd` / `save_dir`, `mkdir` parents, overwrite policy
- Timeouts, env, stdin/stdout pipes, **cancel** (stdin `q` then kill process group)
- Parse `-progress pipe:1` into a typed `Progress` event stream (`on_progress` callback + async iterator)
- Typed `FFmpegError` with argv, return code, stderr tail — success is returncode 0, never `"Output #0" in stderr`
- Large graphs: emit `-filter_complex_script` via temp file when the filter string is huge (avoids argv limits)
- `loglevel` on every run

### Binary provider (pyffmpeg’s real moat, without their license/packaging mess)

Core stays a **pure-Python** wheel (`py3-none-any`) so `pip install ffgraph` is small.

Resolution: env vars → PATH → optional provider.

Optional `[bin]` extra (v1.1 is fine if v1 needs to ship PATH-only): checksummed **LGPL** static ffmpeg+ffprobe fetched once into cache (`XDG_CACHE_HOME/ffgraph` or `%LOCALAPPDATA%\ffgraph`), or separate platform wheels `ffgraph-bin-*` with correct PEP 427 tags. Never GPL-latest-master zips inside the Apache package. CLI: `ffgraph doctor` prints resolved binaries, versions, and license of the provider.

MCP tools `doctor` / `which_ffmpeg` so agents can fail fast with “install ffmpeg or `uv add ffgraph[bin]`” instead of a cryptic `FileNotFoundError`.

### 3. Probe

Real **ffprobe `-print_format json`**. Pydantic `ProbeResult` (`Format`, `Stream`, disposition, tags) plus **ergonomic properties** (`duration_seconds`, `fps`, `width`, `height`, codecs, `has_audio` / `has_video`). Extra flags remain escape hatches. Optional cache keyed by path+mtime for agent loops. No log-regex “pseudo ffprobe.”

### 4. Live catalog (agent-critical)

At first use, parse `ffmpeg -filters`, `ffmpeg -codecs`, `ffmpeg -h filter=<name>` into cached models. Agents **must not invent** filter names; `catalog.filters` / MCP `list_filters` is the source of truth for the *installed* binary. First-class fluent helpers only for the high-frequency set (trim, overlay, scale, concat, split, hflip, drawtext, …) plus generic `.filter(name, **kwargs)` validated against the catalog.

### 5. Recipes (ambition without 400 wrappers)

Named, documented jobs agents actually want: `convert` (extension-driven), `thumbnail`, `transcode_h264`, `extract_audio`, `extract_cover`, `concat_demuxer`, `scale`, `burn_subtitles`, `clip` (start/end). Each recipe returns a `Graph` (not a hidden subprocess). Same recipes on CLI and MCP.

## CLI (Typer)

Ship as `ffgraph`:

- `ffgraph convert IN OUT` (one-liner)
- `ffgraph probe FILE [--json]`
- `ffgraph compile [graph.json|-]` → argv / full command
- `ffgraph run [graph.json|-]` (progress on stderr, JSON result on stdout when `--json`)
- `ffgraph recipe <name> ...`
- `ffgraph catalog filters|codecs`
- `ffgraph doctor` / `ffgraph version` (library + resolved ffmpeg/ffprobe paths and versions)

JSON I/O is mandatory so coding agents can pipe without scraping help text.

## Agentic surface (full)

Shared skill content describing: probe first, compile before run, use catalog, prefer recipes, never guess flags, Graph JSON schema.

**MCP (stdio, extra `[mcp]`):** FastMCP over the same functions as the CLI. Tools stay flat (avoid heavy Pydantic discriminators — Cursor has historically choked on those). Suggested tools:

- `probe`, `convert`, `compile_graph`, `run_graph`, `list_filters`, `filter_help`, `list_recipes`, `run_recipe`, `doctor`
- Resources: `ffgraph://schema/graph`, `ffgraph://recipes/{name}`
- Log **only to stderr** (stdio is the MCP wire)

**Cursor:**

- Project skill: `[.cursor/skills/ffgraph/SKILL.md](.cursor/skills/ffgraph/SKILL.md)` (+ short `reference.md` for Graph JSON)
- Example MCP config (`uv run ffgraph-mcp` / `uvx --from ffgraph[mcp] ffgraph-mcp`)
- Optional `[AGENTS.md](AGENTS.md)` pointer so repo agents load the skill
- Claude-style **subagent markdown** only if we also ship a Cursor custom agent later; v1 skill + MCP is the load path

**Claude Code plugin** (layout that Claude actually loads):

```
plugin/ffgraph/
  .claude-plugin/plugin.json
  .mcp.json          # stdio: uvx/ffgraph-mcp
  skills/ffgraph/SKILL.md
  agents/ffmpeg-media.md   # subagent: probe/compile/run discipline
```

Dual-manifest later if we also want Agent Plugins 1.0 (`plugin.json` + `mcp.json` at root). v1 targets Claude Code’s `.claude-plugin/` + `.mcp.json`.

## What we will not do in v1

- Drop-in `import ffmpeg` or `from pyffmpeg import FFmpeg` compatibility
- GPL FFmpeg inside the Apache wheel; encoding binaries as `.py` modules
- Making PyAV the default engine
- Wrapping every FFmpeg filter as a Python method
- Interactive overwrite prompts
- Sphinx HTML checked into git (use MkDocs or md in-repo; publish docs on release)

## Repo shape after rewrite

```
src/ffgraph/           # library
tests/                 # no ffmpeg required for compiler unit tests; mark integration
plugin/ffgraph/        # Claude Code plugin
.cursor/skills/ffgraph/
examples/              # rewritten against new API
pyproject.toml
uv.lock
```

Unit-test the compiler with frozen argv snapshots (the existing `[ffmpeg/tests/test_ffmpeg.py](ffmpeg/tests/test_ffmpeg.py)` cases are the gold set to port). Integration tests that call real `ffmpeg` are opt-in / CI-with-ffmpeg.

## Delivery phases

Work in this order so each phase is shippable:

1. **Scaffold** — new package name, uv, src layout, CI (uv + ruff + ty + pytest, ffmpeg in CI image)
2. **IR + compiler + real ffprobe + async run** — port test_ffmpeg compile cases; progress + cancel
3. **Fluent API + `convert()` + catalog + recipes + session/overwrite**
4. **Typer CLI** including `convert` and `doctor`
5. **MCP + Cursor skill + Claude Code plugin**
6. **Binary extra** — LGPL provider or platform wheels; `get_*_bin()`; never GPL-in-sdist
7. **Docs + PyPI** (`uv publish`) once name is confirmed free

QuackVideo can keep its own thin runner until phase 2–3; then depend on `ffgraph` as the shared kernel.