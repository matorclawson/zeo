---
sow: runtime-seat-replacement
n: 19
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-20-closeout-five-behavioural-closures-proven.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-18-goal-backward-assessment-one-item-remains.md
resolved_by: "ruling: RULING-439"
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: while idle pending Principal's run of the one remaining item named in SOW-18, offered one optional read-only task - re-read legacy_reader_proof_test.go Scenario A/B against three paid-for failure classes (preconditions positively asserted before behavioural assertions; no expectation derived from the same observation the code under test makes; negative cases failing for the reason they name), report findings, do not change behaviour speculatively. That read surfaced a concrete mismatch (legacyBinarySHA256 hardcoded to a macOS artifact hash the isolated Linux worker cannot produce) before a report could be filed. Master's own following message independently found the same defect, corrected an earlier claim of its own ('needs a run, not new machinery'), and issued a ruling: take Option A - source-exact real old-reader execution on isolated Linux, with an independently pinned platform-appropriate binary SHA supplied by root/Master (never computed from the observed artifact), the existing vcs.revision and vcs.modified=false checks left exactly as they are, and the scope limit (Linux proof, not the original macOS artifact) recorded in this SOW. Instructed: bounded fixture precondition update within existing charter, local commits only, both sow-lint and zeo --commit-check before filing"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 859a0c90a0b352a34bbcd3cfb693796309ca4fd9
last_head_work_repo: 117078782ddd02a8b5986b31ff0c174537e7afb7
issue_first: true
ledger:
  - claim: three-failure-classes-reviewed-fixture-otherwise-clean
    state: FINDING
    commit: none
    check: "Read legacy_reader_proof_test.go (211 lines pre-edit) plus its fixture helpers in seat_replacement_test.go (replacementFixture, activateSeat, activateSeatByID, retireSeat, launchChild - all confirmed via grep -n and direct read) against three classes: (1) preconditions positively asserted before behavioural assertions - every fixture helper calls t.Fatal(err) on every setup step (Install, Provision, Specs, NewStore, Observe x2, Nonce, Redeem, RequestStop, CompleteStop) before any test proceeds to the behavioural assertion; legacyBinary itself t.Fatalf's on a missing env var, an unreadable file, a sha256 mismatch, a missing vcs.revision, or a missing vcs.modified=false, all before returning a usable path - PASS. (2) no expectation derived from the same observation the code under test makes - Scenario A/B's SUT is the real compiled old binary via os/exec, a separate process; the expected refusal reason ('project.previous_generation_not_retired') is a hardcoded literal, never derived from calling any of this package's own accessors; the orphan-detection half in Scenario B asserts against OrphanedSeatReplacements, a different function than the one being exercised by the binary, not a self-comparison - PASS. (3) negative cases fail for the reason they name - both Scenario A subtests (replaced fixture and its one-variable control) assert err == nil is itself a failure, then assert the output string contains the named reason, never merely err != nil - PASS. No behaviour changes proposed or made from this half of the review"
    gate: "none - a read-only code review against named failure classes, not a runnable check"
  - claim: legacy-binary-sha-mismatch-found
    state: FINDING
    commit: none
    check: "legacyBinarySHA256 (pre-edit) was hardcoded to d5c1cfe7861bd906a1399cd5cdd763f4ed0591bd575e274301154240102a4843 - confirmed by direct read of the file's const block, line 36 pre-edit. This is the ORIGINAL macOS artifact's hash. Master's own coordinator message named the isolated Linux worker's reproducibly-built accepted-35 reader as 6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259 - a distinct 64-character value, confirmed by direct string-length and equality comparison (python3, both strings len 64, equal=False). Since legacyBinary() rejects any artifact not matching the hardcoded sha256 before either scenario test runs, the fixture would have failed closed on Principal's Linux worker before either scenario's behaviour was exercised at all - a precondition failure, not a behavioural one, and indistinguishable in a bare go test failure line from an actual regression. This finding was reached independently by this stream's own read (in progress) before Master's follow-up message confirmed the identical defect and issued a ruling; recorded here for the chain's own accuracy, not as a claim of priority over Master's own reading"
    gate: "none - a value comparison against literals read directly from the file and from Master's message, not a runnable check"
  - claim: masters-fork-ruling-recorded
    state: FINDING
    commit: none
    check: "Master's ruling, recorded verbatim in substance for a resuming reader who was not in this session's chat: the fork was Option A (source-exact real old-reader execution on isolated Linux, independently pinned platform-appropriate hash) versus Option B (exact original macOS artifact behaviour on native isolation). RULING: Option A, because native custody is a held scope and Option B would park this item behind that hold rather than resolve it, and because the proof's actual subject - latestProjectGeneration's lineage/gap checks and advanceGeneration's write behaviour - is source semantics, established by vcs.revision plus vcs.modified=false, not platform semantics. Four non-negotiable requirements: (1) the expected Linux hash is independently pinned and supplied, never computed in the test; (2) never derive the expected hash from the just-observed artifact inside the test - the circular-test trap, worse here because artifact identity is the entire precondition; (3) no relaxation of legacyBinaryRevision or the vcs.modified=false check; (4) the SOW records the limit explicitly - this proves source-exact old-reader behaviour ON LINUX, not the exact original macOS artifact, which remains gated on the native-custody hold. No new RULING document number was cited for this fork decision; it is carried under this stream's standing RULING-439 the same as every prior revision in this chain"
    gate: "none - a decision restatement for chain durability, not independently re-derived"
  - claim: fixture-pinned-to-independently-supplied-linux-hash-revision-checks-unchanged
    state: SHIPPED
    commit: 1170787
    check: "internal/terminalactivation/legacy_reader_proof_test.go edited by anchored, count-checked replacement (old const block matched exactly once before editing). legacyBinarySHA256 changed from the macOS value to 6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259 - the exact value Master supplied in the coordinator message, typed by this stream, not computed from any local observation. legacyBinaryEnv and legacyBinaryRevision (35b7d99f29d065c33f9df055dfa4d5051e94f57b) are UNCHANGED - confirmed by git diff showing zero modification to either line. The vcs.modified=false regexp check (legacyBinaryModified, line 40, untouched) is UNCHANGED. File grew 211 to 236 lines (comment only, not truncated - wc -l before/after both captured). gofmt -l on the file returned empty (already correctly formatted). go vet -tags=legacy_reader_proof ./internal/terminalactivation/... exit 0 (package-scoped static check, not go test, matching this stream's own established precedent from SOW-09/SOW-18 of using go vet as the one non-test verification available on this host). No go test of any kind run. Committed by explicit pathspec to work_repo, exactly one file touched (git diff --cached --name-only confirmed single entry before commit); several unrelated peer-stream files (cmd/zeo/bridge_watcher*.go, internal/unattendedbridge/*, src/zero_employee/relay.py, tests/test_relay.py) were staged or modified by other concurrent streams in this shared worktree at the same time and were left untouched. Local commit only, no push (work_repo pushes remain halted under RULING-437 for the entire session)"
    gate: "gofmt -l (empty=clean) and go vet -tags=legacy_reader_proof ./internal/terminalactivation/... (exit 0); the actual behavioural proof still requires go test against the real Linux binary, which is Principal's isolated worker's step, never this stream's"
  - claim: scope-limit-recorded-linux-proof-not-macos-artifact-proof
    state: SHIPPED
    commit: 1170787
    check: "Requirement 4 satisfied twice: in-code, a SCOPE LIMIT comment block directly above legacyBinarySHA256 states plainly that a green run proves source-exact old-reader behaviour ON LINUX and does NOT prove the behaviour of the original macOS artifact (naming its superseded hash for the record), and that the narrower macOS-artifact claim requires native isolation and is gated on the native-custody hold, outside this stream's charter - confirmed present by grep of the committed file. Restated here in the SOW body (SS2) as the doctrinally required durable record, not left in code comments alone, per Master's explicit instruction that a Linux green must never be silently read as a macOS proof"
    gate: "none - a documentation-completeness check, verified by grep of the committed file plus this SOW's own SS2"
  - claim: still-not-a-closeout-execution-still-pending
    state: SHIPPED
    commit: none
    check: "This round shipped a bounded fixture precondition fix, not a proof. Master's own words: 'a run that only proves the fixture now loads would repeat the failure class this scope has already paid for five times' - so this SOW does not claim the fifth observable truth is proven. status: HANDOVER (unchanged from SOW-18), a resting status under the TERMINAL-STATE rule. Root/Principal's next isolated run of both Scenario A and Scenario B against the now-pinned fixture is what would close this item, and that run is explicitly not this stream's to perform"
    gate: "none - a status-selection justification, checked against CLAUDE.md's own TERMINAL-STATE rule directly"
---

# SOW-19 — legacy reader fixture pinned to an independently supplied Linux hash, per Master's ruling

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SUPERSEDED-BY SOW-20 (closeout, five behavioural closures proven)
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (unchanged)

Supersedes SOW-18 (append-don't-revert). Binds `operator-runtime-restoration`.

## 1 — What happened this round

While idle pending Principal's execution of SOW-18's one remaining item,
this stream took Master's offered optional task: re-read
`legacy_reader_proof_test.go` Scenario A/B against three paid-for failure
classes, report only, do not rewrite speculatively. That read found the
fixture's helpers (`replacementFixture`, `activateSeat`,
`activateSeatByID`, `retireSeat`, `launchChild`) all positively assert
every setup precondition, the scenario tests derive their expected refusal
reason from a hardcoded literal rather than any in-package accessor
(independent of the SUT, which is the real compiled old binary in a
separate process), and both negative cases assert the named refusal reason
string, not merely a nonzero exit. All three classes: clean.

The same read surfaced a concrete defect before a report could be filed:
`legacyBinarySHA256` was hardcoded to the **original macOS artifact's**
hash (`d5c1cfe7861bd906a1399cd5cdd763f4ed0591bd575e274301154240102a4843`).
Master's own follow-up message found the identical defect independently,
corrected an earlier claim of its own ("needs a run, not new machinery"),
and ruled: **Option A** - source-exact execution on the isolated Linux
worker, using an independently supplied Linux hash
(`6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259`)
alongside the unrelaxed `vcs.revision`/`vcs.modified=false` checks. Option
B (native-artifact proof) was rejected as unavailable - it would park this
item behind the native-custody hold rather than resolve it.

## 2 — The scope limit, recorded per requirement 4

**A green run against the pinned Linux hash proves source-exact old-reader
BEHAVIOUR ON LINUX.** It does **not** prove the behaviour of the original
macOS artifact that produced the prior hash. That narrower claim requires
native isolation and is gated on the native-custody hold - explicitly
outside this stream's charter, the same boundary already named for the
host-identity-snapshot and signing/custody items in SOW-18 SS3. What
carries the source-exactness claim across platforms is
`legacyBinaryRevision` (`35b7d99f29d065c33f9df055dfa4d5051e94f57b`) plus
the `vcs.modified=false` check - both left exactly as they were; neither
relaxed, neither touched.

## 3 — The fixture change, exactly bounded

`internal/terminalactivation/legacy_reader_proof_test.go`, one anchored,
count-checked edit, committed `1170787` (work_repo, local commit only, no
push - RULING-437 push-halt still standing): `legacyBinarySHA256` changed
to the Linux value Master supplied; `legacyBinaryEnv` and
`legacyBinaryRevision` untouched; the `vcs.modified=false` regexp
untouched; a comment block added above the new constant recording why the
value is platform-specific, why it is independently supplied rather than
derived (the circular-test trap), and the scope limit from SS2. File grew
211 to 236 lines (comment only - not a truncation). `gofmt -l` clean;
`go vet -tags=legacy_reader_proof ./internal/terminalactivation/...` exit
0. No `go test` run, on this host or any other, by this stream.

This worktree is shared and busy: several peer-stream files
(`cmd/zeo/bridge_watcher*.go`, `internal/unattendedbridge/*`,
`src/zero_employee/relay.py`, `tests/test_relay.py`) were staged or
modified by other concurrent streams during this exact round. Committed by
explicit pathspec, exactly one file, none of those touched.

## 4 — Still not a CLOSEOUT

This round shipped a fixture fix, not a proof. Master's own words: a run
that only proves the fixture now loads "would repeat the failure class
this scope has already paid for five times." `status: HANDOVER` stands
unchanged. The next move is Principal's isolated run of both Scenario A
and Scenario B against the now-pinned fixture - not performed here, not
performable here.

## 5 — restaufwand

1. **The one remaining item, now unblocked at the fixture level**:
   `legacy_reader_proof_test.go`'s Scenario A/B, executed against the real
   old-`35b7d99f` binary on Principal's isolated Linux worker, using the
   command already specified since SOW-08 (`ZEO_LEGACY_ZEO_BINARY=<path>
   go test -tags=legacy_reader_proof ./internal/terminalactivation/...
   -run 'TestOldBinary' -v`). On its PASS (behaviour, not merely fixture
   load), this stream would be ready to file `CLOSEOUT`. On RED, the
   finding is this stream's to fix.
2. **Root's 31-console fleet run**, unblocked (SOW-17) - unchanged.
3. **`runtime-principal-definition`'s own Python failures** (full gate
   v15) - a different stream's scope, unchanged.
4. **RULING-440 SS1/Amendment 1 A-D authority obligations** - provisioning
   stream's own scope, unchanged.
5. **The host 31-identity snapshot/readback and the signing/native-custody
   holds** - unchanged, outside this stream's charter.
6. **Sparring's own separately-reviewed `ruling-only` authority binding**
   for a production-restored successor - unchanged.
7. **Re-review of the exec-defect diff** by
   `runtime-replacement-design-review` - unchanged.
8. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** - unchanged, still deliberately unattempted.
