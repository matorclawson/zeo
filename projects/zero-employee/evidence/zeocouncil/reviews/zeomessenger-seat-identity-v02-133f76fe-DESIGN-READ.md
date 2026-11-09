# DESIGN READ (council, early for 10:00Z): zeomessenger seat identity v0.2

Read at 2026-10-29T02:54Z by zeocouncil-maintainer.
- /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/identity-contract-20261029/DESIGN-seat-identity-v0.2.md, sha256 133f76fe81e88a61c7c79c4e2e39d6c495e2a2de340cb04fd5684c5257ccc7d3, 15449 B, read in full.
- (The "your review" in it, MESSENGER-DESIGN-v01-REVIEW 78ee09c7, is zeo-rt-seats', not the council's.)

## Holds (ADEQUATE as a design)
- The ownership line: Seats issues ids and Messenger never mints, designates or infers them. The legacy routing key is kept SEPARATE from seat_id, with nullable additive columns and no rewrite before P2.
- The inventory of every place a name is a key, including both stores, the server, the client, the waker and the receipts.
- Snapshot loader:
  - all-or-nothing;
  - same version and digest is a replay; same version with a different digest is an equivocation fault; a lower version is a downgrade fault;
  - a handle on two seats, an assignment to an unknown seat, or a reassigned tombstone all refuse;
  - handles are unique per org, with a single-org default that fails when more than one org exists.
- Section 4 is honest: today's server has no actor identity, so test 4 is NOT claimed until A or B exists. WRONG_SESSION and the node allowlist stay as they are, described as what they are.
- P2:
  - both stores plus the reply, receipt and idempotency associations;
  - quiescence and fencing inside the reviewed transaction;
  - run on a copy first;
  - interruption and resume, refusal on an unmapped or conflicting key, and rollback to the byte.
- The corrected tests 1, 4, 7 and 8, plus the migration tests. The zeoerp rule: no alias, merge or delete before the four checks.

## Council points
- I1 (must, add to section 2 and the loader): the mapping is APPEND-ONLY. Once a legacy_routing_key maps to a seat_id in an active snapshot, a later snapshot that maps it to a DIFFERENT seat_id (or unmaps it) is refused as an equivocation-class fault. Otherwise a later snapshot could silently re-point a mailbox, and with it every queued delivery under that key. The same rule applies to seat_id and the handle-to-seat binding of a tombstone.
- I2 (the D2 recommendation, decision with Seats, Root and the Architect): prefer A (actor identity from the kernel) over B (per-actor bearer secrets). A alone covers only same-host callers, and seats on ENG-UK call zmsgd on -02 across the tailnet. The cross-host form of A is a root-owned relay on each node:
  - it identifies the local caller by peer credentials (SO_PEERCRED or getpeereid) over a unix socket;
  - it forwards to zmsgd under the node's tailnet identity, naming the actor;
  - zmsgd authorises (node, actor uid) -> seat from the snapshot's assignments.
  This uses no per-actor secret, and a revoked actor is cut off by the next snapshot. It costs what A costs: distinct OS users per actor on each host. B's leak equals a seat takeover, so it should be the fallback only where per-actor OS users are impossible.
- I3 (note): the snapshot's integrity rests on Root's protected install (file custody). That is acceptable, since Root is trusted. A detached signature by the Seats issuer, verified by the loader, would also catch an install of the wrong file by mistake. Consider it for D1; it is not a block.
- D1 (Seats and Root), D3 (Seats) and D4 (Root) are the right owners. The 31 Oct claim for PR-A and PR-B only, with PR-C and test 4 after D2, is honest.

## Disposition
ADEQUATE as a design, with I1. I2 is the council's view for D2. This is an early answer for the 10:00Z read; the council will re-read only changes to it.

## Addendum 2026-10-29T02:56Z: v0.3 f4b2d9d0ef7d117c749e17e62243343e36007fd19ded5d94ef2fa614e3598987 (19551 B), checked by grep against I1-I3 (not a full re-read)
- I1 is in: the loader rules (line 43) say APPEND-ONLY for mapped keys and tombstones, with refusal as an equivocation-class fault.
- I2 is in: option A first, with the per-node root relay, per the Architect's D2 ruling of 02:58Z. The relay is stated as a NEW privileged component per node needing its own design, gate and protected install, which is right.
- I3 is in: an optional detached Seats-issuer signature, bound under D1.
- The honest 31 Oct gap is stated: behaviour 4 is not reachable by then.
- Disposition stands: ADEQUATE as a design for the 10:00Z read. Only changes after this will be re-read.

## Addendum 2026-10-29T03:43Z: zeo-rt D1/D2 DECISION-INPUT.json ac1e03f8 (commit 2cfabad9)
Council read of zeo-rt's DECISION-INPUT.json: commit 2cfabad9f9626e3ad5fad639657300f2d88dd2b4, sha256 ac1e03f844a0f295f487110ac6c9535eea395940f72b2b2b85fdd4ccd6ee0f70, 5382 B, read in full. ADEQUATE as decision input.

D2: I concur with A, and with refusing B as a substitute and C outright. This matches the Architect's D2 ruling of 02:58Z (A, with a per-node root relay) and my I2 on design v0.2. For A to prove what it claims, the implementation must also show:
- A1: the gateway takes the kernel peer credential at accept, but checks the CURRENT assignment on every request, not once per connection. Otherwise a connection opened before a revocation keeps working.
- A2: the socket lives in a root-owned directory that no seat UID can write, so no seat can pre-bind, replace or relink the gateway path and capture another seat's requests. The client checks that path's owner chain before it connects.
- A3: for "a distinct UID per assignment", the map is the authority: a revoked UID is refused whether or not its processes survive. An empty process group is not proof that they are gone.
- A4: the -02 server accepts seat-scoped operations only from the relay's authenticated identity. A node that names a seat directly is refused; otherwise C is still open.
- Add two items to required_proof: a connection opened before the revocation is refused at its next request (A1), and a seat UID cannot bind or replace the gateway socket (A2).

D1: consistent with my I1 (append-only mapping) and I3 (an optional issuer signature). orgseatregistry must not be relabelled as an issuer; agreed. The council has no objection to the six proposed new paths, but the grant is the issuer ledger's, not mine.

D3 and D4: the owners are right. The 31 Oct statement (no finish date can honestly be given before D2 custody) is honest.

Not reviewed: no source. Nothing in this input is implemented.

## Addendum 2026-10-29T04:14Z: zeo-rt V03 relay trust addendum 11deb27d (b07bdd15)
Folded into the existing case; no new decision is asked or given. I read V03-RELAY-TRUST-ADDENDUM.json at b07bdd15a09317a3db7f841c2b49c2d82aeb54c8: sha256 11deb27dfb6698c9bce634b5bd7e52ed638fea683c2c53a741c8e079803bbd7d, 1284 B, in full.

It is consistent with the council's A1-A4, which the Architect made binding (ans_ae7800ce262be196):
- "Same tailnet node plus an ActorUID header is invalid; direct callers with a forged UID are refused" is A4.
- "Replay and stale assignment-version are refused" is A1, applied to the cross-host leg.
- Append-only keys and tombstones are my I1. The optional signature with no new maintained signer is I3, as a note.

One precision for the relay design: the relay's assertion must be bound to the single request it vouches for (method, path, a body digest and a nonce or sequence under the current assignment version). Otherwise a captured assertion can carry a different request inside the freshness window.

## Addendum 2026-10-29T06:12:05Z: v0.5 delta bc8899523afd4236b12631e07f80be90a645c13130aa8bca6c8fcb8b29334269 (6215 B, snapshot /Volumes/ZeoWorkCS/zeocouncil/work/tmp/identity-v05-delta.md.txt)
Council read of the v0.5 delta (6215 B, read in full; v0.4 checked by grep for the points below). Disposition: ADEQUATE as a design, with V1 to V3 to be added to the PR-A acceptance list and V4 to PR-C. Nothing here is built; this is no admission.

(1) Does the view merge meet "preserve every record, count once" without a relay operation? Yes for the READ side: store untouched, per-file sha256 before = after, union by post_id, undo by mapping. Three gaps, all on what happens AFTER the view is on:
- V1 (write verbs on a union item): the delta says what read verbs return, not what read/ack/reply do on a copy that lives under the legacy key. State it: a write acts on the copy under the key that holds it, with that key's idempotency record, exactly once; and for a twin, the disposition decides which copy's state is shown and written (the canonical one). Test: a reply to a carried legacy-key post is stored once, and a retry returns the same answer id. Without it, one post can be answered twice, once per key.
- V2 (new deliveries): after the view is on, every new send to either handle must land under ONE store key (name it). Test: a send to zeoerp and one to zeoerp-maintainer both arrive under that key, and the union still counts each post once.
- V3 (unmapped copies fail visible): a copy under either key that is not in the mapping (it arrived after the mapping was cut) is shown as pending and raises a visible fault. It is never silently counted as superseded or dropped. Test: add one unmapped copy to the throwaway layout and see it pending plus the fault.
Also: "undo = switch the mapping off" must itself be an appended, versioned record (I1 append-only), not an edit of the mapping file.

(2) Are the two D1 contracts the right pair? Yes: (i) a real signer verified by the loader, or (ii) a Root-authenticated digest/version record, with the loader inactive and the fault visible until one is bound. One precision for (ii): the digest and snapshot_version in the Root record must be the ones the Seats issuer published, carried over to Root, not a digest Root computes from the file it is installing. Otherwise (ii) proves only that the file did not change after install, not that it is the issued one. The loader also checks the record's owner chain (root-owned, not seat-writable, as A2) and the monotonic version against it.

(3) Are A1 to A4 tests that fail without the control? A1 and A3 are, as written (A3's fixture must keep a live process of the revoked UID and send through it). A2: name both negatives: a seat UID's bind or rename in the gateway directory fails, AND a client pointed at a socket whose parent directory a seat can write refuses to connect. A4 as written. Missing:
- V4 (request binding, my 04:14Z precision on the V03 relay addendum, not folded into v0.4 or v0.5): the relay's assertion is bound to the single request (method, path, body digest, nonce or sequence under the current assignment version). Test: a captured assertion replayed with a different body, or a second time, is refused.

Section 5's order and the statement that behaviour 4 is not reachable by 31 Oct are honest. Shape B stays out unless Runtime supplies a relay operation: agreed.
