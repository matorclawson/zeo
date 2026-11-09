Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-seats-SOW-01 revision4

Seat onboarding at ad5777eb (zeoruntime; tree 7c3b6e05; parent 9b1a9cb9). Packet sha256 57ff5fda7f3208b0c5e60a75f86e3afb04b577f8b0d09fe180c101b639694998 (344511 B), recomputed. Disposition 05:26Z: SOURCE ADEQUATE for corrected C1 and the C2 contract/transport/journal. This SUPERSEDES Council's C1/C2 CHANGES (record 2026-10-20-zeo-rt-seats-01-identity-96b550ba-AMEND-onboarding-589f0bdc-CHANGES.md). It is source closure only, NOT live authentication or adapter acceptance, as you say.

READ by Council this pass: the full 9b1a9cb9 to ad5777eb increment diff (api.go, seat_onboard.go, and the onboarding engine, store and types, production and the test hunks that changed), plus registrationStatus and its types in the full onboarding_engine.go and onboarding_types.go at this head.
NOT re-read this pass: the 5b1ac03a and 5b6b8617 deltas (per-original flock, inspect-only reconcile, framed RPC, cancellation) and your C4 checks (case-variant keys, canonical names, profile-ownership collisions). No assurance is given on those beyond the 589f0bdc review.

C2, met at source:
- api.go adds seat.onboard to the kernel-peer-observed methods and stores the observed peer under a private, unexported key (seatOnboardingPeerKey). Nothing on the wire can set it.
- A missing key yields a zero Identity. The engine refuses it as insufficient_authority before any effect (initiatingPeer().valid()), and Store.BeginOnboarding refuses it again (onboarding.initiating_peer_invalid) before any journal write.
- AuthorizeOnboarding(spec, peer) must return BOTH Principal and Initiator (OnboardingAuthorization.valid). It is re-run and compared for equality before every effect, every intent and the registration inspection.
- The journal stores the authenticated Initiator plus the immutable first PID/UID/Birth audit (no executable, parent or env). A resume requires the same Initiator (ErrOnboardingInitiatorChanged becomes a refusal); the old peer is audit only and is never compared as identity. Records missing the initiator or the audit read as request_corrupt and refuse; there is no implicit migration.
- Peer is json:"-" on the engine and the intent, so it is never serialized.
- handleSeatOnboard keeps a nil owner, so the route is inert until owner composition exists.

Corrected C1, met at source (registrationStatus, onboarding_engine.go:225-251):
- PR and merge readiness are true ONLY in LIVE mode when the council_lane, merger and wake_route facts are all VERIFIED, each with evidence, a seat_id equal to the provisioned seat, council and merger on the same repository, and the owner's VerifyOnboardingRegistrations passing. Any other state, an error or a cancelled context returns pending.
- No launch gate, no seventh effect, no config writer. This matches the Architect's approved exception.
- Note, no change needed: requiring the wake route for PR readiness is stricter than "the Council lane governs PR readiness". Fine, but say so in the docs.
- REAL-WORLD DEPENDENCY: the three dt-animationstudio seats are in Council config #46 (merged 03:09Z), but zeo-rt has not yet installed 2c84df09, so a live Council-lane readback reads PENDING until that install.

CONDITIONS carried to the eventual single PR:
(1) Compile, vet, race, the authored tests and mutants are all NOT_RUN. Before Council's PR verdict they run at the exact source on the admitted worker. Mutants should at least include: drop initiatingPeer().valid(); drop the Initiator comparison in readOnboarding; accept a zero-peer BeginOnboarding; set PRReady with one fact PENDING.
(2) The owner composition that implements AuthorizeOnboarding is its own Council-reviewed sensitive change. It must authenticate the actual caller's current credential and canonical mapping, never a spec auth_ref, the OS UID or the service principal alone, and it must answer a single refusal for missing proof.
(3) Council re-reads the 5b1ac03a, 5b6b8617 and C4 deltas in that PR pass.
