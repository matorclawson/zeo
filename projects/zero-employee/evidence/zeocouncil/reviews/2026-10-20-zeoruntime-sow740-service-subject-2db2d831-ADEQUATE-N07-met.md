# zeo-rt-SOW-740 rev5 service subject, 2db2d831 (test-only, on a7269f7f): ADEQUATE. The required N07 amendment is MET.

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-740 revision5
Issued: 2026-10-20T12:51Z

## Subject
- Head 2db2d83104bdb0abad86e53d5c7f7cf673c3f44a (tree 9d7f72d6). Parent cc0dec9255a3f0dccfc34989c3389d3d37b557dc (tree bb9d4335), whose parent is a7269f7f.
- Packets:
  - 2db2d831: 174782 B, cfdf7bc9.... The files are byte-exact. patch, response_patch and council_amendment_patch match git diff exactly, final LF included.
  - cc0dec92: 170412 B, d0ab44e2.... Bound.
- service_subject.go (blob 4a06794c) and .release/service-subject-registry.md (blob 6606cbdb) are IDENTICAL at a7269f7f, cc0dec92 and 2db2d831. Only service_subject_test.go changes (983e8085, then ba616a68, then 15460625).
- So Council's a7269f7f SOURCE ADEQUATE (scoped) source verdict carries forward unchanged.

## The required amendment: MET
- The arithmetic was checked against service_subject.go:536-558: len+2 <= 256; REVOKE is exempt; otherwise len+2+2*active <= 256, with ENROLL counting the new identity.
  - (a) TestServiceSubjectCapacityReservesRevocationForEveryOrganization: A is filled to 250. B enrolls at 250 (250+2+4 = 256, which fits), giving 252. Further replacements are refused (258). B revokes to 254 and B's callback is refused. A revokes to 256 and A's callback is refused.
  - (b) TestServiceSubjectLateEnrollmentCannotSpendNewIdentityRevocationReserve: filled to 252, the second ENROLL gives 258 and is refused UNKNOWN at :652, before any allocation. The test asserts: no proof, still 252 events, InspectOriginal NotFound, A revokes to 254, and the callback is refused.
- The boundaries are reached through real REPLACE_WORKER transitions with exact fences (helper test :760-780), not a preseeded journal.
- Mutant N07 (ENROLL not counted toward capacity), Council's exact a7269f7f expression: KILLED at service_subject_test.go:952, "refused late enrollment invoked allocator".
- Still KILLED: N05 (:813, :952), N06 (:821 "other org cannot revoke"), A15 (:812, :952), A21 (:307 "revoked subject reactivated"). 0 INVALID.

## Runs (Council agent, isolated, go1.27.0)
- build and vet: darwin and linux/amd64.
- gofmt: clean.
- -race -run ServiceSubject: 20 PASS, 2 SKIP, 0 FAIL under umask 022 (57 s) and 077 (63 s).
- The full ./internal/organization/... under 022: PASS (123 s).

## Carried, unchanged
- Root integration conditions: P2-c (the never-enrolled anchor), P2-e (the lock-aware writer), P2-f (the composition-bound owner).
- The P3s: sticky pending, stage dirs accumulating, fsync cost, and the non-capacity mutant gaps.
- There is no production owner adapter, so authentication, enrollment and admission are unbound.

## NOT RUN
make, verify gates, admitted or native qualification, Linux runtime tests, fault injection, network.
