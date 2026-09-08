---
sow: sovereign-agent-cold-start
n: 3
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: unknown:principal-sap3-always-on-20260907
work_repo: unknown:principal-sap3-always-on-20260907
requested_by: 'ruling: 278'
cold_start_survey_version: full-10-v1
supersedes: 2
supersedes_digest_sha256: 17255e627ca00674970ec0aa8c4a032b885d6c7c350a6a4775a9f0f10262a286
supersedes_path: projects/sovereign-agent/sow/cold-start/SOVEREIGN-AGENT-COLD-START-SOW-02-resources-ist-aufnahme.md
---

# SOVEREIGN-AGENT-COLD-START-SOW-3 — Ist-Aufnahme (full: 10 of 10 checklist items)

## 0 — what this is

A bounded, mechanical, value-free survey of this repo, per RULING-278 s1-s3. This is the IST half only — no judgement, no recommendation, no Soll-Vorschlag. Every evidence row labels whether a command executed, was only discovered, or whether discovery used an inert mechanism with no command. Literal executed output is retained unless an explicit OUTPUT POLICY labels a safety-preserving redaction or parsed projection.

## 1 — coverage: all 10 fixed checklist items evaluated

**COMPLETED:** items 2, 8, 9, 10.

**DEFERRED:** none.
**CANNOT-COMPLETE:** items 1, 3, 4, 5, 6, 7.
Every configured command that could not safely run is named in its own row, never omitted or reported as completed.

This is an append-only superseding revision. The predecessor remains byte-identical on disk.

  - predecessor path: `projects/sovereign-agent/sow/cold-start/SOVEREIGN-AGENT-COLD-START-SOW-02-resources-ist-aufnahme.md`
  - predecessor SHA-256: `17255e627ca00674970ec0aa8c4a032b885d6c7c350a6a4775a9f0f10262a286`

## 2 — all 10 evaluated items, each a checklist row with cited evidence

### Item 1 — Identity

**CANNOT-COMPLETE:** configured origin rejected by strict remote identity grammar

**ITEM:** remote='UNKNOWN'; default_branch=main; default_branch_source=refs/remotes/origin/HEAD; current_branch=principal/sap3/always-on-implementation-20260907; commit_count=368; first_commit=2026-09-08T19:53:54+01:00; last_commit=2026-09-08T19:53:54+01:00; contributor_count=2

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git remote get-url origin`  (exit 0)
    = OUTPUT POLICY: strict allowlist result only; rejected configured input is never retained
    | UNKNOWN
    ! configured origin rejected by strict remote identity grammar
  - EXECUTED: `$ git symbolic-ref --quiet --short refs/remotes/origin/HEAD`  (exit 0)
    | origin/main
  - EXECUTED: `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/sap3/always-on-implementation-20260907
  - EXECUTED: `$ git rev-parse --verify HEAD`  (exit 0)
    | 61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c
  - EXECUTED: `$ git rev-list --count HEAD`  (exit 0)
    | 368
  - EXECUTED: `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-08T19:53:54+01:00
  - EXECUTED: `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-08T19:53:54+01:00
  - EXECUTED: `$ git shortlog -sn HEAD`  (exit 0)
    | 269	Mator Clawson
    |     99	Rod Rivera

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
  - EXECUTED: `$ ls -1 /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907/.github/workflows`  (exit 0)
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

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary; no configured format-check command discovered

**ITEM:** {'configured': True, 'commands': ['make lint'], 'exit_codes': [None]}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `make lint`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 6 — Typecheck, if configured

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'command': 'mypy .', 'exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `mypy .`  (CANNOT-COMPLETE)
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
    | 2026-09-05T21:46:16+01:00
  - DISCOVERED, NOT EXECUTED: `uv lock --check`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=122, line_count=160, word_count=701); docs_dir_found=True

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
  - EXECUTED: `$ wc -l -w /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907/README.md`  (exit 0)
    | 160     701 /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=92; marker_age_buckets={'0-30d': 89, '31-180d': 3, '181-365d': 0, 'over-365d': 0, 'unknown': 0}; gh_available=True; gh_authenticated=True; gh SKIPPED (gh issue list exited 1); issue_age_buckets={'0-30d': 0, '31-180d': 0, '181-365d': 0, 'over-365d': 0, 'unknown': 0}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    = OUTPUT POLICY: credential-shaped values redacted from marker lines
    | CHANGELOG.md:1062:### Skeletons (API stubbed, behavior TODO)
    | CHANGELOG.md:1069:- **Credential gateway** (`sovereign_agent.orchestrator.credentials`): basic env loading; per-tool scoping TODO.
    | CHANGELOG.md:1075:- Per-tool credential scoping in `orchestrator/credentials.py` (the gateway scaffolds the env-loading; the per-tool allowlist is the TODO).
    | book/always_on/educator/ch02-shop-tools-class-v2.ipynb:228:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch02-shop-tools-class-v2.ipynb:238:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch03-agent-loop-class-v2.ipynb:232:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch03-agent-loop-class-v2.ipynb:242:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch03-agent-loop-class-v2.ipynb:304:    "STUDENT_MODEL = None  # TODO: ReplayModel(opening_turns()), then your failing model.\n",
    | book/always_on/educator/ch03-agent-loop-class-v2.ipynb:305:    "STUDENT_LIMITS = None  # TODO: construct Limits; do not change the supplied checker.\n",
    | book/always_on/educator/ch04-memory-class-v2.ipynb:352:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch04-memory-class-v2.ipynb:362:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch05-skills-class-v2.ipynb:255:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch05-skills-class-v2.ipynb:265:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch06-messaging-class-v2.ipynb:338:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch06-messaging-class-v2.ipynb:348:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch07-scheduling-class-v2.ipynb:223:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch07-scheduling-class-v2.ipynb:233:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch08-approval-class-v2.ipynb:224:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch08-approval-class-v2.ipynb:234:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch09-ambiguous-order-class-v2.ipynb:240:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch09-ambiguous-order-class-v2.ipynb:250:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch10-worker-recovery-class-v2.ipynb:378:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch10-worker-recovery-class-v2.ipynb:388:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch11-isolation-class-v2.ipynb:255:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch11-isolation-class-v2.ipynb:265:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch12-evaluation-class-v2.ipynb:284:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch12-evaluation-class-v2.ipynb:294:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch13-improvement-class-v2.ipynb:223:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch13-improvement-class-v2.ipynb:233:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch14-delegation-class-v2.ipynb:227:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch14-delegation-class-v2.ipynb:237:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch15-operation-class-v2.ipynb:239:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch15-operation-class-v2.ipynb:249:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/always_on/educator/ch16-acceptance-class-v2.ipynb:264:    "REPAIR_FRAGMENT = None  # TODO: replacement text for the marked broken fragment.\n",
    | book/always_on/educator/ch16-acceptance-class-v2.ipynb:274:    "TRACE = {}  # TODO: source_path, source_line, observation_key, observed_value, explanation.\n",
    | book/labs/README.md:41:implementation seams in the exact form `# TODO(1):`, `# TODO(2):`, and so on.
    | book/labs/ch00_first_shift/starter.py:18:    # TODO(1): Canonicalize the observation before hashing it.
    | book/labs/ch00_first_shift/starter.py:25:    # TODO(2): Compare cardinality after deduplication; pairwise chains are insufficient.
    | book/labs/ch00_first_shift/starter.py:31:    # TODO(3): Persist an ordered trace under root and reject a provider-only claim.
    | book/labs/ch01_organization_remembers/starter.py:13:    # TODO(1): Keep rendering deterministic so verification can compare bytes.
    | book/labs/ch01_organization_remembers/starter.py:21:    # TODO(2): Apply OUTCOME_SCHEMA idempotently without deleting prior authority.
    | book/labs/ch01_organization_remembers/starter.py:27:    # TODO(3): Prove rollback, pure drift detection, and explicit reconciliation.
    | book/labs/ch02_work_needs_governance/starter.py:19:    # TODO(1): Use canonical JSON so insertion order cannot change the digest.
    | book/labs/ch02_work_needs_governance/starter.py:26:    # TODO(2): Reject stale state and evidence borrowed from another binding.
    | book/labs/ch02_work_needs_governance/starter.py:27:    # TODO(3): Require this execution—not an older sibling—to carry the declared effect.
    | book/labs/ch03_actor_is_not_a_model/starter.py:26:    # TODO(1): Rebind only Actor.provider and compare actor_identity before/after.
    | book/labs/ch03_actor_is_not_a_model/starter.py:27:    # TODO(2): Prove editing Actor.authority cannot expand ROLE_AUTHORITY.
    | book/labs/ch03_actor_is_not_a_model/starter.py:28:    # TODO(3): Refuse offline_request until streaming has actually been proven.
    | book/labs/ch04_work_stays_inside_its_boundary/README.md:23:Fill the numbered TODO seams in `work.py` and rerun the checker. Use `python check.py solution.py /tmp/sa-ch04-lab` only after attempting the repair. The checker creates no network traffic and may be rerun against the same root.
    | book/labs/ch04_work_stays_inside_its_boundary/starter.py:14:    # TODO(1): Refuse empty and absolute names, then prove the resolved
    | book/labs/ch04_work_stays_inside_its_boundary/starter.py:21:    # TODO(2): Walk deterministically, omit each excluded path and its children,
    | book/labs/ch04_work_stays_inside_its_boundary/starter.py:28:    # TODO(3): Compare the union of path names, not only files present in both.
    | book/labs/ch04_work_stays_inside_its_boundary/starter.py:35:    # TODO(4): Assemble the naive failure and repaired observations required by
    | book/labs/ch05_authority_needs_a_fence/README.md:21:Fill the numbered TODO seams in `work.py`. Use `python check.py solution.py /tmp/sa-ch05-lab` only after attempting the repair. Use only the standard library; a rerun against the same root must produce the same JSON.
    | book/labs/ch05_authority_needs_a_fence/starter.py:14:    # TODO(1): Insert into a sequence table and return its integer primary key.
    | book/labs/ch05_authority_needs_a_fence/starter.py:20:    # TODO(2): Preserve an unexpired same-owner token, otherwise mint inside a
    | book/labs/ch05_authority_needs_a_fence/starter.py:27:    # TODO(3): Put state, owner, and token in the UPDATE predicate; rowcount is
    | book/labs/ch05_authority_needs_a_fence/starter.py:34:    # TODO(4): Create the SQLite schema, force the naive double-read race, then
    | book/labs/ch06_the_organization_recovers/README.md:21:Fill the numbered TODO seams in `work.py`. Use `python check.py solution.py /tmp/sa-ch06-lab` only after attempting the repair. Your experiment must inject a failure between the terminal update and receipt insert, demonstrate rollback, then perform two recovery attempts without leaving duplicate evidence.
    | book/labs/ch06_the_organization_recovers/starter.py:23:    # TODO(1): Begin an immediate transaction and CAS RUNNING/current_attempt.
    | book/labs/ch06_the_organization_recovers/starter.py:24:    # TODO(2): Write a FAILED/worker_lost receipt and clear the fence in the
    | book/labs/ch06_the_organization_recovers/starter.py:26:    # TODO(3): Treat a lost CAS as an idempotent false result, not an error or
    | book/labs/ch06_the_organization_recovers/starter.py:38:    # TODO(4): Demonstrate the naive output-file guess, inject rollback, then
    | book/labs/ch07_the_organization_wakes_itself/README.md:37:Fill the numbered TODO seams in `work.py`, then run the checker. Run it again
    | book/labs/ch07_the_organization_wakes_itself/starter.py:10:# TODO(1): Add wake_decisions, work, and origins to SCHEMA. Which source
    | book/labs/ch07_the_organization_wakes_itself/starter.py:40:    # TODO(2): Acquire the write lock before re-reading available inventory.
    | book/labs/ch07_the_organization_wakes_itself/starter.py:42:    # TODO(3): Create decision, work, Pulse event, and origin in one transaction.
    | book/labs/ch07_the_organization_wakes_itself/starter.py:53:    # TODO(4): Seed a formerly qualifying signal, resolve its condition, and
    | book/labs/ch07_the_organization_wakes_itself/starter.py:55:    # TODO(5): Race two threads using separate connections, then query the
    | book/labs/ch08_the_store_becomes_a_catalog/README.md:35:Fill the numbered TODO seams in `work.py`. Once it passes, run it twice to
    | book/labs/ch08_the_store_becomes_a_catalog/starter.py:28:    # TODO(1): Begin one IMMEDIATE transaction and create products/inventory.
    | book/labs/ch08_the_store_becomes_a_catalog/starter.py:31:    # TODO(2): Copy with plain INSERT so duplicate identity fails closed. Do
    | book/labs/ch08_the_store_becomes_a_catalog/starter.py:33:    # TODO(3): Drop catalog_v1 and stamp the migration only after both copies
    | book/labs/ch08_the_store_becomes_a_catalog/starter.py:40:    # TODO(4): Run a valid populated upgrade and probe all three constraints.
    | book/labs/ch08_the_store_becomes_a_catalog/starter.py:41:    # TODO(5): Run a duplicate-SKU upgrade in another database, then prove the
    | book/labs/ch09_each_product_has_its_own_threshold/README.md:34:Fill the numbered TODO seams in `work.py`. The passing output is
    | book/labs/ch09_each_product_has_its_own_threshold/starter.py:39:    # TODO(1): BEGIN IMMEDIATE before reading the product and inventory rows.
    | book/labs/ch09_each_product_has_its_own_threshold/starter.py:40:    # TODO(2): Refuse quantity > on_hand - reserved, then calculate the cash
    | book/labs/ch09_each_product_has_its_own_threshold/starter.py:42:    # TODO(3): Update inventory and insert cash plus event in the same
    | book/labs/ch09_each_product_has_its_own_threshold/starter.py:49:    # TODO(4): Observe a reservation refusal, one successful two-unit sale,
    | book/labs/ch09_each_product_has_its_own_threshold/starter.py:51:    # TODO(5): Race two independent connections selling two of three units;
    | book/labs/ch10_one_signal_wakes_one_need/starter.py:12:    # TODO(1): Model a historical low-stock signal and a healthy current observation.
    | book/labs/ch10_one_signal_wakes_one_need/starter.py:18:    # TODO(2): Check every causal edge, not merely the final world condition.
    | book/labs/ch10_one_signal_wakes_one_need/starter.py:24:    # TODO(3): Mutate one edge per attack and persist the repaired graph below root.
    | book/labs/ch11_replenishment_scales_without_losing_governance/starter.py:30:    # TODO(1): Add constraints and seed one authorized tea assignment.
    | book/labs/ch11_replenishment_scales_without_losing_governance/starter.py:36:    # TODO(2): Put authority, replay, inventory, cash, and effect writes in one transaction.
    | book/labs/ch11_replenishment_scales_without_losing_governance/starter.py:42:    # TODO(3): Demonstrate exact replay, unauthorized refusal, and injected rollback.
    | book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py:27:    # TODO(1): Compare full identity and transact row, singleton slot, and event together.
    | book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py:33:    # TODO(2): Resolve evidence paths, recompute hashes, and reject NOT_RUN success prose.
    | book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py:39:    # TODO(3): Prove replay/no-orphan behavior and run all proof-pack mutations.
    | scripts/verify_book_labs.py:72:NUMBERED_TODO = re.compile(r"^# TODO\((\d+)\):")
    | scripts/verify_book_labs.py:238:            "starter.py must contain at least three distinct numbered markers such as '# TODO(1):'"
  - EXECUTED: `$ git blame --line-porcelain -L 1062,1062 -- CHANGELOG.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1776997903; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 1069,1069 -- CHANGELOG.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1776997903; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 1075,1075 -- CHANGELOG.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1776997903; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 228,228 -- book/always_on/educator/ch02-shop-tools-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 238,238 -- book/always_on/educator/ch02-shop-tools-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 232,232 -- book/always_on/educator/ch03-agent-loop-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 242,242 -- book/always_on/educator/ch03-agent-loop-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 304,304 -- book/always_on/educator/ch03-agent-loop-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 305,305 -- book/always_on/educator/ch03-agent-loop-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 352,352 -- book/always_on/educator/ch04-memory-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 362,362 -- book/always_on/educator/ch04-memory-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 255,255 -- book/always_on/educator/ch05-skills-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 265,265 -- book/always_on/educator/ch05-skills-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 338,338 -- book/always_on/educator/ch06-messaging-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 348,348 -- book/always_on/educator/ch06-messaging-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 223,223 -- book/always_on/educator/ch07-scheduling-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 233,233 -- book/always_on/educator/ch07-scheduling-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 224,224 -- book/always_on/educator/ch08-approval-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 234,234 -- book/always_on/educator/ch08-approval-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 240,240 -- book/always_on/educator/ch09-ambiguous-order-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 250,250 -- book/always_on/educator/ch09-ambiguous-order-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 378,378 -- book/always_on/educator/ch10-worker-recovery-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 388,388 -- book/always_on/educator/ch10-worker-recovery-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 255,255 -- book/always_on/educator/ch11-isolation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 265,265 -- book/always_on/educator/ch11-isolation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 284,284 -- book/always_on/educator/ch12-evaluation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 294,294 -- book/always_on/educator/ch12-evaluation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 223,223 -- book/always_on/educator/ch13-improvement-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 233,233 -- book/always_on/educator/ch13-improvement-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 227,227 -- book/always_on/educator/ch14-delegation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 237,237 -- book/always_on/educator/ch14-delegation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 239,239 -- book/always_on/educator/ch15-operation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 249,249 -- book/always_on/educator/ch15-operation-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 264,264 -- book/always_on/educator/ch16-acceptance-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 274,274 -- book/always_on/educator/ch16-acceptance-class-v2.ipynb`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788893596; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 41,41 -- book/labs/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 18,18 -- book/labs/ch00_first_shift/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 25,25 -- book/labs/ch00_first_shift/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 31,31 -- book/labs/ch00_first_shift/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 13,13 -- book/labs/ch01_organization_remembers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 21,21 -- book/labs/ch01_organization_remembers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 27,27 -- book/labs/ch01_organization_remembers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 19,19 -- book/labs/ch02_work_needs_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 26,26 -- book/labs/ch02_work_needs_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 27,27 -- book/labs/ch02_work_needs_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 26,26 -- book/labs/ch03_actor_is_not_a_model/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 27,27 -- book/labs/ch03_actor_is_not_a_model/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 28,28 -- book/labs/ch03_actor_is_not_a_model/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 23,23 -- book/labs/ch04_work_stays_inside_its_boundary/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 14,14 -- book/labs/ch04_work_stays_inside_its_boundary/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 21,21 -- book/labs/ch04_work_stays_inside_its_boundary/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 28,28 -- book/labs/ch04_work_stays_inside_its_boundary/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 35,35 -- book/labs/ch04_work_stays_inside_its_boundary/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 21,21 -- book/labs/ch05_authority_needs_a_fence/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 14,14 -- book/labs/ch05_authority_needs_a_fence/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 20,20 -- book/labs/ch05_authority_needs_a_fence/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 27,27 -- book/labs/ch05_authority_needs_a_fence/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 34,34 -- book/labs/ch05_authority_needs_a_fence/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 21,21 -- book/labs/ch06_the_organization_recovers/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 23,23 -- book/labs/ch06_the_organization_recovers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 24,24 -- book/labs/ch06_the_organization_recovers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 26,26 -- book/labs/ch06_the_organization_recovers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 38,38 -- book/labs/ch06_the_organization_recovers/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 37,37 -- book/labs/ch07_the_organization_wakes_itself/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 10,10 -- book/labs/ch07_the_organization_wakes_itself/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 40,40 -- book/labs/ch07_the_organization_wakes_itself/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 42,42 -- book/labs/ch07_the_organization_wakes_itself/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 53,53 -- book/labs/ch07_the_organization_wakes_itself/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 55,55 -- book/labs/ch07_the_organization_wakes_itself/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 35,35 -- book/labs/ch08_the_store_becomes_a_catalog/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 28,28 -- book/labs/ch08_the_store_becomes_a_catalog/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 31,31 -- book/labs/ch08_the_store_becomes_a_catalog/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 33,33 -- book/labs/ch08_the_store_becomes_a_catalog/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 40,40 -- book/labs/ch08_the_store_becomes_a_catalog/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 41,41 -- book/labs/ch08_the_store_becomes_a_catalog/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 34,34 -- book/labs/ch09_each_product_has_its_own_threshold/README.md`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 39,39 -- book/labs/ch09_each_product_has_its_own_threshold/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 40,40 -- book/labs/ch09_each_product_has_its_own_threshold/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 42,42 -- book/labs/ch09_each_product_has_its_own_threshold/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 49,49 -- book/labs/ch09_each_product_has_its_own_threshold/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 51,51 -- book/labs/ch09_each_product_has_its_own_threshold/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 12,12 -- book/labs/ch10_one_signal_wakes_one_need/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 18,18 -- book/labs/ch10_one_signal_wakes_one_need/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 24,24 -- book/labs/ch10_one_signal_wakes_one_need/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 30,30 -- book/labs/ch11_replenishment_scales_without_losing_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 36,36 -- book/labs/ch11_replenishment_scales_without_losing_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 42,42 -- book/labs/ch11_replenishment_scales_without_losing_governance/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 27,27 -- book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 33,33 -- book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 39,39 -- book/labs/ch12_the_pilot_begins_with_a_receipt/starter.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 72,72 -- scripts/verify_book_labs.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 238,238 -- scripts/verify_book_labs.py`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1788257589; age_bucket=0-30d
  - EXECUTED: `$ gh auth status`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ gh issue list --state open --limit 1000 --json number,createdAt`  (exit 1)
    = OUTPUT POLICY: CLI error text omitted because it may contain credentials or host paths
    | (no stdout)
    ! gh issue list exited 1

### Item 10 — Secrets/safety scan

**ITEM:** env_exists=False; env_example_exists=True; env_in_gitignore=True; committed_credential_match_count=2; credential_scan_bound=known patterns; at most 20 matches per tracked file

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .env`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .env.example`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907/.gitignore`  (exit 0)
    | 2:.env
  - EXECUTED: `$ git grep -n -I -E -m 20 -- -----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16} HEAD --`  (exit 0)
    = OUTPUT POLICY: matched credential values redacted; path, line, and pattern class only
    | docs/v1-unit12-release-evaluation.md:272:api-key-shape
    | tests/test_proof_pack.py:135:api-key-shape

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-08T20:04:05). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
