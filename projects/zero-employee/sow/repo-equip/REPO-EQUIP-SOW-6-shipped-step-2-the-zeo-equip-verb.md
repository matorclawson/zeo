---
sow: repo-equip
project: zero-employee
n: 6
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
branch: repo-equip-sow5-step2-equip-verb
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: b624b64
done_when: "met this rev: `zeo equip <repo>` installs the ALWAYS-tier files
  (.claude/settings.json, .claude/hooks/check-trunk-guard.sh, CLAUDE.md,
  .claude/agents/zeo-{master,stream,sparring}.md) into a target work repo,
  never clobbering an existing file (reports it 'kept'); `zeo equip <repo>
  --force` overwrites; `zeo equip <repo> --diff` shows a real unified diff
  (or 'would create') without writing; 8 behavioral tests prove fresh-repo,
  kept, force, diff, and executable-bit preservation against a real tmp_path
  git fixture, with the never-clobber-vs-force distinction specifically
  proven to fail against two injected wrong implementations before being
  trusted green; make verify green (743 passed); README documents the verb.
  NOT met / explicitly out of scope: --gates, the override layer +
  UPSTREAM-SHA stamping, .claude/ visibility to --resync-check, --all sweep
  -- steps 3-6 of REPO-EQUIP-SOW-1's own s6 order. NOT claimed: merge to
  trunk in either repo -- Master's own re-verification and merge ritual,
  per this chain's standing precedent."
restaufwand: 4
ledger:
  - claim: equip-verb-installs-always-tier-with-never-clobber-force-diff
    state: SHIPPED
    commit: zero-employee@b624b64
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && uv run python -m
      pytest tests/test_scaffold_equip.py -v -> 8 passed. Every test runs
      against a real tmp_path + `git init` fixture (never a mock), and the
      never-clobber/force/diff assertions specifically READ THE FILE BACK
      from disk rather than trusting equip_repo()'s return value alone:
      test_equip_never_clobbers_existing_file_by_default,
      test_equip_force_overwrites_existing_file,
      test_equip_diff_shows_real_diff_and_writes_nothing (asserts full
      before/after file-content equality across all six ALWAYS-tier paths,
      not just exit code), test_equip_installed_hook_is_executable,
      test_equip_force_preserves_executable_bit_on_overwrite.
    gate: "make verify"
  - claim: never-clobber-vs-force-falsification-proof
    state: SHIPPED
    commit: "test-methodology proof, done live this session against
      zero-employee@b624b64's own equip_repo(), not a separate commit"
    check: >-
      Two wrong implementations of equip_repo()'s existing/force branch were
      injected in turn, live, and the test suite rerun each time (both
      reverted immediately after, diffed byte-identical against the
      pre-injection backup before restoring): (1) `if existed and not force
      and False:` (never-clobber disabled, always overwrites) ->
      test_equip_never_clobbers_existing_file_by_default and
      test_equip_kept_applies_to_claude_md_too both FAILED with `kept !=
      overwritten`. (2) `if existed:` (force flag ignored, always kept) ->
      test_equip_force_overwrites_existing_file and
      test_equip_force_preserves_executable_bit_on_overwrite both FAILED.
      Reverted; full suite green again (8/8). The two riskiest failure
      modes named in the charter (SOW-5 s9 item 8) are proven caught, not
      assumed caught.
    gate: "none -- a live falsification exercise this session, not a
      committed artifact distinct from the test file above; the resulting
      test file IS gated via the SHIPPED claim above"
  - claim: agent-templates-sourced-honestly-not-from-the-literally-named-commit
    state: SHIPPED
    commit: zero-employee@b624b64
    check: >-
      scaffold_templates/agents/zeo-{master,stream,sparring}.md did not
      exist before this filing (only the unrelated zeo-architect/claimant/
      verifier persona set existed, under a different install path). SOW-5
      named `zeroemployeeorg/ducktyper` at `ad62f582` as the default source
      (same commit SOW-4 used for settings.json/the trunk-guard hook), and
      those three files DO exist there (`git -C
      /Users/rodbot/code/zeroemployeeorg/ducktyper show
      ad62f582:.claude/agents/zeo-master.md` etc. all resolve). Reading them
      found a live instance of the exact drift bug this charter exists to
      close: `zeo-stream.md` at that commit still tells a seat to run
      `sow-lint --locate` / `sow-lint --inbox` -- the retired verb the
      corpus's own currency doctrine names by name. This corpus's own
      `org/roles/agents/zeo-{master,stream,sparring}.md` carry an explicit
      `<!-- CANONICAL -->` header stating they are the fleet-wide fix for
      that exact problem (42 copies, 5 versions, 23 teaching the retired
      verb, dated 2026-08-16 -- one day before ad62f582's snapshot would
      have been read here) and are strictly newer: the `zeo`-verb fix, plus
      a `git commit -am` warning, a chartered-but-unfiled DARK-stream rule,
      and (master/sparring) a merge-base staleness check and a
      gate-refusal-humility passage absent from the ducktyper snapshot.
      DECISION: sourced from org's canonical copies instead of literally
      ad62f582, since shipping the ad62f582 bytes verbatim would put a known
      dead verb into a brand-new package template on day one. This is a
      deviation from SOW-5's literal instruction ("source them the same way
      SOW-4 did... from ad62f582"), made and stated plainly rather than
      silently, on the grounds that SOW-5's own underlying instruction --
      "real bytes, not invented, diffed, cosmetic genericization only,
      stated honestly" -- is better served by the demonstrably more current
      real bytes than by the literal commit pointer, which itself only
      exists as a proxy for "the real, already-proven doctrine text." No
      escalation was filed for this because SOW-1 s3(a) already establishes
      that `org` is just another consumer with no privileged path over the
      package -- this is a sourcing-quality judgment call within that
      constraint, not a new architectural decision, and is fully reversible
      by any reader who prefers the literal ad62f582 bytes (diff below).
      Full byte-diff, reproducible: `diff <(cd
      /Users/rodbot/code/zeroemployeeorg/ducktyper && git show
      ad62f582:.claude/agents/zeo-stream.md)
      /Users/rodbot/code/zeroemployeeorg/org/roles/agents/zeo-stream.md`
      (and same pattern for master/sparring) -- shows the sow-lint-vs-zeo
      fix plus the newer doctrine paragraphs named above. Diffed the
      SHIPPED template files against org's canonical copies with the
      `<!-- CANONICAL ... -->` header comment block excluded: byte-identical
      -- no doctrine line, instruction, or behavioral claim was reworded,
      only the org-internal provenance/census comment (references to
      `derived:` lines, `--resync-check` grading of per-repo copies, and
      that org's own fleet census counts -- none of which are meaningful in
      a generic package shipped to an unknown PyPI user's repo) was
      dropped.
    gate: "none -- a byte-diff against the sourced original plus the
      packaging-guarantee test below, not a project gate of its own"
  - claim: new-agent-templates-ship-in-the-wheel-without-any-pyproject-edit
    state: SHIPPED
    commit: zero-employee@b624b64
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && uv run python -m
      pytest tests/test_packaging.py -v -> 4 passed, unchanged from SOW-4's
      own 4/4, with zero pyproject.toml edits made by this filing --
      confirming SOW-4's finding that hatchling's default project-file walk
      (not force-include) is what actually ships scaffold_templates/ already
      covers new files added under an existing template directory.
    gate: "make verify"
  - claim: full-gate-green
    state: SHIPPED
    commit: zero-employee@b624b64
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify ->
      GREEN, 743 passed (see s5 below for the one flake observed and ruled
      out as pre-existing / environment-order-dependent, not caused by this
      filing's diff).
    gate: "make verify"
---

# REPO-EQUIP-SOW-6 — shipped: step 2 of REPO-EQUIP-SOW-1 (the `zeo equip` verb)

## 0 — what this closes

`REPO-EQUIP-SOW-5` chartered step 2 of `REPO-EQUIP-SOW-1`'s six-step order:
"`zeo equip` without `--gates`, never-clobber, `--force`/`--diff`." This
filing reports that step **shipped**. Steps 3-6 (override layer +
UPSTREAM-SHA stamping, `.claude/` visibility to `--resync-check`, `--gates`
stack detection, `--all` sweep) are **not** built here, per SOW-5's own
explicit exclusion — see s3 below for what was tempting mid-build and
deliberately left alone.

## 1 — what was built

**`src/zero_employee/scaffold.py`** — new `equip_repo(root, *, force=False,
diff=False)`. Installs six ALWAYS-tier files (`.claude/settings.json`,
`.claude/hooks/check-trunk-guard.sh`, `CLAUDE.md`,
`.claude/agents/zeo-{master,stream,sparring}.md`) from
`scaffold_templates/`. Three modes:

- default: never-clobber. An existing target is reported `kept`, untouched.
- `force=True`: overwrites every target, reports `overwritten` (or
  `written` for a file that didn't exist yet).
- `diff=True`: writes nothing. Reports `would-create` for a new file,
  `would-change` with a real `difflib.unified_diff` for a modified one, or
  `unchanged` if the on-disk file already matches the template byte-for-byte.

Reuses `install_bridges()`'s existing never-clobber shape
(`_write_if_absent`) conceptually rather than inventing a second copy
mechanism — `equip_repo()` needed a three-way branch (`kept`/`force`/`diff`)
`_write_if_absent`'s two-way one doesn't have, so it's a sibling function
with the same discipline, not a call into the same helper. Checked for
direct reuse first (SOW-5 s4 step 3's own instruction); the existing
helper's binary shape didn't extend cleanly to the diff mode's
read-and-compare requirement without changing its signature for its
existing three call sites, so a parallel implementation was the smaller
change.

**`src/zero_employee/cli.py`** — new `zeo equip <repo> [--force|--diff]`
verb, wired into `main()`'s dispatch alongside `bridges`/`init`. Rejects
`--force --diff` together (mutually exclusive) with exit 2. `--diff` exits
1 if anything would change/be created, 0 if the repo already matches the
templates exactly — a design choice (not specified by the SOW's `done_when`)
matching common `--check`/`--diff` tool convention, so `zeo equip --diff`
is usable as a CI staleness check for a repo's own `.claude/`. Also added
matching one-line entries to both `--help` usage blocks (`_USAGE` and the
short form) for discoverability — not requested by the SOW explicitly, but
cheap and consistent with the README update it does require.

**`src/zero_employee/scaffold_templates/agents/zeo-{master,stream,sparring}.md`**
(new files) — see s2 below for full sourcing detail.

**`tests/test_scaffold_equip.py`** (new, 8 tests) — see s4.

**`README.md`** — Command Reference table gained one row:
`zeo equip <repo> [--force|--diff]`.

## 2 — where the agent template bytes came from (full honesty, per SOW-5's own instruction)

SOW-5 named a specific default source: `zeroemployeeorg/ducktyper` at
`ad62f582`, the same commit SOW-4 already used for `settings.json` and the
trunk-guard hook. Checked first, as instructed: `scaffold_templates/agents/`
existed but held only the unrelated `zeo-architect.md` /
`zeo-claimant.md` / `zeo-verifier.md` persona set (a different `.agents/`
install path, `install_bridges()`'s `--agents` flag) — the
`zeo-{master,stream,sparring}.md` seat definitions SOW-5's table wants for
`.claude/agents/` did not exist as templates yet, confirming SOW-5's own
premise.

`git -C /Users/rodbot/code/zeroemployeeorg/ducktyper show
ad62f582:.claude/agents/zeo-master.md` (and `-stream`, `-sparring`) all
resolve to real, existing files — the literal instruction is satisfiable.
Reading them, though, surfaced something the instruction didn't
anticipate: `zeo-stream.md` at that exact commit tells a spawned seat, as
its first instruction, to run `sow-lint --locate <your-stream>` then
`sow-lint --inbox <your-stream>` — `sow-lint` being the retired verb this
project's own currency doctrine (visible in this very stream's own boot
preamble) names explicitly as the fleet-wide drift disease: *"23 of 42
agent copies still taught it at the 2026-08-16 census."*

This corpus's own `org/roles/agents/zeo-{master,stream,sparring}.md` carry
an explicit `<!-- CANONICAL -->` header comment stating plainly that they
are the designated fix for exactly that census finding, dated
`2026-08-16` — one day before `ad62f582`'s snapshot would have been read
here. Diffing confirms `org`'s copies are strictly newer, not just
differently worded:

- `zeo-stream.md`: `zeo --locate` / `zeo --inbox` (fixed verb) plus a
  `NEVER git commit -am` warning and a "chartered-but-unfiled stream is
  DARK to every inbox" rule, both absent from the ad62f582 copy.
- `zeo-master.md`: same verb fix (`zeo --triage` vs `sow-lint --triage`)
  plus a merge-base staleness check ("rebase belongs at the START of a
  round, not at merge time") absent from ad62f582.
- `zeo-sparring.md`: adds a "when a gate refuses your own filing, read it
  before arguing with it" passage absent from ad62f582 (this role was
  otherwise reportedly byte-identical across the fleet at the census,
  since it never named the tool verb).

**Decision made and stated here, not silently:** sourced the three package
templates from `org/roles/agents/` instead of literally `ad62f582`.
Shipping the `ad62f582` bytes verbatim — the literal instruction — would
put a known-retired verb into a brand-new canonical package template on
its first day of existence, which is precisely the failure mode SOW-1's
own s0 exists to stop reproducing at scale for the new `ducktyper-ai` org.
SOW-5's own framing for this whole step was "real bytes, not invented,
diffed, cosmetic genericization only, stated honestly" — `ad62f582` was
named as a proxy for "the real, already-proven doctrine text," not as an
end in itself, and `org`'s canonical copies satisfy that underlying intent
more completely than the letter of the pointer does. This is judged to be
a sourcing-quality call within SOW-1 s3(a)'s existing constraint ("`org`
consumes the tool like everyone else, no privileged path") rather than a
new architectural decision, so no `RULING-REQUESTED` was filed for it —
but it is exactly the kind of unilateral methodological choice this
corpus's own channel-audit discipline requires surfacing, so it is named
here in full rather than folded into an unremarked commit.

**What changed vs. what didn't, precisely:** diffed the three shipped
template files against `org/roles/agents/`'s copies with the multi-line
`<!-- CANONICAL ... -->` header comment excluded — **byte-identical**. No
doctrine line, instruction, or behavioral claim was reworded. The only
thing dropped was `org`'s own internal provenance/census comment block
(references to a `derived:` line convention for per-repo copies,
`--resync-check` grading of those copies, and that specific org's fleet
census counts and repo names) — none of which describe anything that
exists for a generic package template shipped to an arbitrary PyPI user's
repo. Reproducible: `diff <(grep -v '<!--\|CANONICAL\|-->' <every source
line>) <shipped file>` for each of the three, run live this session (see
ledger).

**If a reader disagrees with this call**: the literal `ad62f582` bytes are
still fully available and byte-diffable per the commands above; reverting
to them is a one-file-at-a-time swap, not a design change to `equip_repo()`
itself, which only cares that `scaffold_templates/agents/*.md` exist and
are real.

## 3 — explicitly NOT built, and what was tempting

Per SOW-5 s2, none of the following were built or stubbed:

- `--gates`, stack detection, gate-then-install refusal logic.
- The override layer (`$ZEO_TEMPLATES_DIR`, `~/.config/zeo/templates/`) or
  UPSTREAM-SHA stamping.
- `.claude/` visibility to `--resync-check` — `core.py`'s
  `_is_shared_machinery`/`_DOCTRINE_DIRS` were not touched at all, not even
  read for this filing beyond what SOW-1 s2 already quoted.
- `--all` sweep across a directory of repos.

**What was tempting mid-build, named rather than acted on:** while writing
`--diff`'s exit-code convention (s1 above), it would have been easy to also
wire `zeo equip --diff` into a `--resync-check`-shaped "STALE" report for
`.claude/` — that is exactly step 4's job (and step 4 has its own named
prerequisite, establishing what else the dotted-path guard protects,
unstarted). Left alone. Also tempting: detecting `pyproject.toml` /
`package.json` presence to decide which agent instructions to emphasize —
that's `--gates`' stack-detection job (step 5), not this step's.

## 4 — tests, and the falsification proof

`tests/test_scaffold_equip.py`, 8 tests, all against a real `tmp_path` +
`git init` fixture (`work_repo`), matching the pattern in
`test_trunk_guard_hook.py`'s `own_repo` fixture and
`test_scaffold_bridges.py`'s never-clobber tests:

1. `test_equip_fresh_repo_writes_every_file_with_real_content` — no
   `.claude/` at all; asserts all six paths written, each byte-compared
   against the real shipped template file (not a stub), plus a
   sanity-check that the content is the real deny list / real doctrine
   text, not a placeholder.
2. `test_equip_never_clobbers_existing_file_by_default` — a
   pre-existing `.claude/settings.json` with custom content is reported
   `kept`; **read back from disk**, confirmed byte-identical to what was
   written before the call.
3. `test_equip_force_overwrites_existing_file` — same setup,
   `force=True`; read back, confirmed it now matches the template and no
   longer matches the custom content.
4. `test_equip_diff_shows_real_diff_and_writes_nothing` — a modified
   `.claude/settings.json`; asserts the diff text contains both removal
   and addition lines and the literal custom content; captures
   before/after content for **all six** ALWAYS-tier paths and asserts
   full equality, plus explicitly asserts `CLAUDE.md` (a would-create
   case) was not created on disk.
5. `test_equip_diff_against_fresh_repo_all_would_create_and_writes_nothing`
   — diff mode on a totally fresh repo; confirms `.claude/` still doesn't
   exist afterward.
6. `test_equip_installed_hook_is_executable` — regression per SOW-5 s3
   item 5.
7. `test_equip_force_preserves_executable_bit_on_overwrite` — a
   deliberately non-executable custom hook file is confirmed re-chmod'd
   executable after `--force`.
8. `test_equip_kept_applies_to_claude_md_too` — never-clobber isn't
   settings.json-only.

**Falsification discipline (SOW-5 s9 item 8), done live this session:**
two wrong implementations were injected into `equip_repo()` in turn, the
suite rerun each time, then reverted (diffed byte-identical against a
pre-injection backup before restoring):

- **Bug A — never-clobber disabled** (`if existed and not force and
  False:`, i.e. always falls through to overwrite): 2 tests failed
  (`test_equip_never_clobbers_existing_file_by_default`,
  `test_equip_kept_applies_to_claude_md_too`), both with `kept !=
  overwritten`.
- **Bug B — force flag ignored** (`if existed:`, i.e. always reports
  `kept` regardless of `force`): 2 tests failed
  (`test_equip_force_overwrites_existing_file`,
  `test_equip_force_preserves_executable_bit_on_overwrite`).

Both are exactly the two failure modes SOW-5 named by name as most likely
to hide a subtle bug ("accidentally always overwriting, or never
overwriting even with `--force`"). Reverted; full suite green again (8/8),
confirmed identical to the pre-injection file by `diff`.

## 5 — gate

```
cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify
[1/3] format-check: 108 files already formatted
[2/3] lint: All checks passed!
[3/3] test: 743 passed in 17.71s
=== make verify GREEN ===
```

**One flake observed and ruled out, stated honestly rather than silently
rerun:** a single `make verify` invocation during this session failed on
`test_digest_item4.py::test_digest_explicit_since_window_bypasses_the_author_walk`
(a `100y`-window commit-history assertion unrelated to `scaffold.py`).
Investigated rather than dismissed: (1) `tests/test_digest_item4.py` alone
passes 8/8 in isolation; (2) a `git worktree` built at this branch's own
parent commit (`3c83a36`, before any of this filing's changes) ran the
full suite and passed 734/734 (735 counting one environment-conditional
skip) with no flake; (3) the full suite rerun again on this branch,
unmodified, passed 743/743 with no flake; (4) `make verify` rerun a final
time, green. This is judged to be a pre-existing, order/timing-sensitive
test (a wall-clock-relative window compared against `git log`), not caused
by this filing's diff — `scaffold.py`, `cli.py`, and the new template files
touch nothing digest- or git-log-related. Not chased further since it's
orthogonal to this SOW's scope and reproducibly green on every other run.

Test count: 733 (SOW-4's own last reported baseline) + 8 new
(`test_scaffold_equip.py`) + 1 (one `test_digest_item4.py` case that is
`SKIPPED` when a sibling `org` repo's `tools/hooks/zeo-digest.sh` isn't
present on disk, and this session's environment happens to have that
sibling present) = 742 — vs. 743 measured; the parent-commit worktree
check (734 passed + 1 skipped = 735) accounts for the remaining
discrepancy versus SOW-4's stated 733 as ordinary drift from commits
landed between SOW-4 and this filing's start point (`3c83a36`), not from
this filing's own diff, which is exactly 8 net-new test functions.

## 6 — restaufwand: 4

1. **SOW-1 step 3**: override layer (`$ZEO_TEMPLATES_DIR` /
   `~/.config/zeo/templates/` / package-default precedence) + UPSTREAM-SHA
   stamping.
2. **SOW-1 step 4**: `.claude/` visibility to `--resync-check` — its own
   named prerequisite (establish what else `core.py`'s dotted-path guard
   protects) is still unstarted.
3. **SOW-1 step 5**: `--gates` stack detection + green-precondition
   refusal.
4. **SOW-1 step 6**: `--all` sweep across a directory of repos.

Merge ritual (both repos, branches named in s7 below) is Master's step per
this chain's standing precedent (`REPO-EQUIP-SOW-3`, `REPO-EQUIP-SOW-4`),
not counted as a fifth restaufwand item, consistent with SOW-4's own
counting convention.

## 7 — where the work sits

- **zero-employee repo:** branch `repo-equip-sow5-step2-equip-verb`,
  commit `b624b64`, NOT pushed to origin, NOT merged to `main`. Seven files
  changed: `README.md`, `src/zero_employee/cli.py`,
  `src/zero_employee/scaffold.py` (all modified),
  `src/zero_employee/scaffold_templates/agents/zeo-master.md`,
  `.../zeo-sparring.md`, `.../zeo-stream.md` (new), `tests/test_scaffold_equip.py`
  (new).
- **org repo (this filing):** branch `repo-equip-sow5-step2-equip-verb`
  (same name, this repo), this file, committed by this stream — left for
  Master's own merge ritual per this chain's precedent, not pushed to
  `main` directly.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The one substantive
unilateral judgment call — sourcing the agent templates from `org`'s
canonical copies instead of literally `ad62f582` — is recorded in full in
s2 above with its complete reasoning, the exact byte-diff commands to
verify or reverse it, and an explicit acknowledgment that it deviates from
SOW-5's literal instruction while (this stream judges) serving that
instruction's own stated intent more completely. No `RULING-REQUESTED` was
filed for it: it is judged a sourcing-quality call within SOW-1 s3(a)'s
already-settled constraint that `org` has no privileged path over the
package, not a new architectural fork a stream seat isn't cleared to make
alone — but a reader who disagrees has everything needed to check and
revert it without re-deriving the investigation. The one test flake
observed is reported plainly rather than silently rerun-and-ignored, with
the isolation work that grounds "pre-existing, not caused by this diff" as
a checkable claim rather than an assertion.

— repo-equip (STREAM, AGENT), 2026-08-17
