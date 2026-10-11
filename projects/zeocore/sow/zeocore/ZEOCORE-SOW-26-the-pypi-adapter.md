---
sow: zeocore
n: 26
rev: a
supersedes: ZEOCORE-SOW-25-oci-image-release-through-existing-adapters.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "the build order in ZEOCORE-SOW-22 §1 and SOW-25 §6: the PyPI adapter is next after sign and verify; under the operator's standing rule that he approves only the PyPI workflow in GitHub and zeocore handles the rest"
cites: "ZEOCORE-SOW-14 §3 (the adapter interface); ZEOCORE-SOW-15 §1 and §3 (zeocore's release and the proposed v0 pin); zeocore .github/workflows/publish.yml; PyPI's JSON and integrity (PEP 740) APIs, read 2026-10-11 for zeocore 0.12.0"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) the Architect reviews this design; (2) the adapter built with a fixture per refusal in §4, behind a zeocore PR; (3) the next zeocore release goes through it, with the operator approving the workflow
next_three_acts: ["send this design to the Architect", "build plan, admit, reconcile and verify, which have no effect, and then apply", "use it for the next zeocore release"]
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
open_questions:
  - id: zeocore#26#attestation-signature
    q: "whether v0 must verify each PEP 740 attestation's Sigstore signature cryptographically, which needs a new dependency, or whether v0 records the publisher binding and leaves the cryptographic check to a later revision"
    status: OPEN
---

# ZEOCORE-SOW-26: the PyPI adapter

This file supersedes ZEOCORE-SOW-25 and changes no existing file. Everything in SOW-14 to SOW-25 stands.

The PyPI adapter is the first target adapter under SOW-14 §3, for target `pypi:zeocore`. It changes nothing about how zeocore publishes: `publish.yml` still builds and publishes through OIDC trusted publishing, with no stored key, when a `vX.Y.Z` tag is pushed. And the operator still approves each publish in GitHub's `pypi` environment. The adapter makes the steps around that approval explicit, receipted and reconcilable.

## 1. The manifest

zeocore's `release.yaml` at the repo root, changed in the release's own reviewed PR:

```yaml
pypi:
  project: zeocore
  version: X.Y.Z                 # equal to pyproject.toml's version at commit
  repository: zeroemployeeorg/zeocore
  commit: "<40 hex>"             # on the default branch
  workflow: publish.yml
  environment: pypi
```

## 2. The stages

| Stage | Effect | What it checks |
|---|---|---|
| `plan` | none | `commit` is reachable from the default branch; `pyproject.toml` and `release.yaml` at `commit` name `version`; `CHANGELOG.md` has a `## [X.Y.Z]` section; PyPI has no `version`; the tag `vX.Y.Z` is absent, or already at `commit`, which means the stage was already applied |
| `admit` | none | the `pypi` environment's protection names the operator as a required reviewer, read through GitHub's own API. Without that, a tag would publish with no approval, so it is refused |
| `apply` | **one**: create the tag `vX.Y.Z` at `commit` (`POST /git/refs`) | a durable intent first; never retried. A lost answer is `ambiguous` |
| `reconcile` | none | the tag's target. Then the `publish.yml` run for it: `waiting` while the operator hasn't approved, `held` if it failed, and done when it succeeded |
| `verify` | none | PyPI lists `version` with a wheel and an sdist, neither yanked. Each file has a provenance bundle whose publisher is exactly GitHub, `repository`, `workflow` and `environment` |

- **The only effect is creating the tag.** The publish itself is GitHub's and PyPI's, behind the operator's approval. The adapter never approves, never dispatches the workflow, and never holds a PyPI credential.
- **Rollback is not an effect here.** A release is never edited. A bad one is yanked on PyPI by the operator and superseded (SOW-15 §1). The adapter's `status` reports a yank.

## 3. The command

`zeocore release pypi plan | admit | apply | reconcile | verify`, with JSON on stdin (`{"manifest": path, "work_dir": path}`) and the result last. It uses zeocore's exit family: 0 done, 2 invalid, 11 waiting (the operator's approval is pending), 13 ambiguous, 20 held or refused. GitHub is read through `gh`, so no token passes through zeocore. PyPI is read anonymously over HTTPS.

## 4. Refusals

| Case | Outcome |
|---|---|
| the commit isn't on the default branch | refused: `commit_unreviewed` |
| the version differs between the manifest, `pyproject.toml` and `release.yaml`, or `CHANGELOG.md` has no section for it | refused: `version_mismatch` |
| PyPI already has the version | refused: `version_published` |
| the tag exists at another commit | refused: `tag_mismatch` |
| the `pypi` environment has no required reviewer, or not the operator | refused: `promotion_unbound` |
| GitHub or PyPI can't be read | held: `target_unreadable` |
| the tag's creation answer was lost | `ambiguous` (exit 13), resolved only by `reconcile` |
| the workflow run is waiting for approval | waiting (exit 11): `awaiting_operator_approval` |
| the workflow run failed | held: `publish_failed` |
| PyPI is missing a file, a file is yanked, or a provenance publisher differs | refused: `provenance_mismatch` |

## 5. What verify does not do yet

v0 checks each attestation's publisher binding and the file digests PyPI lists. It does **not** verify the Sigstore signature on each attestation cryptographically, because that needs a new dependency (`zeocore#26#attestation-signature`). Until it does, verify claims "PyPI recorded this publisher", never "the signature verified".

## 6. Status

2026-10-11: filed for the Architect's review. The stages with no effect are built first; `apply` follows the review.
