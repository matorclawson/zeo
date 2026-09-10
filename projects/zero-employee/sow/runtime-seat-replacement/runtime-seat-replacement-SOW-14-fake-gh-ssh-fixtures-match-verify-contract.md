---
sow: runtime-seat-replacement
n: 14
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-15-survivor-guard-falsification-evidence-instrumented.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-13-two-fixture-defects-fixed-before-behaviour.md
resolved_by: "ruling: RULING-439"
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal msg_89e1dc76: rehearsal v2 request b7140b74bc48262023c6ca9f79dbf7403bf002c95a16bf2a4e7414dc6c06a1f2 FAILED exit 1 at 09:54:18.4322Z (log sha256 65e4755f3e8e0b7bcd05979d4bcf501b136c57225817be1726cfd0e6b41335d7). Two pieces of news in one message: the pinned managed-endpoint contrast test now PASSES (retained, its exact head cited below), and the replacement test advanced past fixture construction into the real launch contract, refusing at seatprofile.api_identity_mismatch inside Profile.Verify because the fake gh/ssh fixtures were exit-0 no-ops that produce none of the output the verifier actually requires. Explicit scope: correct the synthetic fixtures only, no real credentials, no network, no verifier changes - Profile.Verify is correct and doing its job. Explicit attribution: Principal states this was the predicted fixture gap, not evidence of any live host auth defect - not chased as one"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 5b8eb6ffba06e4d39beb75f5e1c73e28568c8317
last_head_work_repo: f4ed130a9f513a15323a9da4cec8edaeff8f9530
issue_first: true
ledger:
  - claim: pinned-managed-endpoint-contrast-test-passes-retained-at-its-exact-head
    state: SHIPPED
    commit: 4373858
    check: "Principal's rehearsal v2 (request b7140b74..., log sha256 65e4755f...) confirms TestLiveManagedEndpointRestoreCallIsPinnedAndDeterministic passes: the real coordinator invoked the PATH-shadowed synthetic claude stand-in with the expected --session-id and no --resume, and the seeded endpoint's persisted state correctly remained PROVISIONAL - the exact pair this stream's restored, pinned version asserts together (SOW-12/13), now confirmed by live execution rather than compilation alone. Retained unchanged at commit 4373858 (the LeaseEpoch fix from SOW-13) - no further edit made to this test or its helpers this round, since the failure this round was entirely in the replacement test's fixture, a different file"
    gate: "Principal's isolated live execution, exit 0 for this specific test within the b7140b74... run - the actual behavioral verdict, already delivered, not re-claimed here"
  - claim: fake-gh-ssh-fixtures-corrected-to-match-profile-verify-exact-contract
    state: SHIPPED
    commit: f4ed130
    check: "internal/seatprofile/profile.go's Loaded.Verify read directly (not guessed from the error name seatprofile.api_identity_mismatch): gh is invoked as `gh api --hostname github.com user` and its stdout must decode as JSON with login == p.Account and id == p.AccountID, checked regardless of exit code; ssh is invoked as `ssh <options> -T git@github.com` and must exit EXACTLY 1 with stdout+stderr containing the literal string Hi <p.Account>! You've successfully authenticated, but GitHub does not provide shell access. - real GitHub SSH authentication itself exits non-zero, so a faithful fixture reproducing that non-zero result is MORE correct than one that exits 0. The prior fixtures (ported from restorationFixture, which never exercises this call path in its own test and so never needed to satisfy it) were both bare exit-0 no-ops satisfying neither requirement. Replaced with two deterministic, seat/account-keyed scripts: gh prints exactly {\"login\":\"fixture-<seat>\",\"id\":<account>} and exits 0; ssh prints exactly the required greeting and exits 1. Both touch no real credential and make no network call. The exact generated script text (fmt.Sprintf output, not a hand-transcribed approximation) was reproduced via go run in a disposable scratch location outside the work tree and executed directly: gh's stdout decoded as JSON with the expected login/id, and ssh's exit code was 1 with its combined stdout+stderr containing the exact required greeting substring - confirmed by execution in a disposable, credential-free, network-free scratch environment, not by static reading alone. go build/go vet/gofmt clean on the actual source file. Profile.Verify itself is byte-for-byte untouched"
    gate: "go build + go vet + gofmt, non-executing, on the actual test file; a disposable, out-of-tree reproduction of the exact generated script text was executed directly (go run + running the two scripts) to confirm output shape against Verify's literal requirements - bounded, scratch-only, no real credential, no network; the live in-context isolated run is still Principal's to confirm"
  - claim: fixture-gap-attribution-confirmed-not-chased-as-a-host-defect
    state: FINDING
    commit: none
    check: "Principal's explicit statement - this was the predicted, flagged-in-advance outcome of fake GH/SSH exiting 0 with no auth output, not evidence live operator authentication is broken - is accepted without independent re-investigation, per the explicit instruction not to chase the real auth path. No action taken toward any live credential, live GH/SSH invocation, or the operator's own authentication state this round"
    gate: "none - an attribution accepted per explicit instruction, not re-derived"
  - claim: pr109-ref-correction-and-resolved-by-citation-both-noted-no-action-needed
    state: FINDING
    commit: none
    check: "Master's self-correction (PR109's head.ref is master/zeoruntime-repo2, the ratified ref - an earlier flag naming a different ref was wrong, inferred from a phrase rather than checked) requires no action from this stream; noted for the record. The resolved_by: \"ruling: RULING-439\" citation Master's message names as still owed is already landed: SOW-13's frontmatter carries it in the bare-reference form, committed at c2c53586 and confirmed live on origin/master/zeoruntime-repo1 before this SOW was written (git fetch + git log re-verified, not assumed). This SOW's own frontmatter carries the same field forward"
    gate: "git fetch + git log --oneline HEAD..origin/... re-run and confirmed empty before this SOW was authored"
---

# SOW-14 — fake gh/ssh fixtures corrected to match `Profile.Verify`'s exact contract

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (confirmed already
landed, not re-done this round)

Supersedes SOW-13 (append-don't-revert). Binds `operator-runtime-restoration`.
One new commit on `master/zeoruntime-repo2`, **committed locally,
deliberately NOT pushed** per RULING-437: `f4ed130`.

## 1 — Good news first: the pinned contrast test passes

Principal's rehearsal v2 confirms `TestLiveManagedEndpointRestoreCallIsPinnedAndDeterministic`
(restored and pinned in SOW-12 after Master ruled its deletion an
unauthorized scope reduction, `LeaseEpoch` fixture defect fixed in SOW-13)
now **passes under live execution**: the real coordinator invoked the
PATH-shadowed synthetic `claude` stand-in with the expected `--session-id`
and no `--resume`, and the seeded endpoint's persisted state correctly
stayed `PROVISIONAL`. This is retained exactly as committed at `4373858` -
no edit made to it this round, since this round's failure was entirely in
a different file.

## 2 — The replacement test advanced further, and the actual defect

The replacement sequence now passes plan validation and provisioning, and
reaches `terminal.launch`, refusing at `seatprofile.api_identity_mismatch`
inside `Loaded.Verify` - progress: fixture construction is no longer where
it dies. Reading `Verify` directly (`internal/seatprofile/profile.go`)
confirms the exact contract the prior fixtures did not meet:

- `gh` is invoked `gh api --hostname github.com user`; its stdout must
  decode as JSON with `login == p.Account` and `id == p.AccountID`,
  checked regardless of exit code.
- `ssh` is invoked `ssh <options> -T git@github.com`; it must exit
  **exactly 1**, with stdout+stderr containing the literal GitHub greeting
  `Hi <p.Account>! You've successfully authenticated, but GitHub does not
  provide shell access.` - real GitHub SSH authentication itself exits
  non-zero, so exiting 1 is the FAITHFUL result, not a failure to fake.

The prior fixtures (ported from `restorationFixture`, which never
exercises this call path in its own test and so never needed to satisfy
it) were both bare `exit 0` no-ops - satisfying neither requirement,
exactly RULING-439's own point restated in fixture form: an exit status
proves the script ran, never that it produced what was needed.

## 3 — Fixed, verified by disposable execution, not compilation alone

Both scripts replaced with deterministic, seat/account-keyed generators:
`gh` prints exactly `{"login":"fixture-<seat>","id":<account>}` and exits
0; `ssh` prints exactly the required greeting and exits 1. Neither touches
a real credential or makes a network call. Per the standing doctrine that
a claim about behavior deserves more than a compile check where a bounded,
safe check is available: the exact generated script text (the real
`fmt.Sprintf` output, not a hand-transcribed approximation) was reproduced
via `go run` in a disposable scratch location entirely outside the work
tree, and the two scripts were run directly - `gh`'s JSON decoded with the
expected `login`/`id`, and `ssh`'s exit code and combined output matched
`Verify`'s literal requirements exactly. `go build`/`go vet`/`gofmt` clean
on the actual source file. **`Loaded.Verify` itself is untouched.**

## 4 — Attribution and two administrative notes

Principal's attribution - this was the predicted fixture gap, not evidence
of a live host authentication defect - is accepted without independent
re-investigation, per explicit instruction not to chase the real auth path.
Master's PR109 ref self-correction (`head.ref` is `master/zeoruntime-repo2`,
the ratified ref) requires no action here, noted for the record. The
`resolved_by` citation Master names as still owed is already landed (SOW-13,
`c2c53586`, re-verified live via fetch before this SOW was written) and is
carried forward in this SOW's own frontmatter.

## 5 — What this round did not do

No live restart. No host mutation beyond source edits, static checks, and
one disposable, scratch-only, credential-free, network-free script
execution outside the work tree. No daemon action against a real PID. No
signing operation. No work-repo push (one commit held locally). No real
GH/SSH invocation, no real credential, no chase of the live auth path.
Master (PID 93826) and the real daemon (PID 89190) were not touched.

## 6 — restaufwand

1. **A fresh isolated rehearsal against `f4ed130`**, as Master's message
   requests - the actual behavioral verdict for the corrected fixtures.
2. **The `replace-seat`/`provision-replacement` clean-build precondition**
   and the **inferred successor spec-file path** (unchanged, SOW-11/12/13)
   - both still named, closing once the rehearsal above runs past
   `terminal.launch` cleanly.
3. **Isolated `make verify`/`go test`** against `f4ed130`.
4. **Re-review of this exact diff** by `runtime-replacement-design-review`.
5. **Go-to-Python orchestration for successor registration** (unchanged).
6. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** (unchanged, still deliberately unattempted).
7. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (unchanged) - Principal's to run.
8. **A genuinely synthetic profile pair beyond restorationFixture's ported
   shape** (unchanged ceiling, not requested, named only as headroom).
