# zeo-rt-SOW-740 rev5 service subject, a70c43f2 (and 46d1e645): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-740 revision5
Issued: 2026-10-20T11:58Z

## Subject
- rodriveracom/zeoruntime source. Head a70c43f20e59de4afe4f7a9bb19f069d1939d55b, tree f019f90ec9290a5dbd14773c7767fb4cad0e2593, parent 46d1e6453aee2b28e0a91afa311eb64ca2f728c1, base 482801237e5f1901ca7af9565c14b95c1b7f3434.
- 3 files:
  - internal/organization/service_subject.go: 29916 B, f00b668f...
  - internal/organization/service_subject_test.go: 30495 B, d474a7e2...
  - .release/service-subject-registry.md: 827 B, 83121c8b...
- Packet bindings PASS for both heads. The a70 packet is db226a19... (172982 B) and the 46d packet is fd86571a... (110205 B). Files are byte-exact against the commits.
- P3 packet note: .patch and .response_patch lack git's final LF.
- Council read the worktree /Volumes/ZeoWork/zeo-rt-seats/service-subject-740 only, from a read-only clone.

## Verdict: CHANGES (1 P1, 2 P2 in source, 4 P2 integration conditions)

### SERVICE740-1 (reservation before mint): CLOSED, Council agrees
- The generator is unreachable before the durable reservation. The order at service_subject.go:575-596 is: ensure dirs with a parent fsync, a ctx check, publish RESERVED (temp, Sync, link, verify plus dir fsync), a ctx check, then serviceSubjectNewID.
- A retained RESERVED never leads to a second mint or a positive proof: :544, :557, :648, :737 and :689-698. Fresh InitialAbsence owners probed got UNKNOWN every time.
- COMMITTED is bound at :404: the latest event is RESERVED, same Request, sequence+1, same authentication and absence, and PreviousSHA256 equals the RESERVED digest.
- The os.Exit(86) subprocess test is real and asserts. Mutant A01 is KILLED at test:741.
- The historical and current split holds (A05 and A06 are KILLED). Pending withholding holds (A07, A08 and A09 are KILLED).
- Capacity: 128 operations give 256 events. The 129th is refused UNKNOWN. A RESERVED is never written without room for its COMMITTED.

### P1: once capacity runs out, the identity can no longer be revoked, but it can still be admitted (service_subject.go:557, :105)
- Counterexample (probe): ENROLL plus 127 REPLACE_WORKER gives 256 events and generation 128.
  - REVOKE then returns service_subject_unknown.
  - WithCurrentServiceSubject for the last worker still returns nil and runs the commit.
- The budget is Store-wide, so another org can use it up and block this org's revocation.
- At 46d1e645 the same failure appears after 255 replacements.
- Fix: keep the final pair for REVOKE. ENROLL and REPLACE_WORKER refuse at len(events)+4 > limit; REVOKE is allowed at +2. Add an edge test.

### P2-a: the authored suite fails under the default umask 022 (service_subject_test.go:40)
- Store{Root: t.TempDir()} creates the root 0755, and captureScopeDirectory refuses it.
- At a70: 14 of 17 tests FAIL, 2 PASS, 1 SKIP. At 46d: every enrollment test fails with storage_unsafe.
- Every other fixture in the package chmods the root to 0700 (for example ruling_delivery_test.go:17).
- Fix: os.Chmod(root, 0700) in serviceSubjectFixture. Council verified this makes the suite pass under 022.
- This confirms the author's NOT_RUN: these tests had never executed.

### P2-b: one crash leftover in the events dir bricks the journal for every org (ruling_delivery.go:240, :256; service_subject.go:384, :335)
- persistRulingRecord writes its temp file inside the events dir, and the reader requires exact names and Nlink==1.
- Probe: a leftover .ruling-* temp file, or a crash between link and remove (Nlink 2), makes commit, revoke and another org's enroll all return UNKNOWN.
- This is the very crash window SERVICE740-1 targets. The Exit(86) test crashes before the COMMITTED temp exists, so it does not cover it.
- Fix: stage temps outside the events dir on the same filesystem, or publish by exclusive rename (RENAME_NOREPLACE or RENAME_EXCL). Add a crash fixture between CreateTemp and Link.

### P2-c (integration condition): a disappeared journal yields a second svc_ ID (:357, :275, :469)
- Probe: enroll, rm -rf Root/work, then CurrentServiceSubject returns NotFound, the same answer as never-enrolled. An owner still asserting absence then mints a second, different ID.
- Condition: the production owner adapter must hold its own durable never-enrolled anchor. It must never derive InitialAbsence from this Store's NotFound or from ENOENT.

### P2-d: the stored ArchitectAuthority is never compared on current or inspect reads (:747, :655)
- Probe: the record holds fixture-architect-decision. A request carrying some-other-architect-decision, with an owner that accepts it, passes WithCurrentServiceSubject, and the commit runs.
- Fix: require r.ArchitectAuthority == current.ArchitectAuthority, or build the intent from the stored record.

### P2-e (integration condition): the commit callback cannot use any existing Store writer (organization.go:469-482)
- withBindingLock is a blocking flock that ignores ctx. A commit calling it self-deadlocks (still blocked after 3 s in the probe).
- Root's canonical commit needs a locked-writer variant, or the rule must be enforced, not only documented.

### P2-f (integration condition): the owner is a per-call parameter (:512, :519, :671, :717, :724)
- Any in-module caller can pass a permissive owner.
- Bind the owner once, at composition (a Store field or a constructor).

### P3
- A pending RESERVED is permanently sticky for its org and subject. An owner-authorised abandon is safe, because the ID is never durable before COMMITTED.
- InspectServiceSubjectOriginal hands the current fence to a superseded worker (:698-704). The old worker's inspect returns a CurrentProof with the new incarnation, while Current reports Stale.
- A typed-nil owner of func, map or chan kind panics instead of refusing (:213).
- calls is unsynchronised if an owner calls back from another goroutine (:220, :233).
- Every read fsyncs every event file, about 20-50 ms per full-journal commit on APFS.
- Test gaps, from the surviving mutants:
  - A10 pending check for new operations;
  - A11 and A12 COMMITTED request and adjacency binding (no journal-tamper tests);
  - A13 RESERVED empty record;
  - A14 and A15 capacity;
  - A16 post-reservation ctx;
  - A19 owner error after commit;
  - A23 Transition expected fence and generation;
  - A24 WithCurrent scope and worker check;
  - A30 16 KiB bound (the oversized-event fixture is not valid JSON, so it never reaches the bound).
  - A28 and A29 (fsync) cannot be tested.

## Runs (Council agent, isolated, go1.27.0, local file GOPROXY)
- go build and go vet ./internal/organization/...: OK on darwin, and on linux/amd64 with CGO_ENABLED=0.
- gofmt: clean.
- go test -race ./internal/organization/...:
  - umask 022: the ServiceSubject subset FAILS (P2-a).
  - umask 077: PASS (88.5 s at a70, 80 s at 46d).
  - -count=3, -run ServiceSubject: PASS.
- Mutants at a70: 30 valid. 16 KILLED by named assertions, 13 survived, and 1 (A02) not counted, because it bypassed the injection seam.
  - Killed: A01, A03, A04, A05, A06, A07, A08, A09, A17, A18, A20, A21, A22, A25, A26 and A27.
- Mutants at 46d: 22 valid. 10 killed, 12 survived, 3 INVALID.

## NOT RUN
- make, verify and verify-publish.
- The full module suite. Only ./internal/organization/... was run.
- Linux test execution (build and vet only).
- fsync or power-loss fault injection.
- Hostile shared-UID or symlink races.
- Network.
- Admitted-worker qualification.

## Not bound by this source
There is NO production ServiceSubjectAuthorityOwner adapter. Real caller authentication, authoritative scope, current-worker incarnation, per-subject Architect authority, never-enrolled InitialAbsence evidence, svc enrollment, class credential, admission and ingress all remain unbound. Every passing test uses a synthetic fixture owner.
