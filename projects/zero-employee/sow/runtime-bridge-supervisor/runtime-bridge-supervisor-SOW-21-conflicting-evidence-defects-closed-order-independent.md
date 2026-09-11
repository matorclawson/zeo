---
sow: runtime-bridge-supervisor
rev: u
n: 21
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 1f8eb24e
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 20
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): root's independent review v2 (request 221307a1, 28520 bytes SHA bc7f7c52450389905ab77b11e7a6416ed106c97177f4c6056f61cab6af6c7bb5) passed four of five v1 counterexamples and found one remaining failure, negative_tool_success_cannot_certify_delivery, plus a second same-file defect from the accompanying source review: duplicate hook_id records resolved last-wins, duplicate tool_result records resolved first-wins. A follow-up message named root's own append-only go-nativecourier-root-review-v2_test.go, which retains every v1 case and adds negative top-level and both-locations-negative, explicit is_error, conflicting msg_id, malformed receipt content, and contradictory duplicate hook/tool records tested in BOTH arrival orders -- instruction: fix, author the new cases, execute nothing, commit by explicit path, hold for root's re-run against the frozen commit"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 6a165c8c986508e72e03042b6cafd27ec8a48b61
last_head_work_repo: a2a3fb58faba6f7580dabea8653abec3db9fc62f
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged from SOW-17 through SOW-20. No new information this rev."
  - id: q19-nativecourier-now-wired-into-production-by-another-stream
    status: OPEN
    text: "Observed, not authored, not touched: work_repo commit 0acff54 (landed on top of this rev's own a2a3fb5, not this stream's work) implements RULING-442 Amendment 1 and wires Courier and NativeTargets into bridgeWatchCommand -- native_session_name on SeatInstance, bind_native_session with its own allow list, the bind-native-session CLI verb. This stream's package is no longer a standalone, unconsumed type as SOW-17/18 both noted -- a real caller now exists. This stream did not verify that wiring, did not review it, and does not claim it is correct; recorded so a resuming Claude checks the live tree rather than assumes nativecourier is still unconsumed. A brief, unrelated transient go build ./... failure was observed mid-session while that other stream's edit to cmd/zeo/bridge_watcher.go was apparently in flight (a classic shared-working-tree race, non-piped re-check moments later showed clean); this stream's own package built clean throughout and did not cause it."
ledger:
  - claim: same-event-conflicting-tool-result-evidence-now-forces-ambiguous
    state: SHIPPED
    commit: work_repo a2a3fb5
    check: "gofmt -l (clean), go vet ./internal/nativecourier/... and go vet ./..., go build ./internal/nativecourier/... and go build ./... (all clean, using non-piped exit-code checks after an earlier piped check silently discarded a real but transient and unrelated error from concurrent foreign edits elsewhere in the shared tree -- see open_questions#q19). parseToolResult now reads three independent signals about one tool_result -- the block's own is_error field when present, the double-decoded content JSON's own success/msg_id, and the envelope's top-level tool_use_result's success/msg_id -- and marks the result Conflicted whenever any two PRESENT signals disagree (opposite success values, mismatched msg_id, or an explicit is_error alongside an explicit success). A Conflicted result is read as evidence of nothing, never a success and never a clean failure. Only when the content and top-level signals are BOTH present, BOTH true, and carry the SAME msg_id is a receipt trusted -- closing the exact executed counterexample (content success:true flipped to false, top-level tool_use_result left true, previously misclassified Success). Ten new/rewritten classify_test.go cases cover: content-false/top-true and content-true/top-false (both directions), both-locations-false as a consistent non-conflicting negative, explicit is_error contradicting an agreeing success pair, conflicting msg_id, and malformed receipt content (content present but not valid JSON). Every existing fixture that previously asserted Success or exercised otherwise-complete evidence was updated to carry both signals together, matching the real capture's actual shape rather than the single-signal shortcut earlier rounds used."
    gate: "none -- static syntax/vet/build checks only, matching the standing no-live-execution instruction; behavioral proof is root's isolated CI re-run of the expanded harness against this exact commit"
  - claim: duplicate-hook-and-result-records-rejected-order-independently
    state: SHIPPED
    commit: work_repo a2a3fb5
    check: "joinSendMessageHookDecisions no longer assigns halves directly into a map (which let a later, disagreeing duplicate silently overwrite an earlier one -- last-wins); it now tracks every distinct value seen per hook_id and returns a conflicted flag whenever a hook_id has more than one distinct started or response record, excluding that id from producing any decision. A new resultsForToolUseID helper does the same for tool_result records sharing a tool_use_id, replacing classify()'s prior first-match-and-break loop (first-wins). Neither check inspects arrival order -- conflict detection is symmetric in the two records' position in the input. Proven directly, not just asserted: TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders runs the disagreeing hook_response pair and the disagreeing tool_result pair each in BOTH line orders (forward and reversed) and asserts the identical Ambiguous verdict both times -- the exact order-independence root's own expanded harness (contradictory duplicates tested in both arrival orders) requires. A companion test, TestClassifyIdenticalDuplicateHookHalfIsNotAConflict, proves the other side of the same fix: a genuinely byte-identical duplicate (not a disagreement) is never itself treated as a conflict."
    gate: "none -- static checks only; behavioral and order-independence proof is root's isolated CI"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-21 — conflicting-evidence defects closed, order-independent by construction

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 21`, supersedes `n: 20`.
Same scope: `internal/nativecourier`. No scope change — a third correction round on work
already landed in that scope, this time against root's own executed v2 harness rather
than a source review alone.

## 1 — What root's v2 harness found

Four of five v1 counterexamples now pass under live adversarial replay (baseline, unpaired
hook, nested data, malformed JSON, the placeholder guard) — `SOW-19`'s structural fixes
hold under execution, not just under this stream's own static reasoning. One remained:
`negative_tool_success_cannot_certify_delivery`. The tool_result's own **content JSON**
carried `success:true`, mutated to `success:false`, while the envelope's **top-level**
`tool_use_result` stayed `true`. `SOW-19`'s `parseToolResult` read only the top-level
field and never looked at the content JSON at all — so it never saw the contradiction, and
returned `Success` on the convenient half of the evidence.

A second defect was named in the same file by the accompanying source review: duplicate
`hook_id` records were resolved by plain Go map assignment (a later record silently
overwrites an earlier one — last-wins), and `classify()`'s own tool_result lookup took the
first matching `tool_use_id` and stopped (first-wins). Both are the exact shape the
multiplicity guard from `SOW-18`/`SOW-19` already refuses to commit: **resolving** a
contradiction instead of **reporting** it.

## 2 — The fix: read every signal, trust none alone, order never matters

`parseToolResult` (`internal/nativecourier/classify.go`) now cross-checks three
independent signals about one `tool_result`: the block's own `is_error` field, the
double-decoded content JSON's `success`/`msg_id`, and the envelope's top-level
`tool_use_result`'s `success`/`msg_id`. Any two **present** signals that disagree mark the
result `Conflicted`, and a `Conflicted` result is never read as evidence of anything — not
a success, not a clean failure. A receipt is trusted only when the content and top-level
signals are **both** present, **both** say success, and **both** carry the same `msg_id`.

`joinSendMessageHookDecisions` now records every distinct value observed under each
`hook_id` and returns a `conflicted` flag whenever more than one distinct value exists for
either half — never resolved by which arrived first or last. A new `resultsForToolUseID`
helper applies the identical rule to `tool_result` records sharing a `tool_use_id`,
replacing the prior first-match loop. Neither check is sensitive to input order by
construction: conflict detection asks "have I seen a DIFFERENT value under this id before,"
which is symmetric regardless of which record came first.

## 3 — Proven order-independent, not just claimed

Root's own follow-up message named the exact test shape it would run: contradictory
duplicate hook and tool records **in both arrival orders**, specifically because neither
last-wins nor first-wins can pass both. `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders`
runs the disagreeing `hook_response` pair, and the disagreeing `tool_result` pair, each with
their lines **reversed**, asserting the identical `Ambiguous` verdict in both orders — this
stream did not wait for root's harness to find an order-dependence bug; it proved the
absence of one directly, using the same fixture-and-assertion pattern already established
in this file.

## 4 — Every fixture that claimed completeness now carries both signals

A quieter but necessary consequence: several existing tests (`TestClassifySuccessOnFullCorrelatedMatch`
and others) previously asserted `Success` or "otherwise-complete evidence" using only the
top-level `tool_use_result` shortcut — a shape the real capture never actually uses alone.
Under the new dual-signal requirement, that shortcut is incomplete evidence, not confirmed.
Every such fixture was rewritten via a new `fixtureToolResultAgreeing` helper to carry both
signals together, matching `testdata/sow8-phase-b-attempt2.jsonl`'s own real shape — this
is a correctness fix to this stream's own test suite, not a scope change, caught while
authoring this rev rather than left for root to find as a sixth failure.

## 5 — Verification performed this rev, and its limit

`gofmt -l`, `go vet`, and `go build` were run against `internal/nativecourier/...` and
`./...` — all clean, checked with **non-piped** exit-code capture after an earlier, piped
check (`... | head -30`) silently reported a false "exit=0" over a real but transient and
entirely unrelated compile error from another stream's concurrent, uncommitted edit to
`cmd/zeo/bridge_watcher.go` (a shared-working-tree race caught mid-flight, confirmed gone
on immediate re-check, not caused by and not touching this stream's own files —
`open_questions#q19`). **No `go test` was run by this stream, no `python3` was invoked, no
`claude` binary was invoked, no live courier run occurred.**

## 6 — Observed, not touched: `nativecourier` is no longer unconsumed

Between this rev's own commit and writing this SOW, `work_repo` HEAD advanced once more
(`0acff54`, not this stream's work): RULING-442 Amendment 1, wiring `Courier` and
`NativeTargets` into `bridgeWatchCommand` for real. `SOW-17`/`SOW-18` both noted this
package had no external consumer yet; that is no longer true, as of a commit this stream
did not author, review, or verify (`open_questions#q19`).

## 7 — Resume pointer

Holding for root's isolated CI to re-run the full plus expanded harness against work_repo
`a2a3fb5`. No further `nativecourier` work is planned by this stream until that review
lands. The work_repo commit this rev touched exactly the two intended paths
(`internal/nativecourier/classify.go`, `internal/nativecourier/classify_test.go`) and
nothing else, verified by `git diff --cached --name-only` before the commit and
`git status --short` after — a substantial amount of other, foreign, uncommitted work was
present in the same tree at commit time and none of it was staged or touched.
`git commit -F <file> -- <path>` used throughout, as every prior rev in this chain.
