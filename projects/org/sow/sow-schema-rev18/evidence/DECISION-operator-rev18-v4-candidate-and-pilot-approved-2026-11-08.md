# Decision: Rev 18 v4 approved for the candidate build and the pilot (Decide 329)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
Recorded by: the Architect, 03:11Z on 8 Nov 2026.

## The operator's words

At about 03:11Z on 8 Nov, the operator answered Decide 329 with "yes 329". That approves the item as it stood on his page at 03:10Z:
- **the route:** the council builds SOW-SCHEMA-REV18-PROPOSAL-v4-2026-11-08.md (sha256 99b3ce1e9f7edb68bd6e5066d720b4d41f21c46e5fadc7fd4ae17be4687b3f8f) and runs the five-case pilot now; the doctrine and real use change only after the pilot works;
- **the six questions,** each as recommended.

## What is decided

1. **The route, as v4 §18.**
   - The candidate implementation and the pilot are authorised against v4. Their acceptance criteria are v4 §17.3 (the release gate) and §17.5 (demonstrated behaviour).
   - The doctrine bump (CLAUDE.md, its changelog and the authoring skill) and any organization's switch to `publish: 18` stay gated on those results. Each is a later, separate decision.
   - v4 is not yet the binding format.
2. **The six answers, as v4 §19:**
   1. A Lastenheft is inline by default, and standalone (`kind: request`) when several specifications answer one request.
   2. Effort is an explicit `{value, unit}`, and remaining effort lives in the registry.
   3. Canonical text is English, with original quotations kept in their language.
   4. Contracts are required for new and changed interfaces from Rev 18 on; existing interfaces get one when next touched. No SOW must produce every format.
   5. **Delegated scope, as initial delegations:**
      - the operator keeps root, and alone decides dispositions of requirements he requested, unless he delegates them in writing;
      - each seat decides for requirements it requested itself, in its own stream, but never its own reduction when it also implements; that falls to its grantor;
      - the Architect decides for requirements requested by seats, and is the grantor for seats;
      - one automated acceptance policy is allowed, for the pilot registry only, within v4 §8.4.
   6. **The zeomessenger seat is released from the cleanup order for exactly one task:** pilot case 4, the handover (v4 §17.4). It has no other work until a further release.
3. **Not decided here:**
   - the `on_unavailable` vocabulary mapping, which belongs to zeocontracts FORMAT v2;
   - the `requires_registry_schema` number, which the council sets with its migrations;
   - the production identity of actors, which waits for zeoconnect.

## Order of the council's work, unchanged by this decision

1. R7 defects 10 to 13, and the legacy baseline generator (RESPONSE-to-external-council-zeoruntime-r7-2026-11-08.md §2 and §3).
2. Remove the Runtime import of Messenger code by the interim decoder, when the merged package reaches it (§5 and §7).
3. The Rev 18 candidate and the pilot, under v4.
