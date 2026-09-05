---
sow: ducktyper-engine-release-hardening
n: 9
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 54f5ceeb
done_when: 'The private font package is on DuckTyper trunk, font-pins/v1 is published and download-proven, a successor engine tag completes the tag-owned workflow at exit zero, its GitHub Release publishes, and the fresh acceptance slate is routed to Operator eyes.'
restaufwand: 2
abweichung: RESOLVED-FORWARD
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'Operator private-package decision 2026-09-05'
branch: principal/dtp1/v014-font-transport-incident-sow-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-08-v014-font-transport-fork-blocked'
  - 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 406f6382d7ba3610e30b9b949886e3e65890e390
last_head_work_repo: 4a0ed34f44972da002c031f6120f86880e5fdb91
last_host: matormini-01.local
next_three_acts:
  - 'Operator merges DuckTyper PR #129 after its GitHub checks pass; Principal does not self-merge the protected trunk.'
  - 'Principal updates main and runs make fonts-publish, which creates or proves annotated font-pins/v1, publishes all 80 manifest bytes plus license and receipt metadata, then downloads and verifies them.'
  - 'Principal cuts engine/v0.1.5, requires a green tag-owned attestation and GitHub Release, provisions the immutable operations worktree, and renders the fresh acceptance slate.'
sow_worktree: /private/tmp/org-dtp1-v014-font-transport-incident-sow-20260905
work_worktree: /private/tmp/ducktyper-dtp1-font-package-v1-20260905
standdown_cause: HELD-ON-MERGE
standdown_ground: 'DuckTyper PR #129 is remotely durable and fully gated, but protected trunk requires an external merge before the package-owned publication command can lawfully tag and publish from main.'
supersedes: 8
ledger:
  - claim: operator-selected-private-authenticated-font-transport
    state: SHIPPED
    commit: org@self
    check: 'Operator directed Principal to create the package inside DuckTyper and copy fonts from SA_MEDIA when new fonts are added; this resolves SOW-08 q1 in favor of private authenticated DuckTyper transport.'
    gate: 'Operator decision in the active session, implemented by the next ledger entry'
  - claim: first-class-font-package-remotely-durable
    state: HELD
    commit: ducktyper@4a0ed34f44972da002c031f6120f86880e5fdb91
    check: 'PR #129 head equals origin branch head; @sa/fonts classifies 80 fonts into six licensed families, owns import/materialize/publish/check commands, release.yml delegates authenticated materialization to it, and a repository census finds zero font binaries under packages/fonts.'
    gate: 'make verify-ci exit 0; pre-push gate exit 0; npm typecheck/lint:ci/test for @sa/fonts exit 0 with 8 tests'
  - claim: real-sa-media-import-and-idempotence
    state: PROVEN
    commit: ducktyper@4a0ed34f44972da002c031f6120f86880e5fdb91
    check: 'make fonts-import copied all 80 fonts into ignored .font-pins/v1 at 23 MB, verified every fonts.manifest SHA-256, wrote OFL and deterministic receipt metadata; immediate second invocation returned exit 0 after re-verifying the existing package.'
    gate: 'Real SA_MEDIA bytes on matormini-01; no provider, network, or fixture substitution'
  - claim: engine-v014-remains-immutable-red-unpublished
    state: HELD
    commit: ducktyper@a0e9befefb4df457445f4c28a81c1638a07c9089
    check: 'No mutation or re-attestation of engine/v0.1.4 is authorized; CHANGELOG v0.1.5 records its anonymous-private-URL failure and forward supersession.'
    gate: 'Next release is engine/v0.1.5 only after package merge and font-pins/v1 proof'
---

# DuckTyper engine release hardening SOW-09 — private font package held on merge

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

The Operator resolved SOW-08's transport fork in favor of a first-class package
inside private DuckTyper, with SA_MEDIA as the authoring source for current and
future fonts. DuckTyper PR #129 implements that choice at exact head
`4a0ed34f44972da002c031f6120f86880e5fdb91`.

`@sa/fonts` is now the one operational owner. The root `fonts.manifest` remains
the compatible byte-identity contract; the package catalog assigns every one
of its 80 entries to exactly one of six OFL-1.1 families. Import reads only the
explicit media-root argument the Makefile derives from SA_MEDIA. Publication
refuses a non-private repository, creates an annotated tag, uploads the exact
manifest set with license and deterministic receipt metadata, then downloads
and re-verifies the Release before returning success. Existing Releases are
never overwritten: a repeat invocation becomes proof-only.

Release CI's anonymous raw URLs and six-file handwritten loop are removed.
The workflow supplies its repository-scoped `github.token` to `gh`, invokes
`make fonts-materialize`, and receives all 80 catalogued faces through the same
digest predicate used by development. No vault credential or media directory
enters CI, and no font binary enters git.

## Hard-byte evidence

- Live `make fonts-import` against
  `/Users/rodbot/Documents/SA_Media/source/fonts`: 80 files verified, 23 MB
  staged, exit 0; immediate second run exit 0.
- Package gates: strict lint and typecheck exit 0; eight adversarial tests pass
  for malformed manifests, missing family ownership, source drift, metadata
  drift, unmanifested residue and symlinked font bytes.
- Full repository `make verify-ci`: exit 0, including generated capability
  identity, media-root conformance, all-workspace lint/typecheck/tests, Compose
  browser screenshots, source-only variant coverage and discovery audits.
- Pre-push gate: exit 0; remote branch resolves to exact head
  `4a0ed34f44972da002c031f6120f86880e5fdb91`.
- `find packages/fonts` across `*.ttf`, `*.otf`, `*.woff`, `*.woff2`: zero.

## Honest boundary

The package source, real vault import and repository integration are proven.
The private Release cannot be published from an unmerged feature head because
its annotated tag must identify reviewed trunk. Therefore publication,
authenticated download against real GitHub Release assets, `engine/v0.1.5`,
and the fresh acceptance slate remain HELD rather than claimed.

## Resume pointer

Merge DuckTyper PR #129, update main, and run `make fonts-publish`. That target
owns the entire first publication and proof; the Operator does not assemble
files, tags, Release assets or credentials manually. Coordination remains org
issue #412. On reseating, Master and Sparring read SOW-08 then this successor
before touching the release lane. No actor rotation is authorized.
