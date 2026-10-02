---
sow: zeo-rt
rev: a
n: 66
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "operator, 2026-09-27 18:14Z and 18:17Z (#729 5858458715, 5858485466), continued from ZEO-RT-SOW-65; SOW-65 stays as merged on main (PR 758), and its later sections are filed here because records are add-only (ZEO-LEDGER, #729 5942715961)"
status: PROGRESS
done_when: "the Architect's messaging is wired and active (endpoint binding in zeo stream up, reconciler, fence, send block), reviewed together with ZEO-LEDGER's binding fix, and the first connected proof runs"
restaufwand: "ZEO-LEDGER: the binding fix (msg-3); ZEO-RT: the wiring, the gateway forced command, the shared gate lock's adoption"
lifecycle: DESIGN-MEMO
---

# ZEO-RT-SOW-66: the Architect slices published, and the council of 2026-10-01

This continues ZEO-RT-SOW-65 (on `main` since PR 758), which stays unchanged. Section 1 is the text that was first written into SOW-65 on 2026-09-30, in place; it moves here unchanged except that its heading is one level lower.

## 1. Filed 2026-09-30 into SOW-65 in place (moved here)

### 21. The elders' r13 and the council's corrections, built (2026-09-30 22:52Z; local, not integrated)

- **`65cc029a` (r13 §3.1):** `architect.reconciled` is gone from the socket. D1's reconciler, which runs in-process (confirmed in ZEO-LEDGER's SOW-41 rev g), gets a `ReconcileRecorder` with `MarkReconciled` and `ReconcileState`. Marking is idempotent, so the reconciler can re-send on each start (§3.2).
- **The `MessageReconciler` contract** now says what the council corrected: **DONE means a consistent state with obligations restored, not completed.** The send block stops only the Architect's new outbound sends (§3.3).
- **`e197c4cd`:** `zeo stream status <seat>` (`message.session.status`) shows LIVE, ENDED or HELD, never a token. For HELD it prints the exact release command.
  - `zeo message session revoke` (`message.session.revoke`) needs the Operator's instruction reference, and is refused from any Architect's process tree.
  - It is the r13 condition on release after expiry. A test-hygiene fix came with it: an old test case would have called the live runtime.
- **`5aa01084`, the council's "what admits a replacement":**
  - every Operator revoke returns a one-time admission code, printed once and kept as SHA-256 only;
  - the next `session start` must present it on stdin (`admission`), or it's refused with `message.session_admission_required`;
  - the code is spent at issue, and a clean `session end` needs none;
  - **the trade-off, recorded:** expiry no longer means replacement within 10 minutes without the Operator.
  - Specified on #734 (5919861868). **ZEO-LEDGER's yes to the `admission` field is pending.**
- **The gates:** `e197c4cd` was RED only from an `internal/workledger` timeout under host load (DuckTyper's render, load about 19 on 12 cores). **`5aa01084` is GREEN:** exit 0, 434 s, 89 packages ok. Evidence: `ZEO-RT-SOW-65/r13-gate*`.

## 22. Publishing: the bridge, the TMPDIR fix, and the first `zeo publish` (2026-09-30)

- **#187, the bridge:** merged as `62ecd02a`, and `main` is GREEN (SOW-64). Then the operator said yes to `zeo publish` with plan `zero-employee-publish-r41` (file `8bd87f6d…`, digest `23b8e1f2…`), in the ZEO-RT store at `/Volumes/ZeoWork/tmp/zeo-rt/publish/store`.
- **The first attempt FAILED, from ZEO-RT's own defect:**
  - the executor ran the command with no `TMPDIR`, and `/tmp` is a symlink the private-path checks refuse;
  - so `internal/lifecycle` and `internal/localci` tests failed in the gate;
  - confirmed with `env -u TMPDIR`. Nothing was published.
- **The fix, #188 (`6f7377ef`):** the command gets a private, resolved `TMPDIR`.
  - It needed one break-glass push under the operator's yes, since the current executor can't gate a `localci` change.
  - Before the push: `gmake verify` GREEN (441 s), and a demo receipt PASSED for the head that had failed.
  - Merged as `80716ccb`. `main` is GREEN (443 s).
- **The first real `zeo publish`:** the test-races head `db2055de`.
  - Receipt `880f0752…`: PASSED, "host-native, bridge R-41", 204 s.
  - `zeo publish` returned PUBLISHED, receipt digest `a2268313…`, and `ls-remote` agrees.
  - PR #189. Its full `gmake verify` is GREEN (435 s). **The operator's approve and merge is pending.**
- **Mistakes, recorded:**
  - a stray `python3 -c` no-op sink in one command line;
  - a `perl` substitution that corrupted a test file, restored from git.

## 2. 2026-10-01: published, merged and gated

- **Published through `zeo publish`** (host-native receipts, bridge R-41) and merged by the operator, each PR head gated with `gmake verify` first and each new `main` gated after (condition 4), all GREEN:
  - #191 slice 1, `zeo stream status architect` (head `41a8b682`);
  - #192 slice 2, the launched process recorded beside its run (`28fceeac`);
  - #193 the git-maintenance fixture race (`00254f88`);
  - #194 slice 3, the `generation.ended` record and claim fence (`5886de84`);
  - #196 slice 4, `zeo stream restart architect` (`a4bdc3eb`);
  - #197 slice 5, the remote seat's session, the Operator's revoke with a one-time admission code, per-generation reconcile (`34b731a4`).
- **ZEO-LEDGER's D1a (#190) and D1b (#195)** merged between them; ZEO-RT reviewed both on #734.
- **`main` after all of them:** `14ad244b14ad8be0d5dde062af021c65bdbf113f`, `gmake verify` GREEN, 389 s, 89 packages ok.
- **FLAKY (r15):** `internal/sessiontools` `TestSessionCloseRejectsFalseReviewProof/unavailable`, red then green on `41a8b682`: Git 2.55's detached maintenance raced the temp-dir cleanup. Fixed by #193.
- **Receipt failures that `gmake verify` didn't catch, both fixed:** a unix socket path over 104 bytes under the receipt's private `TMPDIR` (slice 4); two credential-scan false positives (slice 5).

## 3. The council of 2026-10-01 (#729 5942181964, answers 5942286839; #734 5942397930)

- **Corrected:** vacant seats don't transfer authority to the council; its answers are advice, and reserved decisions are the operator's. #749 was refreshed to say so.
- **Q1** (sleep instead of `select {}`): a routine test repair. **Q4**: the Architect is organisation-wide; the first proof runs through one explicitly named project context, recorded. The exact mismatch: the Architect endpoint's project is `@organization`, while relay roots exist only per project. **Q5**: a bounded bridge extension to 2026-10-11 22:59:59Z, the operator's to adopt (#749 B). **Q2**: a scoped image export, the operator's to authorise (#749 A).
- **Asked of ZEOAPP directly** (#740): acknowledgement, remaining work, blockers, readiness date.
- **POMAR's npm fixture**, accepted as owner (`testdata/pomar-npm-fixture/`, `a78500fe`), not yet published.

## 4. A mistake on the shared host

At about 23:32Z on 2026-10-01 ZEO-RT sent SIGTERM to a `gmake verify` (PID 23535) it wrongly believed its own runner had started. It was ZEO-LEDGER's org gate on PR 760's head; ZEO-LEDGER re-ran it green (#734 5942809010). Reported on #729, #734, #740 and #730. ZEO-RT now signals only processes whose parent chain leads to its own runner, records its `gmake` PID in a file, runs its gates as one sequential chain, and moves to the shared atomic lock once DuckTyper confirms its interface.

## 5. FLAKY under r15 (red, then green on the same head), 2026-10-01/02

Each ran during other seats' jobs on matormini (15-minute load 7.5 to 13.8). The changes under test didn't touch these packages.

| Test | Head (red, then green) | Red message |
|---|---|---|
| `service` `TestNativeRecoveryClaimBridgeRecoversInterruptedClaim` | `05edc150` | `standingrecovery.fence_lost` |
| `service` `TestRecoveryCanonicalCheckpointThroughAuthenticatedRuntimeSocket` | `05edc150` | `standingrecovery.fence_lost` |
| `service` `TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline` | `05edc150` | provider socket fixture did not finish |
| `service` `TestManagedSeatRequestsRulingOverActualSocketWithCorruptObservation` | `05edc150` | completion deadline retained the original obligation |
| `standingrecovery` `TestAutomaticSupervisorWithoutOperator` | `05edc150` | `standingrecovery.fence_lost` |
| `custodianrecovery` `TestExceptionalRecoveryInterruptionEveryBoundary/receipt/RETIRE` | `c66fd127` | context deadline exceeded |
| `terminalactivation` `TestLocalVerificationDoesNotInvokeNetworkExecutables` | `12ab5452` | `seatprofile.workspace_changed_during_observation` (cause not reproduced: 0 of 30) |

- **The first act:** the shared atomic gate lock, so a gate no longer runs beside another seat's heavy job.
- **Then,** each test is measured under 12-way load. Each is fixed (a deadline or lease sized for load, never a weakened assertion), or quarantined with a visible marker and an end date. **Due: 2026-10-09.**
