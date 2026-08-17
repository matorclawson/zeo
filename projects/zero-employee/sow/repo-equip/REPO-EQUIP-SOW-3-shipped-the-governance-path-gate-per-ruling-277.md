---
sow: repo-equip
project: zero-employee
n: 3
rev: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: "ruling: 277"
requested_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: repo-equip/ruling-277-governance-path-gate
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 4713551
done_when: "met this rev: run_pretooluse_git WARNs (never blocks) on a staged commit
  touching a governance-class path (.claude/**, CLAUDE.md, tools/hooks/**) with no
  SOW-shaped citation in the commit message, naming exactly which paths triggered
  it; a MIXED commit (governance + source paths) still warns; three uncited
  governance-path commits from the same git author within one Claude Code session
  (keyed by the PreToolUse payload's own session_id) escalate the message to name
  RULING-277 and recommend stop-and-file; a regression test reproduces the exact
  RULING-277 s0 incident shape and confirms it now warns; make verify green.
  NOT yet met: merge to trunk in either repo and Master's independent
  re-verification (this filing's own restaufwand); zeo equip's ALWAYS tier row
  (REPO-EQUIP-SOW-1 has not landed a zeo equip verb yet, named explicit below)."
restaufwand: 2
ledger:
  - claim: governance-path-warn-gate-built-and-tested
    state: SHIPPED
    commit: zero-employee@4713551
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify ->
      format-check clean, lint clean, 703 passed in 11.87s (was 693 before this
      session). Specifically new tests in tests/test_hooks_install.py:
      test_pretooluse_git_allows_source_only_commit,
      test_pretooluse_git_allows_governance_path_with_sow_citation,
      test_pretooluse_git_allows_governance_path_with_sow_path_citation,
      test_pretooluse_git_warns_on_uncited_settings_json_ruling_277_regression,
      test_pretooluse_git_warns_on_uncited_claude_md,
      test_pretooluse_git_warns_on_uncited_tools_hooks,
      test_pretooluse_git_warns_on_mixed_governance_and_source_paths,
      test_pretooluse_git_escalates_on_third_uncited_commit_same_author_same_session,
      test_pretooluse_git_escalation_counter_is_scoped_per_session,
      test_pretooluse_git_bypass_command_still_short_circuits -- all pass,
      direct behavioral proof against a real git repo fixture (pytest tmp_path +
      subprocess git), not a read of the code. The regression test reproduces
      RULING-277 s0's literal incident commit message
      ("chore(claude): standardize .claude/settings.json across the three seat
      repos", touching only .claude/settings.json, no citation) and confirms it
      now warns via WARN [RULING-277] in stderr.
    gate: "make verify"
  - claim: pretooluse-payload-session-id-confirmed-not-assumed
    state: FINDING
    commit: "none — a documentation read, not a code landing"
    check: >-
      WebFetch of https://code.claude.com/docs/en/hooks (redirected from
      docs.claude.com/en/docs/claude-code/hooks): session_id is listed as a
      COMMON field present on every hook payload, PreToolUse included -- not
      PreToolUse-specific, and not something that needs deriving from
      transcript_path the way run_stop's cost-log code does. This resolved SOW-2
      s2's own named design gap by inspection of the actual payload shape, per
      the charter's explicit "read the actual hook payload first" instruction
      (s4 act 2), rather than picking the cleanest-sounding of its three named
      candidates blind.
    gate: "none — a documentation lookup, not a code gate; the resulting design
      choice IS gated, via the SHIPPED claim above (make verify)"
---

# REPO-EQUIP-SOW-3 — shipped: the governance-path gate, per RULING-277

## 0 — what this closes

`REPO-EQUIP-SOW-2` chartered the fix `RULING-277` ruled for the 2026-08-16
`.claude/settings.json` cross-repo hand-sync incident: a PreToolUse WARN (not
block) when a staged commit touches a governance-class path with no
SOW-shaped citation. This filing reports that gate **built, tested, and gated
green on a feature branch — not yet merged to trunk.** Per this chain's own
merge-ritual discipline (mirroring `PRIORITY-NWA-SOW-8`'s precedent), Master
independently re-verifies and performs the merge; this filing does not claim
that step.

## 1 — s2 resolved: session_id, not transcript_path, not a state-free heuristic

SOW-2 s2 named three candidates for "how do I persist an uncited-warning count
across otherwise-stateless PreToolUse invocations" and explicitly required
resolving it by **reading the actual hook payload**, not by picking the
cleanest-sounding option blind.

Read directly (`WebFetch` against Claude Code's own hooks documentation,
`code.claude.com/docs/en/hooks`, reached via a redirect from
`docs.claude.com/en/docs/claude-code/hooks`): `session_id` is a **common
field**, present on every hook event including `PreToolUse` — not something
that needs deriving from `transcript_path` the way `run_stop`'s cost-log code
does (`run_stop` only reads `transcript_path` because it needs the transcript
*file itself* to parse token usage; `session_id` is a separate, simpler,
directly-present field on the same payload).

**Chosen mechanism:** a small JSON state file at
`<git-common-dir>/zeo-governance-warns.json` (resolved via
`git rev-parse --git-common-dir`, worktree-safe), keyed first by `session_id`
then by git author (`git config user.email`, falling back to `user.name`).
`_bump_governance_warn_count()` in `hooks.py` increments and persists this on
every uncited governance-path commit; a fresh session naturally starts at
zero because it carries a fresh `session_id`.

**Why not the other two candidates named in SOW-2 s2:**
- A flat, never-resetting counter under `.git/zeo-governance-warns` (SOW-2's
  first-named candidate) was explicitly flagged there as "probably wrong, a
  long-lived repo would escalate once and never again meaningfully" — a
  session-keyed file avoids exactly that failure without giving up
  persistence.
- A git-log-window heuristic ("3rd governance commit in the last N commits on
  this branch") redefines "session" as "recent history," which RULING-277 s3
  did not ask for (it names a SESSION escalating, mirroring RULING-217's
  abstention-floor shape) and risks over/under-firing relative to what an
  actual Claude Code session boundary means.

The state file is advisory bookkeeping, not doctrine — it can grow across many
sessions over time (each entry is a tiny `author -> int` map), and pruning is
a cheap future follow-up, not a correctness gap. `_bump_governance_warn_count`
fails open (returns `1`, i.e. "treat as first warning") if the file can't be
read or written, matching the hook's overall fail-open contract.

## 2 — what was built

`src/zero_employee/hooks.py`:
- `_GOVERNANCE_PATH_RE` — hardcoded match on `.claude/**`, `CLAUDE.md` (any
  depth), `tools/hooks/**`. No per-repo-declared list, per RULING-277 s4 /
  SOW-2 s3's explicit scope boundary.
- `_SOW_CITATION_RE` — a `sow/` path, a bare `SOW-NN` token, or a
  `<stream>#<n>` token, case-insensitive, matching SOW-2 done_when item 1's
  literal citation shape.
- `_extract_tool_command` / `_extract_commit_message` — pull the pending
  commit message out of the PreToolUse payload's `tool_input.command` string
  (the commit hasn't happened yet when this hook fires, so there is no
  committed message to read from git — only the proposed command line).
  Handles repeated `-m` (git's own concatenation-with-blank-lines behavior)
  and `-F`/`--file=`.
- `_git_dir` / `_git_author` / `_bump_governance_warn_count` — the session-id
  persistence mechanism from s1 above.
- `run_pretooluse_git` extended: on `git commit`, checks staged paths against
  the governance-path regex; if any hit and the pending message carries no
  citation, prints `WARN [RULING-277]:` naming exactly which staged paths
  triggered it, then bumps and checks the session/author warn count — at
  `_ESCALATE_AT = 3` it additionally prints `ESCALATE [RULING-277]:` naming
  the ruling and recommending stop-and-file. **Never returns non-zero for
  this check; the function's return value is unconditionally 0** — WARN-only,
  no block path exists in the code at all, not merely defaulted off.

No `--strict` flag, no block behavior, no per-repo-declared path list, no
`work_repo`-identity matching, no `org/` restructure — none of RULING-277 s4 /
SOW-2 s3's explicit non-scope was built.

## 3 — tests (`tests/test_hooks_install.py`, 10 new)

All ten run against a real git repo fixture (`_governance_repo`: `git init` +
`user.email`/`user.name` config + an initial commit, deliberately NOT built as
a `claude-md/CLAUDE.md` corpus — RULING-277's incident happened inside
ordinary work repos, not the org sows corpus) and a real PreToolUse-shaped
JSON payload (`_payload()`, carrying `session_id` + `tool_input.command`).

ALLOW: `test_pretooluse_git_allows_source_only_commit`,
`test_pretooluse_git_allows_governance_path_with_sow_citation` (a `SOW-NN`
citation), `test_pretooluse_git_allows_governance_path_with_sow_path_citation`
(a `sow/` path citation).

WARN: `test_pretooluse_git_warns_on_uncited_settings_json_ruling_277_regression`
(the direct regression — see s4 below), `test_pretooluse_git_warns_on_uncited_claude_md`,
`test_pretooluse_git_warns_on_uncited_tools_hooks`,
`test_pretooluse_git_warns_on_mixed_governance_and_source_paths` (a commit
spanning BOTH a governance path and an ordinary source file still warns — the
mix does not exempt it, per done_when item 3's explicit requirement).

ESCALATE: `test_pretooluse_git_escalates_on_third_uncited_commit_same_author_same_session`
(three uncited commits, same `session_id`, same author — the third and only
the third carries `ESCALATE [RULING-277]`), plus
`test_pretooluse_git_escalation_counter_is_scoped_per_session` (a DIFFERENT
`session_id` does not inherit another session's count — proves the chosen
persistence mechanism actually delivers session-scoping, not just a global
counter with extra steps).

Plus `test_pretooluse_git_bypass_command_still_short_circuits`, confirming the
pre-existing non-git-commit fast path is untouched.

## 4 — the regression test, verbatim shape match to RULING-277 s0

`test_pretooluse_git_warns_on_uncited_settings_json_ruling_277_regression`
stages only `.claude/settings.json` and commits with the message
`"chore(claude): standardize .claude/settings.json across the three seat
repos"` — the real incident's own commit message, verified independently in
RULING-277 s0 (`quackverse` commit `28bead2c`, `ducktyper` commit `8acd83cd`,
same message, same author, same timestamp). Asserts `rc == 0` (WARN never
blocks) and `"WARN [RULING-277]"` + `".claude/settings.json"` in stderr.

## 5 — `zeo equip`'s ALWAYS tier: deferred, and why

`REPO-EQUIP-SOW-1` has not landed a `zeo equip` verb — confirmed by direct
search (`grep -rn "equip" src/zero_employee/cli.py` returns nothing; no
`equip` subcommand exists in `_cmd_hooks` or `main`'s dispatch table). SOW-2
done_when item 4 ("zeo equip's ALWAYS tier installs this alongside the trunk
guard") cannot be built against a verb that does not exist yet.

**What was verified instead:** the new check is reachable today via the
*existing* entrypoint chain with zero additional wiring. `hooks_install()`
already writes `tools/hooks/cc-pretooluse-git.sh` into any corpus/repo it's
run against; that stub execs `zeo hooks pretooluse-git`, which now runs the
governance-path gate unconditionally as part of its existing logic. Any repo
whose `.claude/settings.json` wires a `PreToolUse` hook to
`tools/hooks/cc-pretooluse-git.sh` (the standard shape `hooks_install`
produces) picks up this gate automatically, with no new installer and no new
CLI subcommand. This satisfies SOW-2 s4 act 3 / restaufwand's "if the equip
verb doesn't exist yet, just make sure the new check is reachable via the
existing `zeo hooks pretooluse-git` entrypoint" instruction directly.

**Deferred:** the literal "one more row in `zeo equip`'s ALWAYS tier table"
is left for whoever builds `REPO-EQUIP-SOW-1` — this stream did not build a
speculative `equip` verb just to add a row to it, which would be scope creep
beyond this charter.

## 6 — gate

```
cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify
[1/3] format-check: 102 files already formatted
[2/3] lint: All checks passed!
[3/3] test: 703 passed in 11.87s
=== make verify GREEN ===
```
(693 tests pre-existing this session per `PRIORITY-NWA-SOW-8`'s own last
reported count; net +10 from this stream's new file's worth of tests, matching
the 10 new `test_pretooluse_git_*` functions above.)

## 7 — restaufwand: 2

1. Merge ritual on the `zero-employee` side: rebase branch
   `repo-equip/ruling-277-governance-path-gate` (commit `4713551`) onto
   current `origin/main`, re-gate, `--no-ff` merge, gate on `main`, push —
   Master's step per this chain's standing precedent (`PRIORITY-NWA-SOW-8`
   s7/8), not self-merged here.
2. `zeo equip`'s ALWAYS-tier row (s5 above) — deferred to
   `REPO-EQUIP-SOW-1`'s own implementer, named explicitly rather than silently
   dropped.

## 8 — where the work sits

- **zero-employee repo:** branch `repo-equip/ruling-277-governance-path-gate`,
  commit `4713551`, NOT pushed to origin, NOT merged to `main`. Two files
  changed: `src/zero_employee/hooks.py`, `tests/test_hooks_install.py`.
- **org repo (this filing):** branch
  `repo-equip/sow-3-governance-path-gate-shipped`, this file, staged/committed
  by this stream — left for Master's own merge ritual per this chain's
  precedent, not pushed to `main` directly.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The s2 persistence
choice (session_id-keyed state file) is recorded above with its reasoning, not
left implicit in code comments alone (though the code comments in
`_bump_governance_warn_count`'s docstring carry the same reasoning, per this
corpus's own load-bearing-comment discipline). No ruling-request was needed —
RULING-277 already answered every open design question this charter carried
except s2, which this filing resolves by inspection rather than by escalating
a question the charter's own act 2 instructed the stream to go find the
answer to itself. The two explicitly-open cosign questions (WARN-vs-BLOCK,
hardcoded-vs-per-repo-declared path list) were left untouched, per RULING-277
s4 and SOW-2 s3's explicit instruction not to preempt Sparring.

— repo-equip (STREAM, AGENT), 2026-08-17
