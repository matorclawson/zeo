---
sow: zeocore-cold-start
n: 1
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: RECON
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zeocore
requested_by: 'ruling: 278'
---

# ZEOCORE-COLD-START-SOW-1 — Ist-Aufnahme (partial: 5 of 10 checklist items)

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

**ITEM:** remote='origin\tgit@github.com:zeroemployeeorg/zeocore.git (fetch)\norigin\tgit@github.com:zeroemployeeorg/zeocore.git (push)'; default_branch=principal/zcp1/execution-resilience-20260904; commit_count=428; first_commit=2026-09-03T20:00:26+01:00; last_commit=2026-09-03T20:00:26+01:00

Evidence (exact command run, literal output, real exit code):

  - `$ git remote -v`  (exit 0)
    | origin	git@github.com:zeroemployeeorg/zeocore.git (fetch)
    | origin	git@github.com:zeroemployeeorg/zeocore.git (push)
  - `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/zcp1/execution-resilience-20260904
  - `$ git rev-list --count HEAD`  (exit 0)
    | 428
  - `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-03T20:00:26+01:00
  - `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-03T20:00:26+01:00
  - `$ git shortlog -sn HEAD`  (exit 0)
    | 301	Mator Clawson
    |    127	Rod Rivera

### Item 3 — Existing gate presence

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['ci.yml', 'publish.yml', 'zeo.yml']

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .github/workflows`  (exit 0)
    | /private/tmp/zeocore-zcp1-execution-resilience-20260904/.github/workflows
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
  - `$ ls -1 /private/tmp/zeocore-zcp1-execution-resilience-20260904/.github/workflows`  (exit 0)
    | ci.yml
    | publish.yml
    | zeo.yml

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=211, line_count=271, word_count=1426)

Evidence (exact command run, literal output, real exit code):

  - `$ test -f README.md`  (exit 0)
    | /private/tmp/zeocore-zcp1-execution-resilience-20260904/README.md
  - `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - `$ test -f README`  (exit 1)
    | (no stdout)
  - `$ wc -l -w /private/tmp/zeocore-zcp1-execution-resilience-20260904/README.md`  (exit 0)
    | 271    1426 /private/tmp/zeocore-zcp1-execution-resilience-20260904/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=3; gh_available=True; gh_authenticated=True; gh SKIPPED (gh issue list exited 1: the 'profrodai/zeocore' repository has disabled issues)

Evidence (exact command run, literal output, real exit code):

  - `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    | src/zeo_core/integrations/google/docs/__init__.py:41:    docs.replace_text(document_id, find="TODO", replace="DONE")
    | tests/test_integrations/google/docs/test_service.py:1004:        result = service.replace_text("doc1", find="TODO", replace="DONE")
    | tests/test_integrations/google/docs/test_service.py:1011:        assert replace_all["containsText"] == {"text": "TODO", "matchCase": False}
  - `$ gh auth status`  (exit 0)
    | (no stdout)
  - `$ gh issue list --state open --limit 1000 --json number`  (exit 1)
    | (no stdout)
    ! the 'profrodai/zeocore' repository has disabled issues

### Item 10 — Secrets/safety scan, presence-only

**ITEM:** env_exists=False; env_example_exists=True; env_in_gitignore=True

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .env`  (exit 1)
    | (no stdout)
  - `$ test -e .env.example`  (exit 0)
    | /private/tmp/zeocore-zcp1-execution-resilience-20260904/.env.example
  - `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /private/tmp/zeocore-zcp1-execution-resilience-20260904/.gitignore`  (exit 0)
    | 40:.env

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-04T23:51:16). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
