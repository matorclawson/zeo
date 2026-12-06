# Operator review reconciliation — prepared source

Status: PREPARED / UNQUALIFIED. This procedure describes candidate source, not an
activated runtime. Compilation, authenticated socket integration and live provider
qualification are still outstanding. It does not authorize enrollment or activation.

`review.reconcile` observes a previously attempted informational review comment.
It can retain an independent acknowledgement, but cannot create a comment, clear
an auth hold, reset a budget or rerun a reviewer. The enrolled device needs the
explicit `review-reconcile` capability and the matching organization/project
scope. `read` is also needed for `operation.get`. Existing `operate`, `decide` and
`submit` capabilities do not implicitly grant reconciliation.

Use the selected `REVIEW_PUBLICATION` operator fact to identify the job, publisher
policy and `publication_intent_digest`. Check its head, comparison revision and
artifact identity against the intended review. The effect must be
`INTENT_RECORDED` or `OBSERVED_HISTORICAL`; an unknown or auth-held record cannot
be bypassed. The installed publisher must have a Sweep budget with an available
attempt. A readback consumes the same durable lifetime budget as publication.

Prepare a request file, replacing the illustrative values with exact observed
identities. Keep the operation ID stable when retrieving or replaying this attempt.

```json
{
  "version": 1,
  "request_id": "review-readback-001",
  "operation_id": "review-reconcile-001",
  "method": "review.reconcile",
  "params": {
    "scope": {"organization_id": "ORG", "project_id": "PROJECT"},
    "job_id": "EXACT_JOB_ID",
    "policy_id": "EXACT_POLICY_ID",
    "intent_digest": "sha256:EXACT_OBSERVED_INTENT_DIGEST"
  }
}
```

The enrolled client sends this Request through its framed SSH connection to the
gateway, which forwards it on the operator socket; it does not supply a device
identity or runtime root in the request. (The host CLI `zeo operator request`
is removed: under ruling r3 no local process acts as the operator.)

If the connection or reply is lost, query the saved operation using a separate
request file, rather than assuming the readback failed:

```json
{
  "version": 1,
  "request_id": "review-readback-status-001",
  "method": "operation.get",
  "params": {"id": "review-reconcile-001"}
}
```

A completed operation replays its saved result/error without another provider
call. A reserved operation encountered after interruption is completed with
`operator.review_reconciliation_interrupted`, without automatically consuming a
second attempt. Only a new explicit operation can attempt another readback, and
it remains subject to the unchanged lifetime budget, cooldown, exact identity and
auth hold. Changing parameters under an existing operation ID is a conflict.

`OBSERVED` acknowledges the exact comment with source current at that observation;
`SUPERSEDED` retains a historical receipt without current-source eligibility.
Neither is CI success, approval, merge permission or release qualification.
Later disk-only facts always label provider freshness as unobserved.

Fixed error codes distinguish `operator.review_publication_unknown`,
`operator.review_publisher_auth_held`, `operator.review_publisher_scope_held`,
`operator.review_publisher_rate_held`, and reconciliation interruption, unavailable
evidence or unavailable budget. Unknown diagnostics remain
`operator.review_reconciliation_unavailable`; provider bodies and paths are not
returned. Use the publication/budget facts for current local evidence. This
command does not supply a repair or hold-reset procedure.

The provider phase is bounded by the installed timeout, 30 seconds and device
expiry. The gateway transaction lock serializes device revocation with the call;
revocation may wait for this bounded phase. Publisher authority is rechecked at
each provider method. Local filesystem stalls are not claimed to be cancellable.
