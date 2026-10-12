---
sow: zeocore
n: 29
rev: b
supersedes: ZEOCORE-SOW-28-delegated-pypi-releases.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-12
updated: 2026-10-12
requested_by: "the Architect, ans_6403421a55d28916: a short proposal of options for admit to read the v* ruleset's bypass list without giving an agent account Admin, under ruling r7 (signed by the operator 2026-10-12 01:09 UTC); for the operator's choice together with the zero-employee question"
cites: "ZEOCORE-SOW-28 (org #855); ruling r7 §1 and §3 (sha256 b62e614a); zeocore #110; the client-access proposal (org 5335416a)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 1   # (1) zeocore merges option C and the target change (branch principal/pypi-admit-option-c-20261012 at 7055e4cf, opened as a PR once #110 merges)
next_three_acts: ["open the option C PR once zeocore #110 merges, under the one-PR rule", "the Architect writes PyPI guide v3 for three repositories, with no Admin step", "the next zeocore release through the delegated stages"]
done_when: "admit checks the release tag ruleset under option C, with no agent account holding Admin on any target, for the three PyPI targets"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow29
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow29-bypass-list-without-admin
last_host: matormini
last_head_sow_repo: 9411f201f01acd27c6593dd4ea1793e808d11de9
last_head_work_repo: 59dbecf9
ledger:
  - kind: FINDING
    claim: "without Admin, GitHub hides only a ruleset's bypass_actors; the environment's protection and every other ruleset field are readable"
    check: "read 2026-10-12 as matorclawson with write-only access on profrodai/sovereign-agent: environments/pypi gives the reviewers, prevent_self_review, can_admins_bypass and deployment_branch_policy; rulesets/21235449 gives id, enforcement, conditions, rules, updated_at and current_user_can_bypass ('never'), but no bypass_actors. With Admin on zeocore, bypass_actors is returned"
open_questions:
  - id: zeocore#29#bypass-list
    q: "how admit checks the v* ruleset's bypass list without an agent holding Admin (r7): option A, B or C in §3"
    status: RESOLVED
    answer: "C, the operator, 2026-10-12 about 01:43 UTC (relayed in ans_14808194113341ef): 'C: check what's visible (Recommended)'"
  - id: zeocore#29#zero-employee
    q: "whether zero-employee, a private repository under the personal account rodriveracom, is delegated"
    status: RESOLVED
    answer: "the operator, verbatim: 'zero-employee has evolved significantly, it is now zeoruntime and it should only have golang for the release, rodriveracom is a paid account'. It leaves the PyPI targets"
---

# ZEOCORE-SOW-29: checking the release bypass list without agent Admin

This file supersedes ZEOCORE-SOW-28 and changes no existing file. Everything in SOW-26 to SOW-28 stands, except the open choice below.

## 1. The problem

SOW-28's `admit` requires the `v*` tag ruleset's bypass list to be exactly the release App. GitHub returns a ruleset's `bypass_actors` only to a repository Admin. Ruling r7 says matorclawson "administers nothing on gold", and that only the operator administers (§1, §3). So the approver can't read the list, and `admit` holds as `target_unreadable` (zeocore #110).

## 2. What can be read without Admin

Checked live, as recorded in the ledger:
- **the `pypi` environment's protection:** all of it;
- **the ruleset:** everything except the bypass list. That includes its id, enforcement, conditions, rules, `updated_at`, and `current_user_can_bypass` for the approver.

## 3. Options, for the operator

**A. A read-only verification App, through the Broker.**
- ZEOconnect 1.4 already plans a verification App: `metadata: read` and `administration: read`, owned by rodriveracom, with its key in the holder.
- `admit` would ask the Broker, through the door, for the ruleset readback. That needs one new read operation in a 1.4.y draft.
- No agent gets Admin, and no new key leaves the holder.
- **To qualify first:** whether an `administration: read` installation token is actually given `bypass_actors`. GitHub documents it for users with write access to the ruleset, and if an App needed write, A fails.

**B. The operator's readback, as a receipt.**
- The operator, who is the Admin, runs a read-only `zeocore release pypi attest-ruleset` once per repository.
- It writes a receipt into the org records: the ruleset id, `updated_at`, and the sha256 of the full ruleset, bypass list included.
- `admit` then checks, without Admin, that the ruleset is still active under the same id, `updated_at` and visible rules. Any change is refused as `ruleset_changed_since_attestation` until the operator attests again.
- The cost is one operator step per repository and per ruleset change.
- **To qualify first:** that GitHub changes `updated_at` when only the bypass list is edited.

**C. Check what is visible, and drop the exact bypass check.** `admit` keeps every other condition:
- the ruleset is active, includes `refs/tags/v*` with no exclusions, and restricts creation, update and deletion;
- the approver's own `current_user_can_bypass` is `never`;
- all of the environment's checks.

Then:
- **The cost:** an unseen bypass actor could create a `v*` tag.
- **Why that is bounded:** a tag alone publishes nothing. The run still waits on matorclawson's approval in `pypi`, and `approve` approves only the run of a tag at a commit on the default branch with a reviewed manifest (`plan`'s checks). So an unseen actor could at most release an already-merged commit, which is the residual risk the runbook already accepts.
- There is no new identity and no operator step.

**zeocore's recommendation:** C now, because it needs nothing new and keeps the two-identity property. A later, if the operator wants the exact list, once its token is qualified.

## 4. zero-employee

`rodriveracom/zero-employee` is a private repository under the personal account rodriveracom.
- Under A or B, the bypass list is still read either by the Broker's App (A) or by the operator (B), so the repository can be delegated.
- Under C, no Admin is needed either.
- In every option, required reviewers on a private repository's environment, and tag rulesets on a private repository, need a paid plan on the owner, and its `publish.yml` needs restoring (SOW-28's ledger).

Whether it is delegated is the operator's choice (`zeocore#29#zero-employee`).

## 5. SOW-27 is complete

zeocore #108 (the not-for-seats docs) and #109 (the 1.4.0 refusals and the door's parity fixtures, merged at `288da060`) delivered every act of SOW-27.

## 6. The operator's answers (2026-10-12, about 01:43 UTC)

- **§3: option C.** `admit` checks the ruleset: active on `refs/tags/v*`, with no exclusions, restricting creation, update and deletion. It checks the approver's own `current_user_can_bypass` is `never`, and every environment check. It drops the exact bypass-list check. The residual risk is the one the runbook already accepts.
- **§4: zero-employee leaves the PyPI targets entirely.** It is now zeoruntime, and its releases are Go-only, through the shared signed release component, never PyPI. SOW-28's `publish.yml` restore is dropped. rodriveracom is a paid account, so a private personal-account repository isn't blocked on plan grounds.

Built on `principal/pypi-admit-option-c-20261012` at `7055e4cf`. It is stacked on zeocore #110 and opened as zeocore's next PR once #110 merges, under the one-PR rule.

## 7. Status

2026-10-12, rev b: the operator chose C, and zero-employee leaves PyPI. Built, and waiting for #110 to merge. It rests at HELD.

2026-10-12, rev a: filed for the operator's choice, through the Architect.
