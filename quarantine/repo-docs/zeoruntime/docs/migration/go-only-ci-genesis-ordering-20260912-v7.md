**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Exact first-producer ordering

Principal decision: retain explicit genesis seeding before scheduled execution. Do not infer that a missing artifact never existed, and do not relax seed refusal using unavailable immutable provider step evidence.

Before publishing the coordinator, prepare the independently qualified release/reusable workflow and protected environment. The environment must admit only the trusted coordinator's default-branch execution; candidate grading receives none of its authority secrets. Bind the actual repository/workflow/reusable identities in the established Operator-signed admission envelope. The first completed qualified coordinator invocation must be an explicit manual `seed_state: true` invocation at the admitted genesis, with empty local pending custody and no earlier completed qualified producer. Verify its uploaded state artifact and completed producer identity before permitting scheduled or workflow_run invocations. Ordinary invocations then restore that exact qualified state and never substitute an empty inventory.

If an earlier qualified automatic invocation completes without an artifact, normal restore and explicit seed both refuse. This is an intentional fail-closed bootstrap boundary, not successful enrollment. Publishing a manual-only workflow and adding schedule later cannot silently solve it: changing the workflow blob changes producer identity, and the current single-producer admission does not accept the old seed artifact. Such a phased rollout needs a separately reviewed producer transition or other qualified immutable evidence. No predecessor producer or new authority was added in this implementation.

The renderer therefore retains its explicit schedule and manual seed input; it does not add a mutable bootstrap variable that could disable the permanent outer gate after enrollment. Installed activation/publication remains outside the completed source-only implementation, pending the Principal's concrete qualified deployment sequence and actual protected authority inputs.
