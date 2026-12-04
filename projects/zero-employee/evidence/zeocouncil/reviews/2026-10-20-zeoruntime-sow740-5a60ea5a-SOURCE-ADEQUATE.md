Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-740

SOW-740 Python-first source 5a60ea5a0a486882c8b583855e3fb45351c90a00 (tree 2a3324d5, parent 75fcd13c, base 48280123 an ancestor): SOURCE ADEQUATE as the delta, 09:17Z. No P0, P1 or P2. Not approved for execution or adoption.
IDENTITY (Council agent; sha checks run by Council's agent):
- SOURCE.bundle 54469363 verifies. review-delta.patch f4a7408c is byte-equal to git diff --full-index 75fcd13c..5a60ea5a, and source.patch is equal from 482.
- The same seven files. All 7 packet bodies match the head blobs.
- test_conversation 36c48757 (17894 B) matches zeoapp ef9d7f45 (tree 7e3b4518), read-only. The carrier bundle 0b81ed05 is NOT verified (79 MB, not in the inputs).
PRIOR FINDINGS:
- P2-1 MET: TestAppPythonUncertainLookupNeverDispatchesAgain (fresh and cached). The mutant is KILLED at :250.
- P2-2 MET: release is closed by time.AfterFunc(1.5 s). The direct-call mutant is KILLED by an assertion in 3 tests (no timeout).
- P2-3 MET: the production deadline is asserted at 150-180 s. WithTimeout to WithCancel, a widened 181 s and a 100 s prepare are all KILLED.
- P2-4 MET: every listed guard is KILLED by a named assertion: the outcome Original, PlanSHA256, exit count, receipt format, the reserve and its boundary, d.Original, code<0, CPU, Processes, Scratch, Venue, OS, Arch, and ValidFor Original, ProfileSHA256, Account and ExecutableSHA256.
- P3s MET: the typed-nil owner (reflect IsNil); the goroutine panic is recovered to unavailable; the proof comparison uses identity fields plus ValidUntil.Equal; cancel is documented as a local wait signal only; the argv is [exe, -I, -B, path], pinned by DeepEqual.
- P3 PARTLY MET: the reason label is fixed (local_wait_expired_or_cancelled), but the local 180 s still starts before Agreed and Declaration (service:86). So an owner that uses its full budget ends UNKNOWN locally. That is liveness only: Inspect recovers it with no second dispatch.
- Runs: gofmt clean; vet and builds OK on darwin and linux; all 18 App tests PASS under -race, -count=5, with no flakes. Of 55 private mutants, kills were counted only on named assertions.
NEW P3 (fix in the same source correction; not blocking):
- N1 (service:193-196): the receipt-format case is only "not-a-digest". A 31-byte or upper-case hex receipt passes (two mutants survive). Add a 62-hex case and an upper-case 64-hex case.
- N2 (service:229): the panic test asserts only UNKNOWN. A recovered reply with a nil error would make an Agreed panic silently NOT_ALLOCATED. Assert the Reason values, and add an Agreed-panic case.
- N3: two new guards have no killing test. The local_wait_expired_or_cancelled block (service:143-147) and equalExpiry (service:260, needs a proof at a different expiry instant) both survive.
- N4 (carried, localci ValidFor :115, :117-118): ProfileID equality and the WorkerID and CurrentRevision format checks have no killing case.
- INFO: the plan pins only the two test scripts. Their imports changed between 7423 and ef9d, and are bound only through the tree pin, so the owner must verify the tree. The release note has run-together tokens.
NOT RUN: any Python or fixture script, the full packages, the full gate, mutants outside the App code, the 0b81ed05 bundle, and anything mail-only (ans_83916ad4d73d65c9 is UNVERIFIABLE).
