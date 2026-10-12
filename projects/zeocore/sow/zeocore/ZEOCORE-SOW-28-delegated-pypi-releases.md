---
sow: zeocore
n: 28
rev: b
supersedes: ZEOCORE-SOW-27-zeo-is-the-one-seat-command-for-github.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-12
updated: 2026-10-12
requested_by: "the operator's delegation of PyPI approvals (2026-10-11), relayed by the Architect in msg-architect-zeocore-pypi-release-delegation-operator-20261011: the zeo-release App tags, matorclawson approves; built in zeocore #106 and #107"
cites: "ZEOCORE-SOW-26 (the PyPI adapter, org #841); zeocore #106 (merged at f1d6f36d from 4608917f) and #107 (merged at eda2665f from f018c447); the Architect's runbook /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-11-pypi-release-delegation-runbook.md"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) the operator's setup per the runbook (the App id, each pypi environment, the v* ruleset, matorclawson's ruleset read access); (2) zeocreator's and zero-employee's PyPI publishers re-bound, and zero-employee's publish.yml restored by zeo-rt; (3) the first release through apply and approve, verified on PyPI
next_three_acts: ["wait for the operator's setup; admit refuses until it reads back", "cut the next zeocore release through plan, apply, approve, reconcile and verify", "the Sigstore check (zeocore#26#attestation-signature) as a later revision"]
done_when: "a zeocore release is tagged by the zeo-release App, approved once by matorclawson, published by publish.yml and verified on PyPI through the adapter, with no person approving by hand"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow28
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow28-delegated-pypi-releases
last_host: matormini
last_head_sow_repo: 5e23316d33157578dfb7adbf59f9206f16899787
last_head_work_repo: eda2665f
ledger:
  - kind: FINDING
    claim: "two of the four targets can't release until their PyPI publishers are re-bound: zeocreator 0.5.4 was published from profrodai/zeocreator with no environment, and zero-employee 0.12.0 from zeroemployeeorg/zero-employee, which now resolves to rodriveracom/zero-employee, whose default branch has no publish.yml"
    check: "read 2026-10-11 from PyPI's integrity API (pypi.org/integrity/<project>/<version>/<file>/provenance) and gh api repos/rodriveracom/zero-employee/actions/workflows"
open_questions:
  - id: zeocore#26#attestation-signature
    q: "carried from SOW-26: whether to verify each PEP 740 attestation's Sigstore signature, which needs a new dependency"
    status: OPEN
---

# ZEOCORE-SOW-28: delegated PyPI releases

This file supersedes ZEOCORE-SOW-27 and changes no existing file. Everything in SOW-14 to SOW-27 stands, except where SOW-26's design is extended below. **It is built and merged** (zeocore #106 and #107). It rests at HELD until the operator's setup reads back.

## 1. The delegation (the operator, 2026-10-11)

"i don't want to do this manually anymore and i want to delegate it". Two distinct identities replace the operator's hand approval, so that neither can release alone:

- **The `zeo-release` GitHub App creates the `v*` tag.**
  - Its key is in matormini's Keychain as `zeo-release-app-key`, read only to sign the App's own short-lived JWT.
  - Each tag uses a fresh installation token for one repository, with `contents: write`, revoked once the call is answered.
  - `apply` checks that the key signs for `zeo-release` itself before the call.
- **matorclawson approves the `pypi` deployment**, as its only required reviewer, exactly once per release.

## 2. What `admit` requires (read through GitHub's own API)

- matorclawson is the `pypi` environment's only required reviewer;
- self-review is prevented;
- admin bypass is off;
- the environment deploys only from `v*` tags, with every page of the policy list read;
- an active ruleset on `refs/tags/v*`, with no exclusions, restricts creation, update and deletion, with only the App bypassing;
- `gh` acts as matorclawson;
- the App's id is configured (`ZEOCORE_RELEASE_APP_ID`).

Anything else is refused. Today all of it refuses, which is correct until the operator's setup is done.

## 3. The stages added to SOW-26's

- **`approve`**, the delegated approval:
  - it approves through `pending_deployments`, and only the one run of that exact tag and commit, waiting on `pypi` alone;
  - `plan` and `admit` pass again first;
  - it approves once.
  - A lost answer is settled only by GitHub's own record of the run's reviews (#107). Anything else stays ambiguous and is never resent.
- **`plan` refuses `workflow_missing`** unless the workflow is at the commit (#107). Under the ruleset a tag can't be deleted, so a tag with nothing to publish it would stay forever.
- **A run that has stopped waiting** is held as `run_not_waiting`, never an ok answer (#107).

## 4. The targets: a reviewed table, not configuration

`zeocore`, `zeocreator`, `zero-employee` and `sovereign-agent`, each with its repository, workflow and environment, are pinned in zeocore's source. Two of them need setup first (the ledger finding).

## 5. Open

- **The operator's setup** follows the Architect's runbook:
  - the App id;
  - each `pypi` environment's settings;
  - the `v*` ruleset;
  - read access for matorclawson to the ruleset's bypass actors, or `admit` refuses `tag_ruleset_missing`.
- **zeocreator's and zero-employee's PyPI publishers** need re-binding, and zero-employee's `publish.yml` restoring (zeo-rt).
- **The Sigstore check**, carried from SOW-26.
- **The approver's identity is the operator's choice, later.** matorclawson approves because the operator asked for that on 2026-10-11. His later setup plan moves the Architect off matorclawson on rodbot, after which no agent signs in as matorclawson. `approve` will then need a new identity. That is the operator's decision when it comes, and nothing is designed for it now (the Architect, ans_8ed416249f6232c8).

## 6. Status

2026-10-12, rev b: §5 records the approver's identity as the operator's later choice (the Architect's LOW on #855).

2026-10-12, rev a: filed after zeocore #107 merged (`eda2665f`). It rests at HELD until the operator's setup reads back through `admit`.
