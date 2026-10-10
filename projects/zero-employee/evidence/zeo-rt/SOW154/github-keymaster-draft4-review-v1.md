# Runtime review: GitHub keymaster draft 4

Reviewed exact org commit `1a4868c85d70e2a75dc99b6eb75bc87c9310f131`, `projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-4.md`, 31,121 bytes, SHA256 `1ab0cb028addb08e210592f9fb7c2f96ece85ae9713f3b709f9b35a2ce7c1eae`. Full contents independently matched to the Git blob before review. This supersedes the request to review draft 3; draft 2's findings remain historical.

## Corrections accepted on paper

G1's restricted construction is sound under the stated assumptions: first parent A, no descendant of A in the second-parent history, and an actually enforced no-rewind/no-delete policy for every writer. A competing forward move to B cannot fast-forward to the proposed C. This is a narrower construction, not a new GitHub compare-and-swap API. New refs are create-only. Require real recording/controlled fixtures; RT has not run a provider mutation to establish this.

G4 now declares fresh policy reads, numeric identity pins, App permission separation and canonical path checks. The policy-read/submission interval is explicitly a residual, not an atomic GitHub policy fence. G5 explicitly refuses locally gated repositories until a changed publication policy is adopted; no adoption is inferred. G6 provides bounded reads and explicit incomplete pagination. Merger and check-writer custody remain outside ZEOconnect; protected immutable service custody and actual isolated principals remain prerequisites.

## K1: deterministic object identity is not operation identity

Section 5.3 fixes author, committer and dates but does not make operation identity part of the commit bytes. Two operations can have identical tree, parents, author, committer, message and dates; they then have the same OID. Fixed dates alone do not establish distinct provenance. This directly conflicts with fixture 10.9's claim that structurally equal operations reconcile only to their own OIDs.

Declare a unique, durable execution marker in the exact canonical commit payload (including any declared message addition), or explicitly narrow the guarantee to content-equivalent publication and provide another authenticated provenance mechanism. Do not infer operation ownership from text naming an App. Precomputation must match the exact serialisation GitHub uses; a mismatch remains fail-closed with no ref update. Exercise identical payloads in the same timestamp interval and a lost create response. [GitHub's commit API](https://docs.github.com/en/rest/git/commits#create-a-commit) lists the fields that become the commit; their values are not proof of the submitting principal.

## K2: authority and predecessor ownership at submission

The final fence is described as a re-check immediately before an effect. State explicitly whether the protected conditional `objects_created -> ref_submitting` transition is the serialised admission boundary shared with binding/incarnation revocation, stops and recovery ownership. Either carry current authority through actual submission or adopt the exact bounded in-flight allowance after that protected transition. A stale worker must be fenced from making a first or second provider submission after another worker recovers the row; a row update alone cannot stop an already escaping external call. The same rule applies to PR writes.

The ref hold is a useful correction. An owner's observation that the ref still equals A is expressly not negative completion evidence. Releasing the hold after that observation must not relabel the old operation as non-effect or permit a retry of its uncertain dispatch. Specify proven drain/fencing, or an explicit receipted acceptance of the surviving late-write risk, preserving the old uncertainty. Test revocation on both sides of the protected boundary, surviving-worker recovery and delayed ref completion after a release request.

## K3: the PR head can move after the fence

`pr.open` checks branch head C, then sends GitHub a branch name. A permitted concurrent publish can move that branch to D before GitHub creates the PR; the created PR starts at D. The API takes a branch head, not an expected head OID. Thus a preflight read alone cannot enforce the promised exact opening head. [GitHub's PR creation API](https://docs.github.com/en/rest/pulls/pulls#create-a-pull-request) supports this endpoint distinction; the race is RT's source reasoning, not a live experiment.

Serialize all Broker writes to that head through the opening effect and preserve the hold across uncertain completion, or use an immutable operation-specific head under the actual ruleset, or explicitly return a distinct conflict/uncertainty when the observed PR head differs. A mutable branch's latest head is not historical proof of its creation head. Reconciliation needs durable opening evidence; if that historical value cannot be proved after a lost reply, remain ambiguous. Include publish-between-fence-and-create, moved/closed PR recovery and concurrent PR updates. PR updates also need their original operation identity and exact final body bound before confirmation; the original PR-open marker alone does not identify a later update.

Disposition: **not cleared as a whole** pending K1-K3. These are documentary/protocol findings. No GitHub write, credential access, ruleset change, new service, live adoption, Runtime implementation or gate result is claimed by this review.
