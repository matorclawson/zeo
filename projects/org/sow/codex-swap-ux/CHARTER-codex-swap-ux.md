# CHARTER - codex-swap-ux

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-21 (direct, live in-session: "we are
> hours away from having to switch to oai codex, it would be good if we improve
> the UX and also the documentation to show how to swap between one and the
> other")
> Governs: two parallel build tracks under this same chain (SOW-1 scaffold-UX,
> SOW-2 docs). Does NOT reopen or re-decide anything RULING-351/RULING-353
> already ruled — this charter builds out already-ruled doctrine under time
> pressure, it does not fork a new design question.

## WHY THIS IS A CHARTER, NOT A NEW RULING

RULING-351 (Sparring co-signed, 3 amendments) already decided the shape:
approach B (`codex exec`/GitHub Action, scriptable/unattended) + approach C
(human-in-the-loop `.codex/agents/*.toml` personas, operator-triggered swap).
RULING-353 (independently re-verified by Master before ruling) confirmed both
are BEHAVIORALLY proven on this machine, not just designed: `codex exec`
running real `zeo` verbs end-to-end, and a real `.codex/agents/zeo-stream.toml`
persona genuinely loading its content under `codex exec`, verified with a
verbatim-quote canary. The one remaining named gap (a human at a real
interactive Codex TUI invoking zeo-stream by name) is a verification gap, not
a design gap — nothing here asks a stream to resolve it, and nothing in this
charter blocks on it.

**The real gap this charter closes:** the doctrine is proven, but the
operator-facing UX and docs to actually USE it under time pressure do not
exist yet:

1. `zeo scaffold --codex` (see `zero-employee/src/zero_employee/scaffold.py`,
   `install_bridges()`) currently installs only the `AGENTS.md` symlink (the
   instructions-parity layer, SOW-2 of `codex-multi-tool-adoption`). It does
   **not** install `.codex/agents/{zeo-master,zeo-stream,zeo-sparring}.toml`
   personas the way `--claude`/`--agents` installs the equivalent
   `.claude/agents/*.md` files (`_ZEO_AGENTS` + the install-triple pattern at
   `scaffold.py` lines ~22-31). The one real, working `.codex/agents/
   zeo-stream.toml` that exists (`org/.codex/agents/zeo-stream.toml`) was
   hand-authored once, in one repo, by the `codex-multi-tool-adoption` stream
   chain — it was never generalized into a scaffold template any other repo
   can get by running one command.
2. There is no single operator-facing doc that says, in one place: here is
   how you swap a Claude Code session to Codex right now, here is the exact
   command for each trigger class (B vs C), here are the known gaps you may
   hit and their fixes (the `code_mode_host` local-service gap SOW-8 already
   root-caused; the brew-vs-standalone-installer distinction that mattered
   this session). This knowledge currently lives scattered across
   `codex-multi-tool-adoption` SOW-5/7/8 and RULING-351/353 — real, correct,
   but not assembled into one place a human under time pressure can follow
   start to finish.

## TWO PARALLEL TRACKS

### SOW-1 — scaffold UX: `--codex` installs real personas, not just AGENTS.md

**Job:** extend `zero_employee/src/zero_employee/scaffold.py`'s `install_bridges()`
so `--codex` (and `--all`) also installs `.codex/agents/{zeo-master,zeo-stream,
zeo-sparring}.toml` personas, generalized from the real, already-proven
`org/.codex/agents/zeo-stream.toml` (read it — it's the ground truth for what
a working persona file contains, including its own gap-disclosure history,
which is worth preserving in the template, not stripped as clutter). You need
`zeo-master.toml` and `zeo-sparring.toml` equivalents too — none exist yet;
author them the same way `scaffold_templates/agents/zeo-master.md` and
`zeo-sparring.md` (the Claude-side equivalents) were authored, adapted for
Codex's TOML persona shape and RULING-351's own trigger-class discipline
(§8 Amendment 2: personas are for approach C / human-in-the-loop only; do not
imply they load under `codex exec`/approach B without the same caveat the
real zeo-stream.toml already carries).

Concretely:
- Add `.codex/agents/{name}.toml` to the install-triple pattern alongside the
  existing `.claude/agents/{name}.md` one (`scaffold.py` ~line 31 area).
- Add real template files under `scaffold_templates/agents/` (or a new
  `scaffold_templates/codex-agents/` dir if TOML shouldn't share a directory
  with the `.md` originals — your call, but name it so `_read_template`'s
  existing lookup convention still works cleanly).
- `zeo-master.toml`/`zeo-sparring.toml`: base structurally on the real
  `zeo-stream.toml`'s shape (name/description/developer_instructions/model/
  model_reasoning_effort/sandbox_mode) and content-derive from
  `scaffold_templates/agents/zeo-master.md` / `zeo-sparring.md` the same way
  `zeo-stream.toml` was clearly derived from `zeo-stream.md`'s own doctrine —
  do not invent new seat behavior, port the existing one faithfully. Keep
  RULING-351/353's own honest caveats (Ultra-tier-only proactive delegation,
  approach-C-only trigger class, "independently confirm before trusting an
  exec-mode subagent's claims" discipline) — these are load-bearing, not
  boilerplate to trim.
- Write/extend tests (`tests/test_scaffold_bridges.py` and friends already
  cover `--codex`/`--cursor`/etc — extend them, follow the existing pattern,
  don't invent a new test shape).
- Update `README.md`'s own `--codex` section (currently says "installs a
  single AGENTS.md symlink" — that becomes inaccurate once this ships; fix it
  precisely, don't just append).
- Run `make verify` before filing SHIPPED. Cite the real pass count.

**Explicitly NOT this SOW's job:** deciding whether Codex personas SHOULD
exist (already ruled, RULING-351 §2/§8 Amendment 2) — only building the
already-ruled artifact and wiring it into the scaffold tool everyone actually
runs.

### SOW-2 — the operator-facing swap doc

**Job:** write one doc, e.g. `docs/codex-swap.md` (or extend `docs/
releasing.md`'s sibling location — pick the placement that fits this corpus's
own `docs/` convention, there's only `releasing.md` there now so you're
setting the pattern), that a human under time pressure can follow start to
finish to swap a session from Claude Code to Codex and back. Ground every
claim in the real, already-ruled/verified evidence — cite RULING-351/353 and
the real SOW-5/7/8 findings by name, do not restate them from memory or
soften them:

- **Trigger-class table**: when to use approach B (`codex exec`, scriptable/
  scheduled/unattended, no persona load, seat discipline must ride in the
  prompt/AGENTS.md per RULING-351 §8 Amendment 2) vs approach C (interactive
  `codex` TUI, human explicitly invokes a persona by name, e.g. `zeo-stream`).
  State plainly: approach C's actual interactive-TUI trigger is still
  genuinely untested in this org (RULING-353 §3, SOW-2 of the governance
  handover) — don't imply it's fully proven when it isn't; state exactly what
  IS proven (verbatim-quote-canary-verified persona loading via `codex exec`,
  which is a proxy, not the real trigger class) versus what remains open.
- **Exact commands** for both classes, e.g.:
  - `codex exec "zeo --triage . ; then follow the zeo-stream persona's own
    first-act instruction" --ask-for-approval never --sandbox workspace-write`
    (verify this exact invocation shape against what SOW-5/8 actually ran —
    don't guess the flags, cite or re-derive them from the real SOW text)
  - the interactive equivalent: `codex`, then invoking `zeo-stream` by name
    once inside — cite the exact real syntax Codex documents for this if
    findable in `codex --help`/`codex exec --help`, verified directly, not
    assumed.
- **Known gaps and their fixes**, named plainly, not smoothed over:
  - `code_mode_host` not running as a local service blocks shell-exec under
    `codex exec` on a brew-installed Codex — root-caused in SOW-8, fixed by
    switching to the official standalone installer
    (`curl -fsSL https://chatgpt.com/codex/install.sh | sh`). State this
    precisely — verify the exact install command against SOW-8's own text,
    don't paraphrase from memory.
  - Credential method: interactive ChatGPT auth (operator's own decision,
    RULING-351 §7), not an `OPENAI_API_KEY` — and RULING-351 §7's own open
    question (whether `codex exec` works under ChatGPT auth vs requiring an
    API key for the GitHub Action path specifically) should be stated as
    still open if it's still open — verify against the real current state,
    don't assume it got resolved since.
- **Cross-link** to `zeo scaffold --codex` (once SOW-1 ships) as the
  mechanical setup step, and to RULING-351/353 for the full reasoning depth
  this doc intentionally summarizes rather than repeats.
- **README.md**: add a short pointer from the main bridges section to this
  new doc, same pattern as any other doc cross-link already in README.

**Explicitly NOT this SOW's job:** re-litigating the B/C design (settled) or
speculating about the untested interactive-TUI gap's outcome — name it as
open, don't guess at it.

## SHARED DISCIPLINE FOR BOTH TRACKS

- Verify every claim about existing code/docs/ruling text against the real
  files before citing it — this corpus's standing discipline, tested hard
  this session and it held every time: a report is a claim, not ground.
- These two SOWs touch disjoint files (SOW-1: `zero-employee` scaffold.py +
  templates + tests + README's `--codex` section; SOW-2: a new `docs/`
  file + a different README section) — no expected collision, but confirm
  via `git status --short` before committing, explicit pathspec only.
- Neither SOW pushes to a trunk branch — that's Master's act once both are
  reviewed.
- File real SOWs in this chain (`codex-swap-ux-SOW-1-*`, `codex-swap-ux-SOW-2-*`)
  documenting what shipped, with real gate evidence (`make verify` output,
  `zeo doctor`, the actual rendered doc reread for accuracy).

— GOVERNANCE Master, 2026-08-21
