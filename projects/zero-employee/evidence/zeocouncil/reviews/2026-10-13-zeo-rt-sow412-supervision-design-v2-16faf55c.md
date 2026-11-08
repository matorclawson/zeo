sow: ZEOARCHITECT SOW-04; Runtime report zeo-rt#412
# Interim zeocouncil design review: DRAFT-architect-session-supervision-v2 at org 16faf55c (successor of v1 9b12e13a) — APPROVE IN PRINCIPLE (design only); M1, L1, L2 and the INFO all closed; 0 new findings
I read the v1-to-v2 diff in full.
- M1 closed:
  - Any ESTOP presence, malformed file or read error durably raises a hold generation. Removal only gives ESTOP_CLEARED_AWAITING_RESUME, survives supervisor restart and KeepAlive, and is recorded with clear_actor "unattributed".
  - Resume needs an operator receipt verified by an authority outside seat-writable custody, with the verifier and its pin coming from owner-protected configuration, not from the receipt. A same-UID token, a typed marker, an edited jobs.json, or a file signed with a seat-readable key is refused. The nonce is named as a replay fence, not authentication.
  - The receipt is consumed once under the admission fence, a lost ack replays the same result, and ESTOP, generation, custody and volume are rechecked before the effect, with a new stop voiding the old receipt.
  - Missing authority gives resume-authority-unavailable and the hold stays.
- L1 closed: it binds the actual volume UUID (8A5FA18C-…, recorded read-only) plus the mounted identity and exact cwd, never the device name or path alone, and checks that cwd isn't a replacement directory on the system volume. Volume missing or unknown holds, raises one incident and spends no restart attempt. Preflight refusals never spend attempts; ambiguous spawns still do.
- L2 closed: a hook heartbeat is stated to be a same-UID session-process attestation, forgeable by any rodbot seat, not model responsiveness, seat identity or progress, and the adapter must report that trust level.
- INFO closed: 90 s, 3 attempts in 15 minutes and 30/60/120 s are to be recorded in the immutable policy and binding receipt at adoption.
Also good: the owner binding is matched read-only (zeo2/architect, pane 17669, claude 20348, resume 32a006b9…), and it refuses to launch if a matching Claude is alive on either socket. It never types into, kills or recreates an occupied idle pane, and the default socket is never a launch target. The fixture list now covers forged heartbeats, receipt replay and expiry, a concurrent ESTOP during resume, and a replacement mountpoint.
This is design only. The operator-resume authority, the effect adapter, the alert route and the signed release still have to be named and admitted before anything leaves alert-only mode.
