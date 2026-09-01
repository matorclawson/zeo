---
sow: filing-delivery
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
done_when: '`make verify` → all Go and Python gates pass with the filing-delivery
  battery enabled; `zeo filing status <paid-sow-path> --require target-integrated`
  → returns governed negative for the reconstructed remote-only state and succeeds
  after canonical-target integration; board, orient, next, finalization, PR CI, and
  target reconciliation display the same independently derived conditions and never
  call REMOTE_ONLY durable or done'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: intake:2026-09-01-corpus-filing-delivery-truth-and-trunk-publication
---

# SOW-01: corpus filing delivery conditions and trunk publication gate

_Promoted from intake `intake/2026-09-01-corpus-filing-delivery-truth-and-trunk-publication.md` (grounded proposal)._

## Problem

A stream can truthfully prove that a record commit reached a live remote branch while falsely implying that canonical fleet readers can consume it from trunk. Existing fields and generated language collapse authoring provenance, remote preservation, target integration, and current projection.

## Desired invariant

No command, receipt, board, SOW terminal state, or generated message may render a record as corpus-published unless a fresh observation proves its immutable artifact identity reached the configured canonical target; remote preservation, historical integration, and current projection remain independently visible and Unknown never passes a required predicate.

## Approach

- Retire unqualified generated durability language and preserve last_head_sow_repo only as authored-against provenance during a compatible schema transition.
- Define derived conditions CommittedLocal, RemotePreserved, TargetIntegrated, and CurrentAtTarget, each with True/False/Unknown, reason, observed target SHA, and observation time.
- Repair Go RemoteReachability so REACHABLE means the inspected commit is reachable from a live ref on a configured trusted remote, not merely that origin HEAD answered.
- Add one read-only filing-status primitive that binds canonical path, source artifact commit and digest, trusted remote, canonical target ref, and observed target SHA.
- Accept rewrite-equivalent integration only when target path plus byte digest is coupled to trusted provider merge evidence or an equivalent target-delta proof; a coincidental matching blob is insufficient.
- Gate terminal finalization on TargetIntegrated observed at publication time, while rendering CurrentAtTarget separately so later supersession or deletion does not rewrite historical completion.
- Wire the same primitive into terminal SOW lint, board, orient, next, stop/finalization, PR CI as ready-for-integration, and default-branch reconciliation as integrated.
- Run a census before hard enforcement and ship a real temporary bare-remote mutation battery including the paid wrong-branch case.

## Files expected to change

- `zero-employee/internal/governance/git.go`
- `zero-employee/internal/governance/receipt.go`
- `zero-employee/internal/governance/governance_receipt.schema.json`
- `zero-employee/src/zero_employee/core.py`
- `zero-employee/src/zero_employee/hooks.py`
- `zero-employee/src/zero_employee/schemas/execution_receipt.py`
- `zero-employee/tests`

The org doctrine and authoring-copy reception is a second SOW with
`work_repo: zeroemployeeorg/org`, after the runtime semantics land. This SOW does
not authorize one actor to mutate two repositories.

## Non-goals

- Automatic push, merge, rescue, branch deletion, re-seat, or authority transfer
- A sixth branch lifecycle state
- Treating provider UI labels or cached remote-tracking refs as sufficient evidence
- Rewriting historical SOW files or silently changing last_head_sow_repo semantics
- Requiring trunk integration before a legitimate session-branch commit can exist

## Grounded observations

- The universal doctrine defines last_head_sow_repo as the sow repository HEAD the SOW was authored against, but calls it a durability tripwire and tests containment in origin/<branch>. (`claude-md/CLAUDE.md:646-657`)
- The SOW authoring skill repeats the same branch-relative containment test, so the ambiguity is distributed into the authoring path. (`authoring/sow-authoring-SKILL.md:52-59`)
- The paid Zeocore SOW declared SHIPPED, named a work-repository feature branch, recorded last_head_sow_repo 0f0b2418..., and defined completion as an open work-repository PR rather than org-corpus publication. (`projects/zeocore/sow/docs-py314-pins/docs-py314-pins-SOW-01-student-facing-pins-migrated.md:1-25`)
- The Master addendum records that the SOW commit was pushed to another seat's remote branch, absent from org trunk and invisible to fleet readers until explicitly relocated. (`projects/zeocore/sow/docs-py314-pins/docs-py314-pins-SOW-01-student-facing-pins-migrated.md:191-243`)
- RULING-391 already requires remote reachability to be orthogonal, trusted-remote-backed, and fail-closed; it does not establish canonical-target integration. (`ruling/RULING-391-branch-durability-is-orthogonal-to-lifecycle.md:86-127`)
- RULING-359 mandates session branches and a later protected-trunk PR, so off-trunk commits are legitimate intermediate state and cannot be rejected merely for existing. (`ruling/RULING-359-session-branch-cadence-and-protected-trunk-merge-ritual.md:91-119`)
- RULING-360 preserves the warning that a branch filing is invisible to inbox surfaces while demoting the pre-commit refusal because it conflicts with the required session-branch cadence. (`ruling/RULING-360-trunk-only-gate-demoted-to-warning-session-branch-cadence-reconciled.md:109-134`)

## Interpretations

- The failure is a category error between preservation and publication, not a missing push check.
- Publication cannot be made a pre-commit requirement; it must be observed at finalization and after protected-trunk integration.
- Historical target integration and current target projection must be separate facts so later legitimate corpus evolution does not revoke an earlier completion proof.

## Done when

- command: `make verify` expect all Go and Python gates pass with the filing-delivery battery enabled
- command: `zeo filing status <paid-sow-path> --require target-integrated` expect returns governed negative for the reconstructed remote-only state and succeeds after canonical-target integration
- inspection: board, orient, next, finalization, PR CI, and target reconciliation display the same independently derived conditions and never call REMOTE_ONLY durable or done

## Principal disposition

The Sovereign Agent Principal's issue #170 comment `5492659923` is accepted as
research input, not adopted verbatim. Its hard-byte findings 1 through 7 reproduce.
Its central separation is correct. Two amendments are binding on the packet this
SOW proposes:

1. `TargetIntegrated` is historical landing evidence; `CurrentAtTarget` is the
   present projection. A later valid superseding revision or deletion may make
   `CurrentAtTarget=False` without retroactively changing a true integration
   observation to false.
2. Canonical path plus byte digest is not sufficient rewrite evidence on its own.
   The same bytes may have existed before the reviewed change. Rewrite-equivalent
   integration also requires a trusted provider merge event bound to the source
   head and destination, or an equivalent proof that the observed target commit's
   delta introduced that artifact identity.

The requested decisions are disposed as follows:

- **FD1 — ADOPT.** Filing delivery is an orthogonal condition set, not a branch
  lifecycle state.
- **FD2 — ADOPT.** Generated output retires bare `durable`; humans may use it only
  with a qualifier such as `remote-preserved` or `target-integrated`.
- **FD3 — ADOPT.** `last_head_sow_repo` is `authored_against` provenance. Existing
  SOWs retain the old field for compatibility; no historical byte is silently
  renamed.
- **FD4 — AMEND.** A branch handoff may close with
  `RemotePreserved=True`, an exact coordination PR/ref, and
  `TargetIntegrated=False`. It may not claim the record is corpus-published. The
  integration act must require `TargetIntegrated=True`. Requiring integration
  before an actor can end would deadlock RULING-359's human-reviewed PR cadence.
- **FD5 — AMEND.** Rewrite-equivalent integration is accepted only with the coupled
  provider-or-target-delta proof above. Digest coincidence refuses.

No automatic push, merge, rescue, branch cleanup, or authority follows from any
condition.

## Paid incident reconstructed

The failure is stronger than the initial summary:

1. The stream's terminal SOW says `status: SHIPPED`, names
   `branch: fix/docs-py314-pins`, and records
   `last_head_sow_repo: 0f0b241831f5cf41b7819ae2874970080063d115`
   (`docs-py314-pins-SOW-01:1-24`). That SHA was the org PR #257 head the
   author wrote against, not the commit containing this SOW.
2. The SOW artifact was actually committed as
   `b5740f7d78f6540e719968b6413b8fa92dd77016`, whose parent is the recorded
   `0f0b2418...`. The commit was pushed to
   `origin/master/zem3/console-holdings-rim0-20260901`.
3. At the paid failure boundary, that proves `CommittedLocal=True` and
   `RemotePreserved=True`. It proves neither canonical target integration nor
   fleet projection. The file was absent from `origin/main`, as the Master addendum
   records at lines 212-237.
4. Master repaired the record via a separate branch and org PR #261, merged as
   `b18a890df1bfb87309da9c142e21b99c9c93772a` at the provider-recorded
   `2026-09-01T10:31:23Z`.
5. The original wrong-branch commit is still **not** an ancestor of current
   `origin/main`; `git merge-base --is-ancestor b5740f7d... origin/main` exits 1.
   Its file blob is `d4f49dac200ee0e27a7541ec6c515ae694a19d49`.
   Current trunk carries blob `5ccb8a71de6e0b4d53679588987bee995be52537`
   because Master appended the repair evidence. The original exact artifact was
   not rewrite-equivalently integrated; a successor artifact was integrated.

That last distinction is why path equality alone is unsafe and why artifact
versions must be content-addressed. The correct paid-case display before repair is:

```text
work=SHIPPED
CommittedLocal=True
RemotePreserved=True
TargetIntegrated=False
CurrentAtTarget=False
summary=REMOTE_ONLY
```

After repair, querying the original artifact remains
`TargetIntegrated=False`; querying the Master-amended artifact is
`TargetIntegrated=True, CurrentAtTarget=True`. Recovery does not falsify history.

## What exists now, at exact heads

Org evidence is read at
`zeroemployeeorg/org@48b04abb9b8f079d2cea4f57c3f88f1f7ffdbcd7`.
Runtime evidence is read at
`zeroemployeeorg/zero-employee@ec60ae0250f1253d69e17356f669ee90081ea74c`.

| Existing surface | What it actually proves | Gap |
| --- | --- | --- |
| `last_head_sow_repo` (`CLAUDE.md:646-657`) | The corpus head used while authoring is reachable from `origin/<declared branch>` | It is not the filing's own commit and the declared branch need not be canonical. |
| Python `git_ref_state` (`core.py:3890-3968`) | Checkout `HEAD` is an ancestor of a locally cached `origin/main` | It is checkout-wide, hardcodes `main`, does not refresh the remote, and does not identify a filing path/blob. |
| Python `check_trunk_only` (`hooks.py:227-293`) | The current checkout is off the configured trunk | Correctly warns because session-branch commits are required; it cannot certify later publication. |
| Go `Inspect` (`internal/governance/git.go:63-84`) | Local branch/head/status exist and `origin` answers for `HEAD` | It labels `RemoteReachability=REACHABLE` without proving the inspected local head is on any trusted live remote ref. This is a concrete false green. |
| Python `ReceiptCommit` (`execution_receipt.py:36-51`) | When true, a named remote and observation time accompany `remote_contains` | Boolean false collapses negative and unknown; no target ref or integration proof exists. |
| Go post-merge gate (`postmerge.go:125-154`) | Reviewed head, merge commit, and default-branch head satisfy strict merge-commit ancestry | Strong and reusable, but deliberately rejects squash/rebase and is not artifact-path-specific. |

The smallest robust implementation composes these primitives. It does not build a
second branch-state engine.

## External comparison, primary sources only

| System | Mechanism | Applicable lesson | Limit of the analogy |
| --- | --- | --- | --- |
| GitHub protected branches and merge queue | Required checks authorize a later merge; GitHub says commits must then be merged or pushed into the protected branch. A merge queue retests the proposed changes against the current target before GitHub merges them. | Passing a branch check and being on the target are different states. `READY_FOR_INTEGRATION` must not render as integrated. | GitHub protects target admission; it does not identify our SOW artifact or replace our corpus projection. |
| GitLab merge trains | A merged-results pipeline tests source plus target, but the request merges only after its pipeline succeeds and every earlier train entry merges. Failed entries are removed rather than called merged. | Queue membership, tested merged result, and merged target are separately visible facts. | GitLab's train status is provider state, not a portable Git artifact receipt. |
| Gerrit | Gerrit exposes `Active`, `Ready to Submit`, and `Merged`; only `Merged` means successful integration into the destination branch. | Use names that preserve the review/integration boundary. | Gerrit Change-Id continuity does not prove our exact path bytes. |
| Kubernetes API conditions | Each independent condition uses `True`, `False`, or `Unknown`, with reason, message, observed generation, and transition time. | Orthogonal facts remain queryable and stale observations are visible instead of collapsed into one optimistic enum. | This is a status-shape precedent, not Git integration logic. |
| Git plumbing | `ls-remote` lists live remote refs and OIDs; `merge-base --is-ancestor A B` returns 0 only when A is an ancestor of B. | Observe authoritative remote tips, then prove the exact graph relation. | `ls-remote origin HEAD` alone says nothing about whether local `HEAD` is reachable from that remote OID. |

Primary references:

- <https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches>
- <https://docs.gitlab.com/ci/pipelines/merge_trains/>
- <https://gerrit-review.googlesource.com/Documentation/user-review-ui.html>
- <https://github.com/kubernetes/apimachinery/blob/master/pkg/apis/meta/v1/types.go#L1649-L1703>
- <https://git-scm.com/docs/git-ls-remote>
- <https://git-scm.com/docs/git-merge-base>

The common design is not “use a merge queue.” It is: preserve distinct names for
candidate, validated candidate, and integrated target; derive the stronger state
from the target, never from the actor's successful push.

## Contract

The canonical observation is derived, not hand-authored in SOW frontmatter:

```yaml
filing_delivery:
  artifact:
    corpus: zeroemployeeorg/org
    path: projects/<project>/sow/<stream>/<file>.md
    source_commit: <40-hex-or-null>
    source_blob_oid: <git-oid-or-null>
    sha256: <64-hex-or-null>
  policy:
    trusted_remote: origin
    target_ref: refs/heads/main
  observation:
    observed_at: <RFC3339>
    observed_target_sha: <40-hex-or-null>
    live_remote_refs_digest: <64-hex-or-null>
  conditions:
    CommittedLocal: {status: "True|False|Unknown", reason: <machine-reason>}
    RemotePreserved: {status: "True|False|Unknown", reason: <machine-reason>}
    TargetIntegrated: {status: "True|False|Unknown", reason: <machine-reason>}
    CurrentAtTarget: {status: "True|False|Unknown", reason: <machine-reason>}
  integration_evidence:
    kind: "CommitAncestor|RewriteEquivalent|None|Unknown"
    target_commit: <40-hex-or-null>
    provider_event: <provider-object-or-null>
```

Every condition also carries a concise message. `observed_target_sha` is the
Kubernetes-like generation fence: a reader can tell whether an observation was made
against the target it is now viewing. `Unknown` is never accepted by a required
predicate.

Human summaries are projections only:

| Summary | Required facts |
| --- | --- |
| `LOCAL_ONLY` | committed locally, not proved on a trusted live remote ref |
| `REMOTE_ONLY` | remote preserved, target integration false |
| `INTEGRATED_CURRENT` | target integrated and current target path has the artifact identity |
| `INTEGRATED_SUPERSEDED` | target integrated historically, current target identity differs or is absent |
| `UNKNOWN` | any fact required for the requested predicate is unobservable |

These summaries do not replace work status, branch lifecycle, or receipt decision.

## Derivation algorithm

`zeo filing status <path> [--json] [--require remote-preserved|target-integrated|current-at-target]`
is read-only with respect to governed content. A permitted fetch may update Git's
remote-observation metadata but never the working tree or governed refs.

1. Resolve the corpus root and canonicalize the path. Refuse traversal, a symlink
   escaping the corpus, or a path outside the configured SOW/ruling roots.
2. Resolve trusted remote and target ref from repository policy. If policy permits
   default-branch discovery, use the remote symref and record the result; never assume
   every repository uses `main`.
3. Identify the exact source artifact version from the requested source ref:
   source commit, Git blob OID, and SHA-256. Dirty or untracked bytes are reported
   separately and cannot be remote-preserved.
4. Refresh or independently enumerate the trusted remote's live refs. Cached tracking
   refs without prune cannot prove preservation under RULING-391.
5. Set `RemotePreserved=True` only if the exact source commit is reachable from at
   least one enumerated live trusted ref. A responsive remote is not enough.
6. Observe the canonical target SHA. Set `TargetIntegrated=True` with
   `CommitAncestor` when the source artifact commit is its ancestor.
7. If ancestry is destroyed by the configured merge strategy, accept
   `RewriteEquivalent` only when both hold: the target commit exposes the exact
   canonical path and artifact bytes, and trusted provider evidence binds the reviewed
   source head to that target/destination or the target delta independently proves the
   artifact introduction. A pre-existing coincidental blob refuses.
8. Derive `CurrentAtTarget` from the observed target head's current path and digest.
   It may transition after a valid superseding revision without changing the historical
   integration observation.
9. Emit stable JSON and one human line. A status display may exit 0 while displaying
   negatives. `--require` exits 0 only for true, 2 for a governed false, 3 for unknown,
   and 1 for an internal failure.

## Workflow placement

- **Pre-commit:** validate artifact path and declared target policy; print the expected
  intermediate state. Do not require future integration.
- **Post-push / actor finalization:** require `RemotePreserved=True`; if target false,
  render `REMOTE_ONLY` and require an exact coordination PR/ref in the handoff. This is
  a valid actor close, not corpus publication.
- **PR CI:** bind path, source head, source blob/digest, destination ref, and tested
  target generation. Emit `READY_FOR_INTEGRATION`, never integrated.
- **Default-branch reconciliation:** after the provider reports merge, require
  `TargetIntegrated=True`, record its evidence in the ordinary merge receipt/envelope,
  and make the artifact available to trunk-backed board/inbox readers.
- **Board / orient / next / handover:** display work state and delivery state as separate
  axes. A remote-only terminal SOW is conspicuous, never silently treated as fleet state.
- **Historical queries:** show `INTEGRATED_SUPERSEDED` rather than revoking the landing
  receipt when current bytes move forward.

No self-referential commit SHA or volatile truth is written into the SOW. The observation
binds the immutable artifact version externally; Git and provider facts remain the ground.

## Compatibility and migration

1. `last_head_sow_repo` remains parseable in schema Rev 17 and is relabeled in generated
   guidance as `authored_against`. Existing files are not edited.
2. `remote_reachability` remains orthogonal per RULING-391, but its Go implementation is
   corrected before any filing command consumes it. A temporary compatibility renderer
   may map `present` to `RemotePreserved=True`; it may not map current `REACHABLE` until
   the semantic repair lands.
3. `ReceiptCommit.remote_contains: bool` gains a tri-state successor rather than treating
   `false` as both negative and unknown. Old receipts remain readable.
4. Python `git_ref_state` remains a checkout disclosure. The new artifact primitive may
   call shared lower-level Git helpers, but does not reinterpret checkout HEAD as a filing.
5. The org doctrine/authoring reception is a separate one-repository packet after runtime
   behavior is proven. This preserves the one-work-repo rule.
6. Run a read-only census across current terminal SOW tails before making any new
   predicate a universal hard gate. Report counts by condition; do not rewrite history.

## Required adversarial battery

At least one suite uses a real temporary bare remote and real Git objects. Mocks alone
would reproduce the current semantic hole.

1. untracked filing;
2. committed locally, no remote ref;
3. pushed to the correct session branch, absent from target;
4. pushed to another seat's branch, absent from target — exact paid shape;
5. remote server and remote `HEAD` reachable while inspected commit is absent — catches
   the current Go false green;
6. commit reachable only from a deleted remote branch plus stale local tracking ref;
7. multiple remotes, commit only on an untrusted fork;
8. authentication/network failure gives `Unknown`, never preserved;
9. configured/discovered default branch is not `main`;
10. live target differs from stale `origin/main`;
11. normal merge preserving source ancestry;
12. squash/rebase with exact bytes plus valid provider binding;
13. identical path/blob pre-existing on target without source-to-target binding refuses
    rewrite equivalence;
14. target has same path with different bytes;
15. artifact amended on the source branch after an earlier observation; generation fence
    makes the earlier result stale;
16. original artifact repaired by a different successor artifact — exact paid recovery;
17. integrated artifact later superseded at the same path;
18. integrated artifact later renamed or deleted;
19. shallow clone missing ancestry reports `Unknown` or uses proved provider fallback;
20. traversal and symlink escape refuse;
21. remote-only handoff passes `--require remote-preserved` and fails
    `--require target-integrated`;
22. integrated current artifact passes both required predicates;
23. every negative has a valid dual proving no over-rejection;
24. board, orient, next, finalization, PR CI, and reconciliation consume one fixture and
    render the same conditions.

## Bounded implementation sequence

1. **FD0 — semantic repair.** Correct Go remote reachability and add its real-remote
   mutation battery. Do not expose the broken field under a stronger name.
2. **FD1 — artifact observation.** Implement the filing status model and stable JSON;
   reuse post-merge ancestry and trusted-remote inspection.
3. **FD2 — workflow wiring.** Add the predicate-specific finalization, CI, and projection
   call sites. No call site re-implements Git semantics.
4. **FD3 — census.** Measure current terminal tails and classify migration effects.
5. **FD4 — org reception.** In a separate org-only SOW, update doctrine and authoring
   copies after behavior and vocabulary are proven.

FD0 and FD1 touch the same governance substrate and run serially. FD2 waits for their
stable receipt contract. This packet does not override any active RIM0 or Unit 2D path
lease; Master must place it against the then-current runtime program and exact head.

## Review request and authority boundary

Sparring (zero-employee) is asked to attack:

- FD4's branch-handoff exception versus corpus-publication claims;
- historical integration versus current projection;
- rewrite-equivalent false positives;
- remote/provider outage polarity;
- the real-remote mutation battery and the paid recovery case;
- whether any output can still say `durable` while proving only a push.

Master (zero-employee) may charter only after Sparring's exact-head verdict and Principal
release against the live runtime lane. This SOW selects semantics and acceptance; it does
not mutate `zero-employee`, update doctrine, push, merge, or allocate a worktree.

The proposal is resting as `FINDING`: investigation and design are complete; implementation
is unstarted and awaits independent review plus sequencing.
