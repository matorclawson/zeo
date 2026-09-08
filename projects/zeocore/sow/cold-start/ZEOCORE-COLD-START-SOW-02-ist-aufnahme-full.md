---
sow: zeocore-cold-start
n: 2
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: unknown:principal-zeotutorial-revival-20260908
work_repo: unknown:principal-authoring-receipts-20260908
requested_by: 'ruling: 278'
cold_start_survey_version: full-10-v1
supersedes: 1
supersedes_digest_sha256: 8cf8af92013c0278d8915801ba1e618b89d1c26aac10492ef120a3f90b0eed20
supersedes_path: projects/zeocore/sow/cold-start/ZEOCORE-COLD-START-SOW-01-ist-aufnahme.md
---

# ZEOCORE-COLD-START-SOW-2 — Ist-Aufnahme (full: 10 of 10 checklist items)

## 0 — what this is

A bounded, mechanical, value-free survey of this repo, per RULING-278 s1-s3. This is the IST half only — no judgement, no recommendation, no Soll-Vorschlag. Every evidence row labels whether a command executed, was only discovered, or whether discovery used an inert mechanism with no command. Literal executed output is retained unless an explicit OUTPUT POLICY labels a safety-preserving redaction or parsed projection.

## 1 — coverage: all 10 fixed checklist items evaluated

**COMPLETED:** items 2, 8, 9, 10.

**DEFERRED:** none.
**CANNOT-COMPLETE:** items 1, 3, 4, 5, 6, 7.
Every configured command that could not safely run is named in its own row, never omitted or reported as completed.

This is an append-only superseding revision. The predecessor remains byte-identical on disk.

  - predecessor path: `projects/zeocore/sow/cold-start/ZEOCORE-COLD-START-SOW-01-ist-aufnahme.md`
  - predecessor SHA-256: `8cf8af92013c0278d8915801ba1e618b89d1c26aac10492ef120a3f90b0eed20`

## 2 — all 10 evaluated items, each a checklist row with cited evidence

### Item 1 — Identity

**CANNOT-COMPLETE:** configured origin rejected by strict remote identity grammar

**ITEM:** remote='UNKNOWN'; default_branch=main; default_branch_source=refs/remotes/origin/HEAD; current_branch=principal/authoring-receipts-20260908; commit_count=477; first_commit=2026-09-08T21:36:36+01:00; last_commit=2026-09-08T21:36:36+01:00; contributor_count=4

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git remote get-url origin`  (exit 0)
    = OUTPUT POLICY: strict allowlist result only; rejected configured input is never retained
    | UNKNOWN
    ! configured origin rejected by strict remote identity grammar
  - EXECUTED: `$ git symbolic-ref --quiet --short refs/remotes/origin/HEAD`  (exit 0)
    | origin/main
  - EXECUTED: `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/authoring-receipts-20260908
  - EXECUTED: `$ git rev-parse --verify HEAD`  (exit 0)
    | 93a1c0280763295a795ac09473532e7be721a9b3
  - EXECUTED: `$ git rev-list --count HEAD`  (exit 0)
    | 477
  - EXECUTED: `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-08T21:36:36+01:00
  - EXECUTED: `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-08T21:36:36+01:00
  - EXECUTED: `$ git shortlog -sn HEAD`  (exit 0)
    | 333	Mator Clawson
    |    142	Rod Rivera
    |      1	ProfRod Principal
    |      1	profrod-principal

### Item 2 — Stack detection

**ITEM:** {'stacks': ['Python'], 'manifests': ['pyproject.toml']}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e pyproject.toml`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e requirements.txt`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e setup.py`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e setup.cfg`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e package.json`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e go.mod`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Cargo.toml`  (exit 1)
    | (no stdout)

### Item 3 — Existing gate presence

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['ci.yml', 'publish.yml', 'zeo.yml']; verify_command=make verify; verify_exit_code=None

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .github/workflows`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e .gitlab-ci.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .circleci/config.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .travis.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e azure-pipelines.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .buildkite/pipeline.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Jenkinsfile`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ ls -1 /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-authoring-receipts-20260908/.github/workflows`  (exit 0)
    | ci.yml
    | publish.yml
    | zeo.yml
  - DISCOVERED, NOT EXECUTED: `make verify`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 4 — Test suite, run not read

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'command': 'make test', 'exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `make test`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 5 — Lint / format, run not read

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'commands': ['make format-check', 'make lint'], 'exit_codes': [None, None]}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `make format-check`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary
  - DISCOVERED, NOT EXECUTED: `make lint`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 6 — Typecheck, if configured

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'command': 'make typecheck', 'exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `make typecheck`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 7 — Dependency health

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'lockfiles': ['uv.lock'], 'audit_command': 'uv lock --check', 'audit_exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e uv.lock`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e poetry.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Pipfile.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e package-lock.json`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e pnpm-lock.yaml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e yarn.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e go.sum`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Cargo.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ git log -1 --format=%aI -- uv.lock`  (exit 0)
    | 2026-09-06T05:21:16+01:00
  - DISCOVERED, NOT EXECUTED: `uv lock --check`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=229, line_count=295, word_count=1586); docs_dir_found=True

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -d docs`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -f README.md`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -f README`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ wc -l -w /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-authoring-receipts-20260908/README.md`  (exit 0)
    | 295    1586 /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-authoring-receipts-20260908/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=3; marker_age_buckets={'0-30d': 3, '31-180d': 0, '181-365d': 0, 'over-365d': 0, 'unknown': 0}; gh_available=True; gh_authenticated=True; gh SKIPPED (gh issue list exited 1); issue_age_buckets={'0-30d': 0, '31-180d': 0, '181-365d': 0, 'over-365d': 0, 'unknown': 0}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    = OUTPUT POLICY: credential-shaped values redacted from marker lines
    | src/zeo_core/integrations/google/docs/__init__.py:41:    docs.replace_text(document_id, find="TODO", replace="DONE")
    | tests/test_integrations/google/docs/test_service.py:1004:        result = service.replace_text("doc1", find="TODO", replace="DONE")
    | tests/test_integrations/google/docs/test_service.py:1011:        assert replace_all["containsText"] == {"text": "TODO", "matchCase": False}
  - EXECUTED: `$ git blame --line-porcelain -L 41,41 -- src/zeo_core/integrations/google/docs/__init__.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788214994; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 1004,1004 -- tests/test_integrations/google/docs/test_service.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788214994; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 1011,1011 -- tests/test_integrations/google/docs/test_service.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788214994; age_bucket=0-30d
  - EXECUTED: `$ gh auth status`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ gh issue list --state open --limit 1000 --json number,createdAt`  (exit 1)
    = OUTPUT POLICY: CLI error text omitted because it may contain credentials or host paths
    | (no stdout)
    ! gh issue list exited 1

### Item 10 — Secrets/safety scan

**ITEM:** env_exists=False; env_example_exists=True; env_in_gitignore=True; committed_credential_match_count=0; credential_scan_bound=known patterns; at most 20 matches per tracked file

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .env`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .env.example`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-authoring-receipts-20260908/.gitignore`  (exit 0)
    | 40:.env
  - EXECUTED: `$ git grep -n -I -E -m 20 -- -----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16} HEAD --`  (exit 1)
    = OUTPUT POLICY: matched credential values redacted; path, line, and pattern class only
    | (no stdout)

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-08T23:55:33). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
