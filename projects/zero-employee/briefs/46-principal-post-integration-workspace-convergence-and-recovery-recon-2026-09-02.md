---
genre: principal-recon
project: zero-employee
scope: "delivery:post-integration-convergence; runtime:workspace-retirement; recovery:wrong-merge-and-stranded-bytes"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte recon under Operator direction to end branch/worktree accumulation without risking local or Git history loss."
correlation_id: corr_post_integration_workspace_convergence
org_provider_main: 348851bf5b9c232b8ac373771991865f8a5867b1
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
related_programs: [APP-V0, Unit-2D-IV, Unit-7D, transactional-session-topology]
---

# Principal recon — post-integration workspace convergence without byte loss

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The GitHub App must not become a remote broom pretending it can see local state.
Remote integration and host-local convergence are two coordinated control loops:

```text
GitHub delivery controller
  merges exact accepted bytes
  certifies protected trunk
  emits DeliveryCertified
             |
             v
host-local ZEO workspace reconciler
  inventories registered repository + every worktree/ref
  proves preservation and reconstructability
  proposes one separately authorized effect at a time
  emits CanonicalConvergenceReceipt / RetirementReceipt
             |
             v
delivery controller
  may retire the remote branch only after local receipts + retention policy
```

The GitHub App owns provider effects. A deterministic local ZEO service, operating
through Unit 7 capability leases, owns filesystem and local-Git effects. Neither
inherits the other's authority. The ordinary Operator surface reports outcomes and
incidents, never a cleanup queue.

This is not a new rival program. It is the already-reserved post-certification half
of the Autonomous Delivery Controller, consuming Unit 2D-IV reconciliation and Unit
7D conservative workspace retirement. Call the vertical **APP-V1 Workspace
Convergence** in the dependency map; do not mint a second repository collector.

## 1. Paid failures and live hard-byte census

The Operator reports recurring duplicate successor work, stale local trees and
branches, borrowed dependency trees that produce phantom failures, and recovery of
logic after erroneous merges only because Git still retained it. Corpus bytes
independently record the same classes:

- `projects/ducktyper/sow/d5-evidence-rerunnability/...SOW-01...` proves a promoted
  evidence archive's `node_modules` symlink escaped into `/private/tmp`; it could run
  green against the volatile source rather than the archive being certified.
- `projects/ducktyper/sow/sfx-vault/SFX-VAULT-SOW-25...` records a fresh worktree
  failing because a required generated dependency build was absent while the primary
  checkout's prior local build hid the requirement.
- RULING-372 was paid by two concurrent seats sharing an index, causing correct bytes
  to land under unrelated commit provenance.
- Brief 36 records authored artifacts described as delivered while their only useful
  location was a temporary worktree or unintegrated branch.

At 2026-09-02T17:48:19Z, read-only Git/provider observations measured:

| Repository | Worktrees | Local branches | Remote heads | Dirty worktrees | Detached worktrees | Open PRs |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `rodriveracom/org-zeroemployeeorg` | 32 | 42 | 367 | 3 | 3 | 11 |
| `rodriveracom/zero-employee` | 9 | 4 | 22 | 1 | 5 | 2 |

The counts are observations, not deletion instructions. Some resources are active,
some preserve history, and some are merely old. Names and age cannot distinguish
them.

The canonical org checkout was dirty and its local `main` had unique local commits
while also behind its observed tracking ref. The canonical work checkout was clean
but behind provider `main`. A command that normalizes either checkout generically
would be unsafe in the first and potentially valid only after liveness and freshness
checks in the second.

## 2. What exists and where it stops

### 2.1 APP-V0 stops before deletion on purpose

`autonomous-delivery-t1-SOW-02` section D merges, reconciles and certifies. Line 120
separates merge, certification, filing, closure, close-without-merge, branch deletion
and worktree retirement. Probe 21 requires success to leave branch and worktree
intact. Brief 25 likewise reserves `RetirementReceipt` to Unit 7 and requires each
mutating verb to be a separate effect.

That boundary remains correct. Extending the App to issue `git worktree remove` over
SSH would collapse provider authority, host credentials, local liveness and byte
custody into one service.

### 2.2 The intended models already exist in design

Unit 2D-IV already proposes `RepositoryObservation`, `WorkClaim`,
`ReconciliationFinding`, `StrandedRisk` and `RetirementReceipt`, with the rule
“uncertainty preserves bytes.” Unit 7 already proposes `RepositoryRegistryEntry`,
`WorkspaceLease`, `SandboxBootReceipt`, dependency digest, exact-SHA gating and
conservative retirement.

APP-V1 adopts those objects. It does not create alternative `CleanupJob`,
`BranchOwner` or `WorkspaceStatus` types.

### 2.3 Current mechanics cover only a narrow pilot

The Python runtime currently has three overlapping surfaces:

1. `zeo session retire-work` requires an `INTEGRATED` worker, checks the worktree is
   clean and removes it without force. It does not retire its branch and is scoped to
   a tracked Master-session projection.
2. `zeo git gc` deletes only session-proven retired local branches, checks ancestry
   against local `origin/main`, and refuses every unregistered branch. This is
   conservative but has no provider-freshness proof, remote-branch effect, retention
   policy, per-effect receipt or restart reconciliation.
3. `zeo workspace retire` loads a relay instance, executes
   `git worktree remove --force`, then retires the instance regardless of whether
   removal succeeded. Its single test creates and retires a clean worktree; no dirty,
   unique-byte, wrong-repository, stale-fence or interrupted-effect refusal test
   protects the forced path.

The third surface is unsafe for governed cleanup and must not be used as a collection
mechanism. APP-V1 consolidates it behind the same conservative evaluator as Unit 7D.

### 2.4 Current Doctor is safe but incomplete

Running `zeo git doctor` and dry-run `zeo git gc` on both live repositories produced:

| Repository | Sessions found | Worktrees reported | Branch rows | Blockers | Deletable |
| --- | ---: | ---: | ---: | ---: | ---: |
| org | 0 | 32 | 373 | 0 | 0 |
| work | 0 | 8 at the first observation | 21 | 0 | 0 |

A ninth work worktree appeared before the later census, which is direct evidence that
any collection plan needs a cutoff and immediate revalidation.

Refusing all deletions without a session proof is safe. Reporting zero blockers while
dozens of unregistered worktrees exist is not an adequate organization-health
diagnosis. `UNREGISTERED_PRESERVE` must be visible, not silently absent from blockers.

### 2.5 Cold-start routing also reproduced local duplication

The installed `zeo cold-start` was invoked read-only against the work repository. Its
target-repository promise held: zero target writes. But supplying a project SOW path to
the documented `--sows-root PATH` option produced a doubly prefixed output path beneath
`projects/zero-employee/sow/projects/zero-employee/sow/`. The untracked generated copy
was removed without touching the prior durable cold-start SOW.

This is an interface ambiguity to repair in its own lane. It demonstrates why a tool
that creates local records must receipt its resolved corpus root and canonical output
path before writing; it is not folded into workspace cleanup implementation.

## 3. One lifecycle, multiple separately fenced resources

A delivery does not have one disposable “branch.” It has a resource set:

- provider PR and provider head ref;
- local branch refs on zero or more hosts;
- linked worktrees and detached verification worktrees;
- canonical checkout state;
- index, tracked modifications and untracked files;
- ignored dependency, cache, generated and output paths;
- submodule, LFS and sparse-checkout state;
- repository-level stashes and auxiliary refs;
- running seat instances and workspace leases; and
- accepted-head, merge, certification, closure and handover receipts.

Each resource carries its own state and effect. A PR merge never implies any local
resource is redundant.

Stable reconciliation states are:

```text
UNKNOWN
UNREGISTERED_PRESERVE
ACTIVE
DELIVERED_UNINTEGRATED
INTEGRATED_RETAIN
DIRTY_UNACCOUNTED
UNIQUE_BYTES
QUARANTINED
RETIRE_ELIGIBLE
RETIRING
RETIRED
EFFECT_AMBIGUOUS
```

Silence, age, a merged PR, a closed terminal, an absent process, a branch-name prefix
or a green test never maps directly to `RETIRE_ELIGIBLE`.

## 4. Authoritative objects

APP-V1 consumes, completes and version-binds these objects:

### `RepositoryObservation`

Repository ID and provider ID; canonical remote and protected ref; host ID; resolved
top-level and common Git directory; topology kind; local and provider ref tips;
worktree inventory; dirty/untracked/ignored summaries; stash/submodule/LFS state;
active leases; observation cutoff; and evidence digests.

### `WorkspaceLease`

Repository, absolute managed path, owning packet/attempt/seat/instance/epoch, base,
branch, expected head, scope, dependency policy, dirty policy, issue/expiry/revocation,
heartbeat observation and fencing token.

### `WorkspaceBootReceipt`

Exact checkout head; lockfile and package-manager digest; runtime/toolchain versions;
install command and exit; allowed external content-addressed dependency store; symlink
realpath census; required generated-producer steps; gate command; and receipt digest.

An arbitrary symlink into another worktree is a refusal. A package-manager-owned link
into an explicitly registered immutable content-addressed store may be allowed by
policy. “It resolves today” is not reconstructability.

### `RecoveryManifest`

Every unique tracked/untracked path and digest; source Git objects and refs; optional
Git bundle or quarantine archive; encryption/redaction disposition; recovery command;
retention expiry; and verification that recovery material is outside a temporary tree.

Secrets are never copied into an ordinary archive. A secret-shaped or unreadable path
routes to quarantine under a capability that can preserve it without exposing bytes to
the model.

### `RetirementCandidate`

One exact resource, fresh observation ID, preservation proofs, integration and closure
receipts, retention rule, liveness result, expected precondition fingerprint, proposed
effect and rollback/recovery statement.

### `RetirementAuthorization` and `RetirementReceipt`

Authority source; exact candidate digest; one allowed effect; expiry; idempotency key;
pre-effect re-observation; effect result; postcondition; recovery locator; and controlled
terminal or ambiguous state.

No free-form “cleaned up” claim substitutes for these fields.

## 5. Two controllers and an event bridge

### 5.1 Provider Delivery Controller

The GitHub App:

- emits `DeliveryCertified` only after accepted-head containment and post-merge gates;
- leaves the provider branch during retention;
- closes a merged PR only through provider merge semantics;
- sends a signed, replay-safe convergence request containing identifiers and digests,
  never a shell command or filesystem path chosen by a model;
- waits for host receipts before considering local convergence complete; and
- performs remote-ref retirement as a later, separately authorized provider effect.

### 5.2 Host Workspace Reconciler

A modelless local ZEO service:

- discovers registered repositories and all Git-linked worktrees from the common dir;
- joins resources to leases, packets, sessions, delivery receipts and active actors;
- reports every unregistered or ambiguous object;
- validates dependency and generated-state reconstructability;
- creates candidates but does not infer authorization;
- executes one local effect through Unit 7's capability broker;
- re-observes after every response; and
- resumes from receipts after restart.

The GitHub App never receives general local-shell, directory-delete or credential
access. The local reconciler never receives provider merge authority.

## 6. Separate effects and safe order

For one successfully certified packet, the default order is:

1. `OBSERVE_REPOSITORY` — read-only, provider-fresh and host-local snapshot.
2. `CLOSE_PACKET` — organizational lifecycle effect after certification.
3. `HOLD_RETENTION` — duration and required evidence come from committed repository
   policy, not code defaults or model taste.
4. `CONVERGE_CANONICAL` — optional clean fast-forward of the canonical checkout.
5. `RETIRE_WORKTREE` — remove one exact noncanonical clean worktree.
6. `RETIRE_LOCAL_BRANCH` — delete one exact local ref after worktree removal.
7. `RETIRE_REMOTE_BRANCH` — delete one exact provider ref after local receipts and
   retention expiry.
8. `PRUNE_WORKTREE_METADATA` — only stale administrative metadata proven to reference
   no extant path or active lease.

Every numbered mutation is a separate authorization, idempotency key and receipt. A
failure at step 6 cannot erase the successful receipt for step 5 or cause a blind
retry. Multi-resource loops may plan in bulk but execute and receipt one resource at a
time.

## 7. Canonical checkout convergence

The canonical checkout is protected infrastructure, not another disposable worktree.
It may fast-forward only when all conditions hold at the immediate effect boundary:

1. registered repository and canonical absolute path match;
2. active processes/leases do not claim a conflicting operation;
3. current branch is the registered protected base;
4. index, tracked and governed-untracked state are clean;
5. local base has no commits absent from the fresh provider base;
6. provider base is a descendant of local base;
7. submodule/LFS/sparse state meets repository policy; and
8. `git merge --ff-only` reaches the exact re-observed provider tip.

Ahead, diverged, dirty, detached or wrong-branch canonical state emits an incident and
preserves everything. No reset, checkout, stash, force, rebase or branch switch is an
automatic convergence strategy. Stashes are common-dir state and cannot be silently
attributed to whichever worktree is being inspected.

## 8. Worktree retirement proof

A worktree becomes `RETIRE_ELIGIBLE` only if:

- it is registered, noncanonical and inside its repository's allowed managed root;
- its lease is explicitly released or expired with no live actor and no active packet;
- exact head and branch are observed and unchanged since the candidate;
- accepted content is certified on protected trunk, or every unique commit is covered
  by a verified RecoveryManifest;
- tracked and untracked bytes are empty under governed policy;
- ignored paths are either absent or proven reconstructable by the boot receipt;
- no symlink escapes to another worktree or unregistered mutable directory;
- no submodule, LFS, sparse or generated-producer state is unresolved;
- no handover, review, incident or ambiguity still names the workspace as recovery
  ground; and
- retention policy permits this exact resource effect.

Removal uses ordinary `git worktree remove`, never `--force`. A refusal remains a
visible candidate with its cause. The relay instance changes to retired only after the
filesystem postcondition is proven; failure cannot produce “instance retired,
worktree still present,” and removal cannot precede byte custody.

## 9. Branch and remote-ref retirement

Local branch deletion requires the worktree retirement receipt plus a fresh proof that
the exact ref has no unique unpreserved commits. `git branch -d` remains a useful final
guard, not the source of authority.

Remote branch deletion requires all of:

- exact provider repository and ref identity;
- PR/delivery linkage;
- accepted-head and target certification;
- retention expiry;
- every registered host either converged or explicitly quarantined;
- no open handover/incident/recovery reference;
- a fresh comparison proving the ref did not move after authorization; and
- one GitHub App effect fenced to that ref SHA.

A moved remote ref refuses. Force deletion, wildcard deletion and “delete all merged
branches” are absent from the capability grammar. Historical resources predating
managed leases are inventory-only until individually adopted or explicitly disposed;
APP-V1 does not bulk-delete the current estate.

## 10. Dependency and generated-state correctness

Every code gate runs in a workspace whose `WorkspaceBootReceipt` matches:

- current lockfile bytes;
- package-manager/runtime/toolchain identity;
- workspace package graph;
- generated source prerequisites; and
- allowed dependency-store topology.

Borrowing `node_modules` from another worktree, copying a primary checkout's generated
tree, or linking to `/tmp` is `DEPENDENCY_PROVENANCE_MISMATCH`. The gate refuses before
typecheck. The repair is a lockfile-exact install and declared producer build inside
the target workspace, or use of a content-addressed store whose immutability and
package-manager ownership are verified. A borrowed tree's red result cannot grade the
candidate, and its green result cannot certify it.

Dependency caches are disposable only when the receipt proves their reconstruction.
Application outputs, fixtures, evidence, media and generated sources are not called
caches merely because `.gitignore` matches them.

## 11. Wrong-merge recovery

Certification proves the reviewed candidate landed as authorized; it does not prove a
later product judgment cannot find the change wrong. The system therefore retains:

- merge commit and parents;
- accepted head and reviewed manifest;
- exact changed-path/content digests;
- gate and verdict receipts;
- provider head ref until retention expiry; and
- a recovery instruction that moves forward through a governed revert or repair.

Protected trunk is never rewritten to “undo” a bad merge. A deterministic revert
candidate may be generated, but it is a new packet with conflict detection, gates,
review and effect authorization. If post-merge comparison finds accepted paths or
digests absent, certification fails immediately, the branch/worktree remain retained,
and one incident is raised. Cleanup never races the investigation.

For squash/rebase support later, content identity plus a closed changed-path manifest
is mandatory; commit ancestry alone cannot prove the reviewed bytes survived. APP-V0
continues to permit merge commits only.

## 12. Immediate containment

Until APP-V1 is implemented and accepted:

1. Do not use `zeo workspace retire` to remove governed worktrees; its current forced
   removal path is not a retirement proof.
2. APP-V0 D/E must continue leaving branches and worktrees intact.
3. Use `zeo git doctor` and `zeo git gc` as report/refusal instruments only on the
   current estate; zero blockers does not mean zero unregistered risk.
4. Never bulk-delete or force-delete the observed legacy branches/worktrees.
5. Never borrow another worktree's dependency tree. Install from the exact lockfile in
   the target workspace and run required producers there.
6. A clean, known-redundant worktree may be proposed for retirement, but no automated
   deletion is authorized by this brief.
7. Any discovered unique or dirty bytes are preserved and routed to their owning seat;
   detection grants no authority to adopt, commit, move or delete them.

## 13. Packetization

### APP-V1-A — reconcile and refuse

Adopt Unit 2D-IV observation/finding types; register provider repository identity and
canonical/managed roots; enumerate unregistered worktrees, dirty state, refs and
leases; repair Doctor's ornamental zero-blocker result. Read-only except receipts.

### APP-V1-B — boot provenance

Adopt Unit 7 `WorkspaceLease` and `SandboxBootReceipt`; add lockfile, toolchain,
producer and symlink-containment proofs; route all exact-SHA gates through the receipt.

### APP-V1-C — conservative local effects

Replace the forced workspace-retire path with candidate, authorization, one-effect
execution, postcondition and restart reconciliation. Add canonical fast-forward,
worktree retirement and local-branch retirement as distinct capabilities.

### APP-V1-D — provider retention effects

Connect certified delivery events to host receipts; implement SHA-fenced remote-branch
retirement after committed policy retention; preserve incidents and ambiguity.

### APP-V1-E — estate migration and dogfood

Enroll only positively owned resources first. Inventory legacy resources without
deleting them. Dogfood one complete delivery from workspace boot through merge,
retention, local convergence and remote retirement on two hosts or one host plus an
explicit absent-host fixture. Then decide fleet enrollment.

APP-V1 is sequenced on the consolidated dependency map. APP-V0 D/E remains the urgent
merge-deluge path and is not widened to include local deletion. APP-V1-A may be
designed after the map; no implementation clock starts from this recon.

## 14. Acceptance floor

1. dirty worktree refuses and loses zero bytes;
2. untracked file refuses even when all commits are merged;
3. ignored evidence/media refuses classification as cache;
4. dependency cache retires only with a reproducible boot receipt;
5. `node_modules` symlink into another worktree refuses before gate execution;
6. package-manager link into an allowed immutable store passes only with exact policy;
7. missing generated producer output causes boot refusal, not candidate failure;
8. unregistered worktree appears as `UNREGISTERED_PRESERVE`, never healthy silence;
9. active actor/lease blocks retirement despite a merged PR;
10. quiet or dead process never proves vacancy or release;
11. local unique commit not on provider is preserved and blocks deletion;
12. squash-equivalent content without governed manifest cannot authorize deletion;
13. accepted-head containment plus changed-path digest permits merge-commit candidate;
14. provider ref moving after plan refuses remote deletion;
15. local branch moving after plan refuses local deletion;
16. clean canonical behind provider fast-forwards to the exact re-observed tip;
17. canonical ahead, diverged, dirty, detached or wrong-branch refuses without stash or reset;
18. stale local `origin/main` cannot prove provider preservation or retirement;
19. unresolved repository stash produces visible stranded risk;
20. submodule/LFS/sparse mismatch refuses;
21. symlink escape outside the managed root refuses;
22. worktree removal failure leaves instance non-retired;
23. crash after removal but before receipt reconciles once without second removal;
24. crash between worktree and local-branch effects preserves the completed first receipt;
25. retention not expired refuses every deletion effect;
26. open incident or handover recovery pointer blocks retirement;
27. post-merge missing accepted content fails certification and preserves all resources;
28. erroneous merge produces a governed forward-revert candidate, never trunk rewrite;
29. legacy estate scan proposes zero automatic deletions;
30. two concurrent plans for one resource admit exactly one fencing token;
31. wrong repository/common-dir/path refuses before observation is trusted;
32. healthy sweep produces no Operator task;
33. ambiguity produces one incident and no automatic retry;
34. known-bad removal of each refusal comparison makes its targeted test fail;
35. full dogfood ends with exact delivery, canonical convergence and retirement receipts
    while the accepted bytes remain recoverable through the stated retention boundary.

## 15. Questions for Sparring

1. Is APP-V1 correctly a vertical over existing 2D-IV and 7D objects, or does any
   object above duplicate an already-landed runtime representation?
2. Does the two-controller boundary keep the GitHub App from acquiring local-shell
   authority while still achieving unattended convergence?
3. Is forbidding `zeo workspace retire` as current containment warranted by the exact
   forced-removal bytes, or is there an external guard not sampled here?
4. Are ignored files classified conservatively enough without making dependency caches
   impossible to retire?
5. Does remote-branch retirement wait on too much, too little, or the right cross-host
   evidence?
6. Can wrong-merge recovery preserve accountability without retaining every branch
   forever?
7. Does APP-V1-A belong after APP-V0 D/E, or is the live forced-retire path severe enough
   to require a smaller refusal-only patch before D?

No work-repository mutation, cleanup, deletion, branch retirement, workspace move,
dependency install or provider effect is authorized by this recon. The next act is one
Sparring verdict and dependency-map incorporation, not implementation.
