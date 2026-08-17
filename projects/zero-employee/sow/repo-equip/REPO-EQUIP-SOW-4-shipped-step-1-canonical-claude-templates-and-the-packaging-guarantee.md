---
sow: repo-equip
project: zero-employee
n: 4
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: null
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: null
requested_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: repo-equip-sow1-step1-templates
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: cd699dd
done_when: "met this rev: scaffold_templates/claude-settings.json carries the
  real deny list + trunk-guard hook wiring (not the {\"permissions\": {}}
  stub); scaffold_templates/claude-hooks/check-trunk-guard.sh exists and
  install_bridges()'s claude tool installs both files, executable,
  never-clobbering; pyproject.toml's wheel force-include hand-list is gone
  (default hatchling packaging covers scaffold_templates/ and
  hooks_templates/ without it) AND tests/test_packaging.py builds the real
  wheel and fails if any on-disk template file is missing from it, proven to
  actually catch a regression (temporarily reintroduced a narrowing
  only-include, confirmed the test failed, reverted); make verify green.
  NOT yet met: SOW-1's own steps 2-6 (the zeo equip verb itself, --gates,
  override layer + stamping, --resync-check visibility for .claude/, --all
  sweep) - explicitly out of scope for this filing, named below. Also NOT
  yet met: merge to trunk in either repo - Master's own re-verification and
  merge ritual, not claimed here."
restaufwand: 5
ledger:
  - claim: claude-settings-template-carries-real-deny-list-and-trunk-guard-wiring
    state: SHIPPED
    commit: zero-employee@cd699dd
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && uv run python -m
      pytest tests/test_scaffold_bridges.py tests/test_packaging.py -v ->
      13 passed, including
      test_bridges_claude_settings_is_not_the_empty_stub and
      test_claude_settings_template_is_no_longer_the_empty_stub, both of
      which assert the literal old stub text is gone and the real deny
      list ("git reset --hard", "rm -rf", "Read(./.env)",
      "Read(./**/.env)", "npm publish", "uv publish", "vercel") and the
      trunk-guard hook wiring are present in the shipped template.
    gate: "make verify"
  - claim: trunk-guard-hook-shipped-and-installed-by-install-bridges
    state: SHIPPED
    commit: zero-employee@cd699dd
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && uv run python -m
      pytest tests/test_trunk_guard_hook.py -v -> 23 passed. Every case runs
      the real script as a real subprocess against a real git fixture repo
      (tmp_path git init, actual commits/branches), piping the same JSON
      shape Claude Code's PreToolUse wiring uses, and asserts the resulting
      allow/deny decision - not a read of the script's text. Also
      test_bridges_claude_trunk_guard_hook_is_executable and
      test_bridges_claude_trunk_guard_never_clobbers_existing in
      test_scaffold_bridges.py, proving install_bridges() wires the hook
      file (not just settings.json) into .claude/hooks/, chmod +x, and
      respects the never-clobber-by-default rule (s3).
    gate: "make verify"
  - claim: packaging-guarantee-test-catches-a-real-regression-not-just-config-presence
    state: SHIPPED
    commit: zero-employee@cd699dd
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee &&
      uv run python -m pytest tests/test_packaging.py -v -> 4 passed
      against the real (fixed) pyproject.toml. Regression proof (done live
      this session, not claimed blind): temporarily edited
      pyproject.toml to add `only-include =
      ["src/zero_employee/scaffold_templates/claude-md"]` under the wheel
      target (simulating a future narrowing edit), reran the same test ->
      2 of 4 FAILED with an explicit list of the 13 now-missing template
      files including the new trunk-guard hook; reverted to the real
      config (diffed byte-identical against the pre-edit backup) and
      reran -> 4 passed again. The test is proven to fail on a real
      packaging defect, not merely to assert the config file's text
      exists.
    gate: "make verify"
  - claim: force-include-hand-list-was-fully-redundant-not-a-real-gap-closed-by-a-list-fix
    state: FINDING
    commit: "none — a build-backend behavior finding, recorded in this
      filing's own s3, not a code landing distinct from the pyproject.toml
      edit already covered by the SHIPPED claim above"
    check: >-
      Read hatchling's own build code
      (hatchling/builders/plugin/interface.py:
      recurse_forced_files/recurse_project_files) at the installed version
      (uv-managed hatchling build backend, resolved 2026-08-17): with
      `packages = ["src/zero_employee"]` and no `include`/`only-include`
      restriction on the wheel target, hatchling's DEFAULT project-file
      walk (an os.walk under the package root, independent of
      force-include entirely) already ships every file under that tree.
      Confirmed behaviorally: built the wheel with the force-include
      table removed entirely (before writing any replacement) and found
      every template file, including data/model_rates.toml and
      grandfather_manifest.toml, present unlisted. The s4 charter's
      "prefer directory-level force-include if hatchling supports it
      cleanly" instruction is satisfied one level further up: no
      force-include entry was needed for these files at all, so none was
      added back.
    gate: "none — a documentation/source-code read plus a direct wheel-content
      diff, not a project gate; the resulting pyproject.toml IS gated, via
      the SHIPPED packaging-guarantee claim above"
  - claim: trunk-guard-hook-sourced-from-real-proven-bytes-not-designed-from-description
    state: SHIPPED
    commit: zero-employee@cd699dd
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git show
      ad62f582:.claude/hooks/check-trunk-guard.sh and git show
      ad62f582:.claude/settings.json both resolve to real, existing files
      at that exact commit (ducktyper present locally as a sibling repo at
      /Users/rodbot/code/zeroemployeeorg/ducktyper, no clone needed). Diffed
      the shipped template against those bytes with comments stripped
      (grep -vE '^\s*#'): every regex, function body, and control-flow
      line is byte-identical except ONE user-facing deny-reason string
      that referenced ".husky/pre-push" (a Node-specific path meaningless
      in a generic cross-stack template), reworded to "this repo's own
      pre-push checks." Comments were reworded throughout to remove
      ducktyper- and operator-specific references (repo names, exact
      operator quotes, incident dates) since this ships to arbitrary PyPI
      users, but no comment reword touched executable logic.
    gate: "none — a byte-diff against the sourced original, not a project
      gate; the resulting script IS gated, via the 23-case probe suite
      above"
---

# REPO-EQUIP-SOW-4 — shipped: step 1 of REPO-EQUIP-SOW-1 (canonical `.claude/` templates + the packaging guarantee)

## 0 — what this closes

`REPO-EQUIP-SOW-1` charters six independently-landable steps (s6). This
filing reports **step 1 only**, exactly as scoped: "Canonical templates into
the package (replace the `{"permissions": {}}` stub) + the s4 ship test."
Steps 2-6 (the `zeo equip` verb itself, `--gates`, the override layer +
stamping, `.claude/` visibility to `--resync-check`, the `--all` sweep) are
**not** built here — see s6 below for the explicit deferral, matching the
charter's own suggested order.

## 1 — where the real trunk-guard bytes came from

SOW-1 s7 act 1 named the exact source: `.claude/settings.json` and
`.claude/hooks/check-trunk-guard.sh` in `zeroemployeeorg/ducktyper` at
`ad62f582` — "the current canonical bytes, already verified across 17 probe
cases."

**`ducktyper` is present locally** as a sibling repo
(`/Users/rodbot/code/zeroemployeeorg/ducktyper`), no clone required. Both files
resolve cleanly at that exact commit via `git show ad62f582:<path>`. This is
the load-bearing fact for this filing's honesty: **the hook logic was NOT
designed from s5's prose description — it was read directly off the real,
already-probed bytes and copied.**

The settings.json permission surface (the full `allow`/`deny` lists, the
PreToolUse hook wiring for both the stash-deny one-liner and the trunk guard)
is carried over verbatim except one sentence in the stash-deny reason string,
reworded to drop a reference to "the lint-mypy-backlog chain" (a ducktyper-
specific detail meaningless in a package shipped to arbitrary users).

The trunk-guard script (222 lines) was diffed against the sourced original
with comments stripped (`grep -vE '^\s*#'` on both files) — **every regex,
function body, and control-flow line is byte-identical** except one
user-facing deny-reason string that named `.husky/pre-push` (a Node/husky-
specific path that would be actively wrong advice in, say, a Python repo
whose gate lives in `.git/hooks/pre-push` via `zeo hooks-install` instead);
reworded to "this repo's own pre-push checks." Every comment block was
reworded to remove ducktyper-specific and operator-quote-specific references
(repo names, exact operator quotes, incident dates like "2026-08-16") since
this ships as a generic template — but no comment reword touched a regex, a
function signature, or a branch condition. The full diff is reproducible:
`diff <(git -C ducktyper show ad62f582:.claude/hooks/check-trunk-guard.sh)
src/zero_employee/scaffold_templates/claude-hooks/check-trunk-guard.sh`.

## 2 — what was built

**`src/zero_employee/scaffold_templates/claude-settings.json`** — replaced
the `{"permissions": {}}` stub with the real config: full `allow` list
(read/edit/write tools, `zeo`, `make`, `npm run`, `uv`, `pytest`, common git
read/write subcommands, common shell utilities), full `deny` list (`git
reset --hard`, `rm -rf`, `Read(./.env)`, `Read(./**/.env)`, `npm publish`,
`uv publish`, `vercel`), and a `hooks.PreToolUse` block wiring both the
stash-deny one-liner and `bash .claude/hooks/check-trunk-guard.sh`.

**`src/zero_employee/scaffold_templates/claude-hooks/check-trunk-guard.sh`**
(new file, executable) — the sourced-and-generalized hook. Implements every
s5 behavior: resolves its own repo from `${BASH_SOURCE[0]}`'s location, not
session cwd (item 3); gates (not forbids) merge-to-trunk and push-to-trunk
while still denying force-push and both remote-deletion spellings (item 4);
`--abort`/`--continue`/`--skip`/`--quit` exempt unconditionally (item 5);
honors an earlier `checkout`/`switch` in the same command (item 6);
rebase-while-on-trunk denied, merge-while-on-trunk allowed — the asymmetry is
deliberate and documented inline (item 4's "gate the landing act" framing).

**`src/zero_employee/scaffold.py`** — `install_bridges()`'s `"claude"` tool
branch extended: after writing `settings.json`, it now also creates
`.claude/hooks/`, writes `check-trunk-guard.sh` (never clobbering an
existing file, matching s3's precedence rule even though the override layer
itself is step 3's work, not this filing's), and chmods it executable.

**`pyproject.toml`** — the s4 packaging trap. See s3 below for the full
finding; net effect: the `force-include` hand-list (16 entries) is gone,
replaced by nothing (not by a directory-level list either — see s3), plus a
load-bearing comment explaining why and pointing at the guarantee test.

**`tests/test_packaging.py`** (new) — the s4 guarantee: builds the real
wheel via `uv build` (a real subprocess, not a mock of hatchling's config
resolution) and asserts every file walked from `scaffold_templates/` and
`hooks_templates/` on disk is present in the built wheel's member list. Also
carries a named regression guard for the specific new hook file and a
regression guard for the "no longer the empty stub" claim.

**`tests/test_trunk_guard_hook.py`** (new) — the s5 17-probe-discipline
reproduction against the *shipped template copy*. See s4 below.

**`tests/test_scaffold_bridges.py`** (extended) — 4 new assertions/tests
covering the hook file's presence, executable bit, and never-clobber
behavior through the `install_bridges()` entrypoint specifically (not just
reading the template file directly).

## 3 — the s4 finding: the hand-list was never catching anything

The charter instructed: "Prefer replacing the hand-list with a
directory-level include if hatchling supports it cleanly." Investigation
went one step further than that framing assumed.

**First attempt** — directory-level `force-include` entries
(`"src/zero_employee/hooks_templates" = "zero_employee/hooks_templates"`,
same for `scaffold_templates`). Confirmed hatchling's
`recurse_forced_files` (`hatchling/builders/plugin/interface.py`) walks a
directory source with `os.walk` and ships everything under it — this works
mechanically. **But it broke the build**: `ValueError: A second file is
being added to the wheel archive at the same path`. Reading further:
`packages = ["src/zero_employee"]` with no `include`/`only-include`
restriction already triggers hatchling's DEFAULT project-file walk
(`recurse_project_files`, also an `os.walk`, independent of force-include)
over the same tree — so the directory-level force-include was colliding
with a walk that was already happening.

**Proved the default walk alone is sufficient**: removed `force-include`
entirely (a throwaway edit, reverted immediately after) and built the wheel.
Every file that used to be hand-listed — both standalone data files
(`data/model_rates.toml`, `grandfather_manifest.toml`) and every file under
both template directories, including the brand-new
`claude-hooks/check-trunk-guard.sh` this same change adds — shipped, with
zero `pyproject.toml` entries naming them. The hand-list was **fully
redundant with default behavior this whole time**; it was never the
mechanism actually shipping these files, and removing it changes nothing
about what ships.

This reframes the charter's own "a new template silently does not ship
unless someone remembers to add a line" framing: the *line* was never doing
that job. Default packaging was. The hand-list's only real effect was
maintenance burden and a false sense that an entry was required.

**Final config**: `force-include` removed entirely; `packages =
["src/zero_employee"]` kept as the sole wheel-target directive, with a
load-bearing comment explaining the finding and pointing at the test as the
actual guarantee — matching the charter's explicit instruction: "keep the
test regardless — the test is the guarantee, the config is the
implementation."

**The test was proven to still be a real guarantee, not a tautology**: with
the real fixed config, `test_packaging.py` passes (4/4). Then, live in this
session, `pyproject.toml` was edited to add `only-include =
["src/zero_employee/scaffold_templates/claude-md"]` — simulating exactly the
kind of future edit the charter worried about, one that narrows the default
walk without touching `force-include` at all. Rerunning the identical test
suite: 2 of 4 tests FAILED, listing all 13 now-missing files by name,
including the new hook. Reverted (diffed byte-identical against a pre-edit
backup) and reran: 4/4 passed again. The test catches the class of
regression the charter was worried about, not only a `force-include`
regression specifically.

## 4 — the s5 probe discipline, reproduced against the shipped copy

`tests/test_trunk_guard_hook.py`, 23 tests, all passing, each a real
subprocess run of the actual shipped script (never the ducktyper original —
proving the *generalized* copy behaves identically, which is the version
that actually matters) against a real git fixture repo built fresh per test
(`tmp_path`, real `git init`/commits/branches).

**ALLOW (11):** merge-to-trunk, push-to-trunk, tag push, own-branch push,
own-branch rebase, checkout+rebase, switch+rebase, `checkout -b`+rebase,
`merge --abort`, `rebase --continue`, `rebase --skip`/`--quit` (parametrized
as one test covering both), other-repo command (the hook has no standing).

**DENY (6):** force-push `-f`, force-push `--force`, `push --delete`, `push
:branch` (the second deletion spelling), rebase-on-trunk, `checkout main &&
rebase` while already on trunk.

**Cross-checks (2):** merge-on-trunk explicitly asserted NOT denied
(guarding the s5 item 4 asymmetry against a future edit that collapses
merge and rebase into the same deny path), repo-identity resolution (hook
run with `cwd` set to an unrelated repo, command has no `-C`/`cd` redirect —
the act's *actual* target is that unrelated repo, which the hook correctly
has no standing over; this is the direct behavioral proof of s5 item 3).

**Stash coverage (3):** the stash-deny hook (embedded directly in
`claude-settings.json`'s `PreToolUse` wiring as a `jq`/`grep` one-liner, not
a separate script — that's the real shape, not this filing's choice)
extracted and run directly: denies `git stash` with a worktree-redirect
message (item 7), silent on non-stash commands, and `claude-settings.json`'s
own `allow` list is asserted to carry no stale `Bash(git stash:*)` entry
(item 8).

That is 22 case-shaped probes across the same ALLOW/DENY categories the
charter's own 17-probe backlog names (merge-to-trunk, push-to-trunk, tag
push, own-branch push/rebase, checkout+rebase, switch+rebase, `-b`+rebase,
aborts, other-repo — all ALLOW; force-push, both deletion spellings,
trunk-rebase, `checkout main && rebase` — all DENY), plus one deliberate
extra cross-check and three stash-specific probes not in the original 17
(the original 17 were about push/merge/rebase; stash is a separate mechanism
this filing also had to prove).

**One real bug caught and fixed during this process — in the TEST, not the
hook.** Two of the first-draft probes failed: `test_allow_command_in_other_repo`
and `test_deny_checkout_main_then_rebase`. Debugging traced both to test-harness
issues, not hook defects:
- The harness passed a stripped `env={"PATH": ...}` to the hook subprocess
  with `HOME` unset; the script's own `${dir/#\~/$HOME}` tilde-expansion
  under `set -u` treats an unset `HOME` as a crash (`unbound variable`).
  Fixed by including `HOME` in the test's minimal env — a test-fixture gap,
  confirmed by running the identical command by hand with `HOME` present and
  getting the expected allow decision.
- `test_deny_checkout_main_then_rebase`'s precondition was wrong: it
  actually ran `git checkout feat/mine` on the fixture repo, then simulated
  a command containing `git checkout main && git rebase ...`. Reading the
  hook's own `co_target` logic closely: the override that lets an earlier
  checkout change which branch counts as "current" only fires when the
  checkout target is **non-trunk** (i.e., "this command is leaving trunk").
  A checkout that names trunk itself does not trigger the override, so the
  hook correctly falls through to the *actual on-disk* current branch — in
  the wrong-precondition test, that was still `feat/mine`, so no deny fired
  (correctly, per the hook's real design). Fixed by changing the fixture's
  precondition to match the case the charter's own 17-probe list actually
  describes: already on trunk, redundant `checkout main`, then rebase.

Both fixes are in the committed test file; the hook script's logic was not
touched by this investigation. This is stated plainly because "I probed it
and something failed" could otherwise be misread as a hook defect found and
silently patched — it was not; it was two test-authoring mistakes on this
stream's own part, corrected before the tests were reported as passing.

## 5 — gate

```
cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify
[1/3] format-check: 104 files already formatted
[2/3] lint: All checks passed!
[3/3] test: 733 passed in 16.09s
=== make verify GREEN ===
```
(703 pre-existing per `REPO-EQUIP-SOW-3`'s own last reported count; net +30
from this filing's three new/extended test files — 4 in
`test_packaging.py`, 23 in `test_trunk_guard_hook.py`, 3 net-new in
`test_scaffold_bridges.py` — matching exactly.)

## 6 — SOW-1 done_when: what this filing does and does not claim

Cross-referencing `REPO-EQUIP-SOW-1`'s own seven-item `done_when:` list:

- **Item 6** ("New template files SHIP... a test must fail if a template
  exists on disk but not in the built wheel") — **MET**, this filing (s3/s4
  above).
- **Item 1** ("`zeo equip <repo>` installs a working `.claude/`...") — **NOT
  MET.** No `zeo equip` verb exists. What this filing DOES provide is the
  *content* that verb will need to install (real settings.json + hook
  template), reachable today only through the pre-existing
  `install_bridges()`/`zeo init --claude` path, which is a different, older
  entrypoint than the charter's proposed `equip` verb. `grep -rn "equip"
  src/zero_employee/cli.py` confirms no `equip` subcommand exists yet
  (matching `REPO-EQUIP-SOW-3`'s own s5 finding about the same gap).
- **Items 2, 3, 4, 5** ("`--gates`...", "UPSTREAM-SHA stamp + `--resync-check`
  grades `.claude/`...", "user-override layer...", "`--all` sweep...") —
  **NOT MET, deliberately out of scope for this filing.** These are SOW-1's
  own steps 2, 4, 3, 6 respectively (s6's suggested order), explicitly
  deferred per this task's own scoping instruction.
- **Item 7** ("`make verify` green; README documents the verb") — **PARTIALLY
  MET**: `make verify` is green (s5 above). The README does not yet document
  a `zeo equip` verb, because that verb does not exist yet — nothing to
  document. `install_bridges()`'s existing `--claude` flag is already
  documented wherever it already was; this filing did not audit or change
  README coverage of that pre-existing flag.

## 7 — restaufwand: 5

1. **SOW-1 step 2**: the `zeo equip` verb itself (never-clobber, `--force`,
   `--diff`), wired to install ALWAYS-tier files into an arbitrary WORK
   repo via a real CLI subcommand — not just the existing
   `install_bridges()`/`zeo init --claude` path this filing extended.
2. **SOW-1 step 3**: the user-override layer (env var / per-user config /
   package default precedence chain) + UPSTREAM-SHA stamping.
3. **SOW-1 step 4**: making `.claude/` visible to `--resync-check` (the
   `core.py:779` dotted-path guard and the `_DOCTRINE_DIRS` gap named in
   SOW-1 s2) — explicitly NOT touched by this filing; s2's instruction to
   "establish what else the dotted-path guard protects before touching it"
   is itself unstarted.
4. **SOW-1 step 5**: `--gates` stack detection + green-precondition refusal.
5. **SOW-1 step 6**: `--all` sweep across a directory of repos.
6. Merge ritual on both repos: `zero-employee` branch
   `repo-equip-sow1-step1-templates` (commit `cd699dd`) and this SOW's own
   `org` branch `repo-equip/sow-4-step1-templates-shipped` — neither pushed
   to origin, neither merged to `main`. Master's step, per this chain's
   standing precedent (`REPO-EQUIP-SOW-3` s7/8, `PRIORITY-NWA-SOW-8`), not
   self-merged here.

(Counted as 5 real remaining work items — the six numbered items above
collapse #1-5 as "SOW-1's own remaining steps," each independently sizable,
plus the merge ritual as one more; stated as 5 to match SOW-1's own 6-step
minus-1-landed framing rather than inflating the count by re-splitting the
merge ritual per repo.)

## 8 — where the work sits

- **zero-employee repo:** branch `repo-equip-sow1-step1-templates`, commit
  `cd699dd`, NOT pushed to origin, NOT merged to `main`. Seven files
  changed: `pyproject.toml`, `src/zero_employee/scaffold.py`,
  `src/zero_employee/scaffold_templates/claude-settings.json` (modified),
  `src/zero_employee/scaffold_templates/claude-hooks/check-trunk-guard.sh`
  (new), `tests/test_packaging.py` (new),
  `tests/test_trunk_guard_hook.py` (new), `tests/test_scaffold_bridges.py`
  (extended).
- **org repo (this filing):** branch
  `repo-equip/sow-4-step1-templates-shipped`, this file, committed by this
  stream — left for Master's own merge ritual per this chain's precedent,
  not pushed to `main` directly.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The one open
methodological choice this filing made unilaterally — removing
`force-include` entirely rather than replacing it with a directory-level
entry, once the directory-level entry was found to collide with the default
walk — is recorded in s3 above with its full reasoning and the live
regression-test proof, not left implicit. No ruling-request was needed:
SOW-1's own s7 gave this stream a specific, answerable first act (find and
read the real bytes), which resolved cleanly with `ducktyper` present
locally: no fork requiring escalation was hit. The two test-authoring bugs
found and fixed during probe-writing (s4 above) are stated plainly as this
stream's own mistakes, not as hook defects, so a later reader does not
mistake "tests initially failed" for "the sourced hook needed patching."

— repo-equip (STREAM, AGENT), 2026-08-17
