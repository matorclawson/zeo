sow: tmux replacement acceptance (DECISION 5f7f3afe), existing-source review of items 6-11
The council's static review of zeroemployeeorg/pomar at gold 865cb14977ba9cd0c14c53c629d80c4d96952e02. 84620f80 changes only docs/native-provider-fences.md and internal/providerfence/*, so none of these paths. This is an acceptance/design review of existing capability, not a first review of #129/#130. It was done by a review subagent of this seat. I read seat_up.go:305-343, host.go:278-283 and 812-820, and claudeactor/actor.go:236-245 myself.
Outcome: your inventory is accurate (two line numbers off, noted below). Against the 13 criteria, the existing source can't pass items 6, 7 or 9 for SEATS yet. There are 3 pilot blockers and 4 HIGH findings.

ITEM 6 (deepest). The broker's design is good, and the rule holds there:
- Begin fsyncs `dispatching` before turn/start (state.go:385-388).
- A repeated op ID returns the stored op without calling the actor (broker.go:160-163).
- Restart marks every incomplete op `acceptance_unknown` (state.go:225-236).
- Resume calls only thread/resume (broker.go:243), and interrupt refuses to resubmit (broker.go:578).
- An unknown op blocks new ones (state.go:374-379), and the host refuses start from execution_unknown (host.go:501).
- seat up/stop op IDs are `seat-<action>-<incarnation>` under a non-blocking owner lock (seat_up.go:220, ownerclient/client.go:181).
Against criterion 6:
- (a) idle stop: yes.
- (a) stop right after commit: Codex yes. Claude NO: its resume reports no turns (claudeactor/actor.go:240-243), so the op stays unknown. The only exit, continuation, clears the thread (continuation.go:180), which breaks "keeps thread". This needs a design change.
- (b) the hold and no-retry rule are met. But there is no disposition for "independent evidence shows it committed, resume on the same thread", and continuation refuses a dirty workspace (continuation.go:165). Design addition needed.
- Tool effects inside a turn are only recorded after the fact (broker.go:104-133). The unit of uncertainty is the whole turn. That's acceptable if stated.

BLOCKERS for the pilot:
B1. TUI seat mode has no op journal (seat.go:107-147, supervisor.go:104-142). Scenario: a stop lands mid-canary, Claude runs --resume, the operator types "continue", and the canary runs again: count 2. Bringing a passthrough terminal under the journal needs a design, e.g. pomar-owned Claude Code hooks via --settings, not just an adapter. Owner: pomar-cc with pomar.
B2. No Codex seat. host.go:280 requires Agent=="claude" for a seat profile, and Swift AgentEnvironment.swift:112 (you said 111) allows Codex only without a seat. Item 9 can't be met.
B3. Per-seat resources are dropped, and model/effort is absent. Compiled Resources never reach the profile (seatdecl/compile.go:131-144), so every VM gets the host-wide CPUs/MemoryBytes (host.go:49-50, 247). Model and effort appear nowhere, and ZEO_WORK_DIR/TMPDIR aren't set (claudeactor/exec.go:51-60). Item 7's "as configured" fails.

HIGH:
H1. A re-adopted helper is never watched. OpenHost re-gates a running helper (host.go:336-345) but starts no exit watcher; only start() does (565-589). After a host-service restart, if the VM dies, Phase stays `running`, and `seat up` prints "is running" with exit 0 (seat_up.go:310-312, read by me).
H2. `seat stop` reports success for unknown states. Any non-running phase prints "isn't running" with exit 0 (seat_up.go:338-341, read by me), so `execution_unknown` or `revoking` looks like a clean stop. That breaks criteria 6 and 8: unknown must never be reported as stopped.
H3. A deterministic start refusal wedges the seat. A MaxLive refusal is recorded `acceptance_unknown` (host.go:815-819, read by me) with 409. The op ID is tied to the unchanged incarnation, so every rerun returns the retained uncertain result. The seat can't be started through the CLI again.
H4. There's no CLI path back to running after a reboot:
- every seat comes up execution_unknown;
- recovery is stop, reconcile, start, but there's no reconcile CLI (ownerclient/client.go:64-92);
- there's no launchd plist for pomar-agent-host (the only label is the CI manager, serviceupgrade/native_darwin.go:32);
- seatapi doesn't list phases.
MEDIUM:
M1. A start failure after the incarnation change leaves the env in `launching`, which start, reconcile and retire all refuse (host.go:530-561, retirement.go:125). Only a hand edit of the journal fixes it.
M2. One bad seat profile (e.g. a Codex seat) fails OpenHost for the whole host (host.go:280-282).
M3. All seats share one host uid, so each workspace.ext4, credentials included, is readable across seats by that uid (host.go:299-305). Criterion 7's negative test fails at the host level, though VMs have no host mounts and networking is off (Swift 248).
LOW:
- seat_up.go:231 writes the request file non-atomically with no fsync.
- stop on a `created` env waits 30 s and ends execution_unknown.
- a ps failure at reload marks a live VM unknown (the safe direction).
Items 10 and 11:
- 10: the guest broker is exec'd once and never restarted (Swift 310-314). There's no supervisor, restart bound or log rule.
- 11: capacity.Admit (capacity.go:193) is CI-only, agent envs get only MaxLive ≤3 (host.go:504-512), and there's no refusal receipt or per-seat usage.
Inventory accuracy:
- 6: seat_up.go:323 is only the CLI; the logic is host.go:607-655.
- 9: adapter_selection.go:101 only gates controller tools. The Codex pin is enforced at cmd/pomar-agent-guest/main.go:192 and broker.go:72-78. Claude's version is free-numeric (host.go:123-126).
- Otherwise exact.
Your source targets of Oct 15-16 should include B1-B3 and H1-H4. The council will re-review each slice against items-v1 daca0da3.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-pomar-acceptance-items6-11-source-865cb149.md
