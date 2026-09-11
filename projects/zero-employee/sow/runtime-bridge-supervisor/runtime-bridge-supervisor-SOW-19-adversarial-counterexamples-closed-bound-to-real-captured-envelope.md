---
sow: runtime-bridge-supervisor
rev: s
n: 19
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 84bf0c77
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 18
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): two messages this rev. First, a production-source review finding five defects still present in classify.go/guard.go despite SOW-18's own claims (recursive evidence scan surviving, malformed-line silent skip, unpaired hook_response accepted, success:false+msg_id accepted, placeholder substitution mutating guard source). Second, root's adversarial harness replaying the real recorded SOW-8 Phase B attempt 2 capture plus four mutations, all four wrongly returning Success against the SOW-18 commit (run 4e130b49, FAILED, raw log 31991 bytes SHA256 f4c0b872adedf3b61023cd1656a47b66eae527a0a871650f063d36dea205414c) -- with an explicit instruction to read the real captured envelope schema rather than continue guessing"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 19b3b96bdfd2b7e0977a19dc23c5d1b2b4aa191a
last_head_work_repo: 61c86ee4485700b5d7a9b541c0a7852c8ebfa12f
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged from SOW-17/SOW-18: native-mode capability declaration (RULING-444 Amendment 1) belongs in the bridge's own Driver wrapper, not in this package. No new information this rev."
  - id: q17-schema-shape-not-independently-confirmed
    status: RESOLVED
    text: "SOW-18 carried this open, stating the hook_started/hook_response split and the combined single-event fallback were both unconfirmed guesses. RESOLVED this rev by reading the actual raw JSONL bytes of runtime-unattended-bridge SOW-8 Phase B attempt 2 (a 9-line capture located this session at a scratch path outside any repo -- never committed, per that SOW's own ledger -- and read in full). The real schema is the SPLIT hook_started/hook_response pair, both type:\"system\", joined by hook_id, both repeating hook_name:\"PreToolUse:SendMessage\"; there is no single combined event. tool_result's outcome (success/msg_id) is carried on the SAME envelope's own top-level tool_use_result field, not only inside the nested content[].text double-encoded string this stream previously assumed was the only path. classify.go is now bound to this confirmed shape; the combined-event fallback named in SOW-18 is REMOVED per Master's explicit instruction that no such fallback is needed."
  - id: q18-real-capture-not-committed-as-a-fixture
    status: OPEN
    text: "The real 9-line JSONL capture this rev's fixtures are bound to exists only as a scratch artifact (see q17's own note) -- not committed anywhere in work_repo as a testdata/ fixture. classify_test.go's fixtures are hand-built Go string literals shaped to MATCH the real capture's structure, not the real bytes themselves. Whether the real capture should be committed as an actual fixture file (so a future test can byte-for-byte replay it rather than a hand-shaped approximation) is open -- this stream did not do so this rev, scope was the classifier fix itself."
ledger:
  - claim: classify-go-non-recursive-envelope-bound-scan
    state: SHIPPED
    commit: work_repo 61c86ee
    check: "gofmt -l (clean), go vet ./internal/nativecourier/... and go vet ./... (both clean), go build ./internal/nativecourier/... and go build ./... (both clean), run live this session. The prior generic recursive walk (walkForRawEvidence, descending into every nested map/array anywhere in the parsed JSON tree) is REMOVED entirely -- grep -n walkForRawEvidence internal/nativecourier/classify.go returns nothing. Replaced by collectEnvelopeEvidence, which reads exactly one JSONL line's own top-level type field once and dispatches to exactly one of three fixed paths bound to the REAL captured envelope shape (assistant/message.content[] for tool_use; user/message.content[] for tool_result, its outcome read from that SAME envelope's own top-level tool_use_result field; system/hook_id+hook_name+subtype+exit_code directly) -- nothing nested under any other key, at any depth, is ever visited. A malformed JSONL line is now counted (rawEvidence.malformedLines) rather than silently skipped, and classify() returns Ambiguous unconditionally when that count is nonzero, before any other reasoning. A hook decision requires two SEPARATELY observed halves (hook_started + hook_response) sharing one hook_id, with the started half naming exactly hook_name==\"PreToolUse:SendMessage\" -- an unpaired response can never satisfy the join alone (joinSendMessageHookDecisions only iterates the STARTS map). A tool_result's outcome is trusted only when tool_use_result carries success==true AND a non-empty msg_id together, read from that struct's own two fields, never independently. Twenty Go test functions in classify_test.go exercise this, including one per named root counterexample (unpaired hook_response, event set nested under diagnostic/untrusted_payload -- asserted BOTH via classify()'s own Kind and via a direct findRawEvidence() zero-evidence check, appended malformed line over otherwise-complete evidence, success:false with msg_id present) plus one root did not name but the same rule covers (msg_id present, success field absent entirely). All are pure synthetic-fixture Go test functions this stream authored and did not execute -- no go test run."
    gate: "none -- static syntax/vet/build checks only, matching the standing no-live-execution instruction; behavioral proof is root's isolated CI"
  - claim: guard-go-non-recursive-literal-rendering-and-exclusive-generation
    state: SHIPPED
    commit: work_repo 61c86ee
    check: "gofmt/go vet/go build clean as above. grep -n strings.ReplaceAll internal/nativecourier/guard.go returns nothing (only a comment referencing the old, removed pattern); grep -n strings.NewReplacer confirms the replacement. The three sequential strings.ReplaceAll calls (each re-scanning the WHOLE, already-substituted guardBody, including data an EARLIER call had just written) are replaced by one strings.NewReplacer performing all three substitutions in a SINGLE pass over the ORIGINAL, fixed template -- replacement text is never re-scanned for a later placeholder match, closing the defect an exact ALLOWED payload containing another placeholder's own literal token (e.g. __NATIVECOURIER_CLAIM_PATH_LITERAL__) previously exploited to splice an unrelated literal into the middle of the payload's own Python string, producing a SyntaxError outside every try/except and exit 1 -- the fail-open code the package's own eight-case proof established never occurs. guard.py and settings.json generation now uses a new writeFileExclusive helper (os.OpenFile with O_CREATE|O_EXCL) instead of the previous os.Stat-then-os.WriteFile pattern, which could silently overwrite a concurrently-created file between the check and the write; both artifacts now get the same atomic exclusivity the claim file already had. Two new guard_test.go functions: TestGeneratedGuardPlaceholderCollisionDoesNotCorruptSource (a STATIC check, reading the generated .py file's own bytes and asserting the payload's literal -- embedded placeholder-looking text and all -- appears completely intact, never invoking python3) and TestGeneratedGuardRefusesWithAdversarialPayloadEmbeddedToken (a behavioral companion proving fail-closed, exit 2 never exit 1, still holds under the adversarial payload for a wrong call, and exit 0 for the exact approved one). Both are ordinary Go test functions this stream authored and did not execute."
    gate: "none -- static checks only; the real python3 execution proving these two new cases, and re-running root's own adversarial harness against this commit, is root's isolated CI, not this stream"
  - claim: real-captured-envelope-schema-read-and-bound-to
    state: FINDING
    commit: "none -- a recon finding, not a code landing (the code landing is the two claims above)"
    check: "none -- a general-purpose research agent located the real 9-line JSONL capture (runtime-unattended-bridge SOW-8 Phase B attempt 2) at a scratch path outside any repo, and this stream read the file in full this session. Verifiable by re-locating the same file (its content is quoted in full in this SOW's own prose section 2 below) or by re-running the same locate-and-read steps against the same scratch path if it still exists; the file itself is NOT committed anywhere (open_questions#q18)."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-19 — adversarial counterexamples closed, `classify.go`/`guard.go` bound to the real captured envelope

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 19`, supersedes `n: 18`.
Same scope: `internal/nativecourier`. No scope change — this is a second correction round
on work already landed in that scope.

## 1 — What happened: source review, then executed counterexamples

Two messages arrived this rev. The first was a production-source review naming five
defects still present in `classify.go`/`guard.go` despite `SOW-18`'s own claims — most
pointedly, "RECURSIVE EVIDENCE SCAN — still present. This was the primary defect and it
survives." `SOW-18`'s own prose had defended keeping the walk recursive ("the walk itself
still has to be recursive, because a tool_result or a hook event can be nested inside a
wrapping message object"), which was wrong — the real captured schema nests content at
exactly one known depth per envelope type, and a generic recursive walk was never
required to reach it.

The second message reported root's adversarial harness had already turned that review
into **executed counterexamples**: replaying the real recorded `runtime-unattended-bridge`
`SOW-8` Phase B attempt 2 capture, baseline delivery passed (proving the harness itself is
sound and the happy path worked), then four mutations of that same real capture **wrongly
returned Success** against the `SOW-18` commit — hook_started removed, the whole event set
nested under an untrusted key, a malformed line appended, and the joined receipt's
`success` flipped to `false` with `msg_id` kept. Run `4e130b49…` FAILED (raw log 31991
bytes, SHA256 `f4c0b872adedf3b61023cd1656a47b66eae527a0a871650f063d36dea205414c`,
independently read by Master). A fifth defect — placeholder substitution corrupting guard
source under an adversarial payload — was named as fail-open and payload-reachable, and
flagged to fix first since it invalidated the earlier eight-case refusal proof.

## 2 — Ground truth, read this rev rather than guessed again

Master's explicit instruction: *"no fallback guessed combined-hook handling is needed.
THE ACTUAL CAPTURED SCHEMA IS READABLE. Read the real envelopes and bind to them."* A
general-purpose research agent located the real capture — 9 raw JSONL lines from
`runtime-unattended-bridge` `SOW-8` Phase B attempt 2, msg_id `4b0e5733-6856-4951-9319-
e777dbe1fbcb`, hook_id `f1bbd476-1996-452b-a99f-6120350598bc` — at a scratch path outside
any repo (per that `SOW`'s own ledger, never committed). This stream read the file in full.
Confirmed, byte-for-byte:

- Line 5: `{"type":"system","subtype":"hook_started","hook_id":"f1bbd476-…","hook_name":
  "PreToolUse:SendMessage","hook_event":"PreToolUse", …}` — no `tool_name` field at all.
- Line 6: `{"type":"system","subtype":"hook_response","hook_id":"f1bbd476-…","hook_name":
  "PreToolUse:SendMessage", …,"exit_code":0,"outcome":"success", …}`.
- Line 7 (the `user` envelope): `message.content[0]` is `{"tool_use_id":"toolu_01…",
  "type":"tool_result","content":[{"type":"text","text":"{\"success\":true,…,\"msg_id\":
  \"4b0e5733-…\"}"}]}`, AND the **same envelope's own top-level field** `tool_use_result`
  carries the SDK's already-parsed duplicate: `{"success":true,"message":"…","msg_id":
  "4b0e5733-…"}`.

This stream's own earlier guess (`SOW-18`) had the split `hook_started`/`hook_response`
shape right by luck, but invented a `tool_name` field that does not exist (identity is
carried only by the shared `hook_name` string), and never knew about `tool_use_result`
(assuming `msg_id` was reachable only by double-decoding `content[].text`). Both are now
corrected against the real bytes, not re-guessed (`open_questions#q17`, now `RESOLVED`).

## 3 — The fixes, one by one

- **Recursive evidence scan (the primary, surviving defect).** `classify.go`'s
  `walkForRawEvidence` — a generic recursive descent into every nested map/array anywhere
  in a parsed line — is removed entirely. `collectEnvelopeEvidence` reads a line's own
  top-level `type` once and routes to exactly one of three fixed, known paths (assistant
  message content, user message content plus its sibling `tool_use_result`, or a system
  envelope's own hook fields). Counterexample 2 (nesting the whole event set under
  `diagnostic`/`untrusted_payload`) is now structurally unreachable, not merely
  disallowed — proven directly in `TestClassifyIgnoresEventsNestedUnderAnUntrustedPayloadKey`
  by asserting `findRawEvidence` itself returns zero evidence, not only that `classify()`
  lands on `Ambiguous`.
- **Malformed-line skip.** `rawEvidence.malformedLines` counts every JSONL parse failure;
  `classify()` returns `Ambiguous` unconditionally when it is nonzero, before any other
  reasoning — an appended malformed line after an otherwise-complete, correlated capture
  now holds (counterexample 3).
- **Unpaired `hook_response` accepted.** `joinSendMessageHookDecisions` only ever iterates
  the STARTS map looking for a matching response; a response with no corresponding started
  half was already structurally excluded by that loop shape, but the prior version's
  "combined single event" fallback let ONE object satisfy both halves of itself whenever it
  happened to carry the right field names — removed entirely, per Master's explicit
  instruction that no such fallback is needed against the now-confirmed real schema
  (counterexample 1).
- **`success:false` + `msg_id` accepted.** `parseToolResult` now requires
  `tool_use_result.success == true` **and** a non-empty `msg_id`, read together from the
  same struct's two fields — a false or absent `success` never yields `HasMsgID`
  regardless of what `msg_id` says (counterexample 4, plus an added case root did not name
  but the same rule covers: `success` absent entirely).
- **Placeholder substitution mutating guard source (fixed first, per instruction).** Three
  sequential `strings.ReplaceAll` calls each re-scanned the whole, already-substituted
  `guardBody` — so a payload containing another placeholder's own literal token got that
  token found and replaced a second time by a LATER substitution pass, splicing an
  unrelated literal into the middle of what should have been a self-contained Python string
  and producing a `SyntaxError` outside every `try`/`except` in the template — exit 1, the
  exact fail-open code the guard's own eight-case proof established never occurs. Replaced
  by one `strings.NewReplacer` performing all three substitutions in a single pass over the
  ORIGINAL template; replacement output is never re-scanned. Proven statically (no `python3`
  invoked by this stream) by `TestGeneratedGuardPlaceholderCollisionDoesNotCorruptSource`,
  which reads the generated file's own bytes and asserts the payload's literal — embedded
  placeholder-looking text and all — is completely intact.
- **Exclusive guard/settings generation.** `guard.py`/`settings.json` now use a new
  `writeFileExclusive` helper (`O_CREATE|O_EXCL`) instead of `os.Stat`-then-`os.WriteFile`,
  which could silently overwrite a concurrently-created file between the check and the
  write — the same atomicity the claim file already had.

## 4 — Verification performed this rev, and its limit

`gofmt -l`, `go vet`, and `go build` were run against `internal/nativecourier/...` and
against `./...` for the whole module — all clean. **No `go test` was run by this stream, no
`python3` was invoked, no `claude` binary was invoked, no live courier run occurred.**
Twenty test functions in `classify_test.go` and twelve in `guard_test.go` (including six new
ones this rev, named individually for each counterexample plus the two placeholder-collision
cases) exist as authored, unexecuted Go source. Their correctness is this stream's own read
of its logic against each named defect and against the real captured envelope bytes quoted
in §2 above — not a green run this stream produced. Root's own isolated CI, and a re-run of
the same adversarial harness (baseline plus the four named mutations, plus the fifth guard
defect) against commit `61c86ee`, is the actual verdict.

## 5 — Resume pointer

Holding for root's isolated CI and for root's adversarial harness to re-run against
`61c86ee`. `open_questions#q18` (the real capture is not committed as a fixture file) is
left open rather than acted on — out of this rev's named scope, and not blocking. No further
`nativecourier` work is planned by this stream until review lands. The work_repo commit this
rev (`61c86ee`) touched exactly the four intended paths
(`internal/nativecourier/{classify.go,classify_test.go,guard.go,guard_test.go}`) and nothing
else, verified by `git diff --cached --name-only` before the commit and `git status --short`
after; `git commit -F <file> -- <path>` used throughout, as every prior rev in this chain.
