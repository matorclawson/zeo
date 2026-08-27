---
sow: ducktyper-cold-start
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: 278'
---

# DUCKTYPER-COLD-START-SOW-1 — Ist-Aufnahme (partial: 5 of 10 checklist items)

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

**ITEM:** remote='origin\tgit@github.com:rodriveracom/ducktyper.git (fetch)\norigin\tgit@github.com:rodriveracom/ducktyper.git (push)'; default_branch=main; commit_count=1374; first_commit=2026-08-24T11:03:45+01:00; last_commit=2026-08-24T11:03:45+01:00

Evidence (exact command run, literal output, real exit code):

  - `$ git remote -v`  (exit 0)
    | origin	git@github.com:rodriveracom/ducktyper.git (fetch)
    | origin	git@github.com:rodriveracom/ducktyper.git (push)
  - `$ git symbolic-ref --short HEAD`  (exit 0)
    | main
  - `$ git rev-list --count HEAD`  (exit 0)
    | 1374
  - `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-08-24T11:03:45+01:00
  - `$ git log -1 --format=%aI`  (exit 0)
    | 2026-08-24T11:03:45+01:00
  - `$ git shortlog -sn HEAD`  (exit 0)
    | 992	Rod Rivera
    |    382	Mator Clawson

### Item 3 — Existing gate presence

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['content-lint.yml', 'zeo.yml']

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .github/workflows`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/ducktyper/.github/workflows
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
  - `$ ls -1 /Users/rodbot/code/zeroemployeeorg/ducktyper/.github/workflows`  (exit 0)
    | content-lint.yml
    | zeo.yml

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=44, line_count=59, word_count=248)

Evidence (exact command run, literal output, real exit code):

  - `$ test -f README.md`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/ducktyper/README.md
  - `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - `$ test -f README`  (exit 1)
    | (no stdout)
  - `$ wc -l -w /Users/rodbot/code/zeroemployeeorg/ducktyper/README.md`  (exit 0)
    | 59     248 /Users/rodbot/code/zeroemployeeorg/ducktyper/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**CANNOT-COMPLETE:** git grep exited 128: fatal: this operation must be run in a work tree

**ITEM:** marker_count=0; gh_available=True; gh_authenticated=True; open_issue_count=23

Evidence (exact command run, literal output, real exit code):

  - `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 128)
    | (no stdout)
    ! fatal: this operation must be run in a work tree
  - `$ gh auth status`  (exit 0)
    | (no stdout)
  - `$ gh issue list --state open --limit 1000 --json number`  (exit 0)
    | [{"number":61},{"number":60},{"number":54},{"number":51},{"number":47},{"number":45},{"number":44},{"number":39},{"number":38},{"number":33},{"number":32},{"number":31},{"number":30},{"number":29},{"number":28},{"number":26},{"number":24},{"number":23},{"number":22},{"number":21},{"number":20},{"number":14},{"number":10}]

### Item 10 — Secrets/safety scan, presence-only

**ITEM:** env_exists=True; env_example_exists=True; env_in_gitignore=True

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .env`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/ducktyper/.env
  - `$ test -e .env.example`  (exit 0)
    | /Users/rodbot/code/zeroemployeeorg/ducktyper/.env.example
  - `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/zeroemployeeorg/ducktyper/.gitignore`  (exit 0)
    | 156:.env

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-08-27T15:36:31). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
