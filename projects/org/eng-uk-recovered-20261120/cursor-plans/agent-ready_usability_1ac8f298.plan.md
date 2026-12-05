---
name: Agent-ready usability
overview: "Make QuackImage a product-only, friend-shareable local tool: dummy-proof macOS bootstrap, Make-first docs, brief/image linters agents can loop on, and matching Claude Code + Cursor load paths so an agent can open the repo and produce images without the org corpus."
todos:
  - id: strip-zeo
    content: Replace CLAUDE.md with product entry; delete ZEO agents; slim .claude/settings for standalone use
    status: completed
  - id: dual-load
    content: Add AGENTS.md, Cursor rules, Claude agent role, and shared skills (setup, brief, render-and-qa)
    status: completed
  - id: bootstrap
    content: Add macOS bootstrap script and friendlier doctor next-actions
    status: completed
  - id: linters
    content: Expand validate into brief findings/notes; add make qa / quackimage qa with tests
    status: completed
  - id: docs
    content: Rewrite README for dummies; add getting-started, troubleshooting, brief-reference
    status: completed
isProject: false
---

# Agent-ready QuackImage for non-technical friends

## Problem

This repo is already a working image engine (`make demo` / `make render`), but an agent opening it today is pointed at **ZEO governance that is not in this checkout**: [CLAUDE.md](CLAUDE.md) `@import`s missing `claude-md/CLAUDE.md`, and [.claude/agents/zeo-*.md](.claude/agents/zeo-stream.md) require `zeo orient` and org `roles/`. There is no `AGENTS.md`, no `.cursor/`, and no product skills. Friends at Rasa cannot “load the agent and figure it out.”

You chose **product-only** (remove ZEO seats from this repo) and a **macOS bootstrap script**.

## Target experience

A non-technical person clones the repo, runs one script (or pastes a short prompt into Claude Code / Cursor), and gets images.

```mermaid
flowchart TD
  openRepo[Open repo in Claude Code or Cursor]
  bootstrap[scripts/bootstrap-macos.sh]
  doctor[make doctor]
  brief[Write or edit brief.yaml]
  lint[make validate]
  render[make render]
  qa[make qa]
  out[output/ images plus manifest.json]
  openRepo --> bootstrap
  bootstrap --> doctor
  doctor --> brief
  brief --> lint
  lint -->|findings| brief
  lint -->|clean| render
  render --> qa
  qa -->|notes| brief
  qa -->|ok| out
```

Natural-language request (“LinkedIn + OG for the agent launch”) maps to: pick brand `rasa`, write `brief.yaml`, validate, render, report output paths.

## 1. Strip ZEO from this product repo

Remove friend-facing governance coupling:

- Replace [CLAUDE.md](CLAUDE.md) with a **product** entry (no `@import` of org doctrine, no `zeo orient` as first command).
- Delete [.claude/agents/zeo-master.md](.claude/agents/zeo-master.md), `zeo-stream.md`, `zeo-sparring.md`.
- Slim [.claude/settings.json](.claude/settings.json): keep `make`/`uv`/`python` allow-list and dangerous-command denials; drop ZEO-specific first-class `Bash(zeo:*)` if we are product-only. Keep trunk-guard only if it still protects *this* repo’s default branch; otherwise drop hooks that assume a ZEO-equipped layout.

Internal ZEO work stays in `/Users/riverar/repos/rodriveracom/ducktyper-ai/org`. This checkout must stand alone.

## 2. Dual load path (one canon, two readers)

**Canon for humans and agents:** [AGENTS.md](AGENTS.md) (Cursor auto-loads it; Claude Code will be pointed at it).

| Surface | What we add |
|---|---|
| Claude Code | [CLAUDE.md](CLAUDE.md) = short pointer: read `AGENTS.md`, use `.claude/skills`, default agent `.claude/agents/quackimage.md` |
| Cursor | [AGENTS.md](AGENTS.md) + [.cursor/rules/quackimage.mdc](.cursor/rules/quackimage.mdc) (`alwaysApply: true`, same rules) + [.cursor/skills/](.cursor/skills/) |

**Skills (canonical in `.claude/skills/`, Cursor copies as 5-line pointers to those files — no duplicated procedures):**

- `setup-local` — when to run bootstrap vs `make setup` / `make doctor`; do not invent CLI flags.
- `brief-authoring` — pointer to live `MarketingBrief` in [quackimage/models.py](quackimage/models.py); always `make new` then edit; never invent extra YAML keys.
- `render-and-qa` — `make validate` → `make render` → `make qa`; iterate on findings; tell the user the output folder.

**Claude Code agent role:** [.claude/agents/quackimage.md](.claude/agents/quackimage.md) — “QuackImage operator”: Make-first, Rasa-friendly defaults (`brand: rasa`), never require Python knowledge from the user, never call `zeo`.

Cursor has no `.claude/agents` equivalent; the operator persona lives in `AGENTS.md` + the always-on rule.

Follow the quacktutorial pointer pattern: skills do not duplicate field limits; they name the command and the model.

## 3. Dummy-proof install

Add [scripts/bootstrap-macos.sh](scripts/bootstrap-macos.sh):

- Require macOS; fail with a short Linux/WSL note (install uv + Python 3.13, then `make setup`).
- Install Homebrew if missing (standard non-interactive check; if brew is absent, print the official install command rather than curling blindly if that is too aggressive — prefer: detect brew, install `python@3.13` and `uv` via brew when present).
- Ensure Python 3.13, `uv`, `make`.
- `make setup && make doctor && make demo`.
- Print “open `output/demo`” (or wherever demo writes).

Harden [quackimage/cli.py](quackimage/cli.py) `doctor` (and `make doctor`) for friends:

- Report `uv` / `make` / Python version with **next action** text (“install uv: …” / “run scripts/bootstrap-macos.sh”).
- Exit non-zero if not ready.
- Mention optional `make capture-setup` only when Playwright is missing.

Rewrite the top of [README.md](README.md):

1. What it does in one sentence (no zeocore pitch first).
2. Mac: `./scripts/bootstrap-macos.sh`.
3. Then: open this folder in **Claude Code** or **Cursor** and say “make a LinkedIn post about …”.
4. Keep Make workflow as the human path.

Add short docs (not a site): [docs/getting-started.md](docs/getting-started.md), [docs/troubleshooting.md](docs/troubleshooting.md), [docs/brief-reference.md](docs/brief-reference.md) (field meanings + examples, not a second schema). Link them from README and AGENTS.md.

## 4. Linters agents can loop on

Today `validate` is schema-only; image `inspect()` already runs inside render and is stuffed into `manifest.json`, but there is no agent-facing gate.

**Brief linter** (extend validate, do not invent a second file format):

- In [quackimage/briefs.py](quackimage/briefs.py) / a small `brief_lint.py`: findings (fail) vs notes (advisory).
- Fail: unknown brand/format, missing overlay/logo files if paths set, empty headline.
- Advisory: headline likely too long for the format (youtube-thumbnail vs linkedin-post), missing CTA, overlay path empty when user asked for a screenshot.

Expose via existing `quackimage validate` plus `make validate`: non-zero on findings; `--json` already exists at root CLI for agents.

**Image QA CLI:** `quackimage qa <output-dir-or-manifest>` + `make qa`:

- Read `manifest.json`, print notes, exit 1 if any `ok` is false / notes present (match quacktutorial: findings must-pass).
- Reuse [quackimage/qa.py](quackimage/qa.py); do not duplicate contrast math.

Wire `render-and-qa` skill to this loop. Add tests in `tests/` for lint findings and `qa` exit codes.

## 5. Operator contract (what AGENTS.md will say)

First actions: if `make doctor` fails, run bootstrap (Mac) or tell the human the one install line.

Always use Make (`make help`, `make new`, `make validate`, `make render`, `make brands`, `make formats`). Raw `uv run quackimage` only if Make cannot express the flag.

Defaults for Rasa friends: `brand: rasa`, start with `linkedin-post` + `og-image` unless they name another surface.

Never commit secrets (`config/client_secret.json`). Do not author ZEO YAML. Gate for code changes remains `make verify`.

## Out of scope

- MCP server (Make + CLI `--json` is enough).
- Windows native installer (docs note only).
- Shipping font binaries or a visual gallery site.
- Changing brand kits or render engines except as needed for lint/QA CLI.
