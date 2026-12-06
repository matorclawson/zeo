# External review changes — 14 November 2026

Start a new agent session with `zeomerger orient --json`. It is read-only and needs no configuration or credential. It describes the safe workflow, blocker ownership and when repeating an operation is forbidden. The complete grammar remains `help --json`.

The normal merge path now requires the configured approval context in branch rules, rather than accepting an unrelated required check. The final check refreshes this rule, strict-base enforcement, the operator veto list, and PR open/draft state before recording an intent. No new signing authority or override was introduced. Once the merge call is in flight a hold cannot promise cancellation.

Backfill dry runs expose `compare_calls`, `compare_cache_hits`, and up to ten `diagnostics` per fork. Each diagnostic has `branch`, `sha`, `code`, `detail` and `next`. Identical comparisons share one result only within that dry run. Unexpected comparison statuses are unknown, never deletion candidates. The live private-fork failure still needs installation/HTTP evidence; changing endpoint syntax without that evidence is not a repair.

An ordinary pass loads current configuration, so a corrected seat registration is evaluated on the next decide/run. A provenance hold alone does not require reviewers to repeat an otherwise unchanged exact-head review. Agents must not edit configuration themselves to force a pass.

Legacy REST branch cleanup still has a read/delete race and lacks the rescue path's mandatory verified archive. Prefer the existing reconcile/archive/drop-plan workflow for deliberate cleanup, retaining its exact-hash authorization and Git lease requirements. Do not mistake improved classification diagnostics for permission to delete unknown branches.

## Follow-up: unsafe cleanup retired (15 November)

Automatic post-merge cleanup now keeps the branch with
`CLEANUP_REQUIRES_ARCHIVE_LEASE`. A successful merge remains successful.
`backfill --apply` returns exit 3 before loading configuration or credentials.
The production GitHub adapter never issues an unconditional branch DELETE.

Use the existing `reconcile`, `archive`, `drop-plan`, `drop` workflow documented
in `rescue.md`. It verifies archive restoration and requires an explicitly
approved plan hash, a separate fork credential, and expected-tip Git leases.
This is a deliberate compatibility change: old cleanup callers keep branches.
Do not retry the old deletion command, reuse its approval hash for a new plan,
or widen rescue ownership rules to suppress a refusal.
