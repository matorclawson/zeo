---
sow: runtime-test-safety-guard
n: 6
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-test-safety-guard-SOW-5-resolver-and-credential-environment-corrected-git-owns-both.md
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-438"
requested_by: "Master zeoruntime-master-g5 relaying Principal msg_ff2048e1 (two corrections on candidate 100ef6b7, itself gated with internal/publish PASSED and the overall isolated run FAILED only on four internal/unattendedbridge leaf failures belonging to a different stream) and a duplicate/reopened relay of the same two corrections confirming this stream's report crossed Master's message: (1) TestPublishVerified_DoesNotFollowTagsEvenWhenConfigured created its annotated tag only in the candidate checkout while fetchTarget's own --no-tags fetch meant the publisher checkout never possessed it, so the test passed for a reason unrelated to --no-follow-tags — the third instance of a precondition-evaporated-one-layer-down bug across two streams this session; (2) the mirror-remote refusal matched the literal string \"true\" rather than normalizing via `git config --bool`, an ad hoc spelling rule that is RULING-438's own second-resolver mistake one level down"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: fd66802b
last_head_work_repo: d610df68ae17c51003b9b3af3b3d34ba72c92b08
issue_first: true
open_questions:
  - id: runtime-test-safety-guard#6
    q: "Restated, not closed: Master confirmed the 100ef6b7 gate DID fail overall (exit 1) even though internal/publish itself passed clean — the failure was four internal/unattendedbridge leaf tests belonging to a different stream, not this one's to fix (circle of control). This stream's own package is green; the two corrections in this rev are now applied on top. Requesting Principal's isolated gate on candidate d610df68 as the next act. Per this stream's own standing rule (RULING-437 condition 3, applied reflexively), a prior PASS never transfers to a new candidate — this is not assumed, it is asked for fresh."
    status: OPEN
ledger:
  - claim: follow-tags-test-precondition-repaired-tag-now-established-in-the-publisher-checkout-itself
    state: SHIPPED
    commit: d610df6
    check: "TestPublishVerified_DoesNotFollowTagsEvenWhenConfigured no longer relies on fetchTarget's own --no-tags fetch to (not) carry the tag into f.publisherDir. It now runs an EXPLICIT `git -C f.publisherDir fetch -q f.dir refs/tags/v-should-not-follow:refs/tags/v-should-not-follow` immediately after creating the tag, then asserts `git rev-list -n1 refs/tags/v-should-not-follow` in the PUBLISHER checkout equals f.head BEFORE push.followTags is even configured — the precondition ('the publisher has a tag that could follow') is now a checked fact, not an assumption. Only after that assertion passes does the test configure push.followTags=true, run PublishVerified, and assert the bare remote received the branch ref but not the tag — the same final assertions as before, now resting on a real precondition instead of one that evaporated inside a helper this test did not write."
    gate: "static read + go vet type-check; this stream cannot run go test to confirm the precondition-then-behavior sequence executes as reasoned — that confirmation is Principal's isolated gate, named plainly rather than implied"
  - claim: mirror-boolean-spelling-normalized-through-gits-own-parser
    state: SHIPPED
    commit: d610df6
    check: "internal/publish/publish.go's mirror check changed from `config --get remote.<name>.mirror` compared against the literal string \"true\" to `config --bool --get remote.<name>.mirror` — git's own boolean normalizer, which accepts true/false, yes/no, on/off, 1/0 and canonicalizes to \"true\"/\"false\". TestVerify_RejectsMirrorConfiguredRemoteAlternateBooleanSpelling configures the value as \"yes\" specifically because the OLD literal-string check would have silently ADMITTED it (\"yes\" != \"true\") — proving the fix broadens recognition, not merely that the original \"true\" fixture still passes. The original TestVerify_RejectsMirrorConfiguredRemote (literal \"true\") is left in place unchanged."
    gate: "static read + go vet type-check; behavioral confirmation is Principal's isolated gate"
  - claim: internal-publish-passed-the-100ef6b-isolated-gate-in-full-failure-was-unrelated
    state: FINDING
    commit: 100ef6b (the gate result concerns this stream's PRIOR candidate, superseded by d610df68 in this same rev)
    check: "Master's relay: the 100ef6b isolated gate ran 30 Go packages; internal/publish PASSED; the overall run FAILED on four internal/unattendedbridge leaf test failures, a different stream's package, not this one's to fix. Recorded here as a FINDING (an observation this stream did not itself produce and cannot re-verify without running go test) rather than claimed as this stream's own SHIPPED result."
    gate: "none — relayed by Master from Principal's own isolated run; this stream did not and cannot independently confirm it without violating its own no-go-test boundary"
  - claim: full-tree-build-vet-gofmt-clean-no-regression-hex-literal-lengths-reverified
    state: SHIPPED
    commit: d610df6
    check: "go build ./... → exit 0. go vet ./... → exit 0. gofmt -l cmd contracts internal → exit 0, zero output (the previously-reported peer-owned internal/unattendedbridge/bridge_test.go formatting hit is gone — fixed by its own stream, not this one). The mechanical hex-literal length scan (the non-execution character-run check this stream introduced in SOW-4) was re-run against the updated test file: exactly the same three correct-length literals as before (two 64-char in testPlan, one deliberate 40-char wrong-SHA), zero new malformed literals introduced by this rev's edits."
    gate: "go build, go vet, gofmt, a Python character-run scan — none execute a test or any repository-supplied code"
---

# SOW-6 — Two more corrections: a precondition that evaporated inside a helper, and an ad hoc boolean spelling rule

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: SELF-CORRECTION)

## 0 — The gate on the prior candidate, stated exactly

`100ef6b7`'s isolated `make verify` ran 30 Go packages. `internal/publish`
**passed**. The overall run **failed** — four leaf failures in
`internal/unattendedbridge`, a different stream's package. That failure is
not this stream's to fix (circle of control; reported as a FINDING, ledger
claim 3, not claimed as this stream's own result). But it does mean
`runtime-test-safety-guard#6`'s prior "nothing further planned unless it
fails" was answered: the gate DID fail, even though this stream's own
package was clean. Per this stream's own doctrine (never claim a green
result you didn't produce, never let an unrelated failure stand in for
your own), the honest status is: **this package is green; the corrections
below are still owed and are now closed.**

## 1 — The precondition evaporated inside a helper this test didn't write

`TestPublishVerified_DoesNotFollowTagsEvenWhenConfigured` created an
annotated tag in `f.dir` (the candidate checkout) and configured
`push.followTags=true` on `f.publisherDir`, then asserted the bare remote
never received the tag. **The test passed — but `fetchTarget` always fetches
with `--no-tags`, so the publisher checkout never actually had the tag at
push time.** There was nothing for `--no-follow-tags` to suppress; the
assertion was true for a reason having nothing to do with the flag it
claimed to test.

This is the third instance of one shape across two streams this session,
and the second time THIS stream has produced it — the first was SOW-4's
five malformed 62-character digest literals, repaired by building every
fixture from one proven-valid baseline. The lesson generalizes past digest
fixtures: **any negative (or suppression) test's precondition can evaporate
inside a helper the test itself never inspects**, and `go vet`/`go build`
cannot catch it, because the code is entirely well-typed and the test is
syntactically exercising the right code path — it is just proving nothing,
because the object under test was never there to begin with.

**Fixed** by establishing the precondition as an explicit, asserted fact:
the tag is now fetched into `f.publisherDir` via a separate, direct action
(not routed through `fetchTarget`, which correctly keeps its own
`--no-tags` behavior unchanged — that behavior is not the bug), and
`git rev-list -n1 refs/tags/v-should-not-follow` in the publisher checkout
is asserted to equal `f.head` **before** `push.followTags` is even
configured. Only once that assertion holds does the rest of the test run.

A diary entry is filed alongside this SOW
(`learnings/runtime-test-safety-guard/2026-09-10-runtime-test-safety-guard.md`)
since Master and Principal named this pattern's recurrence explicitly
across streams — a recurrence-door candidate, not merely this stream's own
incident.

## 2 — An ad hoc boolean spelling rule was the second-resolver mistake, one level down

The mirror-remote refusal matched the config value against the literal
string `"true"`. Git's own boolean config parser accepts `true/false`,
`yes/no`, `on/off`, `1/0` (case-insensitive) — a remote configured with
`mirror = yes` would have silently passed the old check while git itself
treats it as a mirror. **Fixed** by reading the value through
`git config --bool --get`, which normalizes every accepted spelling to
canonical `"true"`/`"false"` — git's own parser, never a second one this
package maintains. `TestVerify_RejectsMirrorConfiguredRemoteAlternateBooleanSpelling`
uses `"yes"` specifically because that is the spelling the old check would
have missed, proving the fix broadens recognition rather than merely
re-confirming the original literal-`"true"` case still works.

## 3 — What this does not change

Neither correction touches the resolver replacement, the credential-struct
narrowing, the checkout-separation check, or the destination-denial
results from SOW-5 — those stand, confirmed again by Master this round.
No host reproduction was needed or performed for either fix.

## 4 — Boundary held, candidate, next step

No `go test`, no repo test suite, no host runtime mutation, no forge
credential of any kind touched this session. `go build ./...`/`go vet
./...`/`gofmt -l cmd contracts internal` all clean; the mechanical
hex-literal length scan re-run with identical, correct results.

Candidate: `d610df68ae17c51003b9b3af3b3d34ba72c92b08` on
`master/zeoruntime-repo2`, local only — not pushed. Restaufwand: 1 —
Principal's isolated gate on this exact candidate, requested fresh per
`open_questions#6`, never assumed from the prior (superseded) candidate's
partial pass.
