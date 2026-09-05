---
sow: sovereign-agent-cold-start
n: 1
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: 'ruling: 278'
---

# SOVEREIGN-AGENT-COLD-START-SOW-1 — Ist-Aufnahme (partial: 5 of 10 checklist items)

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

**ITEM:** remote='origin\tgit@github.com:profrodai/sovereign-agent.git (fetch)\norigin\tgit@github.com:profrodai/sovereign-agent.git (push)\nzeroemployeeorg\tgit@github.com:zeroemployeeorg/sovereign-agent.git (fetch)\nzeroemployeeorg\tgit@github.com:zeroemployeeorg/sovereign-agent.git (push)'; default_branch=principal/sap1/six-teaching-mechanisms-20260905; commit_count=314; first_commit=2026-09-05T00:27:14+01:00; last_commit=2026-09-05T00:27:14+01:00

Evidence (exact command run, literal output, real exit code):

  - `$ git remote -v`  (exit 0)
    | origin	git@github.com:profrodai/sovereign-agent.git (fetch)
    | origin	git@github.com:profrodai/sovereign-agent.git (push)
    | zeroemployeeorg	git@github.com:zeroemployeeorg/sovereign-agent.git (fetch)
    | zeroemployeeorg	git@github.com:zeroemployeeorg/sovereign-agent.git (push)
  - `$ git symbolic-ref --short HEAD`  (exit 0)
    | principal/sap1/six-teaching-mechanisms-20260905
  - `$ git rev-list --count HEAD`  (exit 0)
    | 314
  - `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-05T00:27:14+01:00
  - `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-05T00:27:14+01:00
  - `$ git shortlog -sn HEAD`  (exit 0)
    | 224	Mator Clawson
    |     90	Rod Rivera

### Item 3 — Existing gate presence

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['ci.yml', 'publish.yml', 'zeo.yml']

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .github/workflows`  (exit 0)
    | /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/.github/workflows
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
  - `$ ls -1 /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/.github/workflows`  (exit 0)
    | ci.yml
    | publish.yml
    | zeo.yml

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=88, line_count=116, word_count=424)

Evidence (exact command run, literal output, real exit code):

  - `$ test -f README.md`  (exit 0)
    | /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/README.md
  - `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - `$ test -f README`  (exit 1)
    | (no stdout)
  - `$ wc -l -w /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/README.md`  (exit 0)
    | 116     424 /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=60; gh_available=True; gh_authenticated=True; gh SKIPPED (gh issue list exited 1: the 'profrodai/sovereign-agent' repository has disabled issues)

Evidence (exact command run, literal output, real exit code):

  - `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    | CHANGELOG.md:953:### Skeletons (API stubbed, behavior TODO)
    | CHANGELOG.md:960:- **Credential gateway** (`sovereign_agent.orchestrator.credentials`): basic env loading; per-tool scoping TODO.
    | CHANGELOG.md:966:- Per-tool credential scoping in `orchestrator/credentials.py` (the gateway scaffolds the env-loading; the per-tool allowlist is the TODO).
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
  - `$ gh auth status`  (exit 0)
    | (no stdout)
  - `$ gh issue list --state open --limit 1000 --json number`  (exit 1)
    | (no stdout)
    ! the 'profrodai/sovereign-agent' repository has disabled issues

### Item 10 — Secrets/safety scan, presence-only

**ITEM:** env_exists=False; env_example_exists=True; env_in_gitignore=True

Evidence (exact command run, literal output, real exit code):

  - `$ test -e .env`  (exit 1)
    | (no stdout)
  - `$ test -e .env.example`  (exit 0)
    | /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/.env.example
  - `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /private/tmp/sovereign-agent-sap1-six-mechanisms-20260905/.gitignore`  (exit 0)
    | 2:.env

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-05T02:56:22). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
