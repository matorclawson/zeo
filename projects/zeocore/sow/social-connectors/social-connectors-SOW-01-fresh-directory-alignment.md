---
sow: social-connectors
n: 1
schema_rev: 17
project: zeocore
status: DRAFT
lifecycle: CHARTER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "RULING-409 s6c step 1 (fresh-directory alignment), which the operator's phase-one directive turned from adjacent work into a blocker"
branch: master/social-connectors-scope-20260831
last_head_sow_repo: e122c2a04febd226d2a55aec29df20555ac37fdb
last_head_work_repo: 8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
last_host: matormini-01.local
issue_first: true
resume_cost: 1
done_when: "from a FRESH directory with no repo and no config, all three registered entry points construct without raising: drive OK, mail OK, calendar OK; AND make verify exits 0 with coverage >= 90.0 percent"
next_three_acts: ["align drive and calendar to mail's deferred-config pattern", "add a fresh-directory regression test for all three", "gate on branch AND again on main"]
supersedes:
ledger:
  - claim: two-of-three-entry-points-raise-for-any-fresh-user
    state: FINDING
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "From a fresh dir, importing each registered entry point from pyproject.toml lines 188-190 and calling create_integration(): drive raises ZeoConfigurationError, mail returns OK, calendar raises ZeoConfigurationError. Executed by Master and independently by Sparring."
    gate: "RULING-409 s3"
  - claim: root-cause-is-init-versus-initialize
    state: FINDING
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "mail/service.py resolves config INSIDE initialize(); drive/service.py:71 and calendar/service.py:82 resolve it in __init__, so construction dies before a caller can supply anything. Read at the bytes."
    gate: "RULING-409 s3"
---

# SOW-01 — align drive and calendar to mail's deferred config

**Status:** DRAFT · **Lifecycle:** CHARTER

RULING-409 s6c step 1. **Not a design question**: mail is the in-repo reference and is
already green. This makes three services on one base agree.

## Why it blocks rather than sits adjacent

All seven connectors inherit this base. Copy drive and inherit the defect; copy mail
and do not. The failure is **invisible on every developer machine** — they all have a
config file — and visible only to fresh users, who are the customers. Two services to
align now; nine is a migration.

## Scope

Move config resolution in `drive` and `calendar` from `__init__` into `initialize()`,
matching `mail`. Add a fresh-directory regression test covering all three.

## What this SOW does NOT do

- Does not touch `mail`, which is the reference and is correct.
- Does not fix the pre-existing `load_config` raise at `integrations/core/base.py:124`
  reported during gate one — real, out of charter, unassigned, and it must not be
  swept in here.
- Does not begin any connector.

## Acceptance

The `done_when` predicate, run from a directory with no repo and no config. A test that
only passes on a developer machine with a config file present has proven nothing —
that is exactly the blindness this SOW exists to remove.
