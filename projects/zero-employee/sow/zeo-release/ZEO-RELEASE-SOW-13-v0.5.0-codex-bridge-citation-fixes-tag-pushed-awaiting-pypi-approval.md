---
sow: zeo-release
project: zero-employee
rev: m
n: 13
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 12
requested_by: "operator directive 2026-08-21 (relayed by Master via spawn
  dispatch): release v0.5.0 covering the six real commits landed since
  v0.4.4 (68190e2 --codex bridge flag, c996c04/b873514 SPARRING-RULING
  citation fix, 2f09c88 scaffold-template resync, 4fa172a comma-separated
  resolved_by fix, 20c2f3b .master-scratch/ gitignore), following
  docs/releasing.md's checklist exactly."
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 354ae5e6694688fe1c329d3fbd6d600b62d99b7e
last_head_work_repo: 13a265ab66c0424606f411b5f38ea9762302d414
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "production publish job (gh run 32500540272, tag v0.5.0,
  headSha 13a265a) reached the pypi GitHub Environment's required-reviewer
  gate and is status=waiting on operator approval - independently confirmed
  via `gh run view 32500540272 --json status,conclusion,jobs,headSha,
  headBranch,event` showing test:completed:success, build:completed:success,
  Publish to TestPyPI:completed:skipped (correct - tag-push path), Publish
  to PyPI:waiting:. This is the correct, expected stop per
  ZEO-RELEASE-CHARTER-01 s6 and docs/releasing.md step 8/9 - this stream
  does not approve, self-approve, or route around it. Real PyPI checked and
  confirmed still shows 0.4.4 (no out-of-band publish this time, unlike
  SOW-11's s H finding) via `curl https://pypi.org/pypi/zero-employee/json`,
  and `gh run list --workflow publish.yml` shows only this stream's own two
  runs (testpypi rehearsal 32500324084, production tag-push 32500540272),
  no stray workflow_dispatch entries."
next_three_acts: ["operator approves the pypi environment deployment for
  run 32500540272", "re-run the clean-machine DoD against REAL pypi.org
  once the publish job completes (uninstall, uv tool install zero-employee
  with no index override, zeo --version -> 0.5.0, zeo --board no-corpus
  exit 2, zeo --board with ZEO_SOWS_ROOT exit 0, zeo --help exit 0)", "file
  the CLOSEOUT rev citing the completed run id and the real-PyPI DoD
  output"]
restaufwand: 1
done_when: "gh run view 32500540272 --json conclusion shows
  conclusion=success AND a fresh uv tool install zero-employee (no index
  override) resolves 0.5.0 AND the DoD commands from docs/releasing.md s9
  all match their documented expected behavior against that real install"
ledger:
  - claim: "six-commits-since-v0.4.4-verified-against-real-diffs-not-taken-on-faith"
    state: SHIPPED
    commit: self
    check: "`git log --oneline v0.4.4..HEAD` confirmed exactly 6 commits
      (68190e2, c996c04 merge, b873514, 2f09c88, 4fa172a, 20c2f3b). Read
      each commit's full `git show` diff before writing any changelog
      entry - the dispatch's own commit list was a starting pointer, not
      trusted verbatim."
    gate: "git log --oneline v0.4.4..HEAD"
  - claim: "minor-not-patch-classified-explicitly-against-releasing-mds-own-rule"
    state: SHIPPED
    commit: self
    check: "docs/releasing.md's own rule: MINOR = features (new verbs,
      non-breaking CLI additions). Read 68190e2's full diff: --codex adds
      a new CLI flag wired through _TOOL_FLAGS/normalize_tools/
      parse_tool_flags/install_bridges/--all - a real, non-breaking CLI
      surface addition, not docs or a bugfix. 0.4.4 -> 0.5.0, not 0.4.5."
    gate: "grep version pyproject.toml; read 68190e2's full diff"
  - claim: "leak-scan-run-twice-against-genuinely-fresh-wheels-both-clean"
    state: SHIPPED
    commit: self
    check: "First scan against the pre-bump 0.4.4-stamped wheel (rm -rf
      dist/, uv build, mtime cross-checked against `date`): REDACT=0,
      DECIDE=173 hits/13 files, STRUCTURAL=1 (neutered default). Rebuilt
      after the version bump and re-scanned the real 0.5.0-stamped wheel:
      identical result, REDACT=0, DECIDE=173/13 files (up from SOW-11's
      165 baseline - explained by more RULING-shaped literals in the
      citation-fix source comments and the resynced scaffold templates,
      same 13 files, no new file), STRUCTURAL=1, same neutered
      grandfather_manifest.toml default. Same classification as precedent
      (ZEO-RELEASE-SOW-3): product's own shipped doctrine citations, not a
      leak."
    gate: "org/tools/stream-instruments/zeo-wheel-leak-scan.sh
      dist/zero_employee-0.5.0-py3-none-any.whl"
  - claim: "version-bumped-changelog-written-with-real-evidentiary-detail-readme-updated-accurately"
    state: SHIPPED
    commit: "zero-employee@13a265a"
    check: "pyproject.toml version 0.4.4 -> 0.5.0 (uv.lock synced by `uv
      build`). CHANGELOG.md: new [0.5.0] section, ### Added (--codex bridge
      flag, citing codex-multi-tool-adoption SOW-02's real filename and
      describing the actual _symlink_or_fallback mechanism read from
      scaffold.py, not guessed) and ### Fixed (the two resolved_by citation
      bugs, each described from its real diff/docstring with root-cause and
      before/after; the scaffold-template resync, describing the real
      zeo-stream.md/zeo-sparring.md drift found). Deliberately did NOT add
      a changelog entry for 20c2f3b (.gitignore-only, this repo's own
      internal hygiene, not shipped in the wheel, no package-behavior
      change) - the other five commits (including the c996c04 merge
      wrapping b873514) are covered. README.md: read _symlink_or_fallback
      in scaffold.py directly (src/zero_employee/scaffold.py:223-232)
      before describing it; added --codex to the bullet list near line 39,
      a usage example (`zeo scaffold ducktyper render-pipeline --codex`)
      plus a description paragraph near the --cursor/--gemini examples, and
      to the 'Supported bridge flags' line - confirmed via grep that all
      three locations (and no others) needed the addition."
    gate: "git show 13a265a -- pyproject.toml CHANGELOG.md README.md
      uv.lock"
  - claim: "make-verify-green-886-tests-fresh-before-committing-and-again-at-both-push-and-tag-push"
    state: SHIPPED
    commit: "zero-employee@13a265a"
    check: "make verify run fresh after all four file edits, before
      committing: format-check clean, lint clean, 886 passed. Pre-push
      hook re-ran the full suite green (886 passed) on both the main push
      (13a265a) and the v0.5.0 tag push, independently confirming nothing
      drifted between the local run and either push."
    gate: "make verify"
  - claim: "committed-by-explicit-pathspec-pushed-to-main"
    state: SHIPPED
    commit: "zero-employee@13a265a"
    check: "`git diff --cached --name-only` printed before commit ->
      exactly pyproject.toml, CHANGELOG.md, README.md, uv.lock - no
      foreign file swept in, never `git commit -am`. Pushed to
      origin/main, pre-push hook green."
    gate: "git log -1 --stat 13a265a"
  - claim: "testpypi-rehearsal-real-clean-install-dod-passed-same-propagation-lag-class-as-precedent"
    state: SHIPPED
    commit: self
    check: "Read publish.yml's real `on:` triggers first (workflow_dispatch
      with a `target` choice input: testpypi/pypi/both) before invoking -
      did not guess the invocation shape. `gh workflow run publish.yml -f
      target=testpypi` -> run 32500324084, watched to completion via
      Monitor + independently re-verified via `gh run view --json
      status,conclusion,jobs`: test/build/Publish-to-TestPyPI all success,
      Publish-to-PyPI correctly skipped. Real clean-machine DoD: first `uv
      tool install --index-url test.pypi.org/simple/ --extra-index-url
      pypi.org/simple/ --index-strategy unsafe-best-match --no-cache
      zero-employee` resolved 0.4.4, not 0.5.0 - investigated via `curl
      test.pypi.org/simple/zero-employee/` (raw simple index) confirming
      absence, the same TestPyPI propagation-lag class SOW-9/10/11 already
      documented, not treated as failure. Re-checked ~15s later (0.5.0
      present), uninstalled and reinstalled -> resolved 0.5.0 correctly.
      All five DoD commands then run for real: `zeo --version` -> 0.5.0;
      `zeo --board` in an isolated `env -i`'d dir with no corpus on path ->
      exit 2, honest no-corpus message, no traceback; `ZEO_SOWS_ROOT=<real
      org corpus> zeo --board` -> exit 0, real board rendered; `zeo --help`
      -> exit 0."
    gate: "none - this IS the manual clean-machine DoD docs/releasing.md
      requires in place of an automated gate"
  - claim: "v0.5.0-tagged-pushed-production-publish-queued-awaiting-pypi-environment-approval-no-out-of-band-publish-this-time"
    state: FINDING
    commit: "zero-employee@<tag v0.5.0, pointing at 13a265a>"
    check: "`git tag -a v0.5.0 -m 'zero-employee 0.5.0'`; `git push origin
      v0.5.0` -> succeeded, pre-push hook green (886 passed). Auto-triggered
      run 32500540272 (headSha 13a265a, headBranch v0.5.0, event push).
      Polled via Monitor to the gate, then independently re-confirmed via a
      direct `gh run view 32500540272 --json status,conclusion,jobs,
      headSha,headBranch,event` call (not trusted from the monitor's own
      summary alone): test:completed:success, build:completed:success,
      Publish to TestPyPI:completed:skipped (correct), Publish to
      PyPI:waiting:, overall run status:waiting. Learning from SOW-11 s H's
      out-of-band-publish discovery, proactively checked `curl
      https://pypi.org/pypi/zero-employee/json` (still shows 0.4.4, no
      out-of-band 0.5.0) and `gh run list --workflow publish.yml`
      (contains only this stream's own two runs, testpypi rehearsal
      32500324084 and this production run - no stray workflow_dispatch
      entries this session did not create) before treating the wait as
      clean. I do not attempt to approve it, self-approve, or route around
      it - this requires the operator's own credentialed approval in the
      GitHub UI or via their own `gh` auth, per RULING-292's discipline
      (a bypass/gate-adjacent citation or action must be verified in full,
      never assumed) and this stream's own standing instruction not to
      workaround the required-reviewer gate."
    gate: "gh run view 32500540272 --json status,conclusion,jobs,headSha,
      headBranch,event"
---

# SOW — zeo-release · Rev m (n:13) · v0.5.0: `--codex` bridge flag +
two `resolved_by` citation fixes + scaffold-template resync, tag pushed,
production publish awaiting operator approval

`v0.5.0` bumps from `0.4.4` (MINOR, not PATCH — `--codex` is a real,
non-breaking new CLI flag, classified explicitly against
`docs/releasing.md`'s own PATCH/MINOR rule). Covers the six real commits
landed on `main` since `v0.4.4`, each verified against its actual diff
before being written into the changelog, not taken from the dispatch's own
starting pointer on faith.

## What shipped

- **`--codex` bridge flag** (`68190e2`) — OpenAI Codex support, a single
  `AGENTS.md` → `CLAUDE.md` symlink via the same `_symlink_or_fallback`
  helper (`src/zero_employee/scaffold.py:223-232`, read directly before
  describing it) the `GEMINI.md` bridge already uses. Wired into `zeo
  bridges`/`init`/`scaffold`'s existing flag machinery and `cost.py`'s
  walk-skip dirs. Cites `codex-multi-tool-adoption` SOW-02 by its real
  filename.
- **`check_resolved_by` recognizes `SPARRING-RULING-<SLUG>-<DATE>`
  citations** (`b873514`/`c996c04`) — a real bug: the ruling-target regex
  demanded a leading digit, so every Sparring-authored ruling (named by
  slug+date, not number) reported `ok=False, "no leading number"` even
  when genuinely on disk, starving 8 of 10 measured chains of a valid
  resolver.
- **`_resolved_by_cites` checks each comma-separated segment
  independently** (`4fa172a`) — a real bug: a single `partition(":")` on
  the first colon left a multi-ruling citation's `target` holding the
  unparseable remainder, so `int(target)` raised and BOTH cited rulings
  failed, not just the second.
- **Scaffold-template resync** (`2f09c88`) — `zeo-stream.md`'s shipped
  template was missing `RULING-308`'s `run_in_background` guidance
  entirely; `zeo-sparring.md`'s had drifted further (`model: opus` vs.
  canonical `model: fable`, no tool allowlist). Fixed at the real shipped
  source (`scaffold_templates/agents/`), not the gitignored
  `.claude/agents/` this repo's own checkout never tracks.
- **`.gitignore .master-scratch/`** (`20c2f3b`) — preventive, this repo's
  own internal hygiene per `RULING-339`. Deliberately **not** given a
  changelog entry: it touches only this repo's own `.gitignore`, ships
  nothing in the wheel, and changes no package behavior.

## Leak scan

Run twice — once against the pre-bump wheel, once against the real
`0.5.0`-stamped rebuild after the version edit — both fresh (`rm -rf
dist/`, mtime cross-checked). Both identical: **REDACT: 0**, **DECIDE: 173
hits across 13 files** (up from `SOW-11`'s `165` baseline — more
`RULING-`-shaped literals in the new citation-fix source comments and the
resynced templates, same 13 files, no new file introduced), **STRUCTURAL:
1** (`grandfather_manifest.toml`, same neutered public default,
`freeze_date=1970-01-01`, empty `[areas]`). Same classification as
precedent (`ZEO-RELEASE-SOW-3`): the product's own shipped doctrine
citations, not a leak.

## `make verify`

Green fresh before committing (**886 passed**, format-check and lint
clean), and independently re-confirmed by the pre-push hook on both the
`main` push and the `v0.5.0` tag push.

## TestPyPI rehearsal

Read `publish.yml`'s actual `on:` triggers before invoking — a
`workflow_dispatch` with a `target` choice input (`testpypi`/`pypi`/`both`),
not guessed. `gh workflow run publish.yml -f target=testpypi` → run
`32500324084`, all green (`test`/`build`/`Publish to TestPyPI` success,
`Publish to PyPI` correctly skipped). Real clean-machine DoD hit the same
TestPyPI index-propagation lag `SOW-9`/`10`/`11` already documented (first
install resolved stale `0.4.4`, confirmed via the raw simple index, resolved
correctly on retry ~15s later) — not treated as a failure. All five DoD
commands then passed for real: `zeo --version` → `0.5.0`; isolated
no-corpus `zeo --board` → exit 2, honest message, no traceback;
`ZEO_SOWS_ROOT=<real org corpus> zeo --board` → exit 0, real board;
`zeo --help` → exit 0.

## Tag pushed; production publish reached the gate, exactly as expected

`git tag -a v0.5.0 -m "zero-employee 0.5.0"`; `git push origin v0.5.0`
succeeded, pre-push hook green. Auto-triggered run `32500540272` (headSha
`13a265a`, headBranch `v0.5.0`, event `push`). Polled to completion of the
non-gated jobs and **independently re-confirmed via a direct `gh run view`
call**, not trusted from the polling monitor's own summary alone:
**`test: success`**, **`build: success`**, **`Publish to TestPyPI:
skipped`** (correct — tag-push path), **`Publish to PyPI: waiting`** — the
`pypi` GitHub Environment's required-reviewer gate. Overall run
`status: waiting`.

Learning from `SOW-11` §H's out-of-band-publish discovery, proactively
checked for the same failure mode here rather than assuming this run was
clean by default: `curl https://pypi.org/pypi/zero-employee/json` still
shows `0.4.4` (no out-of-band `0.5.0` shipped), and `gh run list
--workflow publish.yml` contains only this stream's own two runs — the
TestPyPI rehearsal and this production tag-push — no stray
`workflow_dispatch` entry this stream did not create. Clean, unlike
`SOW-11`'s finding.

**This is the hard stop.** I do not attempt to approve it, self-approve, or
route around it — that requires the operator's own credentialed approval in
the GitHub UI or via their own `gh` auth, outside this stream's (and
Master's) authority entirely, per `roles/agents/zeo-stream.md`'s own naming
of a credential/approval gate as one of the three things that escalates to
the operator.

## Resume pointer

`restaufwand: 1` — the production publish approval itself, then the
real-PyPI clean-machine DoD, then `CLOSEOUT`. `next_three_acts`: operator
approves the `pypi` environment deployment for run `32500540272`; once it
completes, re-run the clean-machine DoD against real `pypi.org`
(`zeo --version` → `0.5.0` expected); file the `CLOSEOUT` rev citing the
completed run id and the real-PyPI DoD output.

- zeo-release, 2026-08-21
