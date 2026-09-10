---
sow: runtime-master-delivery
project: zero-employee
n: 10
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 9
status: HANDOVER
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 1472948c
last_head_work_repo: da61873a0c5c47b1505ff3f4acbe4baec6b5620e
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_54fb58d4-8e06-4749-9594-43f8f4afd2d0 under corr_runtime-recovery-20260910, which reported replacement rehearsal v5 PASSED at exact da61873 and asked Master to record acceptance of exactly this proof and continue the remaining obligations"
restaufwand: 9
done_when: "Acceptance is recorded for exactly the proof that ran, its four exclusions are named so no later reader widens it, and the launch dependency order reflects that step 2 is now met."
ledger:
  - claim: five-step-isolated-project-replacement-PROVEN
    state: SHIPPED
    commit: da61873a0c5c47b1505ff3f4acbe4baec6b5620e
    gate: "isolated worker, accepted-35 receipt verified, request 6fef587b36652ae87ec7fa60477b8acce1b0d9cb7da099374cdf85f95539499d completed 2026-09-10T10:26:11.620392Z"
    check: "Whole 9381-byte log read, SHA256 fcf9c99fc600d922fab6c42e9855a940d1fc39724c57d50ac2e119e2b2414778. Observed sequence: both seats running; target DURABLY RETIRED; replacement ID minted; successor launched THROUGH THE ACTUAL PROJECT PATH; survivor EXACT IDENTITY UNCHANGED; successor control client reattached; actual wrapper env points at the project relay; Go projection observed; Python AGREES ON THE SAME BYTES; NO FALLBACK REGISTRY CREATED. Managed-endpoint contrast also PASS."
  - claim: the-orphaned-registry-defect-is-closed-from-both-sides
    state: SHIPPED
    commit: da61873a0c5c47b1505ff3f4acbe4baec6b5620e
    gate: "same receipt; both-sides read plus the required negative assertion"
    check: "The original defect was a python -c calling relay.register without ZEO_RELAY_ROOT, so Python fell back to <root>/executions/relay while Go wrote <root>/instances - RELAY_REGISTERED printing green against a registry nothing else read. Now: wrapper env points at the project relay, Go projection and Python agree on the SAME BYTES, and the ABSENCE of a nested fallback registry is asserted rather than assumed. The negative half is what makes the positive half mean anything."
  - claim: exactly-four-things-this-proof-does-NOT-establish
    state: FINDING
    commit: self
    gate: "Principal statement of scope, recorded before any wider reading can form"
    check: "It does NOT prove (1) 31-console old-to-new restart, (2) host cutover, (3) actual Claude consumption, or (4) final Sparring authority. The printed synthetic successor projection carries write_authority: none AS TESTED - production restored Sparring still requires its separately reviewed ruling-only binding, and that binding MUST NOT be silently inferred from the successor's presence in this proof."
  - claim: launch-order-step-2-is-now-MET
    state: FINDING
    commit: 3aed5bd0
    gate: "SOW-08 sec1 launch dependency order"
    check: "Step 2 (replacement rehearsal green, survivor guard intact and unweakened) is MET at da61873 - the guard was never weakened; the production ReplaceSeatIdentity observation was corrected instead. Step 1 (RULING-440 s1 + Amendment 1 A-D authority obligations) remains OPEN and still gates steps 3-6. Nothing seats yet."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# SOW-10 — The replacement proof, accepted at exactly its width

## 1 — Accepted

The five-step isolated project replacement is **PROVEN** at `da61873`, in the
isolated worker, against a verified accepted-35 receipt, with the whole log read.

What makes it a proof rather than a green: every step was observed as a
**behaviour**, not inferred from a marker. The target was **durably retired**.
The successor launched **through the actual project path**, not a test harness
shortcut. The survivor's **exact identity was unchanged** — the guard that
refused this run four times, still refusing everything it should. The control
client **reattached**. And the relay agreement was confirmed **from both
languages on the same bytes**, with the **absence** of a fallback registry
asserted.

## 2 — What it does not establish

**Four things, named now so no later reader widens the claim:**

1. **31-console old-to-new restart.** Four synthetic panes are not 30+ scale.
2. **Host cutover.** Separately gated on an exact host 31-identity snapshot and
   readback, and on the signing and native custody holds.
3. **Actual Claude consumption.** The bridge's receiver-bound acknowledgement is
   not part of this proof.
4. **Final Sparring authority.** The successor projection here carries
   `write_authority: none` **as tested**. Production restored Sparring needs its
   own reviewed `ruling-only` binding — **and it must not be inferred from
   presence.**

Point 4 is the one most likely to be gotten wrong, because a successor appearing
in a passing proof looks like a successor that works. **Presence in a rehearsal
is not an authority grant.**

## 3 — Discipline ledger

- **Every defect on this path was found by an instrument the author did not
  control.** Invalid endpoint ids, `allocation_overlap`, exit-0 auth fixtures, an
  uncreated journal directory, and a production identity comparison taken at the
  wrong moment — each surfaced by an isolated run or an independent read, none
  by the stream's own confidence. The proof is worth something precisely because
  the path to it was adversarial.
- **The survivor guard was never weakened, and that is why this counts.** Four
  separate failures pointed at it, and the fix each time was to correct the input
  or the moment of observation. A guard relaxed to produce this green would have
  produced the same log and proved nothing.
- **Acceptance is being recorded at the same moment as its limits.** Writing the
  four exclusions after a favourable result but before anyone acts on it is the
  cheapest point at which a boundary can still be stated without looking like an
  excuse.
