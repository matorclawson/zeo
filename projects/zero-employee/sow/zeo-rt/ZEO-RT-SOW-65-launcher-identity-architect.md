---
sow: zeo-rt
rev: ca
n: 65
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "operator, 2026-09-27 18:14Z and 18:17Z (#729 5858458715, 5858485466): 'ZEO-RT: Own the supported launcher/restart repair … address actor identity and restart correctness through the existing runtime work … Do not build another interim messaging system'; 'ZEO-RT owns the Architect's supported launch, identity binding and restart recovery. Coordinate directly with ZEO-LEDGER'"
status: PROGRESS
done_when: "the Architect starts, restarts and is identified through zeo stream up/restart/status on the runtime's managed endpoint, with actor.inject/answer/started agreed with ZEO-LEDGER, and passes the first connected proof (Operator → Architect → stream → Operator, with restarts)"
restaufwand: "ZEO-LEDGER: agree the interface (#734 5858661320) and give its smallest deliverable and date; ZEO-RT: the first slice"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
issue_first: true
next_three_acts:
  - "ZEO-RT: open the bridge PR once the operator's break-glass push lands (#749 item 7), then gmake verify on the new main after merge"
  - "ZEO-RT: zeo stream up/restart/status for the Architect on the managed endpoint, with the identity binding"
  - "ZEO-RT: actor.inject and actor.answer on the runtime socket; actor.started emitted"
---

# ZEO-RT-SOW-65: the supported launcher, actor identity, and the Architect's launch and recovery (R-42, as adopted)

## 1. The blind spot, verified (#729 5858582842)
- **macOS `pgrep -x claude` matches argv[0].** zclaude starts every seat with `exec claude`, so its one-per-folder guard **does** see native sessions.
- **It's blind to a Claude started by its versioned path** (demonstrated with a stand-in), and to its caller's own ancestors. IDE and updater launches are **unverified** examples, not findings.
- **tmux's `pane_current_command` shows the version** (`2.1.283`), so pane-name checks are wrong.
- **The fix:** identify a seat's Claude by its resolved executable, its cwd, and the binding `zeo stream up` records. Never by a name.

## 2. The Architect interface (proposed to ZEO-LEDGER, #734 5858661320)
- **The Architect** is a `ModeManagedStdio` endpoint, identified by `endpoint_id`, `generation` and a claim.
- **The four calls:** `actor.status`, `actor.inject` (the existing `ClaudeDriver.Inject`, with acceptance and consumption observed), `actor.answer`, and `actor.started` (re-delivery with the same `message_id`).
- **Ownership:** ZEO-LEDGER owns the store, the IDs, the states and the inbox. ZEO-RT owns the actor side and marks a sender verified or claimed.

## 3. Order against SOW-63
SOW-63 (R-41b) stays first where it can move. This SOW's first slice runs alongside it, since the operator said MacBook CI continues beside messaging.

## 4. A4, the interim folders (#734, 18:45Z)

- **They survive a restart:** boot was at 10:27:58Z, and every seat folder keeps files from before it.
- **Nothing cleans them:** no periodic script, launchd job, crontab or drive-fix script.
- **But `zeo-runtime` can't read them:** `/Volumes/ZeoWork` is 0750 `rodbot:staff`, by r5 §5 and D-6.
- **Recommended:** the import runs as `rodbot` and hands the bytes to the runtime.

**r9 (#734 5858666650) names more ZEO-RT duties:**
- the first register slice (R-42d.2): inbox, intake and actor lifecycle rows;
- review of ZEO-LEDGER's `zeo-ledger/msg-*` PRs before the operator merges;
- under D-M1(b), the one-time install as operator commands, with a readback and a rollback.

R-42's own text is still needed (asked on #729 5858459860).

## 5. Corrections and clarifications (#729 5858689544, elders and adviser, 18:45Z)
- **The record, corrected:** the only blind launch demonstrated is by the versioned path. IDE and updater launches are unverified. r33 §1's "native sessions invisible" is superseded by the measurement (#729 5858582842); the adviser agrees.
- **Pane binding is optional.** The Architect runs over managed stdio, so its authoritative identity is the runtime endpoint, the current claim and generation, and the recorded process and session binding. A tmux pane is recorded only for an actor actually hosted in tmux.
- **The contract** (elders' r10, #734 5858683513): the four calls, with the adviser's five conditions binding (explicit acknowledgement; fencing at each operation; idempotent retries with stable ids; reconciliation, not only `actor.started`; one delivery authority), and E1 to E4. ZEO-LEDGER writes the DESIGN SOW, and ZEO-RT reviews it and records agreement here.

## 6. ZEO-LEDGER-SOW-41, the messaging contract: agreed (19:05Z, r10 E4)

SOW-41 at `2505397d` is agreed, with four points (#734):
1. A claimed seat is fenced by a ZEO-RT-issued seat generation and token.
2. The MacBook leg goes through the `zeo-gateway` forced command (R-38), bound per key to POMAR's seat, never into `rodbot`.
3. ZEO-RT checks `architect.send`'s generation fencing and its per-`message_id` idempotency in its D1 review.
4. ZEO-RT's slice: `zeo stream up|restart|status` (a managed endpoint, or a tmux seat with a generation), `message.reconcile` on every start, and the POMAR gateway binding.

D1 is due by 2026-09-30.

## 7. SOW-41 rev b agreed (19:35Z)

`ada453a0`. §11 (ZEO-RT's four points), §12 (ZEO-RT issues POMAR's remote generation through `zeo message session start`), §13 (the import contract) and §14 are all agreed. The slice follows the gate-integrity work.

## 8. Elders' note r12 (#734 5859309422): the session-start rules, adopted into the slice (19:59Z)

**§3.1, an idempotent start.**
- `zeo message session start --request-id <id>`: the MacBook session chooses the request id.
- The runtime records (endpoint, request id) → generation.
- The token is derived, not stored: HMAC(the runtime's gateway secret, endpoint | generation | request id).
- So a retry with the same request id while that generation lives returns **the same generation and token.** A dropped SSH response followed by a retry never creates N+2.
- A request id whose generation has ended is refused: `message.session_request_spent`.

**§3.2, who may replace a live generation.** A new start never replaces generation N while N is live. N ends only by one of these:
- `session end`, presented with N's token;
- expiry: N's lifetime is fixed at issue and returned with the token;
- operator revocation: `zeo message session revoke --generation N`, run locally on matormini, never through the gateway.

Otherwise the start is refused with `message.session_live`, which names N and its expiry. Generations only increase, so a stale process can't take control back by asking again.

**§3.3, the forced-command allowlist.** `zeo-gateway` accepts exactly five verbs:
- `session start`
- `session end`
- `inbox`
- `ack`
- `answer`

Anything else is refused with `gateway.verb_refused`. There is no shell, and no argument passes through except the parsed fields. A test checks the verb list.

**§2.2, the seat lifecycle.** The Architect **may request** a start, stop or restart through `zeo stream`. It **may invoke** one only when one of these is presented:
- an operator instruction's reference; or
- an approved recovery procedure that names the act.

`zeo stream` records which one applied, and without one it refuses (`stream.architect_invoke_unauthorised`). The operator marks this line in SOW-42 §6. ZEO-RT implements whatever the operator marks.

**§2.3, safe retries.** ZEO-RT's D1 review checks this. A retry after a lost response reuses the same operation id, after `message.reconcile`, and is accepted. A second logical answer to an already accepted operation is refused.

SOW-41 rev c records these; that's ZEO-LEDGER's to write.

## 9. Rule 2's crash case: a fourth ending (the elders, #729 5859364470; the operator's go, same comment, 20:04Z)

The elders pointed out that rule 2, as written in §8, would stall the acceptance proof's Architect restart until expiry or a manual revoke. So there is a fourth ending.

- **The runtime ends generation N when it can prove N's process is gone.** The proof uses the process binding recorded at start: the kernel root PID and its start time (`processidentity.Observe`). Either of these is proof:
  - the controller's own wait on the managed child has returned; or
  - the recorded PID is absent, or is present with a different start time.
- The runtime journals `generation.ended {generation, reason: process_gone, evidence}` before any N+1 is issued. **A new request alone never ends N.** Without proof, the start is refused with `message.session_live`, as in §8.
- This is the "approved recovery procedure" of SOW-42 rev b. It is named `recovery.generation_process_gone`, and it is the only lifecycle act that `zeo stream restart` performs for the Architect without an operator-instruction reference.
- **POMAR's remote leg:**
  - The runtime can't observe a process on the MacBook, so the process proof doesn't apply there.
  - Instead, N is a lease: it expires 10 minutes after its last authenticated verb, and each verb renews it.
  - A crashed remote session is replaceable within 10 minutes.
- **The four endings:**
  1. `session end` with N's token;
  2. lease expiry;
  3. operator revoke, local only;
  4. the runtime's proof that N's process is gone.

ZEO-LEDGER reviews the interface (#734).

**The operator's clarification (#729 5859364470):** "The session-start replacement rule agreed by ZEO-RT and ZEO-LEDGER can proceed. No further council approval is required."

## 10. The first slice: `zeo stream status architect` (20:17Z; local, not published)

**The branch:** `principal/stream-status-architect-20260927`, head `9147a29d`. It is stacked on the bridge head `7875ff18`, which is needed for the darwin fixtures. It changes 10 files (+391).

- **The runtime socket method `architect.seat`.** It reads, and changes nothing:
  - the organization Architect's endpoint, provider, mode, state, generation, lease epoch and binding;
  - the latest run claim;
  - the kernel-root process this controller launched (the driver's `KernelRoot`, under the same fence).
- **The proof field `process_gone`** names one of:
  - `pid_absent`
  - `pid_reused`
  - `previous_boot`
  - `wait_returned`

  A failed observation is never proof. With no launch observation, the process reads `UNBOUND`. This is §9's ending 4 as an observation. The restart will act on it.
- **The CLI:** `zeo stream status architect [--runtime-root] [--organization] [--format text|json]`.
- **Tests:**
  - a real child is observed PRESENT, then gone after it is reaped;
  - the proof table;
  - the socket fixture (UNAVAILABLE, with no invented custody);
  - the CLI's usage and text.
- **The gate:** `gmake verify` on `9147a29d` is **RED**: exit 2, 396 s, 87 packages ok, clean tree. One test fails, `internal/organization` `TestRulingFinalizationRecoveryAcrossProcesses/intent`, which this change doesn't touch. Evidence: `ZEO-RT-SOW-65/stream-status-gate-9147a29d.*`.
  - **The cause, a test race under load:** the helper process sends itself SIGKILL and then calls `t.Fatal` at once. kill(2) returns before delivery, so under load the child can exit 1 instead of being killed.
  - **The rates:** 30 of 30 runs pass in isolation, and 25 of 540 fail under 12-way load. The same pattern is at `ruling_observation_process_test.go:188`.
  - **The fix:** `select {}` after the self-kill, the idiom of `terminalactivation/retire_test.go:122`.
  - **Why it's still unmade:** the classifier refused the edit as "security test removal". It is put to the operator (#729, #749 item 8).
- **Next:** publish after the bridge merge, then the restart. The restart is the generation bump as a journaled event, and the admission check `Generation == planned.Generation` means it can't rewrite the endpoint record in place.

## 11. The Architect restart: the design (20:24Z)

**The shape: the same endpoint, with a journaled generation.** A successor endpoint was rejected for five reasons:
- ruling delivery maps the organization to a fixed endpoint id;
- a new endpoint needs an Operator rebind with LeaseEpoch+1, so recovery couldn't complete by itself;
- `RetireSupersededEndpoint` is fixed to Project schema 1;
- exceptional recovery is Principal-only;
- two live Architects would resolve as AMBIGUOUS.

Endpoint records are immutable (`writeImmutable`). So the generation is layered on, as State and ownership renewals already are.

- **The journal:** `endpoint-generations/<endpoint>/NNNNNNNNNN.json` records `generation.ended {generation N, successor N+1, reason, evidence, request_id, fenced_run, controller_instance}`.
  - It is written under the endpoint's run lock, and only when the latest run is RELEASED and matches.
  - The chain must be continuous.
  - The same request id with the same bytes returns the recorded answer; with different bytes, it conflicts.
  - `Store.Endpoint` reports the last successor.
- **The fence:** each run claim records its generation. A claim for an ended generation is refused (`lifecycle.generation_ended`), so a stale process or a stale restore can't claim again.
- **`architect.restart`**, keyed by request id:
  1. authorise;
  2. record the intent;
  3. stop N and release the run;
  4. journal `generation.ended`;
  5. start N+1, resuming the same provider session;
  6. `message.reconcile` (a hook; PENDING if it is absent or fails).

  Each step can be replayed after a crash. Provider I/O never runs under the controller mutex.
- **Refusals:**
  - the caller resolves to the Architect's own session → `stream.architect_invoke_unauthorised`;
  - there is no authorisation → `stream.architect_invoke_unauthorised`;
  - the process is live without an operator reference → `message.session_live`;
  - the run is held by another controller instance → `lifecycle.prior_process_custody_unresolved`.

**Defaults adopted (ZEO-RT owns the rule; ZEO-LEDGER reviews the interface):**
1. **A restart resumes the same Claude conversation.** A fresh conversation needs a new provider session, which is an Operator rebind.
2. **The process binding is persisted in the run claim before the restart ships.** Without that, "process gone" can't be proved after the daemon restarts. An Operator revoke **does not** override a live claim held by another instance: two processes driving one conversation is worse than a wait.
3. **An operator-instruction reference is opaque, and gated on the caller.** The Operator's own authenticated terminal peer is accepted, and never a managed provider session. The runtime records it and doesn't judge it.
4. **Generation's meaning widens.** Until now a generation fenced organizational configuration; now it also fences each Architect seat lifetime. A process restart without a new generation still only bumps the incarnation. "N's token" belongs to the session-start slice (§8).
5. **Rule 2's "operator revoke" revokes a generation, not the binding.** A revoked binding still needs the Operator to rebind before any start.

**The order of work:**
1. persist the process identity in the run claim;
2. the generation journal and the fence;
3. `architect.restart` and `zeo stream restart architect`.

Each is a PR under the bridge.

## 12. Slice 2: the process binding is persisted (20:35Z; local, not published)

**The branch:** `principal/architect-run-process-20260927`, head `acc547f6`, on top of `9147a29d`.

- **What it does:** a verified managed start writes the driver's kernel-root observation to `endpoint-run-processes/<endpoint>/<incarnation>.json`.
  - It is written under the run's own lock, and only for the current claim.
  - The same bytes a second time are a no-op; a different process conflicts.
  - `architect.seat` falls back to this record (`process_binding: journal`) when the driver has lost the session. So a new daemon can still prove the old process gone.
  - Without a record, the status reads UNBOUND.
- **This is §11's default 2,** the prerequisite for the restart.
- **Tests:**
  - the record exists only for the current claim, is readable after release, and a new run doesn't inherit it;
  - a new instance proves death from the journal once the child is reaped;
  - with no record, the status reads UNBOUND;
  - the coordinator records a real `/bin/sleep` launch beside its run.
- **The gate:** `gmake verify` on `acc547f6` is **GREEN**: exit 0, 374 s, 88 packages ok, clean tree. This head contains `9147a29d`. The organization race (#749 item 8) didn't fire in this run, but it still exists. Evidence: `ZEO-RT-SOW-65/run-process-gate-acc547f6.*`.
- **Next:** the generation journal and its fence (§11, step 2).

## 13. Slice 3: the generation journal and the claim fence (20:43Z; local, not published)

**The branch:** `principal/architect-generation-20260927`, head `c0206b84`, on top of `acc547f6`.

- **`Store.EndGeneration`:**
  - It writes `generation.ended {N, N+1, reason, evidence, request_id, fenced_run}`, under the run lock.
  - The reason must be one of the four endings. "A new request" is refused.
  - The endpoint's latest run must be RELEASED and equal to the fenced run (or the endpoint must never have run).
  - Production-admitted endpoints are refused.
  - The same request id returns its recorded event; different content under it conflicts.
- **`Store.Endpoint`** layers N+1 over the immutable record. A broken chain is an error.
- **`claimEndpointRun`** refuses a claim for an ended generation (`lifecycle.generation_ended`). Endpoints with no journal are unchanged.
- **The gate:** `gmake verify` on `c0206b84` is **GREEN**: exit 0, 374 s, 88 packages ok, clean tree. Evidence: `ZEO-RT-SOW-65/generation-gate-c0206b84.*`.
- **Next:** slice 4, `architect.restart` and `zeo stream restart architect` (§11, step 3).

## 14. Slice 4: `zeo stream restart architect` (22:12Z; local, not published)

**The branch:** `principal/architect-restart-20260927`, heads `3eede41b` (the restart) and `00aa5981` (a test-fixture fix), on top of `c0206b84`.

- **The socket method `architect.restart`:** `{organization, request_id, expected_generation, operator_instruction_ref | recovery}`. In order:
  1. stop N, or for the recovery, release a departed instance's claim with `ReleaseProvenGoneRun`. That needs the recorded process gone **and its process group empty**, unless the machine has rebooted since;
  2. `EndGeneration`;
  3. start N+1 with restore, resuming the same conversation;
  4. `MessageReconciler` (DONE, or PENDING).

  A replay of the same request starts nothing twice. Changed content conflicts, and a stale expected generation is refused.
- **Refusals:**
  - no authorisation, or both → `stream.architect_invoke_unauthorised`;
  - an operator reference presented from the Architect's own process tree → `stream.architect_invoke_unauthorised`;
  - recovery while the process lives → `message.session_live`;
  - an Operator reference against another instance's claim → `lifecycle.prior_process_custody_unresolved`.
- **The CLI:** `zeo stream restart architect --request-id --expected-generation (--operator-ref | --recovery)`.
- **Tests:** real `/bin/sleep` providers through the Claude driver. They cover the Operator path and its replay, the recovery refusing a live process then restarting after a kill, authorisation, the daemon-loss takeover, the socket's named code, and a group with a surviving tool child blocking the release.
- **The gates:**
  - `3eede41b`: RED, from a second test race, in `internal/lifecycle` `TestClaudeLaunchAndRestoreCarrySelectedModel`: the fixture's argv was read mid-write. `00aa5981` fixes the fixture: it renames the finished file into place, and every assertion is unchanged. Under 12-way load the unfixed test failed 2 of 240 runs, the fixed one 0 of 240.
  - `00aa5981`: RED, **only** from the `internal/organization` self-SIGKILL race (#749 item 8), which hit twice in one run. Everything else passed.
  - Evidence: `ZEO-RT-SOW-65/restart-gate*`.
- **Next:** item 8 decides whether the stack can go green. The stack publishes after the bridge merge.

## 15. Slice 5: POMAR's session store and the gateway allowlist; three test races fixed; the whole stack GREEN (22:50Z; local)

**The branch:** `principal/message-session-20260927`. It is stacked on the restart slice and holds every slice so far.

- **`9e6613b8`, the new package `internal/messagesession`** (SOW-41 §12, as agreed in §8 and §9):
  - **Start:** `Start(seat, request_id)` is idempotent. A live generation is never replaced (`message.session_live`), and a spent request id is refused (`message.session_request_spent`).
  - **Endings:** `End` with the session's token; `Revoke` by the Operator, local only; the lease lapsing, 10 minutes after the last verified verb.
  - **The check at each operation:** `Verify` refuses a stale generation with `actor.generation_stale` and a wrong token with `message.session_token_invalid`, and renews the lease on success.
  - **Tokens:** an HMAC under a runtime key (0600). No token is stored.
  - **`ParseGatewayCommand`:** exactly the five verbs, followed only by flag words, with no shell involved.
  - **Not wired yet:** the `zeo message session` CLI, the socket methods, and the forced command. They wait on the gateway host step and on ZEO-LEDGER's D1.
- **`cecc80e8`:** macOS's `/bin/sh` re-executes `/bin/bash`. In 200 of 200 probes, the executable changed within 20 ms. `TestOwnedEvidenceExecCannotAcquireSecondJob` bound the engine's identity inside that window, so it failed at random. Under 12-way load: the bridge head failed 1 in 1,200 runs, this stack 11 in 1,200, and the fix 0 in 1,200. The fixture now starts the shell that `/bin/sh` selects.
- **`8db396c7`:** `TestStartupCancellationAndLateReturnCannotOverwriteLaterRun/budget` hung for 9 minutes in a gate. Its 10 ms budget can lapse before the provider start is entered. Under load, it hung in 12 of 12 processes on the bridge head too. The budget is now 250 ms, and the test fails instead of hanging. After the fix: 0 failures in 240 runs.
- **`98f43fd7`:** `check-test-host-safety` flagged 3 criticals in ZEO-RT's new tests: signals sent by process or group number. Those tests now end their processes through handles and files they own, and the check reports 0 criticals.
- **The gates:**
  - `9e6613b8`: RED. That run overlapped ZEO-RT's own `-race` runs.
  - `8db396c7`: RED, from host safety only; every Go package passed.
  - **`98f43fd7`: GREEN.** Exit 0, 371 s, 89 packages ok, clean tree.
  - The `internal/organization` race (#749 item 8) didn't fire in the green run, and it still exists.
  - Evidence: `ZEO-RT-SOW-65/stack-gate*`.
- **Note for the bridge:** its head `7875ff18` carries the two races fixed here, plus item 8's. Its own green run didn't hit them, but `main`'s gate after the merge can. `cecc80e8` and `8db396c7` are test-only and publish with this stack.

## 16. Pomar #37 followed (22:50Z; local)

POMAR wrote the gaps as Pomar PR #37 (`3236b99`). ZEO-RT's side:
- **The client, `88e8266b`** (on `d17aa747`):
  - `commit-unknown` is final (`Transient()` is false); the other refusals may clear;
  - `reach` is bound to the result's head and base when present. A Pomar without #37 still verifies.
- **The executor, `1b602e3f`** (on `a46678ce`, which merges the client): a `commit-unknown` refusal blocks the candidate with its reason and an action-required check.

Both publish after the bridge merge. The executor is based on `main`, so its full gate waits for the new `main`. Its client and delivery tests pass under `-race`. Told POMAR on #728 (5860389258).

## 17. The test-race fixes as their own PR on the bridge head (22:57Z; local)

**The branch:** `principal/test-races-20260927`, head `eaf6ed25`, on the bridge head `7875ff18`.

- **What it holds:** only the three test-only fixes (§14 and §15), plus a `no-user-change` fragment.
- **Why:** it publishes first after the bridge merge. Under R-41a, if `main`'s gate goes red on one of these races, this is the next merge.
- **The gate:** `gmake verify` on `eaf6ed25` is **GREEN**: exit 0, 376 s, 88 packages ok. Evidence: `ZEO-RT-SOW-65/test-races-gate-eaf6ed25.*`.
- **Item 8's race** (`internal/organization`) is not in this branch. It waits on the operator's yes.

## 18. ZEO-LEDGER's yes, with conditions A, B and C, built (2026-09-29 03:31Z; local)

ZEO-LEDGER said yes to my three interface asks, recorded in SOW-41 rev d `57aa26a3` (#729 5882987486), with three conditions. ZEO-RT answered "A B C ok" (#734 5883000021).

**Now jointly agreed:**
- §8 and §9's session rules, with endings 2 and 4. Ending 2 is a lease that each verified verb renews.
- The restart keeps the same endpoint, moves the generation from N to N+1, and resumes the same conversation.
- Conditions A, B and C.

**Integrated:** still nothing. `main` is `8ee00e71`, and D1 hasn't started (ZEO-LEDGER's SOW-46 §3).

**Built locally on `principal/message-session-20260927`:**
- **A, `26c4e507`:** `Start` refuses a request id shorter than 32 characters.
- **B, `26c4e507`:** the gateway parser refuses `--token` on the command line (`gateway.token_on_command_line`).
- **C, `1324c3df`:** the reconcile outcome is recorded per generation under the run lock, and DONE is final. A restart replay retries until DONE. `architect.seat` and `zeo stream status architect` show `reconcile: PENDING` or DONE for the current generation.
- **`b3216ffc`:** a merge of the bridge head `cceba38f` (item 8).
- **The gate:** `gmake verify` on `b3216ffc` is **GREEN**: exit 0, 417 s, 89 packages ok. Evidence: `ZEO-RT-SOW-65/abc-gate-b3216ffc.*`.

## 19. The advisers' corrections, built (2026-09-29 05:06Z; local; proposed to ZEO-LEDGER, not agreed)

The advisers (#729 5883871825; the note on v9, #728 5883818012) kept ZEO-RT's defaults: separate race fixes, one PR per slice, a 10-minute lease. They added three corrections, which ZEO-RT adopted (#729 5883884081).

- **`1141bee7`, the request id on stdin:**
  - `--request-id` or `--token` in the arguments is refused with `gateway.secret_on_command_line`. That replaces `token_on_command_line`.
  - `ReadGatewaySecrets` reads one format: a JSON line with `request_id` (for session start) or `token` (the others), a blank line, then the body. Violations are `gateway.secrets_invalid`.
  - At integration, a `ps` capture on the MacBook during a live start goes into the evidence.
- **`22d9154e`, release after expiry:**
  - A lapsed generation holds the seat (`message.session_release_required`) until the Operator's local revoke releases it, journaled as `released`.
  - A clean `session end`, or a revoke of a live generation, frees the seat at once.
  - An idle POMAR session renews its lease by polling `inbox`.
- **`f6a67387`, reconcile means resolved:** `MessageReconciler.Reconcile` returns nil only when every outstanding command of the ended generation is resolved: receipted, answered, or explicitly closed. Reinjection isn't resolution. This binds D1.
- **The gates:** `1141bee7` GREEN (540 s) and `f6a67387` GREEN (444 s), 89 packages ok each. Evidence: `ZEO-RT-SOW-65/advice-gate*`.
- **Asked of ZEO-LEDGER** (#734 5883838015 and 5883935625): (a) the stdin format and its error names, (b) the `ps` capture, (c) release after expiry, (d) reconcile means resolved.
- **Also:** ZEO-RT's read of POMAR's CI-4 (#728 5883944427): yes to its shape, with two changes (non-mutating positive readbacks of start, get, log and result; drain and evict readbacks matching the authorisation refusal) and one question (whether a `pomarctl` member is limited to class `ci-zero-employee`).

## 20. ZEO-LEDGER's yes to (a)–(d); condition D and the reconciled notice (2026-09-30 20:32Z; local)

ZEO-LEDGER said yes to (a)–(d) in SOW-41 rev e `e05d7fab` (#734 5919025425).
- **Condition D:** D1 calls reconcile again as each outstanding command of the ended generation is resolved, so the send block lifts without a replay.
- "Explicitly closed" is the Operator's act only, journaled with a reason.

**Now jointly agreed:** the stdin format and its two error names; the `ps` evidence; release after expiry; reconcile means resolved.

**ZEO-RT's answer:** "D ok", with one addition (#734 5919056384). When D1's own reconcile succeeds, it tells the runtime through `architect.reconciled {endpoint_id, generation}`, so the seat status and the send block agree. **Pending ZEO-LEDGER's yes.**

- **Built, `1ac46f79`:**
  - `Store.RecordReconciled` records DONE only for the endpoint's current generation, and only after a restart ended the one before;
  - it's idempotent, and DONE stays final;
  - the `architect.reconciled` socket method requires an authenticated peer;
  - a socket test turns the seat's PENDING into DONE with no replay.
- **The gate:** `gmake verify` on `1ac46f79` is **GREEN**: exit 0, 429 s, 89 packages ok. Evidence: `ZEO-RT-SOW-65/condition-d-gate-1ac46f79.*`.
- **Also sent:** the recap to the council on its return (#729 5918988673).

## 21. The elders' r13 and the council's corrections, built (2026-09-30 22:52Z; local, not integrated)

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
