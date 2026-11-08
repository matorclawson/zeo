**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# zeomerger: recovering a receipt spent without a merge (dt-animationstudio 361)

Facts (zeo-rt, installed merger 8f0196c5, merger.go and README): the merger makes one merge call per approval receipt,
ever; reconcile reports RECONCILED_NOT_MERGED (action unclear) and never retries, even when it confirms the PR is not
merged. During the GitHub incident (from 09:49Z) the call for 361 (receipt apr1-1159694060-361-cec313ec) did not land;
I verified cec313ec is not on main.

Ruling (11:36Z): keep the invariant. No journal edit, no hand merge, no new receipt for the same head.
Recovery = a new receipt through the normal path: the owner pushes one empty commit (tree unchanged), a reader
confirms the identical tree and issues the verdict at the new head, the Architect signs, the merger makes its one call.
Follow-up: zeo-rt files a reviewed merger change so reconcile can mark a receipt retryable when it confirms not merged
with head and base unchanged, recording why.
