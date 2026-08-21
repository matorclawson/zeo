---
sow: codex-multi-tool-adoption
n: 2
schema_rev: 17
project: org
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
done_when: AGENTS.md bridge built, gated (make verify green in zero-employee), run
  for real on org + ducktyper (SKIP path exercised safely against a real pre-existing
  AGENTS.md), pushed to origin/main
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: codex-multi-tool-adoption#1
branch: main
issue_first: true
last_host: rodbot
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
supersedes: 1
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
ledger:
  - claim: codex-agents-md-bridge-flag
    state: SHIPPED
    commit: zero-employee@68190e2
    check: "make verify (zero-employee) → 886 passed, ruff format+lint clean; .venv/bin/python -m zero_employee.cli bridges /Users/rodbot/code/zeroemployeeorg/org --codex → SYMLINK: AGENTS.md, readlink AGENTS.md → CLAUDE.md (real content, not stub); re-run against ducktyper --codex → SKIP: AGENTS.md (never-clobber correctly protected a real pre-existing 7.3KB AGENTS.md there, git status clean after — confirms the SKIP path writes nothing)."
  - claim: codex-discovery-convention-grounded
    state: FINDING
    commit: zero-employee@68190e2
    check: "none — documentation research, not a runnable gate. Primary sources fetched directly 2026-08-21: https://learn.chatgpt.com/docs/agent-configuration/agents-md (redirected from developers.openai.com/codex/guides/agents-md), https://learn.chatgpt.com/docs/config-file/config-basic, https://learn.chatgpt.com/docs/agent-approvals-security, https://learn.chatgpt.com/docs/agent-configuration/subagents (all redirected from developers.openai.com/codex/*), cross-checked against openai/codex's own AGENTS.md on GitHub (github.com/openai/codex/blob/main/AGENTS.md). See prose below for what each source said."
---

# SOW-02: Codex bridge built: AGENTS.md discovery confirmed, subagent+permission model named as findings

## Problem

The charter (`CHARTER-codex-multi-tool-adoption.md`) assigned recon into OpenAI
Codex's real discovery/persona/permission conventions — explicitly forbidding
a guess from Cursor's shape or from memory — then, IF recon showed a
thin-bridge fit, authorized building a `--codex` flag directly (WRITE-SET,
no further ruling needed); IF NOT, a `design/` filing comparing approaches
instead. Nobody in this session knew Codex's actual conventions going in.

## What was found (grounded, dated, cited — 2026-08-21)

**1. Repo-level instructions: `AGENTS.md`, a flat file, not a directory.**
Per `learn.chatgpt.com/docs/agent-configuration/agents-md` (redirected from
the canonical `developers.openai.com/codex/guides/agents-md`): Codex checks
exactly two filenames per directory level, `AGENTS.override.md` first then
`AGENTS.md`. Discovery is a three-tier walk: (a) `~/.codex/` (global), (b)
starting at the Git root, walking DOWN to the current working directory,
checking each directory level, (c) **files concatenate root-down, joined by
blank lines — closer-to-cwd files override earlier guidance because they
appear LATER in the combined prompt**, not via any merge/patch semantics.
32 KiB combined-size cap (`project_doc_max_bytes`), empty files skipped.
Cross-checked against `github.com/openai/codex/blob/main/AGENTS.md` itself
(the project's own dogfood file) — a single flat markdown doc, no
frontmatter, no directory-of-rules convention. **This is a direct structural
match to how `.cursorrules` already works for Cursor** (a flat root file
deferring to CLAUDE.md) — not a match to Cursor's *newer*
`.cursor/rules/*.mdc` directory convention, which Codex has no equivalent of
at the instructions layer.

**2. Subagents are real and structurally different from Cursor — but NOT a
flat-instructions-only tool the way the charter's own ground speculated
Cursor might be.** Per `learn.chatgpt.com/docs/agent-configuration/subagents`
(redirected from `developers.openai.com/codex/subagents`): custom subagent
definitions are standalone TOML files under `~/.codex/agents/` (personal) or
`.codex/agents/` (project-scoped), each requiring `name`, `description`,
`developer_instructions`, with optional `model`, `model_reasoning_effort`,
`sandbox_mode`, `mcp_servers`. **This is a genuine analogue to Claude Code's
`.claude/agents/{zeo-master,zeo-stream,zeo-sparring}.md` seat split** — a
real per-persona mechanism Cursor has nothing like. The load-bearing
difference: "current local Codex releases spawn agents after a direct
request or applicable project or skill instruction" — i.e. NOT always-on the
way Claude Code's seat dispatch is; a Codex subagent is opt-in-per-invocation,
proactive delegation is an Ultra-tier-only behavior. Per the charter's own
fence ("Any proposal to restructure or duplicate the `.claude/agents/*.md`
seat-definition split for Codex... is design-filing territory, not a direct
edit"), **this was named as a finding and NOT built** — no `.codex/agents/
*.toml` files were authored in this SOW.

**3. Permission/sandbox model: real, but structurally different, and
explicitly untrusted-by-default.** Per `learn.chatgpt.com/docs/config-file/
config-basic` and `.../agent-approvals-security` (both redirected from
`developers.openai.com/codex/*`): personal defaults live at
`~/.codex/config.toml`; a repo MAY carry `.codex/config.toml` for project
overrides, but **"Codex loads project `.codex/` layers only when you trust
the project"** — an untrusted project's `.codex/config.toml` is skipped
entirely, by design. Approval policy (`on-request` / `never` / `untrusted` /
granular) and sandbox mode (`workspace-write` / `read-only` /
`danger-full-access`) are the real levers — a rough analogue in SPIRIT to
`.claude/settings.json`'s deny-list, but a different SHAPE (policy levels,
not an explicit per-command deny-list) and, critically, **there is no
documented convention for a repo shipping a committed `.codex/config.toml`
as a team default the way `.claude/settings.json` ships today** — confirmed
absent from the official docs, not merely unfound. Per the charter's fence
("touching the permission/deny-list model... requires a design/ filing"),
**this was named as a finding and NOT built** — no `.codex/config.toml` was
authored in this SOW.

## What shipped

A `--codex` flag on `zeo bridges`/`zeo init`/`zeo scaffold`, mirroring the
exact shape of the existing `--gemini` flag (single symlink, not
`--cursor`'s two-file shape, since Codex has no directory-of-rules
convention to bridge): `install_bridges()` in
`zero_employee/src/zero_employee/scaffold.py` symlinks `AGENTS.md → CLAUDE.md`
(or writes a `See CLAUDE.md` fallback file if the filesystem can't symlink),
never clobbering an existing `AGENTS.md`. Wired into `_TOOL_FLAGS`,
`normalize_tools`, `parse_tool_flags`, `--all`, and every usage/help string
in `cli.py` (10 call sites). Added `.codex` to `cost.py`'s repo-walk skip-dirs
alongside `.cursor`. New test `test_bridges_codex_only` plus updated
`test_normalize_tools_all`/`test_bridges_gemini_claude_agents` in
`tests/test_scaffold_bridges.py`.

`roles/TOOL-RUNBOOK.md` deliberately NOT touched: recon found it documents
the `sow-lint`/`zeo` CLI's own workflow verbs (locate/inbox/triage/etc.), not
a per-IDE-tool bridge reference — there is no "existing per-tool row shape"
anywhere in doctrine to extend for Codex (grepped `roles/`, `authoring/`,
`claude-md/` for `.cursorrules`/`--cursor` outside SOW/ruling history: zero
hits). The charter's own conditional ("only if straightforward addition
matching the existing rows' shape") correctly does not fire here.

## Gate + real runs

`make verify` in `zero-employee`: 886 passed, ruff format + lint clean
(commit `68190e2`, pushed to `origin/main`).

Run for real against two repos, per the charter's DoD:
- **`org`** (this SOW's own sow_worktree): `AGENTS.md` written as a real
  symlink to `CLAUDE.md`; `readlink` confirms target; content preview
  confirmed it resolves to the real, live CLAUDE.md, not a stub.
- **`ducktyper`**: exercised the never-clobber path against a REAL
  pre-existing `AGENTS.md` (7.3 KB, independently authored, unrelated to this
  stream) — reported `SKIP`, and `git status --short` confirmed the repo
  tree was left completely clean. This is a stronger real-world proof than a
  clean-slate run would have been: it shows the bridge is safe to run
  idempotently against a repo that already has its own Codex file.
- **`zero-employee`** and **`quackverse`** were checked and found to have NO
  `CLAUDE.md` at repo root at all (confirmed via `ls`) — a pre-existing gap
  outside this SOW's write-set (the charter's own ground already flagged
  these two as unchecked for the Cursor bridge too). A dangling
  `AGENTS.md → CLAUDE.md` symlink was written to `zero-employee` during
  testing then removed before commit, once this was noticed, to avoid
  leaving a broken bridge in the tool's own source repo.

## NOT decided / NOT built here (per charter's own fences)

- Codex subagent `.toml` files (`.codex/agents/*.toml`) — named as a finding
  above, not built. If this org wants Codex-native seat-split parity with
  `.claude/agents/*.md`, that is design-filing territory (RULING-286),
  weighing whether Codex's *explicit-request-spawned* subagent model can
  even carry the same always-on Master/Stream/Sparring dispatch semantics at
  all, or whether it needs a fundamentally different invocation pattern.
- `.codex/config.toml` permission/sandbox defaults — named as a finding
  above, not built. No established convention exists yet for shipping one as
  a committed repo default, and it is trust-gated per-user regardless
  (loads only when the user marks the project trusted), which changes the
  risk calculus versus `.claude/settings.json` shipping unconditionally.
- No design/ filing was opened for either of the above: per the charter's
  own DoD wording ("a `design/` filing only if recon found something
  genuinely doctrine-level — not filed speculatively if the mechanical fix
  turns out to be sufficient"), the AGENTS.md bridge fully satisfies the
  charter's stated ask (make Codex work smoothly via the mechanical bridge)
  without requiring either doctrine change. The two deferred items are real
  and named, but nobody has asked for Codex-native subagents or a committed
  sandbox policy yet — that is future work if and when it's actually wanted,
  not a live fork blocking anything today.

## Done when

`AGENTS.md` bridge built, gated (`make verify` green in `zero-employee`, 886
passed), run for real on `org` + `ducktyper` (the `ducktyper` run exercising
the never-clobber SKIP path safely against a real pre-existing `AGENTS.md`),
committed and pushed to `origin/main` in `zero-employee`
(`68190e2`, confirmed via `git branch -r --contains HEAD` → `origin/main`).
