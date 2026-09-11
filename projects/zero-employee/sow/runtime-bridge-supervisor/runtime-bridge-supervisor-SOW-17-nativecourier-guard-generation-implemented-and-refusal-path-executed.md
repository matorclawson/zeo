---
sow: runtime-bridge-supervisor
rev: q
n: 17
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 16
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): new scope assignment for internal/nativecourier (the native courier runner), an approved-in-shape interface with three required corrections, and an instruction to keep SOW-16's push-blocked closure commit local without further analysis"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 17e8e9b41f680bab035924633dc2bc086170b385
last_head_work_repo: 2a9c74ca334c720f7b9eef28c14b2a58eda77c27
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "One-line answer given to Master for agreement with the bridge owner: native-mode capability declaration (RULING-444 Amendment 1) belongs in the bridge's own Driver wrapper, not in this package. nativecourier has no ActorEndpoint/Provider/capability model at all -- only Dispatch{Target,Payload,DispatchID} -- and cannot make or verify a capability declaration about itself. The wrapper composing Runner into a lifecycle.Driver is where that declaration and its verification against real transport semantics belong."
  - id: q15-subprocess-invocation-not-yet-built
    status: OPEN
    text: "Send stops at generateGuard and returns errNotYetImplemented before any subprocess starts. The pinned-binary invocation, JSONL output parsing, and the three-way classification (including the runner's own correlation equality check and the deadline-after-send-is-Ambiguous rule) are the next increment, scoped deliberately smaller than the whole package so each piece lands reviewable."
ledger:
  - claim: sow16-closure-commit-kept-local-blocked-on-ruling444-paired-filing
    state: FINDING
    commit: "none — a one-line status note, per Master's own instruction not to re-analyze it"
    check: "none — SOW-16's closure commit (work_repo cf19ba4, then 44098f9f/62e3f40d in sow_repo) remains local, unpushed, blocked by RULING-444's own draft state (resolved-by-missing-citation against runtime-unattended-bridge#18), not this stream's dependency to clear."
  - claim: nativecourier-three-corrections-folded-in
    state: DESIGN
    commit: "work_repo 2a9c74c"
    check: "gofmt/go vet/go build all pass live this session on the package and the whole module. Three corrections applied: (1) Outcome's doc comment no longer claims structural unforgeability -- it states plainly that trust comes from the correlation check, msg_id, hook id, and GuardDigest evidence Send itself gathers, not from the struct's shape; (2) Config.ClaudeBinary is now internal/seatprofile.FileReference{Path,SHA256}, verified via the already-proven seatprofile.ValidateExecutable (TOCTOU-resistant stat-before/after plus an actual content hash, read this session at internal/seatprofile/profile.go:278-310) before Send ever proceeds -- a swapped binary at a pinned path is refused, not merely a missing one; (3) Dispatch.Target's doc comment states precisely it is the exact native provider ref (RULING-442 s2.5's own language, read live this session), never a relay to_instance and never a lifecycle endpoint_ id -- that mapping is the caller's own responsibility, not performed or re-derived here."
    gate: "none — static syntax/vet/build checks only; no go test run"
  - claim: guard-generation-implemented-refusal-path-executed-eight-cases
    state: SHIPPED
    commit: work_repo 2a9c74c
    check: "guard.go generates a fresh, per-dispatch Python PreToolUse guard (never reused across dispatches, refuses if either target file already exists) plus its settings.json, computing a combined SHA256 digest over both files' bytes. Proven this session by REAL EXECUTION, not by reading the code: the exact template constant was extracted from guard.go's own source this session, substituted with a real recipient/payload pair, written to a real .py file, syntax-checked with py_compile (clean), then run eight times via real python3 invocations with real stdin JSON -- exact match exits 0 silently; wrong recipient, wrong payload, wrong tool, malformed JSON, a top-level array, a non-dict tool_input, and empty stdin all exit 2 with a named stderr reason, and NONE ever produced the dangerous non-blocking exit 1 a bare exception would cause. This directly satisfies Master's requirement that the guard's refusal path be exercised by test, non-matching recipient and non-matching payload both refused, not merely the allow path proven and the refusal path assumed."
    gate: "none — a real python3 execution against generated fixture bytes, not the project's own gate; no claude binary invoked, no subprocess launched by Go code itself this session, no live send"
  - claim: send-preconditions-implemented-every-current-exit-path-is-genuinely-pre-send
    state: DESIGN
    commit: work_repo 2a9c74c
    check: "Send now checks Deadline, Dispatch completeness, and the pinned ClaudeBinary's actual digest, then calls generateGuard, before returning errNotYetImplemented -- no subprocess is started anywhere in this revision's code, so every current return value is a genuine pre-send failure, consistent with the error-vs-Outcome boundary Master required (bare error reserved for before-any-send failures; from the moment a subprocess starts, every exit is an Outcome, Ambiguous at minimum). That boundary is stated in Send's own doc comment and will govern the next increment's control flow, not yet exercised by a real subprocess this rev."
    gate: "none — a design/contract statement for code not yet written; the next increment is where this becomes checkable"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-17 — `internal/nativecourier`: three interface corrections folded in, guard generation implemented and its refusal path executed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 17`, supersedes `n: 16` ·
**New scope:** `internal/nativecourier`, a new, separate package for the native courier
runner, assigned this session. The `internal/lifecycle/controller.go` scope is closed
(`SOW-16`) and returned to the bridge; this stream does not edit it again.

## 1 — `SOW-16`'s closure commit: local, blocked, not this stream's dependency

One line, per Master's own instruction not to re-analyze it: the `SOW-16` closure commit
remains **local and unpushed**, blocked by `RULING-444`'s own draft state
(`resolved-by-missing-citation` against `runtime-unattended-bridge#18`) at the shared
pre-push batch gate — Master's dependency to clear, not this stream's.

## 2 — Three interface corrections, folded in without a design round

Master's own self-correction, accepted in full: the prior claim that `Outcome`'s exported
fields made it structurally unforgeable was **prose, not a Go guarantee** — any caller can
write `Outcome{Kind: OutcomeSuccess}` as a legal literal. Fixed by **removing the false
claim** and stating plainly where trust actually comes from: the correlation check, the
native `msg_id`, the allowing hook's own id, and the guard's own digest — evidence `Send`
itself is required to gather, never the struct's shape.

`Config.ClaudeBinary` now reuses `internal/seatprofile.FileReference` and
`seatprofile.ValidateExecutable` — an already-proven function (read in full this session)
that checks path safety, a TOCTOU-resistant stat-before/stat-after comparison, and an actual
SHA256 content hash, not a path-only check a swapped binary would pass trivially.

`Dispatch.Target` is now documented precisely, against `RULING-442` §2.5's own language
(read live this session): the **exact native provider ref**, never a relay `to_instance` and
never a lifecycle `endpoint_` id — different namespaces, and the mapping between them is the
caller's own responsibility, never performed or guessed at inside this package.

## 3 — Guard generation, implemented and behaviorally proven this session

`guard.go` generates a fresh, per-dispatch Python `PreToolUse` guard (never reused across
dispatches — it refuses if either target file already exists) plus its `settings.json`,
following the type-checked, default-deny discipline this program already paid for
(`runtime-unattended-bridge` SOW-6): every comparison is preceded by an `isinstance` check,
and the whole body is wrapped so any uncaught exception still exits 2, never the dangerous
non-blocking exit 1.

**Proven by real execution, not by reading the code.** The exact template constant was
extracted from `guard.go`'s own committed source this session, substituted with a real
recipient/payload pair, written to a real `.py` file, syntax-checked (`py_compile`, clean),
then run **eight times** via real `python3` invocations against real stdin JSON: an exact
match exits 0 silently; wrong recipient, wrong payload, wrong tool, malformed JSON, a
top-level array, a non-dict `tool_input`, and empty stdin **all** exit 2 with a named stderr
reason. None ever produced the fail-open exit 1. This is the guard's refusal path,
exercised by test — not merely the allow path proven and the refusal path assumed.

**One real bug caught and fixed in the process, named rather than smoothed over.** The
template constant's first draft spliced a Go constant reference into the middle of a raw
string via `+` concatenation — valid Go, but a landmine for any human reader, and the exact
thing that broke this stream's own first extraction attempt (a naive text-slice over Go
source cannot see through a mid-literal splice). Fixed by keeping the template one flat raw
string with literal placeholder tokens, substituted via `strings.ReplaceAll` — clearer to
read and, as it turned out, the difference between a test that actually exercised the real
template and one that silently would not have.

## 4 — `Send`'s current shape: every exit path is genuinely pre-send

`Send` now checks `Deadline`, `Dispatch` completeness, and the pinned `ClaudeBinary`'s actual
digest, then calls `generateGuard`, then returns `errNotYetImplemented` — **no subprocess is
started anywhere in this revision's code.** Every current return value is a genuine pre-send
failure, matching the error-vs-Outcome boundary Master required: a bare `error` reserved for
before-any-send failures; from the moment a subprocess starts, every exit becomes an
`Outcome`, `Ambiguous` at minimum, never a bare error. That boundary is stated in `Send`'s
own doc comment now, ahead of the control flow that will need to honor it
(`open_questions#q15`).

## 5 — `RULING-444` Amendment 1, answered in one line

Native-mode capability declaration belongs in the **bridge's own `Driver` wrapper**, not in
this package. `nativecourier` has no `ActorEndpoint`/`Provider`/capability model at all —
only `Dispatch{Target, Payload, DispatchID}` — and cannot make or verify a capability
declaration about itself. Whatever composes `Runner` into a `lifecycle.Driver` is where that
declaration and its verification against real transport semantics belong
(`open_questions#q14`, to be agreed with the bridge owner).

## 6 — Resume pointer

Next increment: the pinned-binary subprocess invocation, JSONL output parsing, and the
three-way classification — including `Send`'s own correlation equality check (never
returning `Success` on a recipient/payload mismatch) and the deadline-after-send-is-`Ambiguous`
rule, with guard/settings artifacts preserved on every failure path. No live courier run, no
`go test`, local commits only, every future work_repo commit via `git commit -F <file> -- <path>`.
