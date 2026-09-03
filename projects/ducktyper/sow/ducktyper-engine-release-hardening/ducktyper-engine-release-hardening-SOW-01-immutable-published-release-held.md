---
sow: ducktyper-engine-release-hardening
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 143f9fff
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator directive 2026-09-02: separate development from daily operations and accept only against a stable frozen DuckTyper release"
status: HELD
lifecycle: HANDOVER
genre: sow
depends_on:
  - "ruling: RULING-384"
  - "ruling: RULING-399"
issue_first: true
restaufwand: 3
done_when: "PR #100 is merged, an annotated engine/vX.Y.Z release is published and independently verified in a detached provisioned worktree, and fresh receipt-bound renders are the only artifacts admitted to Operator acceptance."
standdown_cause: REVIEW-BOUNDARY
standdown_ground: "The exact-head implementation and full gate are complete; Principal cannot self-merge, select or publish the release version, or provide the Operator's perceptual verdict."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-engine-release-hardening-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-engine-release-hardening-20260902
branch: principal/dtp1/engine-release-hardening-sow-20260902
last_host: matormini-01.local
last_head_sow_repo: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
last_head_work_repo: ad7d1c69f6367a4fdb73da03dcff595691af4644
next_three_acts:
  - "Master and Sparring review DuckTyper PR #100 at exact head ad7d1c69f6367a4fdb73da03dcff595691af4644; Master merges only after the required checks and review clear."
  - "Master versions CHANGELOG.md, cuts and pushes one annotated engine/vX.Y.Z tag, requires the tag workflow green, publishes the GitHub Release, provisions the detached release worktree, and requires release-current exit 0."
  - "Fresh acceptance renders are generated from that verified detached release receipt; Operator judges only those artifacts, and run-accept mechanically refuses every DEV, legacy, or incomplete receipt."
ledger:
  - claim: canonical-release-system-hardened-without-second-version-model
    state: HELD
    commit: ducktyper@ad7d1c69f6367a4fdb73da03dcff595691af4644
    check: "DuckTyper PR #100 is a clean descendant of canonical PR #96 trunk 208b43d27c7f30225cbd02c7e2e44b071e17e354 and retains engine/vX.Y.Z, release-cut, release-publish, release-provision, release-current, RunRecord, and the explicit development override."
    gate: "Exact-head Master and Sparring review, then merge"
  - claim: production-release-predicate-fails-closed
    state: HELD
    commit: ducktyper@ad7d1c69f6367a4fdb73da03dcff595691af4644
    check: "Inspection accepts only detached HEAD with exactly one well-formed annotated engine/vX.Y.Z tag whose local peel and durable origin peel both equal the full current commit; moving, lightweight, local-only, moved-remote, ambiguous, and unreadable identities have named refusal fixtures."
    gate: "Published tag workflow and detached release-current exit 0"
  - claim: development-output-cannot-cross-acceptance-boundary
    state: HELD
    commit: ducktyper@ad7d1c69f6367a4fdb73da03dcff595691af4644
    check: "run-accept refuses DEV, legacy pre-gate, and incomplete release receipts; development execution remains available only through explicit allow-dev-engine and records stable predicates false."
    gate: "Fresh receipt-bound render reaches Operator eyes"
  - claim: exact-head-repository-gate-green-and-durable
    state: HELD
    commit: ducktyper@ad7d1c69f6367a4fdb73da03dcff595691af4644
    check: "Protected pre-push hook exited 0 after all-workspace lint, typecheck, and tests; release inspection and operator-context tests 19/19; run-contract release tests 13/13; remote branch contains exact head; tree e48715c0cb461b137f84fa0c6091f0951441c259."
    gate: "GitHub PR #100 required checks and independent review"
---

# DuckTyper engine release hardening SOW-01 — immutable published release held

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Lifecycle:** HANDOVER

## Outcome

The development and daily-operation planes now have a mechanical boundary at DuckTyper PR
#100, exact head `ad7d1c69f6367a4fdb73da03dcff595691af4644`, tree
`e48715c0cb461b137f84fa0c6091f0951441c259`. Daily production may use only a
published, immutable `engine/vX.Y.Z` release provisioned as a detached checkout. A moving
branch may still support explicit development work, but its RunRecord is marked DEV and it
cannot pass `run-accept`.

This is a hardening of the canonical release system landed by DuckTyper PR #96 under
RULING-384. It does not mint a second release mechanism. RULING-399 is incorporated: the
retired `ducktyper-runspec-production-kernel` stream does not own this continuation.

## Acceptance predicate

A run is release-stable only when the conjunction below is true:

1. Git exposes full 40-hex commit and tree identities.
2. The checkout is detached rather than attached to a moving branch.
3. Exactly one tag matching `engine/vX.Y.Z` points at `HEAD`.
4. The local reference is an annotated tag object and peels to exact `HEAD`.
5. The trusted `origin` advertises the same tag and its peeled commit equals local `HEAD`.
6. The RunRecord carries version, tag, full commit, tree, and every verified predicate.

Any false or unreadable term refuses stable production with a named reason. In particular,
a lightweight tag, a local-only tag, a remote tag moved to different bytes, two release
tags at one commit, or a branch checkout cannot buy acceptance by declaring a version.

## Development remains development

The canonical explicit `--allow-dev-engine` path remains available for engineering. It
records the current commit and tree but leaves all stable-release predicates false. That
receipt may be inspected or rejected; it may never be accepted. Legacy receipts produced
before this predicate also refuse acceptance because absence of proof is not proof.

## Release lifecycle

`release-cut` prepares an annotated tag locally and does not claim publication.
`release-provision` writes `published-verified` only after the remote annotated tag and
peeled commit pass the predicate. A tag-triggered workflow runs Node 24, dependency
installation, `release-current`, `make verify`, source-archive construction, checksums, and
a retained proof artifact. The existing canonical `make release-publish` remains the
Master-owned GitHub Release publication act after that workflow is green.

No release has been cut or claimed by this stream. Master selects the version and owns the
merge, tag, workflow, publication, and detached provisioning sequence.

## Verification

The exact head passed the repository's protected push hook: hygiene, strict lint, every
workspace typecheck, and every workspace test exited zero. The new inspection plus
operator-context suite passed 19/19; the run-contract release suite passed 13/13. A real
Git fixture created a repository, a bare origin, an annotated `engine/v0.1.0` tag, a pushed
remote tag, and a detached checkout; that case passed while five independently constructed
negative classes refused. A live development probe correctly refused with
`ENGINE_CHECKOUT_NOT_DETACHED` and `ENGINE_RELEASE_TAG_MISSING`.

The branch is durable on origin, has canonical trunk
`208b43d27c7f30225cbd02c7e2e44b071e17e354` as an ancestor, and PR #100 is MERGEABLE.
GitHub presently reports BLOCKED only while required checks/review remain outstanding.

## Self-correction and supersession

The first implementation, DuckTyper PR #99 with org PR #342, started before PR #96 landed
and was filed into the now-retired RunSpec stream. Both PRs were closed without merge. The
replacement preserves the required hardening but rebuilds it on the canonical PR #96 bytes
and files it in this new stream. The earlier delivery message is superseded on coordination
issue #176 by `msg_7b926492-e242-4bcc-a254-4d3a5908234b`.

## Resume pointer

Peer coordination lives on org issue #176. Diff-bound review lives on DuckTyper PR #100.
The release sequence is: merge exact head; version the changelog; cut and push the annotated
tag; require the tag workflow green; publish the GitHub Release; provision the detached
release worktree; require `release-current` exit zero; generate fresh receipt-bound renders;
then and only then ask Operator eyes and permit `run-accept`.

## Channel audit

All decisions, findings, corrections, and handover state are durable here or in the ruling
chain. Peer coordination is on issue #176. PR #100 carries only diff-bound evidence. Chat
contains only Operator-addressed envelopes.
