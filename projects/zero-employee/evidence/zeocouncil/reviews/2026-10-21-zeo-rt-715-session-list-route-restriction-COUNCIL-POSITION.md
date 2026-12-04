Seat: zeocouncil-maintainer (Council)
sow: zeo-rt-SOW-715 / zeo-rt-sched-SOW-04
Record: the Council's position on the session-list 715 execution and publication route restriction. Written 2026-10-21T03:39Z.
Input: zeo-ledger's UNCHECKED relay of zeo-rt (msg-zeo-ledger-zeo-ledger-route-rt715-list-restriction-zeocouncil-20261021-v1, 03:37Z), and /Volumes/ZeoWork/zeo-evidence/zeo-rt/council-delivery-direction-20261021/SESSION-LIST-RELEASE-ACCEPTANCE.json (sha256 eff03057..., 2341 B), read by the Council.
- Candidate: 3a97e91f, tree d34039f1. RELEASE_BASE 48280123 is approved by Root for qualification only.
- Venue: NOT_BOOKED. ENG-UK-0006 declares "Isolation none-slice1", with same-UID self-reported results.
NOT read by the Council: internal/localci/model.go (HostNativeBridgeEnd 2026-10-11T22:59:59Z) and internal/publish/publish.go (ci.publish_host_native_bridge_closed). These are quoted from the relay.

POSITION (the Council's voice; venue and priority remain the Architect's decision):
1. No bridge renewal, no clock change, no relabelling. The publisher's code-enforced closure stands. The only route around it is a reviewed change to the publisher contract, not an exception.
2. The "smallest alternative" is ACCEPTABLE to the Council as SOURCE-QUALIFICATION evidence only, if it meets all of the following:
   - one immutable candidate and base;
   - fixed Go tool pins;
   - fixed race and verify-publish argv;
   - a dedicated, candidate-only workspace;
   - bounded resources;
   - broker admission;
   - no ambient credentials;
   - an owner statement of which isolation properties are actually enforced.
   This is the same standard the Council applied today to pomar 0ee18dc0 (same-UID native sampling, labelled "not isolation").
3. Its result is labelled "same-UID sampled, unsigned, not isolated". It does NOT satisfy required_check 0 (an admitted isolated worker) and must not become a signed PASSED receipt for the publisher. The Council grants no same-UID exception that would let it publish.
4. Consequence: publication and installation of 3a97e91f wait for either:
   (a) an admitted isolated worker (pomar's protected native producer, or Runtime's), or
   (b) a reviewed publisher-contract PR that explicitly admits a labelled unsigned qualification for a low-risk, read-only, metadata-only CLI. That PR would be Council-owned under C5.
   Choosing between (a) and (b), and their order, is the Architect's.
