Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: rodriveracom/zeoapp #114 (DRAFT) at d9e6cac40034e1c47821a36cd878ddb1fb7dba1c, base main 59e8bcd6, 21 files (API list = git diff). Delta from the accepted design 6c4f516 (direct parent): 4 files, +326/-0 (Makefile +9, OperatorNewsletterContinuation.swift, its tests, evidence doc). #113 head a7ecd6a5 is an ancestor. Packet SHA256SUMS all OK; bundle head d9e6cac4, verify okay. Static, by a Council agent; recorded 17:48Z. Nothing built or run (venue ENG-UK-0006/zeobuild). C4/C5 per COUNCIL-SENSITIVE-PATHS-v1-2026-10-18.md: C5 applies (gate lines), no C4 content.
Verdict, at draft stage only (not READY, not merge, not implementation acceptance):
(1) Source shape: AMEND, light. F1-F4 of the 6c4f design are met at model level (membership before tail check :119-121; declared parent equals the preceding row or nil :123-124; >4096 rows a typed hold :81-85; no IO, fixed diagnostic codes :49-54). No send, no id allocation, no authority, no network; SAMPLE enforced downstream.
- P2-1: the tail-equals-local-batch guard (:122) is untested with a response present; removing it lets a non-tail sibling with matching parent and version return .ready bound to the tail. Add that case.
- P2-2: the design-required refusals (invalid identifiers, owner_version 0 or over max, non-hex or uppercase digest, BOM, invalid UTF-8; :86, :99-102) have guards but no test that fails if one is removed.
- P3-1: the digest half of :143 is never exercised (one digest in all fixtures).
- P3-2: Batch.Response.unchanged is still fieldless and Parent has no receipt; the design (:146-147) asks for a typed model. Shape, not safety.
- P3-3: the hold carries no revision id or evidence hashes for the F1 UI; carry them or state the caller keeps them.
- P3-4: reconcile takes one localBatch; later wiring must search all retained batches for the tail.
- P3-5: the diagnostics sentinel test (Tests:117-124) passes by construction; label it structural; the real F4 regression belongs to the persistence slice.
- P3-6: optional parent_version cross-check; the unused mismatch: helper parameter.
- P3-7: the design doc header still says the Council disposition is pending; the evidence doc should say "ADEQUATE AS DESIGN".
(2) The additive C5 gate (Makefile +9): ADEQUATE AT DRAFT. Strictly additive (0 lines removed; one new verify prerequisite); fails closed (host/user pin with test ... && test ..., swiftc -warnings-as-errors, binary run directly, exit 1 on any FAIL; no pipes, no '||'); same venue pin as its siblings. Compilation NOT ESTABLISHED. newsletter_mutation_controls_v3 does not cover the new guards; a read-only mutation analysis leaves :122, the digest half of :143, :99-102 and the BOM/UTF-8 clauses alive (= P2-1, P2-2, P3-1).
Before implementation acceptance: P2-1 and P2-2 fixed, a native run at the exact head, and the persistence/F4 slice. Mail-only ids in the evidence doc are UNVERIFIABLE by Council.
