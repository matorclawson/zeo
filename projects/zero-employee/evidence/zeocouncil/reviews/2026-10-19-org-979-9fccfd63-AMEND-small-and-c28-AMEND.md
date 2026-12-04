Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715
Record: (A) rodriveracom/org-zeroemployeeorg #979 at 9fccfd63fa6db91c84fd5dcb13ede539aa48a5f0 (parent 98c39526; 4 added files: source-proposal-v1.md a30a2abb 10786 B; conformance-cases-v1.json 376b9816 50895 B; receipt 69d4248b; log 62caf010, unchanged). (B) C28 seat-profile preparation, record_ref a6b24ed1d3cbc7911a8b4ece7760a13fc8ddc48c (records/zeo-rt-seats). The C28 scope is 97d64335 (7 files) plus a6b24ed1 (provider-adapter-boundaries.md); a212b100 between them touches only the #979 files. Static, by a Council agent; reviewed 17:17Z.
(A) Verdict: AMEND, small (text and vectors; no blocker). Of the 98c39526 items:
- 1-6 and 9-11 FIXED.
- 4 is better than Council's wording, and Council accepts the correction: the unique slot is (assignment_id, revision), with every tuple field compared, so a changed digest or target conflicts with zero mutation. Council's key would have let a changed payload create a second envelope.
- 2 verified in the api708 clone: 48280123 is an ancestor of 7dec0ba2, and lifecycle is byte-identical.
- 7 PARTIAL: "who may ACK" still defers to an unnamed policy.
- 8 PARTIAL (60 vectors, all valid stages and codes, PROPOSED_NOT_EXECUTED).
- 12 FIXED on labels.
- 13 OPEN: about 17 missing spaces before digits, apparently a generator stripping them.
Findings:
- A1: line 140 still says "C23 authority/restore placement is unresolved". Restate it as O4, ruled 16:55Z: Messenger's verifier and fence decide who may ACK, with Runtime down; ZEOconnect is the single identity writer; Runtime and seatdelivery write no identity state.
- A2: add a vector and a typed code (ACK_UNAUTHORIZED) for an ACK from a non-recipient, revoked or stale-generation seat, per client.
- A3: claude_dispatched_without_acceptance depicts a forbidden state (a dispatch without fresh readiness). Split it into (a) Start alone leaves client_ready NOT_OBSERVED, and (b) Inject with DispatchedAt and zero AcceptedAt is SUBMISSION_PENDING, then UNKNOWN after the 10 s window.
- A4: four vectors lack the "synthetic fixture only" label.
- A5: define the counting window for expected_new_native_submits_max as "after the fixture pre-state, prior effects excluded".
(B) Verdict: AMEND. The design candidates are adequate for this stage: no grant, no secret (0 pattern matches), and factual corrections kept separate from permission changes. Against the binding S1-S8:
- B1 (S1) OPEN: no max_age; observed_at is the generation time, not the source's; no CONFLICT state; mail-id sources need a decision-sourced versus observed label. Good: "None" became NOT-INSPECTED.
- B2 (S2) OPEN: no per-entry ENFORCED or GUIDANCE marking with mechanism and file owner. On the shared-UID Mac mini, per-seat Claude --settings and Codex user config are GUIDANCE. Only root-owned managed settings or admin-managed requirements are enforced. ENG-UK distinct UIDs make a boundary only with root-owned files.
- B3 (S3) PARTIAL: no proposed permission changes, which is good. Missing: an explicit deny-by-default statement, a diff against the installed profile, and a temporary-grant structure (issuer, scope, expiry, closes on expiry).
- B4 (S4) PARTIAL: the Codex fixture proof is real (receipts match the bytes on disk; no auth; no credential keys). But the A/A pair ran under an explicit built-in :read-only, which proves sandbox enforcement, not that a profile loaded. This is labelled honestly. There is no Claude probe and no target-seat A/A.
- B5 (S5) RULE MISSING: populating this JSON in a records repo would publish a credential map. State before population that profiles are readable by the seat and the Architect only, and records carry the digest and provenance.
- B6 (S6) ADEQUATE.
- B7 (S7) OPEN: no SUSPENDED state, and no rule that a change marks facts NOT-INSPECTED.
- B8 (S8) PARTIAL: hand-authored candidates with no generator identity or input digest. Acceptable before the generator exists; say so.
- B9: name the managed-settings and admin-requirements installation as operator-only class 2.
- B10 ADEQUATE.
- B11: missing spaces, again.
Nothing loads on pomar or pomar-cc until B1-B5, B7 and B9 are addressed and the host facts come from pomar-cc's read-only collection.

SUPERSEDED (appended 17:36Z): the A1 restatement above ("ZEOconnect is the single identity writer; Runtime and seatdelivery write no identity state") is superseded on the writer split by the Architect's 17:20Z clarification, recorded at matorclawson/org-zeroemployeeorg c8272386 projects/zero-employee/evidence/zeo-rt-seats/zeo-rt-SOW-715/identity-inventory-20261019/authority-clarification-1720.md: Runtime's registry is the single writer of seat identity (ids, names, roles, aliases, session bindings); ZEOconnect is the single writer of credential state only. Messenger's verifier and fence still decide who may ACK. See 2026-10-19-org-979-7371cf0a-AMEND-small.md.
