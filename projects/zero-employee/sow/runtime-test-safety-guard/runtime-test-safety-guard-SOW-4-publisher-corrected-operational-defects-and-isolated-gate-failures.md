---
sow: runtime-test-safety-guard
n: 4
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-test-safety-guard-SOW-3-ruling437-receipt-gated-publisher-implemented.md
restaufwand: 1
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying two Principal messages, both 2026-09-10: msg_22e082d0 (first-publication review, four operational defects on candidate 9a9e9fca) and msg_d9e4a665 (isolated make verify result on the same candidate: FAILED, internal/publish four leaf test failures, both a distinct fault class from the four operational defects and not waived by fixing them)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: e3620987
last_head_work_repo: ea62f585246be2475664526cf58bc38d51c45570
issue_first: true
open_questions:
  - id: runtime-test-safety-guard#5
    q: "This candidate (ea62f585) has NOT been run through Principal's isolated make verify yet — only go build/go vet/gofmt, plus a mechanical, non-execution length check on every hex-shaped test literal (a targeted response to msg_d9e4a665's specific finding, not a substitute for actually running the suite). Requesting Principal's isolated run as the next act; no further code change is planned by this stream pending that result unless it also fails."
    status: OPEN
ledger:
  - claim: defect-1-repository-and-ref-ratified-as-pinned-configuration
    state: SHIPPED
    commit: ea62f58
    check: "internal/publish/publish_test.go's newHappyFixture uses AllowedRepository: \"rodriveracom/zero-employee\" and Ref: \"refs/heads/master/zeoruntime-repo2\" throughout (grep -c 'zeroemployeeorg/zero-employee' internal/publish/*.go → 1, and that one hit is TestVerify_RejectsDisallowedRepository's deliberate WRONG value, asserted to be refused). Per Principal's own correction, this is ratified as a PINNED VALUE for this run, not adopted as a general pattern — internal/publish/publish.go's Gate.AllowedRepository field stays a caller-supplied string, never a package constant, precisely so a future ratified value does not require a code change."
    gate: "grep, read-only"
  - claim: defect-2-actual-push-destination-now-bound-and-checked
    state: SHIPPED
    commit: ea62f58
    check: "Gate.Verify calls resolvePushURL(ctx, g.PublisherCheckoutPath, g.Remote) — reading the PUBLISHER checkout's own remote.<name>.pushurl (falling back to .url) and applying every url.*.(push)?insteadOf rule declared in that same config (longest-old-prefix-wins, pushInsteadOf breaking a tie) — and refuses unless the resolved URL is in g.AllowedPushURLs, BEFORE any fetch or push runs. The REQUIRED test (an ALLOWED receipt, WRONG destination) is TestVerify_RejectsDestinationDenied: a fully valid fixture whose publisher-checkout remote is repointed at a second bare repo not in AllowedPushURLs — asserts ci.publish_destination_denied from Verify, that PublishVerified also refuses, AND that the wrong repo's ref was never created (git rev-parse --verify on it still fails afterward — the 'nothing moved' half of the property). The STRONGER alternative Principal named is also implemented, not merely the resolution check: the actual push runs from Gate.PublisherCheckoutPath (fetchTarget+push), a checkout structurally separate from Gate.RepositoryPath (the candidate's own pinned checkout, read-only, never pushed from) — TestPublishGit_MaliciousLocalCredentialHelperNeverInvoked and TestPublishGit_MaliciousCoreSSHCommandNeverInvoked demonstrate that a checkout's own tracked config is not consulted for the push."
    gate: "static read + go vet type-check; behavioral proof is Principal's go test"
  - claim: defect-3-credential-route-made-concrete-observation-and-publication-split
    state: SHIPPED
    commit: ea62f58
    check: "internal/publish now has TWO subprocess helpers instead of one: observeGit (rev-parse/status/bundle create/config reads/the local candidate->publisher fetch — no credential material, ever) and publishGit (the ONLY call that receives PublishCredentials: Env merged over a hardened baseline via mergeEnv, SSHCommand forced into GIT_SSH_COMMAND when set, CredentialHelper applied via an unconditional '-c credential.helper=' reset followed by the ONE trusted value if given). cmd/zeo/publish.go's publishCommand supplies this PROCESS's own os.Environ() (Principal's own trusted invocation) as Credentials.Env, plus --ssh-command/--credential-helper flags — a concrete, typed path, never auto-discovered. TestPublishGit_TrustedCredentialHelperIsActuallyInvoked proves the override actually functions (a fake helper's sentinel + credential output are observed via `git credential fill`); TestPublishGit_MaliciousLocalCredentialHelperNeverInvoked and TestPublishGit_MaliciousCoreSSHCommandNeverInvoked prove a candidate-tracked credential.helper/core.sshCommand entry is never reached even when publishGit is pointed directly at that checkout (isolated: fake scripts, loopback address nothing listens on, no real network or credential anywhere)."
    gate: "static read + go vet type-check; behavioral proof is Principal's go test, isolated per this session's own boundary"
  - claim: defect-4-required-plan-pinned-by-id-and-digest
    state: SHIPPED
    commit: ea62f58
    check: "Gate gained RequiredPlanDigest string. Verify loads requiredPlan by RequiredPlanID as before, then refuses with ci.publish_required_plan_digest_mismatch unless localci.Digest(requiredPlan) == g.RequiredPlanDigest — a hash over the WHOLE plan struct, so pinning it transitively pins Commands/Image/WorkerSHA256 too, exactly as Principal specified, with zero new field-by-field checks needed. cmd/zeo/publish.go exposes --required-plan-digest as an explicit flag Principal supplies from the verified gate's own record — the flag itself stays acceptable for bounded first use per Principal's own ruling; runtime-test-safety-guard#4 (this stream's own prior open question) is resolved in exactly this shape, not by compiling a plan ID into the binary. TestVerify_RejectsRequiredPlanDigestMismatch proves the check."
    gate: "static read + go vet type-check"
  - claim: two-reporting-corrections-applied-to-this-packages-own-doc-comments
    state: SHIPPED
    commit: ea62f58
    check: "internal/publish/publish.go's package doc comment and PublishVerified's doc comment now state, verbatim in spirit: an unexported function is an ordinary call within this package's own call graph, not an independent authorization boundary beyond it — Defect 2 is named as the direct proof that framing was wrong. The package doc comment's opening paragraph now states RULING-437 authorizes 'exactly this narrow, explicit receipt-gated publication contract — not a generic unverified stream push' rather than the broader claim the prior revision implied."
    gate: "read, grep for the two corrected phrases"
  - claim: isolated-gate-defect-group-1-five-malformed-digest-fixtures-repaired-from-a-proven-valid-baseline
    state: SHIPPED
    commit: ea62f58
    check: "The five 62-character hardcoded 'c'/'f' digest literals Principal cited by exact line number (206, 223, 243, 261, 399 of the PRIOR revision) are gone — mechanically confirmed, not eyeballed: a Python scan of every quoted run of 10+ [a-f0-9] characters in the new file finds exactly two hand-typed hex literals (WorkerSHA256/Image in testPlan, both exactly 64, correct) plus one deliberate 40-char wrong-SHA override (TestVerify_RejectsHeadMismatch, correct length for shaPattern); every other digest value in the file is either strings.Repeat(char, 64) (exactly 64 by construction) or newFixtureRepo's REAL, git-computed bundle digest. Every negative test now derives from ONE proven-valid baseline (newHappyFixture) mutating exactly one field; TestHappyFixture_VerifiesCleanly is the explicit precondition proof every other test relies on, per Principal's own stated methodology ('prove the preconditions hold before deliberately changing the variable under test'). TestVerify_RejectsReceiptForADifferentNarrowerPlan and TestVerify_RejectsBadSignature — the two tests that PASSED FOR THE WRONG REASON before — now use the fixture's real sourceDigest, so a pass can only come from the specific mechanism each test names."
    gate: "a Python (non-Go, non-executing) character-run scan of the literal source text, plus static read; behavioral confirmation is still Principal's go test — this stream cannot run go test to confirm the fix behaviorally, and says so plainly rather than implying otherwise"
  - claim: isolated-gate-defect-group-2-non-fast-forward-fixture-repaired-against-actual-ref-topology
    state: SHIPPED
    commit: ea62f58
    check: "TestPush_RefusesNonFastForward's third clone now checks out refs/remotes/origin/master/nonff-fixture (where a fetched non-default branch actually lands after `git clone`) instead of the nonexistent local branch name refs/heads/master/nonff-fixture Principal identified as the failure. The test also now asserts the SECOND half of the property Principal named: it captures the bare remote's ref SHA before the refused push attempt and asserts it is BYTE-IDENTICAL after — refusal alone was previously the only assertion; 'nothing moved' is now checked directly, not merely implied."
    gate: "static read + go vet type-check; this stream reasoned through the full git ref topology by hand (clone-of-empty-default-branch behavior, remote-tracking ref placement, fast-forward refusal semantics) since it cannot execute the test to confirm directly"
  - claim: full-tree-build-vet-gofmt-clean-in-the-live-four-stream-shared-worktree
    state: SHIPPED
    commit: ea62f58
    check: "go build ./... → exit 0, zero output. go vet ./... → exit 0, zero output. gofmt -l cmd contracts internal → exit 0, zero output. Run against the full shared worktree at commit time, including concurrent peer work (a peer's staged-but-uncommitted internal/service/terminal_live_fleet_test.go was present in the index throughout and was NEVER touched: git diff --cached --name-only was read before commit, and the commit's explicit pathspec named only this stream's own three files — git show --stat ea62f58 confirms exactly cmd/zeo/publish.go, internal/publish/publish.go, internal/publish/publish_test.go, 915 insertions/356 deletions)."
    gate: "go build, go vet, gofmt, git show --stat — none execute a test or any repository-supplied code"
---

# SOW-4 — Publisher corrected: four operational defects and two isolated-gate test-bug groups, one candidate

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: SELF-CORRECTION)

## 0 — Two Principal messages, folded into one candidate

Principal reviewed candidate `9a9e9fca` twice in close succession: a
construction/design review (msg_22e082d0, four operational defects) and an
isolated `make verify` run (msg_d9e4a665, four leaf test failures inside
`internal/publish` itself — a distinct fault class, since neither set
waives the other). Both are folded into this one corrected candidate,
`ea62f585246be2475664526cf58bc38d51c45570`, per Master's explicit
instruction.

## 1 — The four operational defects (msg_22e082d0)

1. **Wrong allowed repository.** `AllowedRepositories` admitted
   `zeroemployeeorg/zero-employee`; ground truth is
   `rodriveracom/zero-employee`. Fixed by making `AllowedRepository` a
   `Gate` field the caller supplies (never a package constant this stream
   invents), with the ratified value used throughout the test fixtures.
2. **The destination was unbound.** The allow-list only inspected
   `requiredPlan.Repository`; `PublishVerified`'s `remote` argument was
   otherwise unconstrained. Fixed with `resolvePushURL` (reproducing git's
   own pushurl/`insteadOf` resolution) checked against `AllowedPushURLs`
   inside `Verify`, AND the stronger structural fix Principal named: the
   actual push now runs from a separate `PublisherCheckoutPath` the
   candidate never touched, with the exact verified commit fetched into it
   locally first (`fetchTarget`).
3. **The stated credential route didn't exist.** `gitOutput` stripped
   `SSH_AUTH_SOCK`/`GH_CONFIG_DIR`/`HOME` — the exact plumbing the old
   comments claimed supplied auth. Fixed by splitting into `observeGit`
   (unchanged, credential-free, used for every read) and `publishGit` (new,
   the only call carrying `PublishCredentials`), with three isolated tests
   proving the trusted override works and two candidate-local bypass
   vectors (a malicious `credential.helper`, a malicious `core.sshCommand`)
   cannot execute even when directly targeted.
4. **`--required-plan` needed a floor.** Now paired with
   `--required-plan-digest`; `Verify` refuses unless the installed plan's
   own digest matches exactly, which transitively pins Commands/Image/
   WorkerSHA256 without a separate field check.

Two reporting corrections were also applied to this package's own doc
comments, per Principal's verbatim language: "push is unexported" is now
described as a package-internal call-graph property, not an authorization
boundary beyond it; and the package doc now states RULING-437 authorizes
"the explicit receipt-gated publication contract, not a generic unverified
stream push."

## 2 — The two isolated-gate test-bug groups (msg_d9e4a665)

This is the sharper lesson. Principal's isolated `make verify` — which this
stream cannot run — found, in one pass, four failures no amount of
`go build`/`go vet` could surface:

- **Five fixtures carried a 62-character hardcoded digest literal** where
  `Request.Validate` requires 64. Three tests failed visibly; **two passed
  for the wrong reason** — their expected error (`ci.publish_receipt_invalid`)
  happened to also be what the malformed, UNRELATED field produced, so the
  test's green tick proved nothing about the mechanism it named. Principal's
  own diagnosis: "do not count those accidental passes as coverage."
- **The non-fast-forward test named a ref that never existed** on its own
  third clone (a bare local-branch name where the fetched ref actually
  landed as a remote-tracking ref), failing during setup before the
  intended refusal was ever exercised.

Both are repaired in this revision (ledger claims 6–7). The methodological
fix generalizes beyond these five fixtures: every test in this file now
derives from **one proven-valid baseline** (`newHappyFixture`), with
`TestHappyFixture_VerifiesCleanly` as the explicit, first-class proof that
the baseline verifies before any other test mutates exactly one field of
it — Principal's own stated shape for a correct negative test.

To raise confidence beyond "it looks right" without running `go test`
(still forbidden this stream), every hex-shaped literal in the corrected
file was checked **mechanically**, not by eye: a small Python scan over the
raw source text confirmed every run of 10+ hex characters is either exactly
64 (a real digest), exactly 40 (a real SHA), or produced by
`strings.Repeat` (correct by construction) — the exact class of bug that
slipped through eyeballing the first time. This is a real, if partial,
answer to the presence-versus-behavior gap Principal named; it is a static
character count, not an execution, and does not substitute for Principal's
own isolated run.

## 3 — What this stream still cannot prove

Restated plainly, because Principal's own point was that this stream's
prior report overclaimed confidence it didn't have: **this candidate has
not been run through `go test` by anyone, including this stream.**
`go build`/`go vet`/`gofmt` and the mechanical literal-length scan are the
only checks this session performed. The git-topology reasoning behind
`TestPush_RefusesNonFastForward`'s fix and the credential-plumbing tests'
expected git behavior (whether `git credential fill` fails closed with zero
helpers configured and `GIT_TERMINAL_PROMPT=0`, whether `ssh://` transport
invokes the configured SSH command before any real connection attempt) is
based on documented git behavior, reasoned through carefully, but **not
independently confirmed by execution** — that confirmation is Principal's
isolated run, named here as `open_questions#5` rather than assumed.

## 4 — Boundary held throughout

No `go test`, no repo test suite, no host runtime mutation, no forge
credential of any kind touched this session. `go build ./...`, `go vet
./...`, and `gofmt -l cmd contracts internal` all ran clean against the
full shared worktree (zero output on each), confirming no regression
against the other three streams' concurrent work — including a peer's
staged-but-uncommitted file that stayed staged and untouched throughout
(`git diff --cached --name-only` read before commit; `git show --stat`
after commit confirms exactly this stream's three files landed).

## 5 — Candidate and next step

`ea62f585246be2475664526cf58bc38d51c45570` on `master/zeoruntime-repo2`,
local only — not pushed, per the standing RULING-437 halt. Restaufwand: 1 —
Principal's isolated `make verify` on this exact candidate is the only
remaining act, and this stream has nothing further planned unless that run
also fails.
