---
name: QuackImage rebuild
overview: "Standalone Python app (uv + pyproject + Typer + Pydantic + zeocore tools) that generates branded stills: Kandinsky for AIPE, fractal/glass textures for Rasa, pack renderer for any pipeline. Independent of Ducktyper."
todos:
  - id: hygiene
    content: Real pyproject.toml + uv.lock (Astral uv), Python 3.13, zeocore + Typer + Pydantic; strip OAuth secrets; make setup/verify
    status: completed
  - id: zeocore-tools
    content: Implement capabilities as BaseZeoTool (Pydantic request/result, ToolContext, CapabilityResult + artifact manifests); Typer CLI is a thin runner only
    status: completed
  - id: kandinsky
    content: Port Kandinsky+attractors+palettes into seed-stable render_background; golden tests
    status: completed
  - id: rasa-textures
    content: Procedural fractal fields + refracted-glass layer (not flat gradients) driven by Rasa tokens
    status: completed
  - id: brand-kits
    content: YAML brand kits (aipe, rasa, profrod, zeo) with palettes, fonts, logo anchors, background policy
    status: completed
  - id: stills
    content: Compose stills (background + logo + text + formats + QA); Typer commands bg/still/pack
    status: completed
  - id: pack-renderer
    content: ContentPack JSON adapter emitting a surface bundle + zeocore-shaped manifest.json
    status: completed
  - id: capture
    content: Optional Playwright extra for URL and code screenshots framed by the brand kit
    status: completed
isProject: false
---

# Rebuild QuackImage as a standalone Python visual engine

## Stance

This is a **Python application**, not a Ducktyper/Remotion package. It powers other pipelines (quackresearch packs, tutorials, newsletters, Rasa DevRel, ProfRod, ZEO) via CLI and structured results. No import from `@sa/image`, no Ducktyper runtime. Consumers get files + a manifest.

## Dogfood [zeocore](https://pypi.org/project/zeocore/) — yes

ZeoCore is the typed capability kernel (`BaseZeoTool`, `ToolContext`, `CapabilityResult`, artifact/manifest models, YAML config, fs/errors). It is explicitly **not** a CLI. QuackResearch already dogfoods it that way: tools are Zeo tools; Typer is the human runner.

Use **core zeocore only** (`zeocore>=0.1.0`), not `zeocore[gmail,google,llms]`. This app does not ingest mail or call LLMs. Optional later: `zeocore[http]` if a pipeline wants REST.

Pattern (same as quackresearch):

- Each capability is a `BaseZeoTool` with a Pydantic request and `CapabilityResult[...]`.
- `ToolContext` carries `run_id`, logger, work/output dirs, filesystem.
- Emit artifacts through zeocore contracts so other runners can orchestrate without scraping stdout.
- Typer maps flags → request models, prints Rich/JSON, exits on `result.status`.

Do **not** put render math inside zeocore. Do **not** invent a second result type.

## Stack (modern Python)

- Python **3.13**, `requires-python = ">=3.13"`.
- **Astral uv**: `pyproject.toml` + `uv.lock`; hatchling wheel; `[project.scripts] quackimage = "quackimage.cli:app"`.
- **Pydantic v2** for brand kits, formats, requests, manifests — everywhere.
- **Typer** CLI (`typer>=0.27`, `rich_markup_mode="rich"`) + `typer.testing.CliRunner` tests. No Fire.
- `from __future__ import annotations`, builtin `list`/`dict`/`Path`, Ruff (`UP`, `I`) + mypy strict.
- Image stack: Pillow + numpy (+ scipy if attractors need it). cairosvg only if SVG logos require it. Playwright as optional extra. No Selenium.

Makefile stays a thin wrapper (`make setup`, `make verify` → `uv run ruff/mypy/pytest`).

## Product

One brief or pack → branded stills. Kandinsky remains the AIPE signature. **Rasa is not a recolored gradient** — see textures below.

```mermaid
flowchart LR
  Pack[Pack JSON or brief] --> Typer[Typer CLI]
  Typer --> Tools[Zeo tools]
  Brand[Brand kit YAML] --> Tools
  Tools --> Engine[Kandinsky plus textures]
  Tools --> Layout[Surface layouts]
  Engine --> Artifacts[Images]
  Layout --> Artifacts
  Artifacts --> Manifest[zeocore manifest]
```

**In scope:** Kandinsky, Rasa fractal+glass textures, multi-brand kits, layouts, pack renderer, QA, optional Playwright.

**Out of scope:** LLM copy, posting, Remotion, Ducktyper monorepo coupling.

## Rasa: fractals and glass (not flat fills)

Brand doc: gradients under **refracted / textured glass**; purple presence without flooding; logo never on busy fields.

Procedural (seed-stable), not “pick a PNG from `backgrounds/`” as the only path. Asset PNGs are an optional overlay, not the engine.

1. **Fractal field** — Julia/Mandelbrot or IFS in numpy, colored with Rasa tokens (purple, navy, orange, aqua, lilac). Organic, not a two-stop linear gradient. Chaotic attractors from the Kandinsky salvage can drive curves *under* this field.
2. **Glass layer** — displacement / normal-map warp, frosting (directional blur), specular streaks, light chromatic fringe. Reads as “seen through glass,” not a CSS `linear-gradient`.
3. **Composition rules** — glass over fractal; logo on a quiet panel (navy or light grey bar / plaque) with documented clear-space; orange/aqua as highlights only if purple is already present.

Brand kit field: `background.policy: fractal-glass | kandinsky | kandinsky-glass | flat`. Rasa default = `fractal-glass`. AIPE default = `kandinsky`.

Golden tests: one seed per policy, pixel/hash fixtures.

## Brand kits

YAML + optional local asset dir (logos gitignored or path in user config):

- **aipe** — peach/coral palettes, Mochiy + Noto, Kandinsky.
- **rasa** — `#5a17ee` / `#080327` / `#FFD594` / `#71EFF3`, IBM Plex until Söhne is local, `fractal-glass`, clear-space.
- **profrod** — chalk/classroom tokens (copied as YAML here; no Ducktyper import).
- **zeo** — Zero Employee tokens, same rule.

## Architecture

Replace the broken tree. Keep palettes, attractor constants, format *names*.

- `quackimage/tools/` — `RenderBackgroundTool`, `RenderStillTool`, `RenderPackTool`, `CaptureTool` (`BaseZeoTool`).
- `quackimage/cli.py` — Typer app; constructs context; does not contain algorithms.
- `quackimage/brands/` — Pydantic kit loader.
- `quackimage/formats/` — 2026 sizes + safe areas (vertical X → `x-story`, not `twitter-post`).
- `quackimage/engine/kandinsky/` — salvage from current Kandinsky/attractors.
- `quackimage/engine/textures/` — fractal field + glass refraction.
- `quackimage/engine/compose/` — stack background + overlays + text; five fit strategies.
- `quackimage/layouts/` — per-surface templates.
- `quackimage/qa/` — contrast, clear-space, overflow.

```bash
uv run quackimage bg --brand=rasa --format=linkedin-post --seed=42 out.webp
uv run quackimage still --brand=aipe --format=youtube-thumbnail --title "..."
uv run quackimage pack pack.json --brand=rasa --out dist/pack_123
```

## Phases

**0 — Hygiene + skeleton.** Real `pyproject.toml` / `uv.lock`, `zeocore`, Typer, Pydantic. Delete `client_secret.json` + `credentials.json`, gitignore them, rotate quackdistro OAuth. Stop `pyproject.image.toml`. `make verify` imports.

**1 — Zeo tools + Kandinsky.** `RenderBackgroundTool` for AIPE Kandinsky. CLI `bg`. Golden tests.

**2 — Rasa textures.** Fractal + glass; `background.policy`; Rasa kit; golden tests that fail if output is a flat gradient.

**3 — Stills + kits.** Logo/text/QA; `still`.

**4 — Pack renderer.** quackresearch `ContentPack` JSON in; zeocore-shaped `manifest.json` + surfaces out.

**5 — Capture extra.** Playwright optional; URL and code shots in brand frame.

## Risks

- zeocore 0.1.0 is new; pin `>=0.1.0,<0.2` or exact; keep render code free of private zeocore APIs.
- Glass/fractal cost: numpy vectorized; cap resolution then scale; no per-pixel Python loops.
- Söhne: IBM Plex fallback until licensed files are on disk.
- Do not hand-author org governance YAML.
