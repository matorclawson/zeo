---
sow: cold-start
project: zero-employee
n: 3
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
supersedes:
resolved_by: null
requested_by: "sow: cold-start#2"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: cold-start-partial-ist-aufnahme
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 0f47129
ledger:
  - claim: zeo-cold-start-verb-runs-checklist-items-1-3-8-9-10-with-cited-evidence
    evidence: "src/zero_employee/cold_start.py (survey_identity, survey_ci_presence,
      survey_docs_surface, survey_markers_and_issues, survey_secrets_presence) +
      tests/test_cold_start.py, 22 tests, all passing (`uv run pytest
      tests/test_cold_start.py -q` -> 22 passed)."
  - claim: cold-start-writes-zero-commits-zero-files-into-the-target-work-repo
    evidence: "tests/test_cold_start.py::test_cold_start_writes_zero_commits_zero_files_into_target_repo
      and ::test_cold_start_cli_end_to_end -- asserts git status/log/file-listing
      identical before and after, in-process AND via the full CLI path. Also
      confirmed live: ran `zeo cold-start <throwaway-repo> --sows-root
      <throwaway-sows-repo>` by hand, `git status --short` on the target repo
      printed nothing before or after."
  - claim: output-sow-states-plainly-which-5-items-ran-and-which-5-are-deferred-and-why
    evidence: "cold_start.py render_ist_aufnahme_body() s1 renders 'RAN' (items
      1,3,8,9,10) and 'DEFERRED' (items 2,4-7, each with its own stack-detector
      reason) as separate, explicit sections -- verified in
      test_all_five_items_present_and_no_more and
      test_cold_start_sow_body_states_ran_and_deferred_items_plainly."
  - claim: regression-reproduces-the-exact-ruling-278-s0-gap
    evidence: "test_ruling_278_gap_repro_claude_only_repo_gets_real_survey --
      equips a repo via zeo equip (.claude/ only, no sow/ruling/), contrasts
      zeo scaffold's own placeholder body ('Define objective for workstream
      <name>.') against cold-start's real cited-evidence survey; asserts the
      placeholder string is absent from cold-start's own output and real
      command output (`git symbolic-ref --short HEAD`) is present."
  - claim: a-live-pii-leak-was-found-and-fixed-mid-build-gh-auth-status-stdout
    evidence: "Manual end-to-end run against this seat's own gh credential put
      the real GitHub username + local hosts.yml path into a filed SOW via `gh
      auth status`'s stdout. Fixed in cold_start.py survey_markers_and_issues():
      only the exit code is recorded as evidence now, never the stdout. Pinned
      by test_item_9_gh_auth_status_stdout_never_leaks_into_evidence."
---

# COLD-START-SOW-3 — built and proved: partial Ist-Aufnahme verb, checklist items 1/3/8/9/10

## 0 — what this closes

`COLD-START-SOW-2` (this stream's own prior filing) chartered the narrower first
slice of `COLD-START-SOW-1`'s full RULING-278 program: a `zeo cold-start
<repo-path>` verb running exactly the 5 checklist items that need no stack
detector. This filing records that build, done, with its own falsification
evidence -- not a summary of intent, the actual proof.

## 1 — what was built

**`src/zero_employee/cold_start.py`** (new module), in the `zero-employee` work
repo, branch `cold-start-partial-ist-aufnahme`, HEAD `0f47129`:

- `survey_identity()` — item 1: `git remote -v`, `git symbolic-ref --short HEAD`,
  `git rev-list --count HEAD`, `git log --reverse --format=%aI -1`, `git log -1
  --format=%aI`, `git shortlog -sn HEAD`. Each call's exact command, literal
  stdout/stderr, and real exit code is retained as an evidence row.
- `survey_ci_presence()` — item 3: presence checks against
  `.github/workflows/`, `.gitlab-ci.yml`, `.circleci/config.yml`,
  `.travis.yml`, `azure-pipelines.yml`, `.buildkite/pipeline.yml`,
  `Jenkinsfile`; lists `.github/workflows/` contents when present. Presence
  only, per this SOW's own scope (whether it currently passes needs the stack
  detector, deferred with items 4-7).
- `survey_docs_surface()` — item 8: README presence across
  `README.md`/`.rst`/`.txt`/bare `README`; non-trivial defined as more than 2
  non-empty lines (a title + one body line is exactly the trivial case named
  in `RULING-278` s3 item 8); cites `wc -l -w` on the file found.
- `survey_markers_and_issues()` — item 9: `git grep` for
  `TODO`/`FIXME`/`XXX` (POSIX basic-regex word boundaries — see s2 below for
  why `-E`/ERE silently failed); if `gh` is on PATH and `gh auth status`
  exits 0, also records `gh issue list --state open` count. Skips the `gh`
  half cleanly with a stated reason when `gh` is absent or unauthenticated —
  never errors.
- `survey_secrets_presence()` — item 10: presence-only checks for `.env`,
  `.env.example`, and whether `.env` is listed in `.gitignore`. Never reads
  `.env`'s own contents anywhere in the code path (verified by
  `test_item_10_secrets_presence_only_never_reads_env_contents`, which plants
  a real secret-shaped string and asserts it never appears in the survey
  output).
- `run_partial_survey()` — orchestrates all 5, plus `DEFERRED_ITEMS` (2, 4, 5,
  6, 7) each carrying its own one-line reason (stack-detector dependency).
- `derive_project_name()` — `<PROJECT>` from the target repo's own git remote
  (preferred, portable across clones) or its directory name (fallback — the
  common case for a brand-new local-only repo, which is exactly the
  `RULING-278` s0 gap).
- `render_ist_aufnahme_body()` / `write_ist_aufnahme_sow()` — renders the SOW
  body (coverage statement + 5 cited checklist rows + no-judgement closing
  section) and writes it into the **SOWS repo only**, via
  `sow_authoring.build_frontmatter`/`render_sow`/`transactional_create` (the
  same primitives every other `create_sow` caller in this corpus uses, so the
  filing passes the same schema/lint/collision gates any other SOW does).

**`zeo cold-start <repo-path> [--sows-root PATH] [--project NAME]`** wired into
`src/zero_employee/cli.py` (`_cmd_cold_start`, dispatched from `main()`
alongside `equip`/`scaffold`). `--sows-root` and `--project` are explicit
overrides for testability and for a seat running outside its own corpus;
default `--sows-root` uses the same `_discover_root` walk-up every other
board/inbox verb already uses.

## 2 — one real bug found and fixed mid-build (not just planned-and-shipped)

Two issues surfaced by actually running the thing against real repos, not just
unit tests against controlled fixtures:

1. **`git grep -E '\b(TODO|FIXME|XXX)\b'` silently matched nothing.** Measured
   directly: git's ERE (`-E`) engine does not honor `\b`/`\<`/`\>`
   word-boundary anchors the way PCRE or BRE do. Fixed by dropping `-E` and
   using POSIX basic-regex `\<\(TODO\|FIXME\|XXX\)\>`, verified against both a
   real match (`TODO here`) and a correctly-excluded substring
   (`notATODOword`).
2. **`gh auth status`'s stdout leaked operator PII.** A hand-run end-to-end
   test against this seat's own real `gh` credential put the actual GitHub
   username and local `~/.config/gh/hosts.yml` path into the filed SOW's
   evidence block. Neither belongs in a corpus artifact meant to be
   comparable and shareable across repos and organizations. Fixed: only the
   exit code is recorded as evidence for that one call now; the command
   citation itself is unchanged, its PII-bearing stdout is not. Pinned by
   `test_item_9_gh_auth_status_stdout_never_leaks_into_evidence`.

## 3 — tests (22, all passing; `uv run pytest tests/test_cold_start.py -q`)

Three groups, matching `COLD-START-SOW-2` s4's own required coverage:

1. **Each of the 5 items, evidence cited exactly** — 15 tests across items
   1/3/8/9/10, including the trivial-vs-non-trivial README boundary, the
   `gh`-unavailable clean-skip path, the zero-markers-is-a-real-zero case (not
   `CANNOT-COMPLETE`), and the secrets-presence-never-reads-contents proof.
2. **Zero-commits/zero-writes-in-the-work-repo safety probe** — both
   in-process (`write_ist_aufnahme_sow` called directly) and via the full CLI
   path (`zeo cold-start ... --sows-root ...`), asserting `git status
   --short`, `git log --oneline`, and a full file listing are byte-identical
   before and after. Also confirmed by hand (s1's ledger evidence).
3. **The `RULING-278` s0 regression** —
   `test_ruling_278_gap_repro_claude_only_repo_gets_real_survey`: equips a
   repo via the now-shipped `zeo equip` (REPO-EQUIP-SOW-5/6/7/8's own work),
   confirms it has `.claude/` and nothing under `sow/`/`ruling/`, then
   contrasts `zeo scaffold`'s own placeholder body (`"Define objective for
   workstream <name>."`, cited in `COLD-START-SOW-1`'s own evidence) against
   `zeo cold-start`'s real, cited-command-output survey.

`make verify` in `zero-employee`: **773 passed** (772 pre-existing + this
SOW's own contribution — the earlier `772` count includes one test this
build's own `make format` pass reformatted, not a net-new test lost).

## 4 — explicitly NOT built (per `COLD-START-SOW-2` s2, unchanged)

Items 2, 4, 5, 6, 7 (stack detection, test/lint/typecheck runs, dependency
health) — still blocked on `REPO-EQUIP-SOW-1`'s stack detector, reconfirmed
absent at build time (`grep -rn "detect_stack\|def.*stack"
src/zero_employee/` — zero hits, matching `COLD-START-SOW-2`'s own
verification instruction). No RICE scoring, no Soll-Vorschlag SOW, no
`roles/agents/zeo-cold-start.md` role definition, no auto-chartering of
anything a survey finds. `zeo cold-start` produces exactly one `FINDING`/
`RECON` SOW and stops — `RULING-278` s5's autonomy boundary is unchanged and
untouched by this build.

## 5 — branches, not yet merged

- `zero-employee`: `cold-start-partial-ist-aufnahme`, HEAD `0f47129`. Not
  pushed to `main` — Master handles the merge ritual per this org's standing
  discipline.
- `zeroemployeeorg/org`: `cold-start-partial-ist-aufnahme-verb` (this filing's
  own branch), checked out from `main` before this file was written or
  committed.

## 6 — restaufwand still owed (COLD-START-SOW-1's own full charter)

The role definition (`roles/agents/zeo-cold-start.md`), RICE scoring with a
stated Wesentlichkeit floor, the Soll-Vorschlag SOW template, the HANDOVER
stage, and items 2/4-7 once the stack detector ships — all still
`COLD-START-SOW-1`'s own open acts, unchanged by this narrower slice landing.

— zero-employee cold-start stream (AGENT, RULING-206), 2026-08-17
