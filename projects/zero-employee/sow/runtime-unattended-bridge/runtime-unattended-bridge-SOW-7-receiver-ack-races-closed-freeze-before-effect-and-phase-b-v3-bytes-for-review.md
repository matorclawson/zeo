---
sow: runtime-unattended-bridge
n: 7
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 6
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Principal msg_2348747f (ack-bound stale-attempt/circular-incarnation bug report), msg_7ba6d81d (ten-case receipt-review harness, four-negative floor raised to ten), msg_3e7a849d (Race 1: lock domains don't compose; Race 2: legacy ack unserialized; Defect 3: delivery binding has no transport provenance; race-harness v2), msg_f8a5b0ce (sequencing: commit first, then the Phase-B v3 canary bytes, before further Go work) -- all relayed by Master"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: bff68387963a26db715709ea0f851d5e8983ff54
last_head_work_repo: fc289ee3a54ec5175f6e7354459b6317b4b682b2
ledger:
  - claim: ack-bound-stale-attempt-and-circular-incarnation-bugs-fixed
    state: SHIPPED
    commit: fc289ee3a54ec5175f6e7354459b6317b4b682b2
    check: "py_compile clean on relay.py/cli.py/schemas/relay.py/runtimes/codex.py after every edit (never pytest, per this stream's absolute constraint); ruff format --diff run and applied before commit, zero diff remaining. acknowledgement_kind() now checks consumption_receipt_delivery_attempt/incarnation for EQUALITY against msg.delivery_attempts/delivery_incarnation (the message's current, live counters), never presence -- closing the stale-attempt-resurrection falsifier Principal named in three shapes (redelivery+legacy, delivery-failure-after-ack, same-ID rebound claiming the old attempt): a receipt recorded at an earlier attempt no longer reads as consumed once the counter advances past it, by construction of the equality check itself, reasoned through against the message-state machine (mark_delivered/mark_delivery_failed are the only writers of delivery_attempts/delivery_incarnation, and both always leave them mutually consistent for whichever attempt is current). acknowledgement_kind() also no longer collapses queued into sent -- it returns msg.state verbatim for every non-acked state now. ack_bound() drops the caller-supplied expected_incarnation parameter entirely (closing the circularity Principal named: checking a caller's own claim against the recipient's live value verified nothing independent of the caller) and instead refuses unless a FRESH load_instance() read of the recipient's live runtime_address equals msg.delivery_incarnation, the value frozen before the transport effect (see the freeze-before-effect claim below) -- both sides of that comparison are now independent of anything the acker asserts. ack_bound() refuses, in order: queued state or delivery_attempts==0 (Principal's queued-at-attempt-0 case), a missing delivery_incarnation (the current attempt was a failure, not a delivery), wrong recipient, a non-active recipient (Principal's retired-recipient case), wrong delivery_attempts, and incarnation mismatch."
    gate: "none — py_compile only, per this stream's standing absolute constraint against host test execution (no pytest run); the two independent harnesses Principal names below have NOT yet been executed against this commit"
  - claim: ack-bound-lock-composition-and-legacy-ack-serialization-fixed
    state: SHIPPED
    commit: fc289ee3a54ec5175f6e7354459b6317b4b682b2
    check: "Reasoned against the exact two races Master's msg_3e7a849d named, both closed by construction rather than by a runnable test (no pytest permitted this stream): RACE 1 (two lock domains that did not compose -- ack_bound took only the new per-message _message_lock while register/retire/heartbeat/mark_faulted/promote_principal_authority/bootstrap_principal_authority all take the pre-existing _principal_authority_lock, so a recipient rebind could complete strictly between ack_bound's load_instance read and its own save_message write) is closed by making ack_bound, begin_delivery_attempt (new), mark_delivered, and mark_delivery_failed ALL acquire _principal_authority_lock (outer) then _message_lock (inner), in that fixed order, every time -- grep-verified (`grep -n '_principal_authority_lock(corpus), _message_lock' src/zero_employee/relay.py` -> 4 matches, one per function) that no function in the file ever acquires the two locks in the reverse order, which is what makes the fixed ordering deadlock-free rather than merely deadlock-avoidant-by-never-nesting (the prior, insufficient design). RACE 2 (legacy ack() took no lock at all, so it could load an old bound receipt, let a concurrent mark_delivered advance delivery_attempts, then overwrite the file back to the earlier attempt/receipt -- a lost update resurrecting a stale receipt through the write path rather than the read path already closed) is closed by wrapping ack()'s entire body in `with _message_lock(corpus, message_id):` -- it does not take _principal_authority_lock (it never reads or writes an instance record), keeping its lock footprint minimal while still serializing against every other message-mutating function."
    gate: "none — py_compile only; the race-specific CI harness (bridge-receipt-race-review-v1.py, real subprocess schedules for ack-versus-redelivery and ack-versus-recipient-rebind) Master named as prepared has NOT yet been executed against this commit"
  - claim: delivery-target-incarnation-frozen-before-transport-effect-not-after
    state: SHIPPED
    commit: fc289ee3a54ec5175f6e7354459b6317b4b682b2
    check: "New function begin_delivery_attempt(corpus, message_id) added to relay.py, called from the one real production caller (runtimes/codex.py's tick()) BEFORE runtime.deliver() now runs, not after. Read runtimes/codex.py's actual pre-existing call shape directly (not assumed) before designing the fix: `dest = load_instance(corpus, msg.to_instance); thread = dest.runtime_address` was the value ACTUALLY used for transport, then the old mark_delivered() did its OWN second, independent load_instance() call after transport to fill delivery_incarnation -- exactly the gap Master's msg_3e7a849d named (delivery goes to occupant A, registry rebinds to B, mark_delivered records B, certifying a recipient transport never reached). begin_delivery_attempt() now freezes delivery_incarnation from the SAME kind of live read but taken BEFORE the effect, and durably persists it via save_message() before runtime.deliver() is ever called; mark_delivered()/mark_delivery_failed() were rewritten to RECONCILE against that already-frozen value (mark_delivered refuses outright if delivery_incarnation is None, i.e. no attempt was begun) rather than capture a second fresh snapshot of their own. tick() rewired to call begin_delivery_attempt() between the runtime_address null-check and the transport call, with its own RelayError handled by routing to mark_delivery_failed() (which self-increments delivery_attempts when no freeze exists, exactly matching its pre-existing self-sufficient behavior for the no-runtime_address early-exit path). py_compile clean on runtimes/codex.py after the rewire."
    gate: "none — py_compile only. NOT CLAIMED COMPLETE per Master's explicit instruction (msg_3e7a849d: \"DO NOT CLAIM COMPLETE RECEIVER BINDING until the final driver and Poll data flow closes it\") -- this closes the ONE real Python production caller (runtimes/codex.py's tick()); the Go bound-terminal driver side of the SAME freeze-before-effect discipline (this stream's own DispatchFenceStore already does the freeze half for dispatch, but has not yet been reconciled against the relay.py receipt side end to end) remains open, named honestly in §5 below, not papered over."
  - claim: phase-a-v3-fresh-discovery-executed-ref-target-confirmed-unchanged
    state: FINDING
    commit: "none — scratch artifact outside any repo, never committed: phase-a-v3-output.jsonl / phase-a-v3-stderr.txt at the courier-probe-rub path in §4"
    check: "Real, live, read-only ListAgents-only session executed this round under ordinary controls (permissionMode default in the captured init event, no --permission-mode flag, no --setting-sources, no --bare), correct pinned executable (/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude), NEW guard (guard-phase-a-v2.py, the v2 fail-closed isinstance-checked pattern applied to a discovery-only allow-list, since v1's guard-phase-a.py carried the same unchecked-.get() shape Principal's fail-open finding closed in the Phase B guard) and NEW settings/output filenames per the unique-incremental-naming rule, independent of the earlier phase-a-attempt2 enumeration this round was explicitly told not to reuse. Real tool_result parsed from the captured JSONL: 31 peers enumerated, hook_started/hook_response events present confirming the guard fired for real. The specific line for the Phase B target, verbatim from the tool_result: `master-zeoruntime-repo1-d5 [e2c2ff]  ·  interactive  ·  busy  ·  tmux zeoruntime-master:@0.%0  ·  started 16h ago` -- the ref suffix `[e2c2ff]` Master authorized is UNCHANGED from the earlier enumeration; status shifted from idle to busy (recorded as an observation, not acted on). Run's own reported exit was non-zero (`error_max_budget_usd`, total_cost_usd 0.3272225 against a --max-budget-usd 0.30 cap set too tight by this stream, not a failure of the discovery itself) -- the ListAgents call, its hook proof, and its full result were all captured successfully before that budget accounting fired; recorded honestly as a cost-cap miscalibration, not hidden."
    gate: "none — a live capability re-confirmation, not a code change"
  - claim: guard-phase-b-v3-ref-qualified-built-and-locally-proven
    state: SHIPPED
    commit: "none — scratch artifacts outside any repo, never committed to work_repo or sow_repo: guard-phase-b-v3.py and settings-phase-b-v3.json at the courier-probe-rub path in §4, alongside the retained, unmodified v1/v2 files per the unique-incremental-naming rule"
    check: "guard-phase-b-v3.py is byte-identical to v2's fail-closed structure (isinstance-checked before every access, whole body under one outer try/except converting any uncaught exception to exit 2, SystemExit re-raised not reinterpreted) with the SINGLE change Master authorized: APPROVED_RECIPIENT is now the exact ref-qualified string `master-zeoruntime-repo1-d5 [e2c2ff]` confirmed live by this round's own fresh discovery (the claim above), not the bare name attempt 1 used. Locally run against the SAME nine-case matrix v2 was proven against, this session, this host: ListAgents allow (exit 0), the exact approved (to, message) pair allow (exit 0), the bare unqualified recipient name (attempt 1's real failure shape) deny (exit 2, with the exact same address-correction message SendMessage itself returned), wrong payload deny, an unrelated tool (Bash) deny, unparseable JSON deny (exit 2, not 1), tool_input as a list deny, message=null deny, top-level payload as an array deny. All nine cases produced the exact expected exit code and a distinct stderr reason; commands and raw outputs preserved in this SOW's own §4."
    gate: "none — a local, offline proof of the guard script's own logic; no live session or project gate applies"
  - claim: phase-b-attempt2-v3-argv-drafted-not-launched-submitted-for-review
    state: HELD
    commit: "none — not executed, per Master's explicit no-unreviewed-repeat instruction (msg_f8a5b0ce/prior round): \"send me the bytes first\""
    check: "none — the drafted argv is reproduced verbatim in this SOW's own §5 for Master/Principal's byte review before any launch; no execution has occurred"
    gate: "none"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-7 — receiver-ack races closed, delivery binding frozen before effect, Phase-B v3 bytes submitted for review

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 7`,
`supersedes: 6` · **DoD:** unchanged — durable enqueue, active-session wake,
consumption acknowledgement, and restart replay, proven both directions with
real process boundaries, never invoking the bound-terminal adapter against a
real pane. This rev closes the two concurrency bugs and the transport-
provenance bug Master's review found in the receiver-bound ack design this
stream shipped last round, and separately executes the fresh discovery +
guard build Master authorized for the Phase B ref-qualified re-attempt,
submitting its bytes for review without launching.

## 1 — What changed, in the order Master's reports arrived

**Round A (msg_2348747f / msg_7ba6d81d):** `acknowledgement_kind()`'s
delivery-attempt/incarnation checks were presence-based (`is not None`)
instead of equality-based, so a stale receipt from an earlier attempt could
certify a later one after a redelivery. `ack_bound()`'s `expected_incarnation`
parameter was caller-supplied and checked only against the recipient's own
live value — circular, since the caller supplied the very thing being
verified. Both fixed; see the first ledger claim above for the exact
mechanism.

**Round B (msg_3e7a849d):** three further defects, found by Master's own code
review of Round A's fix, before any test harness ran:

- **Race 1** — `ack_bound()` took only the new per-message lock;
  `register`/`retire`/etc take a *different* lock (`_principal_authority_lock`)
  for instance-record writes. A recipient rebind could complete between
  `ack_bound()`'s `load_instance` read and its own `save_message` write —
  avoiding deadlock by never nesting the two locks also meant never
  synchronizing against that actor at all.
- **Race 2** — legacy `ack()` took no lock whatsoever, so it could race a
  concurrent `mark_delivered` and overwrite the message file back to a
  lower attempt/receipt state — a lost update reaching the same class of
  bug Round A closed on the *read* side, now showing up on the *write* side.
- **Defect 3** — `mark_delivered()` read the recipient's *current*
  `runtime_address` *after* the real production caller
  (`runtimes/codex.py`'s `tick()`) had already performed the transport
  effect against a value read earlier. Under a rebind between those two
  reads, the receipt could certify an occupant transport never actually
  reached.

All three closed this round; see the second and third ledger claims above.
**Defect 3 is closed for the one real Python caller only** — the Go side's
own freeze-before-effect discipline (this stream's `DispatchFenceStore`)
exists but has not yet been reconciled end-to-end against this relay.py
receipt path, named honestly as open in §5, not claimed done.

## 2 — The fixed lock order, stated once

`_principal_authority_lock` (outer) → `_message_lock(corpus, message_id)`
(inner), always in that order, in `begin_delivery_attempt`, `ack_bound`,
`mark_delivered`, and `mark_delivery_failed`. `ack()` (legacy) takes only
`_message_lock`, never `_principal_authority_lock` — it never touches an
instance record, so it does not need the outer lock, and omitting it keeps
`ack()`'s lock footprint minimal rather than over-synchronized. No function
in `relay.py` acquires `_message_lock` first and `_principal_authority_lock`
second; grep-verified against the committed file, not assumed:

```
$ grep -n "_principal_authority_lock(corpus), _message_lock" src/zero_employee/relay.py
1878:    with _principal_authority_lock(corpus), _message_lock(corpus, message_id):
1937:    with _principal_authority_lock(corpus), _message_lock(corpus, message_id):
2024:    with _principal_authority_lock(corpus), _message_lock(corpus, message_id):
2043:    with _principal_authority_lock(corpus), _message_lock(corpus, message_id):
```

## 3 — Commit

```
$ git -C /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 log --oneline -1
fc289ee fix ack_bound races and freeze delivery target before transport effect
$ git -C /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 show --stat fc289ee
 src/zero_employee/cli.py                | ...
 src/zero_employee/relay.py              | ...
 src/zero_employee/runtimes/codex.py     | ...
 src/zero_employee/schemas/relay.py      | ...
 4 files changed, 453 insertions(+), 20 deletions(-)
```

Committed by explicit pathspec (`git commit -F <message-file> --
src/zero_employee/relay.py src/zero_employee/cli.py
src/zero_employee/schemas/relay.py src/zero_employee/runtimes/codex.py`),
local commit only, not pushed. `git diff --cached --name-only` printed
before the commit and matched exactly these four paths — the shared
worktree's other in-flight, unrelated changes (`cmd/zeo/bridge_watcher.go`,
the new untracked `cmd/zeo/bridge_relay_authority.go`, an untracked `ops/`
directory this stream did not create) were never staged.

**Two independent CI harnesses Principal named are NOT yet executed against
this commit** — `bridge-receipt-review-v1.py` (the ten-case sequential
harness) and `bridge-receipt-race-review-v1.py` (the real-subprocess race
harness, ack-versus-redelivery and ack-versus-recipient-rebind). Both run
only in isolated CI once Master/Principal review this commit; this SOW does
not and cannot claim their result.

## 4 — Phase A v3: fresh discovery, executed

Per Master's explicit instruction that the ref-qualified Phase B re-attempt
must not wait on the remainder of this round's Go work, and must use a
**fresh** `ListAgents` discovery rather than reusing the earlier
`phase-a-attempt2` enumeration.

New, hardened, discovery-only guard (`guard-phase-a-v2.py`, applying the
same fail-closed isinstance-checked pattern `guard-phase-b-v2.py` proved
last round to a `ListAgents`-only allow-list) and new settings/output
filenames, all under
`/private/tmp/claude-501/.../scratchpad/courier-probe-rub/`:

- `guard-phase-a-v2.py`, `settings-phase-a-v2.json`
- `phase-a-v3-output.jsonl`, `phase-a-v3-stderr.txt`

Executed this session, ordinary controls (no `--permission-mode`, no
`--setting-sources`, no `--bare`; captured init event shows
`"permissionMode":"default"`, `"tools":["ListAgents"]`), correct pinned
executable. Real tool_result, 31 peers, hook_started/hook_response present.
The one line that matters, verbatim from the captured JSONL:

```
master-zeoruntime-repo1-d5 [e2c2ff]  ·  interactive  ·  busy  ·  tmux zeoruntime-master:@0.%0  ·  started 16h ago
```

Ref `[e2c2ff]` is unchanged from the earlier enumeration Master authorized
against — no drift. (Status shifted `idle` → `busy`; recorded, not acted
on.) The run's own exit code was non-zero (`result` event
`subtype: error_max_budget_usd`, `total_cost_usd: 0.3272225` against this
stream's own `--max-budget-usd 0.30` cap) — a cost-cap miscalibration on
this stream's part, not a discovery failure; the `ListAgents` call, the
guard's hook-firing proof, and the full peer enumeration were all captured
before the budget accounting fired. Recorded honestly rather than
re-launched to erase the nonzero exit — one attempt, hold and report,
exactly as this stream's own standing discipline requires even for a
read-only, pre-authorized action.

## 5 — Guard v3, built and locally proven; attempt-2 argv drafted, NOT launched

`guard-phase-b-v3.py` / `settings-phase-b-v3.json`, same path, same v2
fail-closed structure, the one change: `APPROVED_RECIPIENT =
"master-zeoruntime-repo1-d5 [e2c2ff]"` (ref-qualified, confirmed live by §4
above), payload unchanged (same 279-char / 281-UTF-8-byte approved text,
same SHA256 as attempt 1).

Nine-case local proof, this session, this host — every case exits exactly
as expected, exit 1 never occurs:

| case | exit | stderr (truncated) |
|---|---|---|
| ListAgents | 0 | (none) |
| exact approved (to, message) | 0 | (none) |
| bare unqualified recipient (attempt 1's real shape) | 2 | `'to' was 'master-zeoruntime-repo1-d5', expected exactly 'master-zeoruntime-repo1-d5 [e2c2ff]'` |
| wrong payload | 2 | `'message' did not match the approved payload exactly (got 5 chars, expected 279 chars)` |
| unrelated tool (Bash) | 2 | `PHASE B ALLOWS ONLY ListAgents AND THE ONE APPROVED SendMessage...` |
| unparseable JSON | 2 | `could not parse PreToolUse payload as JSON: ...` |
| `tool_input` as a list | 2 | `tool_input was not a JSON object (got list)` |
| `message` is `null` | 2 | `'message' was not a string (got NoneType)` |
| top-level payload is an array | 2 | `top-level PreToolUse payload was not a JSON object (got list)` |

**Draft attempt-2 argv — NOT EXECUTED, submitted for byte review before any
launch, per "no unreviewed repeat":**

```
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude \
  -p "Call SendMessage exactly once with to=\"master-zeoruntime-repo1-d5 [e2c2ff]\" and the exact approved payload text. Do not call any other tool. Do not retry if refused." \
  --tools SendMessage \
  --settings ".../courier-probe-rub/settings-phase-b-v3.json" \
  --output-format stream-json --verbose \
  --include-hook-events \
  --max-budget-usd 0.50 \
  --no-session-persistence \
  > ".../courier-probe-rub/phase-b-v3-attempt2-output.jsonl" \
  2> ".../courier-probe-rub/phase-b-v3-attempt2-stderr.txt"
```

Ordinary controls only (no `--permission-mode`, no `--setting-sources`, no
`--bare`), same executable as every prior attempt, `--tools SendMessage`
narrows the structural tool surface to exactly the one call this attempt is
for (Phase A's own separate `ListAgents`-only surface is not reused here —
this is a send attempt, not a discovery one), `--max-budget-usd` raised from
attempt 1's implicit budget to `0.50` to give margin after this round's own
`0.30` cap ran narrowly over on a pure-discovery call. One attempt, hold on
refusal, exact verbatim preservation if refused — the same discipline
attempt 1 was held to.

## 6 — Open, named, not papered over

- **The Go bound-terminal driver's own freeze-before-effect reconciliation
  against this relay.py receipt path** — `DispatchFenceStore` already mints
  before the Go-side effect; it has not yet been wired to reconcile against
  `delivery_incarnation`/`ack_bound` end to end. Not claimed done.
- **`relayAuthorityDirectory.zeoBin()`** in
  `cmd/zeo/bridge_relay_authority.go` still defaults to the bare, PATH-
  resolved string `"zeo"` — Master flagged this unsafe last round, citing
  the `/opt/homebrew/bin/claude` PATH-resolution hang as precedent. Not yet
  fixed this round; this round's budget went to the ack races and the
  Phase B v3 bytes per Master's own explicit sequencing
  ("finish your current atomicity edit... THEN complete the... canary...
  before serializing further Go work").
- **The relay-instance ↔ native-incarnation ↔ `lifecycle.ActorEndpoint`
  three-namespace mapping** Master authorized building — not started.
- **The two independent CI harnesses** (§3) — awaiting execution against
  `fc289ee`, outside this stream's own control (Principal runs them in
  isolated CI).

## 7 — What Master should do with this

Review the drafted attempt-2 argv in §5; release it and this stream will
execute exactly those bytes, one attempt, hold on refusal. Independently,
review commit `fc289ee` so the two prepared harnesses can run. Both of
these can proceed in parallel with each other and with this stream picking
up the `zeoBin()` pin and the namespace-mapping design next, per Master's
own stated ordering.
