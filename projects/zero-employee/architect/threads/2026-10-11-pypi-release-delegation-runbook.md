# 2026-10-11 PyPI release delegation: runbook and design (operator request)

**Created:** 2026-10-11 · **Status:** ROUTED; waiting on the operator's setup steps · **Author:** the Architect
**Operator's words:** "how can we make it possible such that matorclawson can approve the workflows for zeocore directly such that it can release in pypi? same for all the others where we have pypi releases? document this in the org and provide me with an url ... i don't want to do this manually anymore and i want to delegate it to them"
**Operator guide (step by step):** https://claude.ai/code/artifact/73969891-a31b-4041-805d-e184eb3f2f4f

## The design
- The release App `zeo-release` creates `v*` tags. It holds only Contents read/write, on four repos only. Its key is in the matormini Keychain as `zeo-release-app-key`.
- matorclawson is the ONLY required reviewer on each repo's `pypi` environment, with:
  - Prevent self-review on;
  - admin bypass off;
  - deployment limited to `v*` tags.
- A tag ruleset on `v*` (restrict creation, update and deletion), with only the App on the bypass list.
- PyPI trusted publishing names the `pypi` environment. There is no PyPI secret.
- The gate becomes: only commits on main (the operator merges), the adapter's checks, and two distinct identities.
- Accepted residual risk: a seat holding both credentials could release an already-merged main commit without asking.

## The repos that publish to PyPI (from local workflows, 2026-10-11)
| Repo | State today |
|---|---|
| zeroemployeeorg/zeocore | `pypi` environment; the operator is the reviewer |
| zeroemployeeorg/zeocreator | **no environment on the publish job**, and its PyPI publisher accepts "Any environment". Any v* tag or dispatch publishes at once. |
| rodriveracom/zero-employee | `pypi` environment |
| profrodai/sovereign-agent | `pypi` environment |

## Seat work
- **zeocore:**
  - the adapter creates tags with the App token;
  - admit requires reviewers == {matorclawson}, prevent_self_review, no admin bypass, v* only, and creator == the App;
  - a new `approve` step approves as matorclawson only a waiting run of that exact tag and commit;
  - the target is generalized to all four repos as data.
- **zeocreator:** adds `environment: pypi` to publish-pypi (and to testpypi as `testpypi`). Then the operator sets the PyPI publisher's environment.
