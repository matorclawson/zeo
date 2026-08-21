---
sow: codex-swap-ux
n: 1
schema_rev: 17
project: org
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
done_when: '.codex/agents/{zeo-master,zeo-stream,zeo-sparring}.toml added to install_bridges()''s
  --codex branch, generalized from the real org/.codex/agents/zeo-stream.toml persona;
  zeo-master.toml/zeo-sparring.toml authored new, content-derived from
  scaffold_templates/agents/zeo-{master,sparring}.md; tests extended following
  test_scaffold_bridges.py''s existing pattern; README''s --codex section corrected;
  make verify green in zero-employee; run for real showing the new files land.'
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: CHARTER-codex-swap-ux.md (SOW-1 section)
branch: main
issue_first: true
last_host: matormini-01.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
last_head_sow_repo: 6ff82db34b15b6f612cbf49500ba4dce7e5dba16
last_head_work_repo: b64048051d3b7d61b5d56c97fd830f28834d183b
ledger:
  - claim: codex-personas-installed-via-scaffold
    state: SHIPPED
    commit: zero-employee@b640480
    check: "uv run pytest -q (zero-employee) → 888 passed (baseline was 886 per
      codex-multi-tool-adoption-SOW-02's own citation, re-verified fresh this
      session rather than assumed; +2 accounts for the two new tests this SOW
      adds). make verify (zero-employee) → format-check clean (120 files),
      lint clean (ruff, all checks passed), test 888 passed, '=== make verify
      GREEN ==='. Real CLI run: `zeo init /tmp/codex-cli-demo --codex` →
      'SYMLINK: AGENTS.md', 'WRITTEN: .codex/agents/zeo-master.toml',
      'WRITTEN: .codex/agents/zeo-stream.toml', 'WRITTEN:
      .codex/agents/zeo-sparring.toml' — confirmed via `find
      /tmp/codex-cli-demo/.codex -type f` and `readlink AGENTS.md` before the
      scratch dir was removed. All three written .toml files independently
      re-parsed with Python's stdlib tomllib directly off disk (not just
      pytest) to confirm valid TOML, not just non-empty files."
  - claim: codex-personas-content-derived-not-invented
    state: SHIPPED
    commit: zero-employee@b640480
    check: "zeo-stream.toml generalized from org/.codex/agents/zeo-stream.toml
      read directly (RULING-353's own verbatim-quote-canary-verified file) —
      full gap-disclosure history (SOW-5/SOW-8 findings) preserved verbatim,
      only the one org-repo-specific phrase ('from inside the org corpus
      repo') genericized to 'from inside the corpus repo', matching the
      generic phrasing scaffold_templates/agents/zeo-stream.md already uses.
      zeo-master.toml/zeo-sparring.toml authored new: read
      scaffold_templates/agents/zeo-master.md and zeo-sparring.md directly,
      ported FIRST ACT/spawn-discipline/merge-ritual (master) and
      attestation-scope/sampled-descent/zero-growth-bar (sparring) into the
      TOML developer_instructions shape, explicitly naming the one real
      mechanism gap this port cannot carry: Claude Code's sparring seat has a
      real frontmatter tools:/disallowedTools: allowlist the harness itself
      enforces (cannot spawn a subagent, mechanically) — Codex's persona
      schema has no equivalent field, so zeo-sparring.toml states plainly this
      is DOCTRINE ONLY on Codex, not mechanism, rather than silently implying
      parity that doesn't exist."
---

# SOW-1: `zeo scaffold --codex` installs real `.codex/agents/*.toml` personas, not just AGENTS.md

## Problem

`CHARTER-codex-swap-ux.md`'s SOW-1 section: `install_bridges()`'s codex branch
(`zero_employee/src/zero_employee/scaffold.py`) installed only the `AGENTS.md`
symlink (instructions parity, `codex-multi-tool-adoption` SOW-2). The one real,
hand-authored, behaviorally-verified `.codex/agents/zeo-stream.toml` persona
(`org/.codex/agents/zeo-stream.toml`, verified this session per RULING-353 via
a verbatim-quote canary under `codex exec`) existed in exactly one repo and had
never been generalized into a scaffold template any other repo could get by
running one command. `zeo-master.toml`/`zeo-sparring.toml` equivalents did not
exist at all. This SOW builds and wires the already-ruled artifact (RULING-351
approach C, RULING-353 confirmation) — it does not decide anything new.

## What was verified before writing anything

Read directly, not paraphrased:
- `org/.codex/agents/zeo-stream.toml` — the real persona. One org-specific
  phrase found: "run `zeo --triage .` from inside the **org corpus repo**" —
  genericized to "from inside the corpus repo" in the template, matching the
  phrasing `.claude/agents/zeo-stream.md` already uses generically. Everything
  else, including the full SOW-5/SOW-8 gap-disclosure history, kept verbatim
  per the charter's explicit instruction not to strip it as clutter.
- `scaffold.py`'s `_ZEO_AGENTS` tuple (line 22) and the install-triple pattern
  in `install_bridges()`'s `codex` branch (was line ~260-269, only the
  AGENTS.md symlink).
- `_read_template()` (line 43): joins `*parts` under `scaffold_templates/`,
  no hardcoded directory assumption — confirmed a new `codex-agents/`
  subdirectory works cleanly with `_read_template("codex-agents", f"{stem}.toml")`.
- `scaffold_templates/agents/zeo-master.md`, `zeo-sparring.md`, `zeo-stream.md`
  — the Claude-side doctrine `zeo-stream.toml` was clearly derived from.
  Confirmed these are already repo-generic (e.g. `@claude-md/CLAUDE.md`
  abstract imports, no hardcoded repo names) — same technique applied to the
  new `.toml` templates.
- `tests/test_scaffold_bridges.py` — existing test shape for `install_bridges()`
  coverage (`test_bridges_codex_only`, `test_bridges_personas_not_overwritten`,
  etc.), extended rather than reinvented.
- `pyproject.toml`'s wheel build config (line 82-102): confirmed hatchling's
  default project-file walk under `packages = ["src/zero_employee"]` ships
  every file under `src/zero_employee` with no per-file listing required — a
  new `scaffold_templates/codex-agents/*.toml` file needs no manifest edit,
  and `tests/test_packaging.py` already guarantees this stays true generically.

## Design decision: template directory placement

`scaffold_templates/codex-agents/` (new dir), not sharing `scaffold_templates/agents/`
with the `.md` originals. Per the charter's own "your call" — chosen because the
TOML shape, destination (`.codex/agents/` vs `.claude/agents/`), and lookup calls
(`_read_template("codex-agents", f"{stem}.toml")` vs `_read_template("agents", name)`)
differ enough that a shared directory would blur `_read_template`'s existing
lookup convention rather than keep it clean, which was the charter's stated
criterion. Not a design fork requiring escalation — a mechanical naming choice
within the charter's own explicit discretion.

## What shipped

- `scaffold.py`: new `_ZEO_AGENTS_CODEX = ("zeo-master", "zeo-stream", "zeo-sparring")`
  tuple (bare stems, no extension — destination is `.codex/agents/{stem}.toml`).
  `install_bridges()`'s `codex` branch now also creates `.codex/agents/` and
  writes all three personas via `_write_if_absent` (same never-clobber
  discipline as the existing `.claude/agents/*.md`/`--agents` install), after
  the existing `AGENTS.md` symlink write. Both ship from the single `--codex`
  flag — no new flag introduced, matching the charter's framing that these are
  one layer of the same bridge, not a separate opt-in.
- `scaffold_templates/codex-agents/zeo-stream.toml` — generalized from the real
  `org/.codex/agents/zeo-stream.toml` (one phrase genericized, everything else
  verbatim, see above).
- `scaffold_templates/codex-agents/zeo-master.toml` — authored new, same
  structural shape as `zeo-stream.toml` (name/description/
  developer_instructions/model/model_reasoning_effort/sandbox_mode),
  content-derived from `scaffold_templates/agents/zeo-master.md`: FIRST ACT,
  "YOU SPAWN, YOU DO NOT EXECUTE," "BEFORE YOU CITE A FILENAME," "FILING IS NOT
  DELIVERING," TEXTUAL-vs-BEHAVIOURAL, the merge ritual, stale-merge-base
  discipline — all ported, none invented. `model_reasoning_effort = "high"`
  (vs stream's `"medium"`), matching Master's `opus` vs stream's `sonnet`
  tiering on the Claude Code side.
- `scaffold_templates/codex-agents/zeo-sparring.toml` — authored new,
  content-derived from `scaffold_templates/agents/zeo-sparring.md`:
  attestation scope, sampled descent, zero-growth bar, "CO-SIGN OR WITHHOLD, IN
  WRITING, WITH THE GROUND," the gate-refusal discipline — all ported. One gap
  named explicitly rather than silently carried over: the `.md` version's
  `disallowedTools: Agent` is a REAL Claude Code frontmatter mechanism (the
  harness itself blocks spawning); Codex's persona TOML schema has no
  allowlist/disallow-list field at all, so the no-subagent-spawning rule on
  Codex is doctrine-only, not mechanism — stated plainly in-file rather than
  implying a parity the schema can't back.
- Every persona keeps RULING-351 §8 Amendment 2's trigger-class caveat in its
  own text: loads only under an interactive Codex TUI session invoking it by
  name (approach C); does NOT load under `codex exec`/GitHub Action (approach
  B), which runs a plain prompt. Regression-tested directly (see gate below).
- `tests/test_scaffold_bridges.py`: `test_bridges_codex_only` extended to
  assert the three `.toml` files now land (previously asserted `.codex` does
  NOT exist — that assertion was correct for the old behavior and is now
  correctly inverted). Two new tests added, following the file's existing
  per-behavior-probe pattern: `test_bridges_codex_personas_are_human_in_the_loop_only`
  (regression guard that every shipped persona names RULING-351 and the
  approach-B non-load caveat in its own text) and
  `test_bridges_codex_personas_not_overwritten` (never-clobber, mirroring the
  existing `test_bridges_personas_not_overwritten` for the `.agents` bridge).
- `README.md`: the `--codex` section (previously "installs a single AGENTS.md
  symlink pointing at CLAUDE.md") rewritten precisely to describe both layers
  — the AGENTS.md symlink (unchanged) and the new `.codex/agents/*.toml`
  persona layer, including the approach-C-only caveat inline so a README
  reader doesn't have to chase RULING-351 to learn it. Not a bare append — the
  now-inaccurate single-symlink claim was replaced, not left alongside a
  correction.

## Explicitly NOT decided here (per charter's own fence)

Whether Codex personas SHOULD exist at all — already ruled, RULING-351 §2 /
§8 Amendment 2. This SOW only builds and wires the already-ruled artifact.

## Gate + real runs

`make verify` in `zero-employee`: format-check clean (120 files already
formatted), lint clean (`ruff`, "All checks passed!"), test suite 888 passed
in 29.15s, `=== make verify GREEN ===`. Baseline re-verified fresh rather than
assumed: `codex-multi-tool-adoption-SOW-02`'s own ledger cites 886 as of its
own landing; this SOW's +2 (the two new persona-coverage tests) accounts for
the delta exactly, no unexplained drift.

Real end-to-end CLI run (not just pytest fixtures): `zeo init
/tmp/codex-cli-demo --codex` (via `uv --project
/Users/rodbot/code/zeroemployeeorg/zero-employee run zeo`) printed:
```
bridges: codex
    SYMLINK: AGENTS.md
    WRITTEN: .codex/agents/zeo-master.toml
    WRITTEN: .codex/agents/zeo-stream.toml
    WRITTEN: .codex/agents/zeo-sparring.toml
```
Confirmed via `find /tmp/codex-cli-demo/.codex -type f` (all three present)
and `readlink AGENTS.md` (`-> CLAUDE.md`, a real symlink not a stub). All
three written `.toml` files re-parsed directly off disk with Python's stdlib
`tomllib` (not just via pytest) to confirm they are valid TOML, not merely
non-empty text. Scratch directory removed after verification, not committed.

## Scope discipline

`git status --short` in `zero-employee` before staging showed exactly:
`README.md`, `src/zero_employee/scaffold.py`, three new files under
`src/zero_employee/scaffold_templates/codex-agents/`, and
`tests/test_scaffold_bridges.py` modified — plus one untracked file,
`docs/codex-swap.md`, confirmed to be the sibling `codex-swap-ux-SOW-2`
stream's own in-progress work (its `docs/` scope per the charter), not this
SOW's. That file was deliberately left unstaged and uncommitted by this SOW.
Committed by explicit pathspec (`git add <six paths>`, never `git add -A`/`-.`
or `git commit -am`) at `zero-employee@b640480`. Not pushed — per the
charter's own "neither SOW pushes to a trunk branch — that's Master's act."

## Done when

Met: `.codex/agents/*.toml` install-triple wired into `install_bridges()`'s
`--codex` branch; all three personas authored (one generalized from real
ground truth, two content-derived from existing `.md` doctrine, none
invented); tests extended following the existing file's pattern; README
corrected precisely; `make verify` green (888 passed); a real `zeo init
--codex` run confirmed the files land and parse as valid TOML. `restaufwand: 0`.
