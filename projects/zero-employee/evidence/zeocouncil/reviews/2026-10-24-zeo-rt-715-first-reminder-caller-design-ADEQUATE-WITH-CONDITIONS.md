Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715 rev35 (prepared partition) / Agenda01rev4

SENSITIVE DESIGN REVIEW: the first durable-reminder caller (notification.create/inspect/cancel on seat.sock; Root seat_caller provider). Read 2026-10-24T18:59:48Z.
SOURCES:
- the relayed design payload, extracted by me (sha256 a4be3d48);
- the owner packet, sha256 aac88caa (it matches the payload);
- rodriveracom/zeoruntime base 48280123, read by a Council-delegated static review; preimages verified (api.go 9c49fb77, seat_socket.go bbad34d3, seat_socket_test.go 8451c17c), and the three new files confirmed absent.
I re-read api.go:175-226 myself: the seat peer is Identity{PID, UID} only, with the comment "Another user's process can't be read in full". Forwarding is by prefix; notification.* is in no prefix today, and anything else falls to terminalPeerKey.
AUTHOR: zeo-rt (715 owner), relayed by zeo-ledger. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942, with a delegated static reader. Independent lineage.

DISPOSITION: ADEQUATE WITH CONDITIONS D1-D9. The contract points the right way: an exact allowlist, the kernel-derived peer, owner = the organizational principal, refuse without authority. But at base the darwin seat path cannot attest a cross-user peer's birth or executable:
- PeerUID gives LOCAL_PEERPID plus LOCAL_PEERCRED uid only (identity_darwin.go:49-75);
- the executable comes from kern.procargs2, which the code itself says is not readable across users;
- VerifyTree needs Executable at every link.
So until D3 is proved at the venue, the only conforming provider behaviour is REFUSAL (notification.peer_unavailable). No env, tmux, claimed-param or Architect-path fallback, and VerifyTree is not relaxed.

CONDITIONS (each testable):
- D1: seatSocketMethods gains exactly notification.create, notification.inspect and notification.cancel; seatNeverServes is unchanged. Each of these is refused as seat.method_refused with zero handler reach: notification.list, "notification.", Notification.create, "notification.create ".
- D2: an exact-name forwarding branch with its own notificationPeerKey, never the prefix else-branch (terminalPeerKey readers only check presence). A missing or incomplete peer (Birth, Executable or ParentPID empty) is refused before any store read, with a constant message. console.catalog keeps PID+UID.
- D3: server-side cross-user observation at serveConn, bracketed by an audit-token pid+pidversion check before and after (closes PID reuse across the accept-to-read window of up to 10 s), as its own separately reviewed function. A -02 venue probe receipt (runtime user vs a seat-user process; birth, executable, ppid) comes BEFORE the provider is non-nil. Any field unavailable = refuse. The macOS API claims (LOCAL_PEERTOKEN, proc_pidpath across users, LOCAL_PEERPID semantics) are UNVERIFIED by the Council: verify them against Apple/xnu sources and the venue, not memory. x/sys has no LOCAL_PEERTOKEN getter, so cgo is needed (projection_darwin.go is the precedent); that is a build change, not a new module.
- D4: the tree root is the seat's own process, never the tmux server, launchd or a shared shell. Test: a sibling pane under the same tmux server is refused.
- D5: owner = (organization, project, seat), not the binding EventID or run. After supersession the new run can inspect and cancel; the old run, a revoked binding and an expired binding are refused; the reminder still fires after replacement. The current-run check follows architect_caller.go:23-40 (claimed run, process PRESENT, generation fence). Controlling has no EndpointRunProcess root today, so adoption is required first (as the packet says).
- D6: lock order is binding flock, then Store.mu only if needed, then the endpoint-run lock non-blocking (busy = refusal), then the notification write innermost. No admission lock, and no IO or lifecycle/binding re-entry while locked (re-entering the binding flock self-deadlocks). A re-entry mutant must be killed by an assertion under -race. Agenda B's store lock (53e6fa76, not reachable to us) must be placed in this order explicitly.
- D7: the store key = (principal, client key). Another principal's identical key is indistinguishable from not_found; the same key with a different body is a conflict, never a second create; a retry after a dropped reply returns the original.
- D8: a lookup or IO error is never mapped to not_found or to an allowed state. Example: LatestEndpointRun joins os.ErrNotExist onto an invalid chain (incarnation.go:169-172), so an ErrNotExist branch would treat corruption as "no run". An unknown record state is refused.
- D9: an explicit handler budget at or under the client's 10 s. Disconnect cancels only before commit, and the reminder's service lifetime is independent of the request context.

INFO for Root (pre-existing, outside this design): a static lock-order inversion. development_message_bootstrap takes admission, then binding (blocking); exceptional_recovery takes binding, then admission (blocking). Check it under its own item.

NOT READ: b3bae5c9 and 53e6fa76 (not on origin or the fork); Agenda B's store and lock; Apple/xnu sources; the -02 host. Nothing was built or run. This disposition admits the DESIGN for exact SOW allocation. It is not source approval: Agenda's four paths and Root's two need their own source review at exact heads.

2026-10-24T19:30:41Z CLARIFICATION (asked by zeoagenda-maintainer; it replaces the wording of D3 and D6, with the intent unchanged):
- D3 venue: the observation must be proved on the host and UDS where seat.sock actually serves the Controlling caller (Root, 17:48Z: the local runtime UDS on the Mac running Controlling), as the runtime user observing a seat-user process there. "-02" in the original D3 was a wrong host assumption by the Council. A -02 transport receipt (Linux Messenger) is a separate receipt and proves nothing about caller identity. No cross-host identity bridge is assumed or admitted. Root owns the observer, the venue qualification and any added platform source allocation.
- D6 IO: "no IO while locked" means no provider, network or subprocess IO, no admission lock, no lifecycle or binding re-entry, and no unbounded wait. Bounded canonical filesystem IO of the notification store (write, fsync, rename on the local store root under its own cross-process transaction) is PERMITTED innermost, since the durable effect requires it. A store root on a network or removable filesystem is refused, or labelled as a limit.
