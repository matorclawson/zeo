# Worker v2 review after PR134

Base: b696be62a61561ee78a5d6e13ffbc6478fc7a31d, the merged PR134.
Authority: issue717 comment5743571507, R-7. Reuse cf1bdfd6,
56fc04ea, 2dabe07c and df83defb; bounded repositories org3 and runtime2.
No worker installation or transition is authorized by this document.

## Ownership before effects

The imported Transition called Fence before checking ownership. The actual
host Fence pauses provider scheduling and stops the guest service, so refusing
later did not preserve a foreign worker. Transition now checks ownership,
reserves the venue, rechecks ownership under that reservation, and only then
fences. Regression cases reject missing, uncertain and unreadable ownership,
and ownership loss during reservation, without calling Fence or ReplaceProfile.

Focused validation on this worktree:

    GOMAXPROCS=2 go test -p 2 ./internal/localci -run 'Test(Transition|HostTransition|HostReplaceProfile|WorkerPolicyV[12])' -count=1 -v

Exit0, PASS, package0.747s. These are local fixture tests, including subprocess
crash recovery, not isolated full-gate qualification or a live worker exercise.
The crash helper skips its ordinary invocation and runs under the crash test.
Full make verify and independent review remain outstanding for the final head.

## SPLIT RECOMMENDED: guest environment migration

The imported host ReplaceProfile installs an immutable policy and rewrites the
owner record; it does not change agent.env or the service inputs. Fence stops
the agent. Transition then calls Check, which requires both new provider labels
and an active service with matching executable/environment/service pins. No
Prepare or registration step occurs between replacement and Check. Therefore
this path cannot establish the claimed completed v1-to-v2 transition from the
observed stopped/org-only worker.

Host replacement tests exercise the record swap directly; their success does
not validate live environment replacement or registration. Do not prescribe
install followed by serve as a complete migration, edit labels manually, or
weaken Check to make the incomplete path pass.

Proposed separate implementation slice within this review:

1. Specify immutable incoming non-secret label/environment inputs and exact
   expected hashes, preserving credential custody and the bounded repo set.
2. While exact ownership and venue reservation are held, fence and prove
   set-wide quiescence before any guest change.
3. Implement bounded atomic guest input replacement with retained old/new
   identities and a durable recovery phase. Never expose secret environment
   content to the caller or adopt a mismatching file after interruption.
4. Start and authenticate the new registration with scheduling still paused;
   validate actual executable, environment, labels and all admission bounds.
5. Define recovery at each boundary including interrupted file replacement,
   owner-record change, registration and final acknowledgement. Unknown results
   retain custody; no automatic replay or scheduling enablement.
6. Add tests of the actual host sequence and failure boundaries, then isolated
   full gate and independent review before an Operator transition procedure.

This is an explicit remaining design/implementation split, not shipped behavior.
The existing transition command is not ready for live use. No activation command
is included. The bootstrap App publisher remains temporary and must be revoked
when the standing controller is live; R-8 does not qualify this new source head.
