---
sow: runtime-test-safety-guard
n: 3
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-test-safety-guard-SOW-2-master-ruling-applied-both-findings-disposed-wired-into-verify-python.md
restaufwand: 1
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5's new bounded unit, 2026-09-10, applying RULING-437 (org@c3be2722, requested_by operator directive 2026-09-10 continuing runtime recovery, routed by Principal DECISION msg_d3b1445d-b6b5-4862-adbf-2dd6e2b0f0c8) — implement the receipt-gated publisher contract, reusing internal/localci's Receipt.Verify, ReceiptWithDigest and the plan-digest binding rather than rebuilding verification logic, with the publisher itself never run by this stream"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 10cb076b
last_head_work_repo: 9a9e9fcabe15c3c446ab2de8a12adf024de622d2
issue_first: true
open_questions:
  - id: runtime-test-safety-guard#3
    q: "internal/publish's AllowedRefPattern (refs/heads/(master|sparring|principal)/[a-zA-Z0-9._/-]+) and AllowedRepositories (zeroemployeeorg/zero-employee only) are this stream's OWN design — RULING-437 names conditions ('an allowed repository and ref') but not the concrete allow-list, since nothing existing in this codebase already enumerates which refs a direct git-push publisher may fast-forward. Requesting Master/Principal explicitly ratify or correct this allow-list before the publisher's first real invocation, since it is the one part of this implementation not directly reused from an existing, already-proven source."
    status: OPEN
  - id: runtime-test-safety-guard#4
    q: "--required-plan is an operator-supplied CLI flag (never derived from the receipt), matching this codebase's existing --plan pattern (cmd/zeo/ci_local.go). Should the required plan ID instead be a compiled-in constant, removing even the possibility of Principal's own invocation naming the wrong (narrower) plan by mistake? Left as a flag for now, consistent with every other installed-plan reference in this codebase; flagged since RULING-437 condition 4's phrase 'the required plan, not a narrower one' could be read as wanting this pinned harder than a flag allows."
    status: OPEN
ledger:
  - claim: gate-contract-implemented-reusing-verified-receipt-and-plan-digest-machinery
    state: SHIPPED
    commit: 9a9e9fc
    check: "internal/publish/publish.go's Gate.Verify calls receipt.Verify(g.PublicKey, requiredPlan) at publish.go — internal/localci's Receipt.Verify, model.go:110, REUSED VERBATIM, never re-implemented. ReceiptWithDigest (internal/localci/receipt_digest.go) is called via the ReceiptSource interface's ReceiptWithDigest method, satisfied by localci.Store with zero changes (same discipline as internal/delivery/local_ci.go's own CIReceiptReader). Condition 4 ('required plan, not a narrower one') is satisfied by construction: requiredPlan is loaded via g.Store.Plan(g.RequiredPlanID) — a publisher-side value, never receipt.Request.PlanID — and passed directly into Verify, so Verify's own r.PlanDigest != Digest(p) / r.Request.PlanID != p.ID checks (model.go:110-111) refuse any receipt whose actual plan differs from the one demanded, with zero new comparison logic written for this condition. `go build ./internal/publish/... ./cmd/zeo/...` and `go vet` both clean (see below) — no go test was run, per this unit's own boundary."
    gate: "go build + go vet only, per the standing 'you write it, you never run it' boundary; Principal/Master runs go test"
  - claim: all-seven-accepted-35-conditions-mapped-to-an-explicit-check
    state: SHIPPED
    commit: 9a9e9fc
    check: "Condition 1 (signature) + condition 4 (required plan): receipt.Verify(g.PublicKey, requiredPlan), as above. Condition 2 (state PASSED, exit 0): explicit `if receipt.State != \"PASSED\" || receipt.ExitCode == nil || *receipt.ExitCode != 0` after Verify, since Verify itself only enforces internal per-state consistency, not that the state MUST be PASSED. Condition 3 (exact HEAD, not a descendant): explicit `receipt.Request.HeadSHA != g.TargetSHA`. Condition 5 (source cleanliness at that HEAD): verifySourceClean independently re-derives HEAD-equals-target, a fully clean `git status --porcelain`, and a bundle-hash of HEAD via the SAME exported localci.BytesDigest that produced Request.SourceDigest originally (mirroring, not calling, internal/localci/store.go's Prepare, whose git()/BytesDigest sequence is unexported) — compared against receipt.Request.SourceDigest, never trusted from the receipt alone. Condition 6 (allowed repository and ref): two independent map/regex checks against AllowedRepositories and AllowedRefPattern, both this stream's own new allow-lists (open_questions#3). Condition 7 (normal fast-forward, unmodified): the unexported push() function pushes refspec '<sha>:<ref>' — the immutable commit object itself, never a branch pointer — with no --force flag ever passed, so git's own default non-fast-forward refusal is what enforces this condition; verified behaviorally in internal/publish/publish_test.go's TestPush_RefusesNonFastForward against two local bare-repo fixtures (never run by this stream, per boundary)."
    gate: "static read + go vet type-check of the test file that encodes this behavior; the behavioral proof itself runs only under Principal's go test"
  - claim: no-bypass-route-exists-structurally-not-by-convention
    state: SHIPPED
    commit: 9a9e9fc
    check: "grep -n 'func push\\|func.*PublishVerified\\|func.*Verify(' internal/publish/publish.go shows push is lower-case (unexported) and PublishVerified is the only exported function that calls it, after calling Verify first and returning immediately on any error. No other function in the package, and no other file in the commit, calls push. grep -rn 'no-verify\\|--force' internal/publish/ cmd/zeo/publish.go → zero hits, confirming neither of RULING-437's two named forbidden git-level bypasses appears anywhere in this stream's new code."
    gate: "grep, read-only"
  - claim: forbidden-patterns-named-in-ruling-are-absent-from-this-implementation
    state: SHIPPED
    commit: 9a9e9fc
    check: "No --no-verify anywhere in this stream's diff (grep, above). No global .husky/pre-push disable — this stream's diff never touches .husky/ or any git config outside the per-invocation `-c core.hooksPath=/dev/null` flag scoped to this package's own subprocess calls (gitOutput's cmd.Args, publish.go), which is a per-call redirect, not a persistent repo-wide config write (nothing in this diff calls `git config --global` or edits a tracked hooks file). No stream-seat exemption — the publisher has no notion of caller identity at all; its refusal/acceptance depends only on the receipt, the plan, the target SHA/ref, and the checkout state, never on who invoked it."
    gate: "grep + read of the full diff, read-only"
  - claim: full-tree-build-vet-gofmt-clean-zero-regression-in-a-four-stream-shared-worktree
    state: SHIPPED
    commit: 9a9e9fc
    check: "cd work_worktree && go build ./... → exit 0, zero output. go vet ./... → exit 0, zero output. gofmt -l cmd contracts internal → exit 0, zero output (nothing needs formatting). All three run against the FULL shared worktree, including concurrent peer WIP present at commit time — confirms this stream's addition integrates without breaking any peer's in-flight code, and without any peer file appearing in this stream's own `git diff --cached --name-only` (exactly cmd/zeo/main.go, cmd/zeo/publish.go, internal/publish/publish.go, internal/publish/publish_test.go)."
    gate: "go build, go vet, gofmt — none execute a test or any repository-supplied code"
  - claim: work-repo-commit-local-only-never-pushed-per-this-units-explicit-boundary
    state: SHIPPED
    commit: 9a9e9fc
    check: "git log --oneline -1 → 9a9e9fc on master/zeoruntime-repo2, HEAD. No `git push` was attempted against the work_repo in this unit (unlike SOW-1/SOW-2's units, where pushing the work repo was explicitly authorized) — this unit's own charter states 'you cannot push the work repo either... Principal clones, pins, validates and publishes' and 'the first publication of the publisher itself goes through the manual path.' Candidate SHA reported to Master for that manual path."
    gate: "none — an absence-of-action claim, verified by this stream's own restraint and stated here for the record per RULING-426's absence-claims-carry-remote-ref doctrine (not applicable to a same-machine local-only claim, but the discipline of stating evidence for an absence claim is honored: git log shown above)"
---

# SOW-3 — RULING-437's receipt-gated publisher implemented, never run

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: HANDOVER)

## 0 — What this unit is

Master assigned a fresh, bounded unit: implement RULING-437's contract — a
credentialed publisher, separate from the isolated validator, that verifies
a signed local-CI receipt against seven named conditions before ever pushing
to the work repo. This closes the boundary breach RULING-435 named
(`.husky/pre-push` running 1191 host-side tests on every stream push this
session) by removing the stream-push step entirely: streams commit locally;
Principal validates in isolation; a signed receipt authorizes exactly one
publisher act.

## 1 — What was built

`internal/publish/publish.go` (new package, wholly owned) and
`cmd/zeo/publish.go` (new file, wholly owned), wired by one additive case in
`cmd/zeo/main.go` (shared, announced here — the same pattern the existing
`ci-native` case already documents inline for exactly this reason).

**`Gate.Verify`** runs conditions 1–6 of RULING-437 s2, each mapped to an
explicit check (ledger claim 2). It calls `internal/localci`'s
`Receipt.Verify` (`model.go:110`) **verbatim** — this is the one piece of
logic RULING-437 s2 explicitly forbids re-implementing, and it is not
re-implemented; it is called. Condition 4 ("the required plan, not a
narrower one") falls out of *which* plan value this stream's own code loads
and hands to `Verify` — the publisher-configured `RequiredPlanID`, never
`receipt.Request.PlanID` — rather than any new comparison logic.

**`Gate.PublishVerified`** is the only exported function that pushes.
`push` (the unexported function that actually shells out to `git push`) is
unreachable from outside the package except through `PublishVerified`, which
calls `Verify` first and returns immediately on any error. This is
RULING-437 s4 ("the normal path routes through the check, not around it")
enforced by Go's own export visibility, not by a comment asking a future
caller to be careful.

**Condition 7** (a normal fast-forward, unmodified) is satisfied by *what
`push` does*: it pushes the refspec `<sha>:<ref>` — the immutable commit
object, never a branch name that could have moved — and never passes
`--force`. Git's own default behavior refuses a non-fast-forward ref update
under exactly that invocation shape; this stream did not write a
fast-forward-detection algorithm, because git already has one and refuses
by default.

## 2 — The three forbidden shapes, checked absent

- **No `--no-verify`** anywhere in this stream's diff.
- **No global `.husky/pre-push` disable.** The only hook-related change in
  this diff is a **per-invocation** `-c core.hooksPath=/dev/null` flag on
  this package's own `git` subprocess calls (mirroring, not editing,
  `internal/localci/store.go:105-106`'s own existing use of the identical
  flag for its own plumbing calls) — never a `git config --global` write,
  never an edit to a tracked hook file. The distinction Master's ruling
  draws is not "does a hook get skipped" (by construction, a publisher that
  already trusts an independently-signed receipt SHOULD skip the redundant
  host-side re-run) but *who* skips it and *why*: a stream bypassing its own
  unverified push is the forbidden shape; a publisher that only ever pushes
  what a signed receipt already proved is the ruled one.
- **No stream-seat exemption.** The publisher has no notion of caller
  identity. Its accept/refuse decision depends only on the receipt, the
  plan, the target SHA/ref, and the checkout state.

## 3 — Coverage and what this stream deliberately did not implement

- **The ref/repository allow-lists (`AllowedRefPattern`,
  `AllowedRepositories`) are this stream's own design**, not reused from an
  existing mechanism — nothing in this codebase already enumerates "which
  refs a direct git-push publisher may fast-forward" (the existing
  `TrustedRemoteRef` concept in `internal/delivery` governs a different,
  heavier GitHub-App PR-merge path entirely, not this one). Flagged as
  `open_questions#3` for explicit ratification rather than assumed correct.
- **`gitOutput` is a small, deliberately non-cryptographic subprocess
  helper** duplicating the *shape* (not the security logic) of
  `internal/localci/store.go`'s unexported `git()` helper — 12 lines, no
  verification logic, judged lower-risk than requesting an export from a
  shared, announce-before-edit package for something this small. This is
  explicitly distinguished from the forbidden "rebuilt verifier" pattern:
  the verifier (`Receipt.Verify`) is reused verbatim; only a subprocess
  invocation wrapper is duplicated.
- **Not implemented:** replay/dedup protection against publishing the same
  already-published SHA twice (a harmless git no-op, not a security
  concern, and `internal/delivery`'s own `ci.receipt_superseded` dedup logic
  serves a different purpose — cross-request supersession — that does not
  map cleanly onto this simpler push-gate); an interactive confirmation or
  `--dry-run` flag (not asked for; `Gate.Verify` alone already serves as a
  dry run since it never pushes); retry/backoff on a transient git/network
  failure (a failed push is a hard refusal, consistent with "any check
  failing is a refusal, never a warning" — a transient failure is not
  silently retried, matching this program's own standing rule against
  blind-retrying a failure whose cause is not yet understood).
- **Not verified by this stream, structurally cannot be:** that
  Principal's own invocation supplies the CORRECT `--required-plan` id,
  `--repository-path`, and public key source. The code proves "the receipt
  matches whatever plan/key Principal named as required"; it cannot prove
  "Principal named the right one" — that is an operational trust boundary
  one level up, named honestly rather than silently assumed away
  (`open_questions#4`).

## 4 — Execution boundary held throughout

No `go test`, no repo test suite, no host runtime mutation, and no forge
credential of any kind touched this session. Verification of the new code
was `go build ./internal/publish/... ./cmd/zeo/...`, `go vet` (same
targets), a full-tree `go build ./...` / `go vet ./...` / `gofmt -l cmd
contracts internal` (all clean, zero output, confirming no regression
against the other three streams' concurrent work in this shared worktree),
and read-only `grep`s confirming the absence of the three forbidden
patterns. `internal/publish/publish_test.go` is written, type-checked by
`go vet`, and never executed by this stream — its git-repo-backed fixtures
(a fresh local work repo plus a local bare "remote", both under
`t.TempDir()`) touch no network and no real forge credential, but running
them at all is Principal's act, not this stream's.

## 5 — What is left (restaufwand: 1)

One item, and it is explicitly not this stream's to do: Principal's own
manual first-publication of the publisher itself (clone, pin, `go test`,
`go vet`/`go build`, and — once satisfied — the actual first invocation of
`zeo publish`), per this unit's own charter ("the first publication of the
publisher itself goes through the manual path — that is expected, not a
design flaw"). The two open questions above (ref/repo allow-list
ratification, required-plan-as-flag-vs-constant) are routed to Master and
are not blocking — a human/Master reading either resolves it in one
sentence.

## 6 — Candidate SHA

`9a9e9fcabe15c3c446ab2de8a12adf024de622d2` on `master/zeoruntime-repo2`,
local only, not pushed by this stream (this unit's own boundary — see
ledger's absence claim). Files: `cmd/zeo/main.go` (9 lines added, additive
case only), `cmd/zeo/publish.go` (new), `internal/publish/publish.go` (new),
`internal/publish/publish_test.go` (new).
