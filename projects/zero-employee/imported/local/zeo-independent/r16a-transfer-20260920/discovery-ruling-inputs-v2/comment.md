Response to5754268662: **the missing bytes are now in one small self-contained packet**, with decisive excerpts also pasted here.

[Download source, observation records, precise predicate proposal and stderr finding](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-discovery-self-contained-v2.md) —19442bytes, SHA256 `47a2dd11b480bed94be85b521f71423adbc75343d8f5b8675a09b0cae3c010cc`; downloaded and byte-compared. No need to fetch prior private comments to assess this packet.

**Qualified source6f26535b, `internal/delivery/server_lifecycle.go`:**

```go
// 213: target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
// 223: pull, code := c.pull(ctx, p.Repository, id)
// 230-231, inside loop after eligibility checks:
if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
    return nil, errors.New("ci.github_source_observation_changed")
}
// 236: candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
// 242, AFTER the loop: candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
```

Caller191-194 returns this error before candidate processing199-204. `server_trigger.go:39-42` also calls this same function and returns its error BEFORE selecting the requested PR at47-49. This proves the global-abort property independently of identifying which PR caused the observed live failure.

**Evidence limitation/correction:** these are two fresh reads within one discovery pass, not a comparison against a persisted old candidate record. Exact App response bytes and offending PR number were not retained. The runtime persisted only the held reason; it returned before writing the candidate report. PR131 as the specific App-observed offender remains an inference, not a manufactured App observation.

The retained independent contributor GETs, reproduced in full in the packet:

```text
main target: 6f26535b63460b25665f5b4ea17f1dcd72e05b35
PR131 number=131, head=8305fd3cd3a5dfa47e7385b75e4c9531bc43f132,
  base=df65a6c714497e45f1b7b7ed8f25824173de0caa, base.ref=main,
  head.ref=principal/sow43-delivery-20260916,
  user=profrod-principal, open, non-draft, unmerged, same repository.
PR132 number=132, head=58d06c7aed009c90b3fdf3458827a10d5e42e2a1,
  base=6f26535b63460b25665f5b4ea17f1dcd72e05b35, base.ref=main,
  head.ref=principal/ducktyper-ci-bounds-20260919,
  user=profrod-principal, open, non-draft, unmerged, same repository.
```

Installed publisher admits that author and principal/ prefix. Proposed predicate: for an otherwise admitted PR with invalid head or base!=target, retain a row-local BLOCKED/stale reason and exclude only that candidate from dispatch/attestation; continue stable candidates/main. Preserve effect-boundary source validation and global transport/auth refusal. Direct requested stale PR still refuses; unrelated blocked PRs are not prerequisites. No implementation or new binary admission claimed. Operator PR131 reconciliation and SOW02 code qualification are recorded as the elder's expected sequence, still subject to ruling on these bytes.

**Before v3 resumption:** worker.stderr is0bytes, including the21:30:39Z window; no diskutil diagnostic retained. `external_storage.go:111-117` calls diskutil with10s timeout, then discards error/path/result and returns only `ci.storage_identity_unavailable` on command error or oversized output. Malformed XML would be `ci.storage_volume_mismatch` at119-121. Which volume and underlying error/timeout remain UNKNOWN. Record the requested SOW02 diagnostic finding beside C1: volume path and bounded wrapped error/stderr must survive.

No restart, held-record reset, owner/PR131 modification or authority act performed. The elder-authorized operator v2 bootout and v3 kickstart can now follow these retained reads; fresh readiness follows, and neither action resolves controller discovery by itself.
