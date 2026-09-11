---
sow: runtime-bridge-supervisor
rev: t
n: 20
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 9276527f
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 19
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): accepted SOW-19 in full, with one correction to Master's own earlier relayed instruction (the tool_name-field claim carried an unverified schema assumption; the real capture has no such field, identity is carried by the shared hook_name string) -- and one item to close: this stream's own open_questions#q18, that the real captured envelope this whole correction is bound to lived only in a session scratchpad, never committed, so the ground truth could drift from the fixtures silently and no future reader could re-derive the parsing shape. Instruction: commit the capture as the fixture the tests read; execute nothing"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d26e33899b746b79def15b8d9e46bac2c461a062
last_head_work_repo: 294a13abc36e96220cb4d8d1a85271a928661749
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged from SOW-17/18/19: native-mode capability declaration (RULING-444 Amendment 1) belongs in the bridge's own Driver wrapper, not in this package. No new information this rev."
  - id: q18-real-capture-not-committed-as-a-fixture
    status: RESOLVED
    text: "Opened in SOW-19, closed this rev: the real 9-line runtime-unattended-bridge SOW-8 Phase B attempt 2 capture is now committed at internal/nativecourier/testdata/sow8-phase-b-attempt2.jsonl (work_repo 294a13a), diff-confirmed byte-identical to the original scratch source before commit. classify_test.go reads it from disk and replays it through both findRawEvidence and classify() directly, asserting the real hook_id and msg_id rather than hand-shaped approximations. Every other fixture in the file remains hand-built, but now has a committed, referenced original to diff against rather than a remembered shape."
ledger:
  - claim: real-capture-committed-as-testdata-fixture
    state: SHIPPED
    commit: work_repo 294a13a
    check: "diff against the original scratchpad source file (recorded in SOW-19's own prose, section 2) returns clean (exit 0), confirmed this session before committing. python3 -c reading the committed file back and json.loads-parsing all 9 lines succeeds with zero errors. gofmt -l, go vet ./internal/nativecourier/... and go vet ./..., go build ./internal/nativecourier/... and go build ./... all pass live this session on the package and the whole module."
    gate: "none -- static syntax/vet/build checks plus an independent diff and JSON-validity check, not the project's own gate; no python3 subprocess invoked toward the guard or courier itself, only a read-only json.loads validation pass"
  - claim: real-capture-byte-for-byte-replay-test-added-and-cross-checked
    state: SHIPPED
    commit: work_repo 294a13a
    check: "TestClassifySuccessOnRealCaptureReplay and TestFindRawEvidenceOnRealCaptureReplay read testdata/sow8-phase-b-attempt2.jsonl from disk and feed it through classify()/findRawEvidence()/joinSendMessageHookDecisions() directly, asserting OutcomeSuccess, the real msg_id (4b0e5733-6856-4951-9319-e777dbe1fbcb), the real hook_id (f1bbd476-1996-452b-a99f-6120350598bc), and the real recipient/payload. The realCaptureTarget/realCaptureMessageID/realCaptureHookID/realCapturePayload constants used by these tests were independently cross-checked this session by a separate Python pass that parsed the committed fixture's own JSON directly (line 4's tool_use.input.to/.message, line 7's tool_use_result.msg_id, line 5's hook_id) and compared it byte-for-byte against the Go source's own string literal -- MATCH: True on every field, not asserted from memory or by eye. A transcription bug was caught and fixed during authoring: a Python heredoc's own string-escape processing had turned the intended two-character Go escape sequence backslash-n inside strings.Split(string(raw), \"\\n\") into a literal embedded newline, breaking the file's Go syntax -- caught by go vet (string literal not terminated) before commit, fixed with a direct anchored edit, re-verified clean. Both are ordinary Go test functions this stream authored and did not execute -- no go test run, no python3 invoked toward the package's own subprocess paths (the cross-check script only read and parsed the fixture file, never generated or ran a guard)."
    gate: "none -- static checks only; behavioral proof is root's isolated CI"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-20 — the real capture is now a committed fixture, `q18` closed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 20`, supersedes `n: 19`.
Same scope: `internal/nativecourier`. No scope change — this closes the one open item
`SOW-19` left (`q18`) after Master accepted that rev in full.

## 1 — Master's correction to Master's own relayed instruction

Worth recording precisely, because it is the lesson of this whole scope stated by the
party best positioned to state it: the earlier relayed instruction that "a generic
`PreToolUse` hook with no `tool_name` is no longer accepted as evidence" itself assumed a
`tool_name` field existed to be present-or-absent. Reading the real 9-line capture showed
no such field exists at all — hook identity is carried only by the shared `hook_name`
string across both halves. **The original bug, the first fix, and the instruction
correcting the first fix all rested on an assumed schema.** Only reading the actual bytes
ended the cycle. Nothing in this stream's own code changes as a result of this
correction — `SOW-19`'s fix was already bound to the real `hook_name`-only shape, not the
assumed `tool_name` field — but the sequence is worth the record for any future reader of
this chain.

## 2 — `q18` closed: the real capture now lives in the repo

`internal/nativecourier/testdata/sow8-phase-b-attempt2.jsonl` is the exact 9 lines this
stream read from a session scratchpad in `SOW-19` (`runtime-unattended-bridge` `SOW-8`
Phase B attempt 2), committed byte-for-byte. Verified before committing, not assumed:

- `diff` against the original scratch source returned clean (exit 0).
- All 9 lines independently re-parsed as valid JSON via a fresh `python3`/`json.loads`
  pass (read-only; no guard generated, no subprocess invoked toward this package's own
  code paths).

`classify_test.go` gains `TestClassifySuccessOnRealCaptureReplay` and
`TestFindRawEvidenceOnRealCaptureReplay`, which read the committed file from disk (no
embedding, no re-typing) and replay it through `classify()`/`findRawEvidence()`/
`joinSendMessageHookDecisions()` directly against the real dispatch it was actually sent
for, asserting the real `msg_id` and `hook_id` rather than the hand-shaped approximations
every other fixture in the file still uses. Every field the new tests assert
(`realCaptureTarget`/`realCaptureMessageID`/`realCaptureHookID`/`realCapturePayload`) was
cross-checked this session by a second, independent Python pass parsing the committed
fixture's own bytes directly and diffing against the Go source's own string literals —
match confirmed on every field, not eyeballed.

## 3 — One transcription bug caught before commit, named rather than smoothed over

Authoring the new test via a scripted heredoc pass produced a broken file: Python's own
string-escape processing silently turned the intended two-character Go source `\n` inside
`strings.Split(string(raw), "\n")` into one literal embedded newline character, which is
not the same thing and does not compile. `go vet` caught it immediately (`string literal
not terminated`, and eight cascading parse errors below it) before this stream ran
`gofmt`/`go build` again, let alone committed. Fixed with a direct, anchored, single-line
edit; re-verified `gofmt`/`go vet`/`go build` clean on the package and the whole module
before proceeding. Recorded because a fresh reader of the diff should see the fix was
caught by the static gate this stream actually runs, not silently absent from the
history.

## 4 — Verification performed this rev, and its limit

`gofmt -l`, `go vet`, and `go build` were run against `internal/nativecourier/...` and
`./...` for the whole module — all clean after the fix in §3. The independent field
cross-check and the fixture `diff`/`json.loads` validation were both read-only passes over
already-written files, not executions of this package's own subprocess-invoking code
(`invokeAndCapture`, the generated guard, or a real `claude` binary). **No `go test` was
run by this stream, no `python3` was invoked toward the guard or courier itself, no `claude`
binary was invoked, no live courier run occurred.**

## 5 — Resume pointer

Holding, same as `SOW-19`: for root's isolated CI and for root's adversarial harness to
re-run against work_repo `61c86ee` (the classifier fix) with this rev's fixture commit
(`294a13a`) now available as the byte-for-byte ground truth. No further `nativecourier`
work is planned by this stream until that review lands. The work_repo commit this rev
(`294a13a`) touched exactly the two intended paths
(`internal/nativecourier/classify_test.go`, `internal/nativecourier/testdata/
sow8-phase-b-attempt2.jsonl`) and nothing else, verified by `git diff --cached
--name-only` before the commit and `git status --short` after; `git commit -F <file> --
<path>` used throughout, as every prior rev in this chain.
