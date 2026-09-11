---
sow: runtime-master-delivery
project: zero-employee
n: 1
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes:
status: HANDOVER
lifecycle: HANDOVER
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: aa6a87fdc992374e6678d6e07f8aabce0e331163
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
requested_by: "operator SeatHandover directive 2026-09-10, routed by Principal msg_91ce4105-4b4b-4fd1-80e3-1e12529d2da4 (corr_runtime-recovery-20260910, bound to org@22cbcd4f), which directs Master to route the latest native and seat-replacement delivery artifacts to the successor packet or the durable SOW chain"
restaufwand: 12
done_when: "A successor Principal can resume the Runtime commission from this record plus the four stream chains, without any conversational context: exact heads, live rulings, per-stream state, and the exact list of what is blocked on Principal are all readable here."
ledger:
  - claim: exact-heads-at-handover-read-content-addressed
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec15 SHARED-MAIN - git facts read live, never from memory or position"
    check: "git rev-parse origin/master/zeoruntime-repo2 -> 0efec35a2af41c4088d2301a8c8bb0b269c468d8 (Runtime candidate). git rev-parse origin/master/zeoruntime-repo1 -> aa6a87fdc992374e6678d6e07f8aabce0e331163 (org). Both re-read after fetch at filing time."
  - claim: candidate-builds-clean-at-the-handover-head
    state: FINDING
    commit: "zero-employee@0efec35a2af41c4088d2301a8c8bb0b269c468d8"
    gate: "go build only - NOT make verify, which is Principal's isolated-worker act under the standing no-host-tests hold"
    check: "go build -buildvcs=false ./... in the work_worktree -> exit 0, whole module. The transient errUnsafeID break a peer reported in internal/nativeci/publication_record.go was real when reported and is resolved at this head; grep -rn errUnsafeID internal/nativeci/ -> no hits."
  - claim: repo-wide-test-safety-guard-green-verified-independently
    state: FINDING
    commit: "zero-employee@214fb5236123da7639224b6adc3558f165a736d7"
    gate: "pure Python static read; executes nothing it inspects, so it is inside the standing hold"
    check: "python3 scripts/check_test_host_safety.py run by THIS seat, not taken from the stream's report -> exit 0, 292 test files scanned, 0 CRITICAL, advisories only (all .Process.Kill on handles the test itself spawned). Wired as verify-python step 6/6."
  - claim: eight-rulings-filed-and-on-origin
    state: FINDING
    commit: "org@7bcc32219 (RULING-436, latest); earlier rulings at their own commits"
    gate: "sow-lint before every filing; pre-push governance gate on every push"
    check: "ls ruling/RULING-4{29..36}* -> all eight present: 429 Tart+image pins, 430 Woodpecker darwin pin, 431 four-stream file ownership, 432 fleet source budget + three-term disk cap, 433 guest identity and outcome custody, 434 fresh zeobuild with GUI domain, 435 destructive host commands in tests, 436 enumerate channels not properties."
  - claim: native-custody-BLOCKED-and-the-cause-is-masters-own-ruling
    state: FINDING
    commit: "org@7bcc32219"
    gate: "Principal's vsock reachability probe, read directly from native-rpc-reachability-proof-v1.json by this seat"
    check: "uid=502 local_cid=3; cid=0/2/3 port=8080 connected=1 errno=0. The build identity reaches the controller's RPC transport. RULING-434 s4.2 relocated that RPC to a ROOT daemon, which upgraded the privilege of a locally-reachable service. Reachability proven; application-layer execution NOT tested and must not be described as an exploit."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# Master delivery packet for the incoming Principal

Routed per `msg_91ce4105`. The outgoing Principal's packet is at
`org@22cbcd4f:projects/zero-employee/handover/principal-runtime-recovery-20260910-v1`
(verified present: `handover.yaml`, `manifest.sha256`, `observations.json`,
`orientation.md`). **This document is the Master-side half.** Master's commission
is unchanged and Master's process (PID 93826) survives; no occupancy transition
is claimed or needed here.

## 1 — Exact state

- **Runtime candidate:** `0efec35a2af41c4088d2301a8c8bb0b269c468d8` (`master/zeoruntime-repo2`), PR #109, draft.
- **Org:** `aa6a87fdc992374e6678d6e07f8aabce0e331163` (`master/zeoruntime-repo1`).
- Module builds clean at the candidate head. `make verify` is **yours** — the
  no-host-tests hold stands for every stream seat and for Master.

## 2 — The four streams, all live in ONE shared worktree under RULING-431

| Stream | Owns | State |
| --- | --- | --- |
| `runtime-fleet-ci` | `internal/delivery/**`, `internal/localci/frozen.go`, `cmd/zeo/{ci,ci_fleet,delivery*}.go` | SOW-7. Seam + single-read digest fix landed; R1 closed; R4 blocked on you |
| `runtime-native-worker` | `internal/nativeci/**`, `cmd/zeo/ci_native.go`, `scripts/bootstrap-native-worker-v*.sh` | SOW-06. Adapter shipped; **RULING-436 transport proposal awaiting three conditions** |
| `runtime-seat-replacement` | `internal/terminalactivation/**`, `cmd/zeo/project.go` | **SOW-01 only — chain is BEHIND its code.** Chased |
| `runtime-test-safety-guard` | `scripts/check_test_host_safety.py` | **COMPLETE**, `restaufwand: 0` |

## 3 — Live rulings a successor must not re-litigate

**429** Tart 2.36.0 + one pinned image, bounded; §4.4 measure-then-cap disk.
**430** Woodpecker darwin/arm64 v3.18.1; darwin and Linux pins move together.
**432** fleet source budget 1 GiB/request, 8 GiB aggregate; amends 429 §4.4 to
three terms (`min(80, free − 30 − 8)`) — the two budgets share one disk.
**433** nothing inside the guest may attest the guest; controller-owned outcome;
`os_version` sentinel deleted; identity before seal; never boot after seal.
**434** `zeobuild` is a FRESH non-admin account with its own GUI login and its own
uid — a privilege never granted is provable, a privilege removed is not.
**435** a test executing a destructive host command with a substituted identity is
not a test, it is the command. Measured blast radius: 34 SIGTERM + 206 SIGKILL
launchd exit records, the Operator's GUI session, eleven SSH sessions.
**436** enumerate CHANNELS, not properties. **Native custody is BLOCKED.**

## 4 — BLOCKED ON PRINCIPAL — the actionable list

1. **Can a non-root LaunchAgent bind AF_VSOCK port 8080?** The native transport
   proposal's entire foundation. Empirical, disposable VM, yours.
2. **`org.cirruslabs.tart-guest-daemon`** (root, `--run-daemon`) — a SECOND
   service, distinct from the RPC agent, currently **UNVERIFIED**. If it is also
   reachable, moving the RPC agent buys nothing.
3. Isolated full `make verify` at the current head (the last run failed on one
   native mount-portability fixture, since repaired).
4. Real-hardware acceptance: adversarial forge test, sealed template fingerprints,
   digest-reproduction against a real signed receipt.
5. Old-reader compatibility execution route for seat replacement (§5).
6. Nine App repository additions, pending Operator.

## 5 — The two hardest open problems, stated so a successor can act cold

**Seat replacement — old readers.** `ConsoleProject` (`project_relay.go:10-27`)
iterates **every** project and returns on the **first** unreadable plan. A new
lineage record that old readers at pin `35b7d99f` cannot parse therefore denies
consoles belonging to **unrelated** projects — fleet-wide, not scoped. The stream
has taken the backward-readable-by-construction design; the **proof** is what
remains, and fixtures over the new `ProjectStore` do not satisfy it. Master (PID
93826) must keep working guarded `git`/`gh` throughout: *a survivor that cannot
act has not been preserved.*

**Native transport.** RULING-436's blocker, with the proposal and its three
conditions in `runtime-native-worker` SOW-06 and this seat's routing.

## 6 — What is NOT claimed
No native seal. No custody PASS. No replacement activation. No fleet completion.
**Native publication and discovery exist in code but are unreviewed and unwired —
SOW-22 is NOT closed.** Sparring `zeoruntime-sparring-g5` is retired and its
replacement is the seat-replacement unit's own subject.

## 7 — The methodological finding, offered because it recurred four times
An attestation computed over something *derived from* the thing rather than the
thing itself: a declaration instead of a template; a path difference instead of a
privilege boundary; a converted view instead of a signed artifact; filesystem
properties instead of an open socket. **Each was repaired correctly and locally,
and none changed how the NEXT isolation claim was argued — which is why there was
a fourth.** RULING-436 §4 is the method that replaces it: enumerate the channels
by which the untrusted party reaches the trusted one and show each closed; never
list the properties you implemented and infer closure.
