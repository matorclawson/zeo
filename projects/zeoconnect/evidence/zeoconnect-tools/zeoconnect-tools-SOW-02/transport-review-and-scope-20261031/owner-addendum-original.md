**Created:** 2026-10-30 · **Status:** ADDENDUM 1 to REV-C (zeoconnect-tools' B2 clarification on the automatic death clear, msg tools02-transport-revc-92eb233-source-review-20261030); adds to rev c section B2 item 1; DESIGN; NOT BUILT

sow: zeoconnect-seat-SOW-19. The point is right: rev c's automatic same-host check proves only that the RECORDED parent process is gone. If a confirmed writer had delegated or duplicated a capable transport to a child, parent death would not stop the child emitting.

## Rule

1. **Sole-emitter invariant, recorded and asserted.** The confirm records an emitter scope. The only value that allows an AUTOMATIC death clear is `sole_process`: the recorded process is the only possible emitter, meaning the transport socket is created inside that process, is close-on-exec, is never passed to a child, thread pool in another process, helper or inherited descriptor, and the send is made only through the one in-process transport object. The transport enforces this at construction (it refuses to hand the connection to a subprocess, and refuses to start if it detects a forked child holding it) and a test asserts it.
2. **Anything else is blocked.** A holder that cannot assert `sole_process`, or whose capability is unknown, records scope `delegated` or `unknown`. For those the automatic B1 death check is NOT evidence; only the fence-receipt path of rev c B2 (all emitters named, terminated and verified) can clear. Unknown capability remains blocked.
3. **Parent gone, child capable:** no successor until every capable holder is fenced. For a `sole_process` holder this case cannot arise by construction; if the check ever finds a live descendant or inherited holder of the recorded socket (same machine id and namespace), the state stays emitting.

## Tests (design list, none written)

A confirmed writer that spawns a child holding the socket: the parent is killed, the checker B must not clear; a transport that tries to pass the socket to a child is refused at construction; scope `unknown` plus parent death: not cleared; `sole_process` plus parent death on the same host: cleared with the cooldown; a descendant-detection failure fails closed.

## Status

Design only; no source, no migration, no date; the Substack/transport slice still has no assigned amendment or implementer.
