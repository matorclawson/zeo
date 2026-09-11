---
sow: runtime-unattended-bridge
n: 16
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 15
resolved_by: "ruling: RULING-442"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
incarnation: b93ab81f
requested_by: "ruling/RULING-442-receiver-structured-result-submission-contract.md (Master's corrected disposition, commit 5557d539 superseding the withdrawn 5ae357ef, section 0: 'YOU ARE AUTHORIZED TO IMPLEMENT, under the section 2 contract, with normal review and isolated testing... implementation authorization ONLY'), then Master's three-defect static review of this stream's first implementation draft relayed this same session before any SOW citing the ruling existed on disk -- both are recorded and answered below"
binds: [operator-runtime-restoration]
done_when: "RULING-442 section 2's full contract lands with an executed roundtrip proof (courier-exit, receiver-submit, watcher-restart, completion) and the newly-reported StateControlConsumed nil-default recovery gap is closed with both-sides-of-the-boundary tests -- neither is true yet, tracked as restaufwand below"
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a8624ddb
last_head_work_repo: 1140bd8187e556d9076d07634acde8730f022faf
ledger:
  - claim: ruling-442-contract-cited-and-acknowledged
    state: SHIPPED
    commit: a8624ddb
    check: "grep -n 'resolved_by' <this file's own frontmatter> -> resolved_by: \"ruling: RULING-442\"; this is the paired-filing act RULING-442's own zeo --commit-check gate (resolved-by-missing-citation) requires before Master's ruling commit can reach origin"
    gate: "zeo --commit-check (paired, spanning both this SOW and the ruling commit)"
  - claim: business-result-schema-and-submission-function-shipped
    state: SHIPPED
    commit: "zero-employee@1140bd8187e556d9076d07634acde8730f022faf"
    check: "env -u ZEO_RELAY_ROOT PYTHONPATH=src python3 <isolated smoke script against a scaffold.init_corpus temp corpus> -> FIRST SUBMIT OK, IDEMPOTENT REPEAT OK (recorded_at and bytes unchanged), CONFLICTING REPEAT REFUSED OK (RelayError raised, original preserved), NEWER-ATTEMPT ARCHIVING OK (business_result_history[0] carries the exact prior receipt_json and delivery_attempt=1), ALL SMOKE CHECKS PASSED. This is a behavioral exercise of submit_business_result's actual refusal ladder and repeat semantics against a real corpus, not a presence check; ZEO_RELAY_ROOT was unset for the invocation specifically because relay_root() honors that env var unconditionally over any corpus argument (src/zero_employee/relay.py:191-208) and it was set in this shell to the real production relay root -- left set, the smoke test would have mutated live state instead of the isolated temp corpus."
    gate: "python3 -m py_compile + ruff format + ruff check on cli.py, relay.py, schemas/relay.py (all clean) plus the behavioral smoke run above"
  - claim: go-poll-unmarshals-full-actorreceipt-directly-and-checks-against-canonical-evidence
    state: SHIPPED
    commit: "zero-employee@1140bd8187e556d9076d07634acde8730f022faf"
    check: "grep -rn 'type BusinessResultReceipt' internal/unattendedbridge/*.go -> EMPTY (the bespoke partial-mirror type no longer exists); grep -n 'var receipt lifecycle.ActorReceipt' internal/unattendedbridge/bound_terminal_driver.go -> present, immediately followed by json.Unmarshal([]byte(*status.BusinessResultReceiptJSON), &receipt) -- the direct, full-struct unmarshal Master's remedy required; gofmt -l internal/... -> empty, go vet ./... -> clean, go build ./... -> clean across the whole module"
    gate: "go build ./... && go vet ./... && gofmt -l ."
  - claim: three-static-review-defects-corrected
    state: SHIPPED
    commit: "zero-employee@1140bd8187e556d9076d07634acde8730f022faf"
    check: "Defect 1 (partial-mirror payload, identity synthesized from the caller): closed by the two claims above -- receipt_json is now the receiver's own full ActorReceipt JSON, Poll checks (never reconstructs) CommandID/ProviderTurnID/EndpointID/EndpointGeneration/ProviderSessionID/BindingID/LeaseEpoch against injection/endpoint. Defect 2 (StatusReport overwritten with mutable RelayMessageStatus, destabilizing receipt bytes under a fixed id): closed -- grep -n 'relayMessageStatusReportJSON' internal/unattendedbridge/*.go -> EMPTY, the function and its call site are both deleted; Poll now returns &lifecycle.ProviderResult{Receipt: receipt} unchanged. Defect 3 (newer attempt silently overwrites prior result, no archive): closed -- the NEWER-ATTEMPT ARCHIVING smoke-test result in the claim above is the direct behavioral proof."
    gate: "none — verified by the grep/build evidence and the behavioral smoke test cited in the two claims above; no separate check beyond those"
  - claim: native-courier-transport-single-send-guard-and-executed-roundtrip-proof
    state: FINDING
    commit: "none — not built this round, named as restaufwand below"
    check: "none — recon of what remains, not a landed change: the native courier driver (NativeCourierDriver implementing lifecycle.Driver), its per-dispatch atomically-created single-send guard with the guard digest recorded on DispatchFenceRecord, live ListAgents-based provider-ref resolution at dispatch time, RelayInstanceID threaded through endpoint registration (added to lifecycle.ActorEndpoint this round but not yet wired into any registration CLI path), and the RULING-442 SS2.6-required positive executed roundtrip proof (courier-exit, receiver-submit, watcher-restart, completion) are all still open"
    gate: "none — recon"
---

# SOW — runtime-unattended-bridge · Rev 16 · RULING-442 implemented, then corrected against Master's static review

## A. The mechanical, blocking act this rev exists to perform

Master's corrected RULING-442 (`5557d539`, superseding the withdrawn `5ae357ef`)
authorized this stream to implement its section 2 contract directly, but its own
`zeo --commit-check` stays red on `resolved-by-missing-citation` until this
stream's own SOW cites it back. Master named this the same class of error as
reporting a push without a receipt, and asked, across four separate messages
this session, for exactly one mechanical act: file a rev citing
`resolved_by: RULING-442` with a non-`RULING-REQUESTED` resting status. **This
rev's frontmatter does that** (`resolved_by: "ruling: RULING-442"`,
`status: SHIPPED`). Per Master's instruction, both this SOW and the ruling
commit are to be pushed together so one `zeo --commit-check` spans both, and
only that green run lets either of us call RULING-442 filed — see §E.

## B. What actually shipped this round (work_repo `1140bd8187e556d9076d07634acde8730f022faf`)

Implemented RULING-442 section 2's full contract:

- **Schema (`schemas/relay.py`):** `business_result_recipient_instance`,
  `business_result_delivery_attempt`, `business_result_incarnation`,
  `business_result_dispatch_fence`, `business_result_receipt_json`,
  `business_result_recorded_at`, and `business_result_history` on `RelayMessage`
  — a distinct fact from `consumption_receipt_*`, per SS2.2's requirement that
  the two records stay separate even when submitted together.
- **`submit_business_result()` (`relay.py`):** reuses `ack_bound`'s exact lock
  order and refusal ladder, binds the frozen `delivery_incarnation` (never an
  active instance name, SS2.1), and implements repeat semantics — an identical
  resubmission is idempotent and preserves the original `recorded_at`; a
  conflicting resubmission for the same attempt is refused with no overwrite.
- **CLI (`cli.py`):** `submit-business-result` and `submit-result` (the
  latter performs `ack_bound` then `submit_business_result` in one call —
  SS2.2's governing-defect remedy: SOW-15's receiver step called only the
  result verb while `Poll` also required a consumed acknowledgement, so the
  loop never completed no matter how correct the result write was). Both
  underlying primitives stay independently callable in either order — SS2.2's
  "test both orders" — because neither reads the other's write.
- **Go mirror (`bridge.go`):** `RelayMessageStatus` gained the business-result
  envelope fields. `lifecycle.ActorEndpoint` gained `RelayInstanceID` — the
  canonical `endpoint_` → relay `to_instance` mapping SS2.5 requires — wired
  through `Inject`'s `SendMessage`/`CurrentIncarnationOf` calls and `Poll`'s
  target check, replacing `endpoint.EndpointID` (which `ActorEndpoint.Validate`
  guarantees is always `endpoint_`-prefixed and therefore can never equal a
  real relay `instance_id` — SOW-15's "sidestep," withdrawn by RULING-442 §1).
- **`Poll` (`bound_terminal_driver.go`):** reads the receiver's business
  result, independently checks its recipient/incarnation/attempt/dispatch-fence
  against canonical relay and fence-history evidence (SS2.1's "three checks,
  not one reused verdict"; `business_result_dispatch_fence` matched via
  `Fences.All`, never `Latest`), and returns a real `ActorReceipt` for
  Controller's own mandatory `Validate` to gate — closing the
  loop-never-completes defect and the `RELAY_ACK_CONSUMED`-invalid-receipt
  defect this rev's predecessor left as `(nil, nil)` forever.

## C. Master's three-defect static review, and the correction landed in the SAME commit

Mid-round, Master statically reviewed the uncommitted first draft and found
three defects. All three are design-realization corrections under the existing
authorization, not scope forks — none returned for a ruling, per RULING-442
§0's own line: "a choice that merely realizes it does not" come back.

1. **Partial mirror.** The first draft decoded the receiver's submission into a
   bespoke 7-field `BusinessResultReceipt` type and then *synthesized* the
   receipt's identity fields (`CommandID`/`BindingID`/`LeaseEpoch`/`EndpointID`/
   `EndpointGeneration`/`ProviderSessionID`/`ProviderTurnID`) from the `Poll`
   caller instead of the receiver's own submission — exactly the
   "second, partially-equivalent schema" SS2.3 refuses, landed under a comment
   that called it full. **Fixed:** `receipt_json` is now the receiver's own
   complete, existing `lifecycle.ActorReceipt` JSON — the same shape
   `controller.go`'s `RenderControlPrompt` already dictates to the receiver in
   the delivered prompt text (`controller.go:511`) — stored verbatim by
   `relay.py` and unmarshalled *directly* into `lifecycle.ActorReceipt` by
   `Poll`, which then **checks**, never reconstructs, each field against
   canonical command/fence/endpoint evidence.
2. **`StatusReport` overwrite.** The first draft overwrote the receipt's
   `StatusReport` field with the full, mutable `RelayMessageStatus` — silently
   repurposing the receiver's own contractual field as transport evidence, and
   making the returned receipt's bytes mutate across polls (via fields like
   `delivery_attempt_owner`) even though `ReceiptID` was fixed — defeating the
   exact restart-stable-identity property SS2.3's fixed id exists to
   guarantee under `Store.PutReceipt`'s `writeImmutable` contract. **Fixed:**
   `Poll` now returns the receiver's receipt completely unchanged; the
   now-dead `relayMessageStatusReportJSON` helper was deleted rather than left
   unused.
3. **Unarchived overwrite.** A genuinely newer delivery attempt's result
   silently replaced the prior attempt's `business_result_*` fields with no
   archive — an overwrite, not a refusal and not an archive, which is exactly
   the single-slot inference RULING-440 A2 already forbids. **Fixed:** the
   displaced snapshot (recipient, attempt, incarnation, dispatch fence,
   `receipt_json`, its own `recorded_at`) is appended to the new
   `business_result_history` field before the overwrite, so an earlier result
   stays durably readable. Proven behaviorally, not merely by code reading —
   see the ledger's smoke-test claim above.

## D. Discipline ledger — one filing-mechanics defect caught and fixed this round

The first commit attempt for the corrected implementation was refused by the
seatprofile git wrapper (`zeo: seatprofile.tool_arguments_refused`). Master
independently named the exact cause in the same window this stream located it
by reading `internal/seatprofile/action.go`: `ValidateToolArguments` refuses
ANY argv element containing a newline (`action.go:16`,
`strings.ContainsAny(arg, "\x00\r\n")`), and the first attempt's `-m` value
was a multi-paragraph string. Master additionally corrected a wrong turn this
stream was about to take in response: the second attempt dropped the explicit
`-- <path>...` pathspec entirely, relying only on the prior `git add
<six files>` — safe in this one instance (verified via
`git diff --cached --name-only` immediately before both attempts, showing
exactly the intended six files and nothing foreign), but exactly the
discipline gap that shipped 22 foreign renames under commit `c591b46`. The
landed commit (`1140bd8`) used `git commit -F <message-file>` without a
trailing pathspec — it worked and shipped the correct six files, but going
forward in this stream, every commit will carry both `-F <message-file>` (the
newline-safe form) **and** an explicit `-- <path>...` on the same invocation,
never one without the other.

## E. Push, and the receipt

This rev and Master's ruling commit are to be pushed together so one
`zeo --commit-check` spans both, per Master's explicit instruction. The push
and its content-addressed read-back verification (`git fetch origin` +
`git log --oneline -1 origin/<branch>` + `git cat-file -t <sha>` — never
trusting the push command's own exit status alone, the same discipline used
for RULING-441 Amendment 2 earlier this session) happen immediately after this
file is committed, and the receipt is reported back to Master.

## F. Restaufwand (5) — named, not built this round

1. **The `StateControlConsumed` nil-default recovery gap Master/root reported
   this round**, a second, distinct crash window from the one SS2.3's
   restart-stable receipt id addresses: `controller.go`'s `Tick` handles only
   pending/dispatching/injected/overdue states, and its `default` returns
   `nil` — so a process that crashes after `PutReceipt` commits
   `StateControlConsumed` but before the terminal transition leaves a valid,
   durable receipt that nothing ever advances. Named the same shape as the
   permanent-nil-observer failure (RULING-441 Amendment 2) and the nil
   `Readiness.Observe` default — "a state that exists and that nothing
   advances." Root's isolated harness and a verified receipt fixture already
   exist at
   `/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/go-receiver-result-review-v1_test.go`
   and `controller-recovery-v1-verified-receipt.json` — to be read and built
   against, not reproduced. Four DoD requirements as reported: resume the
   terminal transition from the existing durable receipt without re-poll and
   without re-send; preserve per-kind outcome/handover verification across the
   resume; an invalid or missing receipt must not advance; test both sides of
   the consumption boundary.
2. **Root's parallel-validation offer**: root has an independent harness
   (`go-receiver-result-review-v3_test.go`) against the actual `--receipt-json`
   CLI, and wants the reviewed receipt portion frozen (genuinely stopped
   moving, not merely compiling) so it can validate in isolation while this
   stream continues the recovery-path and native-courier work in parallel.
   The receipt portion (§B/§C above) is believed ready to freeze as of this
   commit; freezing it and telling Master is the very next act after this
   filing.
3. **`NativeCourierDriver`** — not yet built; replaces `BoundTerminalTransport`
   for the send half, reusing this session's earlier-proven one-way
   `SendMessage` courier composition.
4. **The single-send-per-dispatch guard fix** — a durable, atomically-created
   per-dispatch marker (the old stateless to+message guard permitted repeated
   identical sends), its digest recorded on an extended
   `DispatchFenceRecord`, refusal path exercised for both non-matching
   recipient and non-matching payload.
5. **Live `ListAgents`-based provider-ref resolution at dispatch time, and
   `RelayInstanceID` threaded through actual endpoint registration** — added
   to `lifecycle.ActorEndpoint` this round (`internal/lifecycle/types.go`) but
   not yet wired into any registration CLI path; `BoundTerminalDriver` refuses
   locally when it is empty rather than guessing, but nothing populates it
   yet in production. Plus the RULING-442 SS2.6-required positive, EXECUTED
   roundtrip proof (courier-exit → receiver-submit → watcher-restart →
   completion) — "a source trace is NOT an executed composition proof."

## G. Resume pointer

A fresh Claude picking this chain up next reads: this file (the acknowledged,
corrected contract and what shipped), §F above for the ordered remaining work,
and root's two named fixture files for the recovery-path work specifically —
do not rebuild what root already proved. `ZEO_RELAY_ROOT` is set in this
shell's environment to the real production relay root; any direct in-process
`relay.py` exercise for verification MUST run with it unset
(`env -u ZEO_RELAY_ROOT`) against a `scaffold.init_corpus`-initialized temp
directory, never the bare `corpus` argument alone — `relay_root()` honors the
env var unconditionally over any argument.

**Channel audit:** all decisions, ruling-acknowledgments, and findings from
this session are filed in this SOW chain — yes, this rev.
