---
sow: zero-employee-cold-start
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 0
sow_repo: example-org/org
work_repo: zero-employee
requested_by: 'ruling: 278'
---

# ZERO-EMPLOYEE-COLD-START-SOW-1 — Ist-Aufnahme (partial: 5 of 10 checklist items)

## 0 — what this is

A bounded, mechanical, value-free survey of this repo, per RULING-278 s1-s3. This is the IST half only — no judgement, no recommendation, no Soll-Vorschlag. Every row below cites the exact command run and its literal output/exit code, never a paraphrase.

## 1 — coverage: 5 of 10 items ran, 5 deferred (stated plainly, not omitted)

**RAN** (no stack-detector dependency, per COLD-START-SOW-2's own scope): items 1, 3, 8, 9, 10.

**DEFERRED** (need `REPO-EQUIP-SOW-1`'s stack detector, which has not shipped):

  - Item 2. **Stack detection** — needs REPO-EQUIP-SOW-1's stack detector, which has not shipped.
  - Item 4. **Test suite, run not read** — needs the stack detector to know which test runner to invoke.
  - Item 5. **Lint / format, run not read** — needs the stack detector to know which linter to invoke.
  - Item 6. **Typecheck, if the stack has one** — needs the stack detector to know which typechecker (if any) to invoke.
  - Item 7. **Dependency health** — needs the stack detector to know which lockfile/audit command applies.

This survey is therefore explicitly PARTIAL. A future cold-start pass (once the stack detector ships) must run items 2, 4-7 and supersede this filing before any Soll-Vorschlag is proposed — RICE scoring and the first-charter proposal are both out of scope here (COLD-START-SOW-2 s2).

## 2 — the 5 ran items, each a checklist row with cited evidence

### Item 1 — Identity

**ITEM:** remote='origin\tgit@github.com:zeroemployeeorg/zero-employee.git (fetch)\norigin\tgit@github.com:zeroemployeeorg/zero-employee.git (push)'; default_branch=main; commit_count=215; first_commit=2026-08-31T01:53:00+01:00; last_commit=2026-08-31T01:53:00+01:00

Evidence (exact command run, literal output, real exit code):

  - `$ git remote -v`  (exit 0)
    | origin	git@github.com:zeroemployeeorg/zero-employee.git (fetch)
    | origin	git@github.com:zeroemployeeorg/zero-employee.git (push)
  - `$ git symbolic-ref --short HEAD`  (exit 0)
    | main
  - `$ git rev-list --count HEAD`  (exit 0)
    | 215
  - `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-08-31T01:53:00+01:00
  - `$ git log -1 --format=%aI`  (exit 0)
    | 2026-08-31T01:53:00+01:00
  - `$ git shortlog -sn HEAD`  (exit 0)
    | 184	Mator Clawson
    |     30	Rod Rivera
    |      1	zero-employee release

### Item 3 — Existing gate presence

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['ci.yml', 'publish.yml', 'zeo.yml']

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .github/workflows`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/zero-employee/.github/workflows
  - `$ test -e .gitlab-ci.yml`  (exit 1)
    | (no stdout)
  - `$ test -e .circleci/config.yml`  (exit 1)
    | (no stdout)
  - `$ test -e .travis.yml`  (exit 1)
    | (no stdout)
  - `$ test -e azure-pipelines.yml`  (exit 1)
    | (no stdout)
  - `$ test -e .buildkite/pipeline.yml`  (exit 1)
    | (no stdout)
  - `$ test -e Jenkinsfile`  (exit 1)
    | (no stdout)
  - `$ ls -1 /Users/rodbot/code/zeroemployeeorg/zero-employee/.github/workflows`  (exit 0)
    | ci.yml
    | publish.yml
    | zeo.yml

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=162, line_count=217, word_count=1036)

Evidence (exact command run, literal output, real exit code):

  - `$ test -f README.md`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/zero-employee/README.md
  - `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - `$ test -f README`  (exit 1)
    | (no stdout)
  - `$ wc -l -w /Users/rodbot/code/zeroemployeeorg/zero-employee/README.md`  (exit 0)
    | 217    1036 /Users/rodbot/code/zeroemployeeorg/zero-employee/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=19; gh_available=True; gh_authenticated=True; open_issue_count=0

Evidence (exact command run, literal output, real exit code):

  - `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    | CHANGELOG.md:393:- **`zeo cold-start` item 9 (TODO/FIXME/XXX scan) could transcribe an unbounded
    | CHANGELOG.md:396:  to contain a TODO/FIXME/XXX-shaped substring was copied VERBATIM, producing a
    | CHANGELOG.md:549:  docs surface, TODO/FIXME/issue scan, and secrets presence-only checks,
    | docs/codex-swap.md:408:> Send a relay message to Sparring asking them to review RULING-XXX.
    | src/zero_employee/cold_start.py:220:# ── item 9: TODO/FIXME/XXX markers + open GitHub issues ─────────────
    | src/zero_employee/cold_start.py:224:# grep -E '\b(TODO|FIXME|XXX)\b'` silently matched nothing at all, `-E` with
    | src/zero_employee/cold_start.py:225:# `\<...\>` also came back empty; only bare BRE `\<\(TODO\|FIXME\|XXX\)\>`
    | src/zero_employee/cold_start.py:228:_MARKER_RE = r"\<\(TODO\|FIXME\|XXX\)\>"
    | src/zero_employee/cold_start.py:232:    """RULING-278 s3 item 9: grep for TODO/FIXME/XXX; if `gh` is available and
    | src/zero_employee/cold_start.py:291:        "name": "Existing TODO/FIXME/XXX markers and open GitHub issues",
    | src/zero_employee/cold_start.py:437:    to spell "TODO" gets transcribed VERBATIM into a filed SOW -- a single line
    | tests/test_cold_start.py:5:surface), 9 (TODO/FIXME/XXX + gh issues), 10 (secrets presence-only).
    | tests/test_cold_start.py:61:    (repo / "app.py").write_text("# TODO: refactor this\nprint('hi')\n# FIXME: handle errors\n", encoding="utf-8")
    | tests/test_cold_start.py:175:    assert item9["summary"]["marker_count"] == 2  # TODO + FIXME in app.py
    | tests/test_cold_start.py:177:    assert "TODO" in joined
    | tests/test_cold_start.py:178:    assert "FIXME" in joined
    | tests/test_cold_start.py:364:    that happens to spell TODO/FIXME/XXX gets copied VERBATIM into the filed
    | tests/test_cold_start.py:368:    line, containing a real TODO marker match, run through the REAL survey +
    | tests/test_cold_start.py:376:    huge_line = "x" * 2_000_000 + " TODO " + "y" * 2_000_000
  - `$ gh auth status`  (exit 0)
    | (no stdout)
  - `$ gh issue list --state open --limit 1000 --json number`  (exit 0)
    | []

### Item 10 — Secrets/safety scan, presence-only

**ITEM:** env_exists=False; env_example_exists=False; env_in_gitignore=True

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .env`  (exit 1)
    | (no stdout)
  - `$ test -e .env.example`  (exit 1)
    | (no stdout)
  - `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/zeroemployeeorg/zero-employee/.gitignore`  (exit 0)
    | 24:.env

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-08-31T20:30:03). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
