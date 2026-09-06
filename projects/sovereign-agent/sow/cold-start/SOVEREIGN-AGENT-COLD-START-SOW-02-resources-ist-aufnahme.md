---
sow: sovereign-agent-cold-start
n: 2
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent-resources
requested_by: 'ruling: 278'
predecessor: SOVEREIGN-AGENT-COLD-START-SOW-01-ist-aufnahme.md
---

# SOVEREIGN-AGENT-COLD-START-SOW-2 — Ist-Aufnahme (partial: 5 of 10 checklist items)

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

**ITEM:** remote='origin\tgit@github.com:profrodai/sovereign-agent-resources.git (fetch)\norigin\tgit@github.com:profrodai/sovereign-agent-resources.git (push)'; default_branch=principal/zcp2/zeocore-notion-supabase-examples-20260906; commit_count=24; first_commit=2026-09-05T22:33:21+01:00; last_commit=2026-09-05T22:33:21+01:00

Evidence (exact command run, literal output, real exit code):

  - `$ git remote -v`  (exit 0)
    | origin	git@github.com:profrodai/sovereign-agent-resources.git (fetch)
    | origin	git@github.com:profrodai/sovereign-agent-resources.git (push)
  - `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/zcp2/zeocore-notion-supabase-examples-20260906
  - `$ git rev-list --count HEAD`  (exit 0)
    | 24
  - `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-05T22:33:21+01:00
  - `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-05T22:33:21+01:00
  - `$ git shortlog -sn HEAD`  (exit 0)
    | 13	Mator Clawson
    |     11	Rod Rivera

### Item 3 — Existing gate presence

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['validate.yml', 'zeo.yml']

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .github/workflows`  (exit 0)
    | /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/.github/workflows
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
  - `$ ls -1 /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/.github/workflows`  (exit 0)
    | validate.yml
    | zeo.yml

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=75, line_count=109, word_count=739)

Evidence (exact command run, literal output, real exit code):

  - `$ test -f README.md`  (exit 0)
    | /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/README.md
  - `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - `$ test -f README`  (exit 1)
    | (no stdout)
  - `$ wc -l -w /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/README.md`  (exit 0)
    | 109     739 /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=13; gh_available=True; gh_authenticated=True; open_issue_count=0

Evidence (exact command run, literal output, real exit code):

  - `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    | scripts/new_resource.py:9:- README.md opening with the required metadata block, every field marked TODO;
    | scripts/new_resource.py:31:description = "TODO: one line — what the reader watches happen"
    | scripts/new_resource.py:50:Author:        TODO Your Name (or: AgentName, operated by Your Name)
    | scripts/new_resource.py:51:Verified on:   TODO YYYY-MM-DD
    | scripts/new_resource.py:52:Verified by:   TODO Name who last verified it runs
    | scripts/new_resource.py:54:Audience:      TODO one line
    | scripts/new_resource.py:55:Time:          TODO honest estimate
    | scripts/new_resource.py:58:TODO: One paragraph — what the reader watches happen.
    | scripts/new_resource.py:64:uv run python src/main.py   # TODO: your real entry point
    | scripts/new_resource.py:69:TODO: real output, produced by the commands above, pasted honestly.
    | scripts/new_resource.py:73:TODO: name the failure modes and scope this resource deliberately skips.
    | scripts/new_resource.py:101:        'print("TODO: replace with your resource\'s real entry point")\n', encoding="utf-8"
    | scripts/new_resource.py:109:    print(f"  3. fill every TODO in {rel}/README.md")
  - `$ gh auth status`  (exit 0)
    | (no stdout)
  - `$ gh issue list --state open --limit 1000 --json number`  (exit 0)
    | []

### Item 10 — Secrets/safety scan, presence-only

**ITEM:** env_exists=False; env_example_exists=False; env_in_gitignore=False

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .env`  (exit 1)
    | (no stdout)
  - `$ test -e .env.example`  (exit 1)
    | (no stdout)
  - `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906/.gitignore`  (exit 1)
    | (no stdout)

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-06T06:16:31). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.

