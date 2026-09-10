---
sow: runtime-master-delivery
project: zero-employee
n: 5
rev: e
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 4
status: HANDOVER
lifecycle: HANDOVER
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 10cb076bbdf5565cd4c76d1c13d87c65c572a15c
last_head_work_repo: 97463ec7eb3de0bc507d8e90e8fca7f522ca78ad
issue_first: true
requested_by: "Principal REQUEST msg_6c0f2683-d375-40a0-ae62-0b846b547943 item 1 (corr_runtime-recovery-20260910), directing this seat to checkpoint ownership, heads, pending decisions and the operation plan durably before using supported native compaction in the same session"
restaufwand: 24
done_when: "A Master session resuming after compaction can reconstitute every scope, head, open decision and boundary from this document plus the named chains, with no conversational context."
ledger:
  - claim: exact-heads-at-checkpoint-read-live
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec15 - git facts read live, never from memory or position"
    check: "org LOCAL == ORIGIN == 10cb076bbdf5565cd4c76d1c13d87c65c572a15c, tree clean. work_repo ORIGIN 2b9253459077738372b178535dfadecbf2ef00e5 (last isolated-gate GREEN); work_repo LOCAL 97463ec7eb3de0bc507d8e90e8fca7f522ca78ad with FOUR unpushed commits (97463ec, c3dbcc3, a73ae28, 2b92534) held under the RULING-437 push halt, plus untracked publisher work in progress (cmd/zeo/publish.go, internal/publish/, modified cmd/zeo/main.go)."
  - claim: five-scopes-live-with-disjoint-ownership
    state: FINDING
    commit: "org@27e1ab16 (RULING-431, the boundary they run under)"
    gate: "RULING-431 file-ownership boundary, extended twice this session"
    check: "runtime-seat-replacement (internal/terminalactivation/**, cmd/zeo/project.go, + assigned scope extension src/zero_employee/relay.py); runtime-native-worker (internal/nativeci/**, cmd/zeo/ci_native.go, cmd/zeo-native-runner/**, scripts/bootstrap-native-worker-v*.sh); runtime-test-safety-guard (scripts/check_test_host_safety.py, + assigned RULING-437 publisher); runtime-replacement-design-review and runtime-native-design-review (review-only, own SOWs). runtime-principal-definition CLOSED at restaufwand 0, now being reopened per item 4."
  - claim: nine-rulings-filed-this-session-all-on-origin
    state: FINDING
    commit: "org@c3be2722 (RULING-437, latest)"
    gate: "sow-lint before every filing; pre-push governance gate on every push"
    check: "429 Tart+image pins; 430 Woodpecker darwin pin; 431 concurrent-scope file ownership; 432 fleet source budget + three-term disk cap; 433 guest identity and outcome custody; 434 fresh zeobuild with GUI domain; 435 destructive host commands in tests; 436 enumerate channels not properties; 437 receipt-gated publisher separating validation from publication."
  - claim: the-single-most-load-bearing-open-item
    state: FINDING
    commit: self
    gate: "independent review org@8eadeb46, HOLD verdict on SOW-09 s8"
    check: "The daemon-transition rehearsal does NOT test the riskiest claim. Phase C verifies only the new code's path; whether a full daemon restart survives for 30+ other live panes is deferred to Phase D, AFTER the live transition. A disposable environment cannot hold the real panes; the proposed way through is synthetic decoy panes exercising the reattachment mechanism, which cannot distinguish a decoy from a real pane. Until that moves into Phase C, no live transition may proceed."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# Master checkpoint before compaction

Written per Principal item 1 so this session's coordination state survives
compaction. **PID 93826, born Wed Sep 9 21:30:59 2026, `zeoruntime-master-g5`,
preserved — no replacement Master is spawned for context.**

## 1 — Heads
- **org:** local == origin == `10cb076bbdf5565cd4c76d1c13d87c65c572a15c`, clean.
- **work_repo origin:** `2b92534…` — the last **isolated-gate GREEN**.
- **work_repo local:** `97463ec…`, **four unpushed commits** held under RULING-437's
  push halt, plus untracked publisher work in progress.

## 2 — Live scopes
`runtime-seat-replacement` (critical path) · `runtime-native-worker` ·
`runtime-test-safety-guard` (now the RULING-437 publisher) ·
`runtime-replacement-design-review` · `runtime-native-design-review`.
`runtime-principal-definition` closed at `restaufwand: 0` and is being reopened
for managed provisioning.

## 3 — Standing boundaries, all still in force
- **No host candidate tests.** RULING-435. A standing hook is not an exception.
- **No stream pushes the work repo** until the receipt-gated publisher exists
  (RULING-437). Local commits suffice; Principal clones, pins, validates.
- **No live transition, no daemon action, no guest lifecycle command, no native
  custody acceptance.**
- **Master PID 93826 preserved** across everything.

## 4 — Pending decisions and who holds them
**Principal:** isolated gates and publication; host operation; the vsock-dial
question (now optional, not blocking); ratification of the `Credential` trade
(done); item-4 and item-5 commissioning.
**Master:** RULING-437's contract (filed); the stable signed identity plan;
routing and rulings.
**Owners:** the corrected rehearsal, the deployed-executable binding, the
controller/timeout/descendant increment, the publisher.

## 5 — The one that gates the live act
**The rehearsal does not yet test whether a daemon restart survives for 30+
other live panes** — deferred to a phase that runs *after* the transition. A
disposable environment cannot hold real panes; synthetic decoy panes exercising
the reattachment mechanism is the way through, and it must land **before** any
live act. Until then, no live transition.

## 6 — The recurring shape, recorded once so a compacted session keeps it
Eight instances this session of **an attestation controlled by, derived from, or
reachable by the party it describes** — a declaration for a template; a path
difference for a privilege boundary; a converted view for a signed artifact;
filesystem properties for an open socket; a response authored by the party it
described; a marker file for a runtime property; a fence count for a YAML parse;
a test whose environment supplied an alternative sufficient cause. **RULING-436
§4 is the method that replaces it: enumerate the channels by which the untrusted
party reaches the trusted one and show each closed — never list the properties
you implemented and infer closure.**
