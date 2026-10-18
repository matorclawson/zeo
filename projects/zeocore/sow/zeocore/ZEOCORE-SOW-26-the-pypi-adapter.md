---
sow: zeocore
n: 26
rev: d
supersedes: ZEOCORE-SOW-25-oci-image-release-through-existing-adapters.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "the build order in ZEOCORE-SOW-22 §1 and SOW-25 §6: the PyPI adapter is next after sign and verify; under the operator's standing rule that he approves only the PyPI workflow in GitHub and zeocore handles the rest"
cites: "the Architect's review ans_e872ff647eb556cd (approve with lows; a medium before apply); ZEOCORE-SOW-14 §3 (the adapter interface); ZEOCORE-SOW-15 §1 and §3 (zeocore's release and the proposed v0 pin); zeocore .github/workflows/publish.yml; PyPI's JSON and integrity (PEP 740) APIs, read 2026-10-11 for zeocore 0.12.0"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) the pypi environment's settings changed so admit passes (zeocore#26#environment-settings); (2) zeocore #105 reviewed and merged; (3) the next zeocore release goes through it, with the operator approving the workflow
next_three_acts: ["send rev d and zeocore #105 at 30abb013 to the Architect", "the operator changes the pypi environment's three settings", "use it for the next zeocore release"]
done_when: "a zeocore release is planned, admitted, tagged, approved by the operator in GitHub, reconciled and verified on PyPI through this adapter, and every refusal in §4 has a fixture"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow26
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow26-pypi-adapter
last_host: matormini
last_head_sow_repo: fa52ac295b615e26842df99066c9e8f12deef19f
last_head_work_repo: 9ae0473aab2c32231872de9a1a837068daa53182
ledger:
  - kind: FINDING
    claim: "PyPI shows, for each zeocore 0.12.0 file, a sha256 and a provenance bundle whose publisher is GitHub, zeroemployeeorg/zeocore, publish.yml, environment pypi; and the pypi environment requires the operator as reviewer"
    check: "read 2026-10-11: pypi.org/pypi/zeocore/0.12.0/json; pypi.org/integrity/zeocore/0.12.0/<wheel>/provenance; gh api repos/zeroemployeeorg/zeocore/environments/pypi (required_reviewers: rodriveracom)"
  - kind: FINDING
    claim: "today the identity that would create the tag could bypass the operator's approval: gh acts as matorclawson, a repo admin, and the pypi environment has can_admins_bypass true; its deployment_branch_policy is null, so any ref may deploy; prevent_self_review is false"
    check: "read 2026-10-11 with gh api repos/zeroemployeeorg/zeocore/environments/pypi and gh api repos/zeroemployeeorg/zeocore (permissions.admin true); zeocore release pypi admit at 30abb013 answers admin_bypass_possible, re-read 2026-10-11"
open_questions:
  - id: zeocore#26#environment-settings
    q: "who changes the pypi environment so admit passes. The Architect routed it to the operator (ans_21367bd97c3b37c4) as one change: can_admins_bypass off; deployment branches and tags selected, tag pattern v* only; prevent_self_review on. admit keeps refusing until those settings read back. It is not changed with the matorclawson admin by a seat"
    status: OPEN
  - id: zeocore#26#attestation-signature
    q: "whether v0 must verify each PEP 740 attestation's Sigstore signature cryptographically, which needs a new dependency, or whether v0 records the publisher binding and leaves the cryptographic check to a later revision"
    status: OPEN
---

# ZEOCORE-SOW-26: the PyPI adapter

This file supersedes ZEOCORE-SOW-25 and changes no existing file. Everything in SOW-14 to SOW-25 stands.

The PyPI adapter is the first target adapter under SOW-14 §3, for target `pypi:zeocore`. It changes nothing about how zeocore publishes: `publish.yml` still builds and publishes through OIDC trusted publishing, with no stored key, when a `vX.Y.Z` tag is pushed. And the operator still approves each publish in GitHub's `pypi` environment. The adapter makes the steps around that approval explicit, receipted and reconcilable.

## 1. The manifest

zeocore's `release.yaml` at the repo root, changed in the release's own reviewed PR. A file can't name the commit it's part of, so **the committed section has no `commit`**, and a committed section that names one is refused:

```yaml
pypi:
  project: zeocore
  version: X.Y.Z                 # equal to pyproject.toml's version at the commit
  repository: zeroemployeeorg/zeocore
  workflow: publish.yml
  environment: pypi
```

The stages read a local copy of the same section, with `commit: "<40 hex>"` added: the commit on the default branch that the release is cut from. Every other field must equal `release.yaml` at that commit. `project`, `repository`, `workflow` and `environment` are also pinned in zeocore's source, so a manifest can't point the adapter at another target.

## 2. The stages

| Stage | Effect | What it checks |
|---|---|---|
| `plan` | none | `commit` is reachable from the default branch; `pyproject.toml` and `release.yaml` at `commit` name `version`; `CHANGELOG.md` has a `## [X.Y.Z]` section; PyPI has no `version`; the tag `vX.Y.Z` is absent, or already at `commit`, which means the stage was already applied |
| `admit` | none | the operator's approval is a control, read through GitHub's own API. The operator is the `pypi` environment's **only** required reviewer, because any one listed reviewer can approve. The identity that creates the tag is not the operator's, so it can't approve its own deployment. It can't bypass as an admin: either bypass is off, or it isn't an admin. And only `v*` tags may deploy: every page of the policy list is read, and a list read short of GitHub's count is unreadable |
| `apply` | **one**: create the tag `vX.Y.Z` at `commit` (`POST /git/refs`) | an open intent from an earlier attempt is settled first, by reading the tag back, before `plan` or `admit` could hide it. Then `plan` and `admit` run again, and a durable intent is written first. The journal is the user's state, keyed by repository and version, so one release is never attempted twice, whatever the commit or work directory. It is never retried; a lost answer is `ambiguous` |
| `reconcile` | none | the tag's target. Then the `publish.yml` run for it: `waiting` while the operator hasn't approved, `held` if it failed, and done when it succeeded |
| `verify` | none | PyPI lists `version` with a wheel and an sdist, neither yanked. Each file has provenance whose publisher is exactly GitHub, `repository`, `workflow` and `environment`, and whose attestation names exactly that file and its sha256 |

- **The only effect is creating the tag.** The publish itself is GitHub's and PyPI's, behind the operator's approval. The adapter never approves, never dispatches the workflow, and never holds a PyPI credential.
- **Rollback is not an effect here.** A release is never edited. A bad one is yanked on PyPI by the operator and superseded (SOW-15 §1). The adapter's `status` reports a yank.

## 3. The command

`zeocore release pypi plan | admit | apply | reconcile | verify`, with JSON on stdin (`{"manifest": path}`) and the result last. `apply`'s journal is the user's own, at `$XDG_STATE_HOME/zeocore/release/pypi-journal.jsonl`, never a directory the caller names. It uses zeocore's exit family: 0 done, 2 invalid, 11 waiting (the operator's approval is pending), 13 ambiguous, 20 held or refused. GitHub is read through `gh`, so no token passes through zeocore. PyPI is read anonymously over HTTPS.

## 4. Refusals

| Case | Outcome |
|---|---|
| the manifest names another project, repository, workflow or environment than the pinned target | invalid: `invalid_request` |
| the commit isn't on the default branch | refused: `commit_unreviewed` |
| the local section differs from `release.yaml` at the commit, in any field but `commit` | refused: `manifest_unreviewed` |
| `pyproject.toml` names another version, `release.yaml` at the commit has no valid section or names a `commit`, or `CHANGELOG.md` has no section for the version | refused: `version_mismatch` |
| PyPI already has the version | refused: `version_published` |
| the tag exists at another commit | refused: `tag_mismatch` |
| the `pypi` environment's required reviewers are anything but exactly the operator | refused: `promotion_unbound` |
| the identity creating the tag is the operator's | refused: `creator_is_operator` |
| it is an admin and the environment lets admins bypass | refused: `admin_bypass_possible` |
| the environment may deploy from anything but `v*` tags | refused: `deployment_policy_unrestricted` |
| GitHub or PyPI can't be read, a list GitHub sends is a scalar, or the policy list is read short of its count | held: `target_unreadable` |
| the tag's creation answer was lost, or an earlier attempt's intent is open and the tag isn't at the commit | `ambiguous` (exit 13): `apply_unreconciled`, never retried |
| the workflow run is waiting for approval | waiting (exit 11): `awaiting_operator_approval` |
| the workflow run failed | held: `publish_failed` |
| PyPI is missing a file, a file is yanked, a provenance publisher differs, or an attestation names another file or digest | refused: `provenance_mismatch` |

## 5. What verify does not do yet

v0 checks each attestation's publisher binding and the file digests PyPI lists. It does **not** verify the Sigstore signature on each attestation cryptographically, because that needs a new dependency (`zeocore#26#attestation-signature`). Until it does, verify claims "PyPI recorded this publisher", never "the signature verified".

## 6. Status

2026-10-11, rev c: **the follow-up, not a blocker.** The tag is created by a non-admin identity, a seat GitHub App as in the operator setup guide, so admin bypass can't apply to the adapter at all. Until then the environment settings above carry the control. The environment change is routed to the operator.

2026-10-11, rev d: the record matches zeocore #105 at `30abb013`, after the Architect's reviews of #105 (ans_1001d2689b1e547c, ans_d3b3f85a9593e3f8). §1 drops `commit` from the committed section and pins the target. §2 requires the operator as the only reviewer, reads every page of the policies, and settles an open intent first in a per-user journal. §4 gains `manifest_unreviewed` and loses `self_approval_possible`, which can't occur once the operator is the only reviewer.

Open items:
- the operator's three `pypi` settings (`zeocore#26#environment-settings`);
- the non-admin tag identity, a seat GitHub App, as the follow-up. Today `admit` reads the creator through `/user`, which an App token can't answer, so an App fails closed until that follow-up;
- the Sigstore check (`zeocore#26#attestation-signature`).

2026-10-11, rev b: the Architect's review of rev a.
- `admit` makes the approval a control: the creator can't be the operator, can't self-approve, and can't bypass as an admin, and only `v*` tags deploy.
- `verify` matches each attestation's subject to the file's digest.
- v0 records the publisher binding only, worded as §5 says. The Sigstore check is a later revision, and its dependency is a new-dependency checkpoint.
- The status rests at HELD.

All of it, `apply` included, is built in zeocore #105, now at `30abb013`. Against today's settings `admit` refuses as `admin_bypass_possible` (the second ledger entry), so nothing can be released through the adapter until `zeocore#26#environment-settings` is settled.

2026-10-11, rev a: filed for the Architect's review.
