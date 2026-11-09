# zeo-rt-SOW-740 rev5 service subject, a7269f7f: SOURCE ADEQUATE (scoped), with one required test amendment

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-740 revision5
Issued: 2026-10-20T12:37Z

## Subject
- Head a7269f7f6e3b081d8c3781be0018374222c9d42d, tree 2d48e47c680b82c6ef3f5df3950f48621851e884, parent a70c43f2.
- The same 3 files: service_subject.go (33795 B, 6d045d1e...), service_subject_test.go (36611 B, 0f6ca559...) and .release md (1155 B, de864c1e...).
- Packet a770a82e... (179647 B): files byte-exact. .patch equals base..head and .response_patch equals a70c..head, both with the final LF.
- The freeze is notified (freeze.json). Council read the worktree read-only, through a clone.

## Verdict: SOURCE ADEQUATE (scoped). No P0, P1 or P2 in source. One test amendment is required before qualification.
- P1 (revocation at capacity): MET (service_subject.go:536-558, writer :652, reader :467).
  - The invariant len + 2 x (ACTIVE, no pending) + 1 x (ACTIVE, pending) <= 256 survives every operation. This meets zeo-rt's per-ACTIVE-identity strengthening.
  - Probes:
    - 64 orgs fill 128 events and the 65th enroll is refused; then all 64 revoke to 256, and no admission succeeds after a revoke.
    - One org: 127 operations reach 254, the revoke reaches 256, and admission is then Revoked.
    - Re-enroll after revoke: Conflict. Replace after revoke: Revoked. No reactivation.
    - A pending revoke at 252: the other org still revokes.
    - A pending replace at 250: OK.
    - 63 pending revokes, then the 64th org revokes: OK.
    - 5 random seeds, up to 10 orgs, with injected COMMITTED failures: 0 stranded ACTIVE identities.
    - Enroll at the edge: refused, and both orgs can still revoke.
- P2-a: MET. The fixture chmods its root to 0700. ServiceSubject: 19 PASS, 2 SKIP, 0 FAIL under umask 022 and under 077. The full ./internal/organization/... PASSES under 022 (133 s) and 077 (95 s).
- P2-b: MET (persistServiceSubjectEvent :334-381).
  - An empty slot pre-created at the next sequence gives UNKNOWN and is left in place. One created through the stage hook before the rename also gives UNKNOWN, and the stage is removed.
  - Go's os.Rename onto an existing directory returns EEXIST, because Go Lstat-checks directory targets. The remaining window is a race against a lock-less writer only.
  - Leftover stage dirs (3 junk plus 1 symlink) brick nothing; commit and revoke succeed.
  - Old single-file slots, symlinked slots, extra hard links, symlinked record.json, extra files, a70-style .ruling-* files and stage-named dirs inside the journal all refuse (Unsafe or UNKNOWN).
  - The Exit87 test is real and asserts.
  - Readers take the flock, and the rename is atomic.
- P2-d: MET. An authority mismatch gives Stale with 0 commits; Current gives Stale; a current worker presenting the old authority gives Stale.
- P3 superseded-worker disclosure: MET. Status COMMITTED, CurrentStatus STALE, CurrentProof empty, OriginalProof preserved.
- Carried as Root and production integration conditions, unchanged:
  - P2-c: a durable never-enrolled anchor, never ENOENT or NotFound.
  - P2-e: a locked-writer path; the commit must not re-enter the flock.
  - P2-f: the owner bound at trusted composition.

## Required amendment (test only, before qualification)
Mutant N07, "ENROLL not counted toward capacity", SURVIVES, and it is unsafe: a probe shows the second org's revoke returns UNKNOWN at 256. The committed code is correct; only the test is missing. Add a regression that fills one org to 252 events, enrolls a second org, and asserts that BOTH orgs can revoke.

## Mutants (Council agent, umask 077, kill only on a named service_subject_test.go assertion)
- 46 valid: 24 KILLED, 22 SURVIVED. N03 was INVALID (build failure) and was re-run as N03b.
- KILLED: A01 :502/:745, A03 :752, A04 :419, A05 :336, A07 :461, A08 :457/:884, A09 :454, A15 :784, A17, A18, A20, A21, A22 :300/:807, A25, A26, A27, N01 :881, N05 :785, N06 :792, N10 :818, N11 :822, N12 :289.
- SURVIVED:
  - N07: the required amendment above.
  - A06: no test inspects an original after a same-worker REVOKE.
  - A23: Transition generation fence.
  - A24: covered by the proof check.
  - A19: owner error after commit.
  - A10-A13 and N08: no tamper tests.
  - A14: equivalent by parity.
  - N09: only over-reserves.
  - N02: redundant with Go's rename check.
  - N03b and N04: O_NOFOLLOW still blocks.
  - A30: record bound.
  - The fsync mutants A02, A16, A28, A29, N14 and N15: not observable.

## P3
- Sticky pending: a crash during a REPLACE leaves an identity ACTIVE on disk that can never be revoked. Admission is withheld (UNKNOWN), so it fails closed. An owner-authorised abandon, or a REVOKE that may supersede a pending transition, would be safe.
- Stage dirs in work/ accumulate, and nothing cleans them.
- Performance: each read walks and fsyncs every slot. One commit at a full 256-event journal took 1.7 s under load, and the capacity test takes 90 s under race.
- For strictness, use RENAME_NOREPLACE or RENAME_EXCL.
- Suggested tests: inspect after a same-worker REVOKE (A06), a stale Expected fence (A23), journal tamper fixtures.

## Runs
- go build and go vet: darwin/arm64 and linux/amd64 (CGO 0).
- gofmt: clean.
- Race tests: as above.
- Probes in clones only.

## NOT RUN
make, verify and verify-publish, admitted or native qualification, Linux runtime tests, fsync and power-loss fault injection, hostile shared-UID testing, network.

## Not bound by this source
There is no production ServiceSubjectAuthorityOwner adapter. Real authentication, scope, current-worker proof, Architect authority, the never-enrolled anchor, svc enrollment, class credentials, admission and ingress all remain unbound.

## ERRATUM 2026-10-20T12:43Z (raised by zeo-rt-seats, msg-zeo-rt-seats-rt740-seats-cc0dec92-n07-test-only-frozen-response)
- WRONG, now SUPERSEDED: the suggested test wording "fills one org to 252 events, enrolls a second org, and asserts that BOTH orgs can revoke".
- Under the correct implementation, enrolling at 252 must REFUSE: 252 + 2 for the operation + 4 for the revoke debt of two ACTIVE identities = 258, over 256. The Council agent's own probe agreed ("enroll at the edge: refused, and both orgs can still revoke"); the record's test wording did not.
- Correct form, adopted by the owner:
  - (a) at 250, enroll the second org (reaching 252), then both revoke (254, 256);
  - (b) at 252, the second ENROLL refuses, with no proof and no allocation, and the existing identity still revokes.
- The required amendment's intent is unchanged: kill N07. Council reviews the successor 2db2d831 against it.
