---
name: Agent-ready for dummies
overview: "Make QuackResearch loadable in Claude Code and Cursor as a product agent: self-contained briefing, skills, operator roles, safety linters, and a plain-language first-run path so a non-technical friend can ask for results instead of memorizing Make."
todos:
  - id: briefing
    content: Rewrite CLAUDE.md (self-contained), add AGENTS.md + START-HERE.md; retarget README quick start
    status: completed
  - id: skills
    content: Add product SKILL.md pack under .claude/skills; symlink into .cursor/skills
    status: completed
  - id: roles
    content: Add quack-operator / reviewer / capture-coach agents; Cursor rule; tighten publish-live denies
    status: completed
  - id: linters
    content: Add make agent-check, SKILL.md frontmatter tests, doc/Make-target consistency check in CI
    status: completed
  - id: copy
    content: Plain-English next-steps in init/doctor and chrome-extension README
    status: completed
isProject: false
---

# Make QuackResearch agent-ready (for non-technical friends)

## What “for dummies” means here

Friends at Rasa will **clone, open the folder in Claude Code or Cursor, and talk in English** (“set this up”, “run today’s research”, “show me the drafts”). They will still run locally. They should not need to know `uv`, YAML paths, or the Gmail Cloud Console sequence unless the agent walks them through it.

The operator surface stays **Make** (`make doctor`, `make daily`, `make packs`, `make review`). We teach the **agent** those commands; we do not invent a separate GUI in this pass.

## Problem today

- [CLAUDE.md](CLAUDE.md) `@import`s missing `claude-md/CLAUDE.md` and tells agents to run `zeo orient --json` (this repo is not a ZEO corpus).
- No [AGENTS.md](AGENTS.md). No product skills. `.claude/agents/` are ZEO org seats, not QuackResearch workflows.
- [README.md](README.md) is a competent engineer runbook. Chrome capture is still “Developer mode → Load unpacked”.
- Live publish is not denied in [.claude/settings.json](.claude/settings.json); sharing that with friends is unsafe.

## Architecture (agent load path)

```mermaid
flowchart TD
  friend[Friend opens repo in Claude Code or Cursor]
  brief[AGENTS.md plus CLAUDE.md]
  skill[Product skills]
  make[make doctor / daily / packs / review]
  human[Human only: Gmail consent and Chrome capture]
  out[Drafts in outbox; nothing posted live]

  friend --> brief
  brief --> skill
  skill --> make
  make --> human
  human --> make
  make --> out
```

Canonical skill bodies live once; both hosts can see them:

- Claude Code: [`.claude/skills/`](.claude/skills/) and [`.claude/agents/`](.claude/agents/)
- Cursor: [`.cursor/skills/`](.cursor/skills/) as **symlinks** (or copies if git-on-Windows is a concern — default to symlinks on this macOS-first repo)

Do **not** depend on `/org` or `zeo orient` for first-run. Keep existing ZEO agent files but mark them **maintainer-only** so a friend agent does not try to run the org corpus.

## 1. Dual-host briefing (highest leverage)

Rewrite [CLAUDE.md](CLAUDE.md) as a **self-contained** product brief. Drop the broken `@import` (or make it optional/commented). First command becomes:

```bash
make doctor-offline
# JSON for agents:
make cli ARGS='--json doctor'
```

Add [AGENTS.md](AGENTS.md) (Cursor + Claude Code both read this) with:

- One-paragraph product purpose
- Safety: never `publish-live` unless the human explicitly asks; never print secrets from `client_secrets.json` / tokens
- Daily loop in English mapped to Make targets
- “Ask the human” list: Google OAuth browser, Chrome extension load, scrolling X/Reddit
- Pointers to skills by name

Add a short [START-HERE.md](START-HERE.md) for humans: install Claude Code or Cursor, open this folder, paste three example prompts. Point README “Quick start” at that file; keep the current Make reference as “If you prefer the terminal”.

## 2. Product skills (what the agent actually runs)

Add focused `SKILL.md` files (YAML `name` + `description` so they auto-trigger). Suggested set:

| Skill | When it fires | What it does |
| --- | --- | --- |
| `quack-setup` | first run, doctor failures, “install / configure” | `make setup`, `make init`, `make doctor`; walk Gmail / Ollama / Chrome in numbered human steps; never invent credentials |
| `quack-daily` | “run research”, “today’s digest” | `make daily` or `daily-offline`; then `make packs`; summarize packs in plain language |
| `quack-review` | “approve / edit drafts” | `make packs` → `make review PACK_ID=…` or structured `--json` if present; no live post |
| `quack-capture` | X/Reddit, extension, sidecar | `make serve-inbox` + [chrome-extension/README.md](chrome-extension/README.md) in dummy language |
| `quack-publish` | only if they ask to publish | dry-run `make publish` by default; live path only after explicit confirmation |

Each skill must name **exact Make targets**, expected outputs, and failure → `make doctor` recovery. Prefer `make cli ARGS='--json …'` so the agent parses status instead of scraping Rich tables.

## 3. Product roles (Claude Code / Cursor subagents)

Add product agents next to (not replacing) ZEO seats:

- `quack-operator.md` — default: setup + daily + explain results; spawn others
- `quack-reviewer.md` — pack-by-pack review; refuse live publish
- `quack-capture-coach.md` — sidecar + extension; stops when a human must click Chrome

Cursor: a thin [`.cursor/rules/quackresearch.mdc`](.cursor/rules/quackresearch.mdc) that says “read AGENTS.md; use project skills; first command is doctor”.

Tighten [.claude/settings.json](.claude/settings.json):

- Deny `make publish-live` (and `quackresearch publish --live`) by default
- Allow `make:*` remains for the rest
- Keep trunk-guard / no `.env` reads

## 4. Linters and “agent can figure it out” gates

Extend [Makefile](Makefile) / CI, do not add a new stack:

- **`make agent-check`**: runs `make doctor-offline` (or `--json doctor`) and prints a **next-action list** in plain English (missing uv, missing config, Gmail skipped, Ollama down). This is what skills call first.
- **Skill frontmatter check**: small pytest or script that every `**/SKILL.md` has `name` + `description`, and descriptions mention trigger phrases.
- **Doc consistency**: assert README / AGENTS.md / CLAUDE.md still mention the same canonical targets (`setup`, `init`, `doctor`, `daily`, `packs`, `review`). Fail CI if a listed target is missing from `make help`.
- Existing `make verify` (Ruff + pytest) stays the code gate; `agent-check` can be a new CI job or part of verify if it stays offline and fast.

Optional: deny-list test that settings.json actually blocks live publish.

## 5. Small product UX (only what agents need)

Keep this thin so the pass stays “docs + agent pack”, not a rewrite:

- Improve `make init` / doctor messages: numbered “do this next” (Gmail file path, `make serve-inbox`, example prompts). Reuse copy from START-HERE.
- Chrome README: dummy-language install (screenshots optional later; not required for v1).
- Do **not** build a config TUI or Chrome Web Store listing in this pass.

## Out of scope (unless you expand later)

- Hosted/cloud app, shared Gmail OAuth client for all of Rasa
- Chrome Web Store packaging
- Interactive YAML wizard
- Removing ZEO maintainer agents entirely

## Success test

A new clone, opened in Cursor or Claude Code, with the prompt: **“Set this up offline and tell me if I can run today’s research.”** The agent should run doctor, explain gaps in English, and not mention `zeo orient` or missing `claude-md/`.
