---
sow: zeotutorial-cold-start
n: 1
schema_rev: 17
project: zeotutorial
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: unknown:principal-zeotutorial-revival-20260908
work_repo: unknown:principal-zeotutorial-revival-20260908
requested_by: 'ruling: 278'
cold_start_survey_version: full-10-v1
---

# ZEOTUTORIAL-COLD-START-SOW-1 — Ist-Aufnahme (full: 10 of 10 checklist items)

## 0 — what this is

A bounded, mechanical, value-free survey of this repo, per RULING-278 s1-s3. This is the IST half only — no judgement, no recommendation, no Soll-Vorschlag. Every evidence row labels whether a command executed, was only discovered, or whether discovery used an inert mechanism with no command. Literal executed output is retained unless an explicit OUTPUT POLICY labels a safety-preserving redaction or parsed projection.

## 1 — coverage: all 10 fixed checklist items evaluated

**COMPLETED:** items 2, 8, 9, 10.

**DEFERRED:** none.
**CANNOT-COMPLETE:** items 1, 3, 4, 5, 6, 7.
Every configured command that could not safely run is named in its own row, never omitted or reported as completed.

## 2 — all 10 evaluated items, each a checklist row with cited evidence

### Item 1 — Identity

**CANNOT-COMPLETE:** configured origin rejected by strict remote identity grammar

**ITEM:** remote='UNKNOWN'; default_branch=main; default_branch_source=refs/remotes/origin/HEAD; current_branch=principal/zeotutorial-revival-20260908; commit_count=146; first_commit=2026-08-19T20:24:03+01:00; last_commit=2026-08-19T20:24:03+01:00; contributor_count=3

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git remote get-url origin`  (exit 0)
    = OUTPUT POLICY: strict allowlist result only; rejected configured input is never retained
    | UNKNOWN
    ! configured origin rejected by strict remote identity grammar
  - EXECUTED: `$ git symbolic-ref --quiet --short refs/remotes/origin/HEAD`  (exit 0)
    | origin/main
  - EXECUTED: `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/zeotutorial-revival-20260908
  - EXECUTED: `$ git rev-parse --verify HEAD`  (exit 0)
    | 9c6e07ee510058d90f5ef26a5a0b39b10b621eb9
  - EXECUTED: `$ git rev-list --count HEAD`  (exit 0)
    | 146
  - EXECUTED: `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-08-19T20:24:03+01:00
  - EXECUTED: `$ git log -1 --format=%aI`  (exit 0)
    | 2026-08-19T20:24:03+01:00
  - EXECUTED: `$ git shortlog -sn HEAD`  (exit 0)
    | 144	Rod Rivera
    |      1	Mator Clawson
    |      1	Prof Rod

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

**ITEM:** ci_config_found=False; paths=[]; github_workflow_files=[]; verify_command=make verify; verify_exit_code=None

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .github/workflows`  (exit 1)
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

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary; no configured format-check command discovered

**ITEM:** {'configured': True, 'commands': ['make lint'], 'exit_codes': [None]}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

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
    | 2026-08-19T20:24:03+01:00
  - DISCOVERED, NOT EXECUTED: `uv lock --check`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=28, line_count=46, word_count=240); docs_dir_found=True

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
  - EXECUTED: `$ wc -l -w /Users/rodbot/code/ducktyper-ai/quacktutorial-worktrees/principal-zeotutorial-revival-20260908/README.md`  (exit 0)
    | 46     240 /Users/rodbot/code/ducktyper-ai/quacktutorial-worktrees/principal-zeotutorial-revival-20260908/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=3; marker_age_buckets={'0-30d': 1, '31-180d': 0, '181-365d': 0, 'over-365d': 2, 'unknown': 0}; gh_available=True; gh_authenticated=True; open_issue_count=0; issue_age_buckets={'0-30d': 0, '31-180d': 0, '181-365d': 0, 'over-365d': 0, 'unknown': 0}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    = OUTPUT POLICY: credential-shaped values redacted from marker lines
    | BAIA-2025/2-cadenas-de-prompts/23-combinando-cadenas.py:103:grammar_chain = 'TODO'  # Debería devolver el texto corregido
    | BAIA-2025/2-cadenas-de-prompts/23-combinando-cadenas.py:142:paragraph_generator_chain = 'TODO'
    | quacktutorial/design.py:45:        if not source or source.startswith("%") or ("TODO" in source and len(source) < 40):
  - EXECUTED: `$ git blame --line-porcelain -L 103,103 -- BAIA-2025/2-cadenas-de-prompts/23-combinando-cadenas.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1748347601; age_bucket=over-365d
  - EXECUTED: `$ git blame --line-porcelain -L 142,142 -- BAIA-2025/2-cadenas-de-prompts/23-combinando-cadenas.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1748347601; age_bucket=over-365d
  - EXECUTED: `$ git blame --line-porcelain -L 45,45 -- quacktutorial/design.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1787167443; age_bucket=0-30d
  - EXECUTED: `$ gh auth status`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ gh issue list --state open --limit 1000 --json number,createdAt`  (exit 0)
    | []

### Item 10 — Secrets/safety scan

**ITEM:** env_exists=False; env_example_exists=False; env_in_gitignore=True; committed_credential_match_count=0; credential_scan_bound=known patterns; at most 20 matches per tracked file

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .env`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .env.example`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/ducktyper-ai/quacktutorial-worktrees/principal-zeotutorial-revival-20260908/.gitignore`  (exit 0)
    | 135:.env
    | 182:.env
  - EXECUTED: `$ git grep -n -I -E -m 20 -- -----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16} HEAD --`  (exit 1)
    = OUTPUT POLICY: matched credential values redacted; path, line, and pattern class only
    | (no stdout)

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-08T23:55:16). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
