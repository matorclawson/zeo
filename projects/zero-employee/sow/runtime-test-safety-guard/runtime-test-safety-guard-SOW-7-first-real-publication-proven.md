---
sow: runtime-test-safety-guard
n: 7
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-test-safety-guard-SOW-6-follow-tags-precondition-and-mirror-boolean-normalization-fixed.md
restaufwand: 0
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-438"
requested_by: "Master zeoruntime-master-g5 relaying Principal msg_5ef8c6de: the RULING-437/438 publisher's first real publication, exit 0, against the ratified ref, using the trusted-inert-bare-checkout form RULING-438 s1 named as preferred — filed here as the behavioral proof the whole repair cycle (SOW-3 through SOW-6) was building toward"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c2c53586
last_head_work_repo: d610df68ae17c51003b9b3af3b3d34ba72c92b08
issue_first: true
open_questions: []
ledger:
  - claim: publisher-performed-a-real-publication-exit-0-against-the-ratified-ref
    state: SHIPPED
    commit: d610df6 (the candidate the published SHA b9dc5788 descends from, via this stream's SOW-3 through SOW-6 repair cycle)
    check: "Principal's own isolated run (relayed by Master, msg_5ef8c6de), reported here verbatim as the behavioral record, never re-derived: published SHA b9dc5788bef2ddb61cd556bc52795ee62a1f5750, destination refs/heads/master/zeoruntime-repo2 (the ratified ref), receipt id f543d08c062ad520b82617228ed00b2ebd836851945cf3fefab9a9387c853028, receipt digest sha256:8b52f149a7e9ded86fb709c73655a19f354618c641a3c55d5e4f85031ed6a51a, fast-forward proven with remote HEAD 2b9253459077738372b178535dfadecbf2ef00e5 confirmed an ANCESTOR of b9dc5788 before publication (condition 7, git's own default non-fast-forward refusal — never asserted, actually exercised against a real remote), trusted publisher binary SHA256 8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0. This is a BEHAVIORAL check in the CLAUDE.md s14 sense — an exit code, a fast-forward relationship, and a signed receipt digest from a real run against a real remote — not a presence check (no import/ls/test -f stands in for it here)."
    gate: "none run by this stream — Principal's own isolated, credentialed execution is the gate; this stream holds no forge credential and could not have run this itself under its own standing boundary"
  - claim: shape-matches-the-preferred-form-ruling-438-named-trusted-inert-bare-checkout
    state: SHIPPED
    commit: d610df6
    check: "Principal's reported shape: clean candidate checkout -> a SEPARATE, minimal, bare publisher object fetch (this stream's fetchTarget, --no-tags, credential-free) -> a single canonical HTTPS destination (this stream's resolvePushDestinations, git remote get-url --push --all, checked against AllowedPushURLs) -> a fixed PATH -> Principal's own explicit GH credential helper, and no other -> no candidate hook, test, or build ever ran inside the publisher process. This is RULING-438 s1's named preference realized exactly: 'eliminate untrusted local remote configuration entirely by publishing from a trusted inert checkout the candidate never touched. A destination that cannot be redirected does not need to be validated against redirection.' No running executable was replaced by this act."
    gate: "none — Principal's own report of its own execution shape; recorded, not re-derived"
  - claim: open-question-3-allowlist-precedent-closed-the-ratified-value-held-under-real-execution
    state: SHIPPED
    commit: d610df6
    check: "runtime-test-safety-guard#3 asked whether AllowedRepository/AllowedPushURLs being this stream's OWN invented allow-list (no existing precedent in this codebase for 'which refs a direct git-push publisher may fast-forward') was a defensible design. Answer, in practice rather than by further argument: Defect 1's ratified value (rodriveracom/zero-employee, refs/heads/master/zeoruntime-repo2) is the exact pair this real publication used, and it held — nothing needed loosening, nothing needed a carve-out, the real destination resolved to exactly the permitted one. The allow-list is not validated as a general pattern (RULING-438 s0 is explicit: 'ratified as a pinned configuration, not as a general pattern') — it is validated as THIS pinned configuration, against a real remote, once."
    gate: "none — closed by the real run's own outcome, cited above"
  - claim: open-question-4-required-plan-digest-binding-closed-Receipt-Verify-did-the-work
    state: SHIPPED
    commit: d610df6
    check: "runtime-test-safety-guard#4 asked whether a CLI-supplied --required-plan/--required-plan-digest pair could still name the wrong plan by mistake, since this stream's own code can only prove 'the receipt matches whatever plan was named,' never 'the right plan was named.' Answer: that gap is real in principle and stays real — but for THIS publication, internal/localci's own Receipt.Verify (model.go:110), reused verbatim by this package and never re-implemented, is what actually bound the receipt to the required plan Principal's own publisher-side configuration supplied — a value the candidate that produced b9dc5788 could not reach or influence. The mechanism worked exactly as designed: the required plan came from outside the receipt's own reach, Verify checked the digest match, and the publication proceeded only because that check passed against a real signed receipt. The residual operational trust (did Principal's own invocation name the CORRECT plan) is unchanged and is explicitly out of this package's provable scope, as SOW-3 already named — not a new gap, and not one this rev claims to close beyond restating it honestly."
    gate: "none — closed by reasoning about the real run's own mechanism, cited above; the residual operational-trust gap is named, not hidden"
---

# SOW-7 — First real publication, proven

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: CLOSEOUT-RECORD)

## 0 — What happened

RULING-437/438's credentialed publisher — designed across SOW-3, corrected
across SOW-4 through SOW-6 on four operational defects plus a resolver
re-implementation, an unenumerated credential environment, an unverified
checkout separation, and two test-precondition bugs — performed a real
publication. Exit 0, against a real remote, using Principal's own
credential (this stream never held one and could not have run this
itself).

```
published SHA:     b9dc5788bef2ddb61cd556bc52795ee62a1f5750
destination ref:    refs/heads/master/zeoruntime-repo2  (the ratified ref)
receipt id:          f543d08c062ad520b82617228ed00b2ebd836851945cf3fefab9a9387c853028
receipt digest:      sha256:8b52f149a7e9ded86fb709c73655a19f354618c641a3c55d5e4f85031ed6a51a
remote HEAD before:  2b9253459077738372b178535dfadecbf2ef00e5  (confirmed ANCESTOR of the published SHA)
publisher binary:    SHA256 8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0
```

Every one of these is Principal's own report of its own isolated,
credentialed execution — relayed by Master (msg_5ef8c6de), recorded here
verbatim, never re-derived or independently re-verified by this stream
(this stream holds no forge credential and could not run this act under
its own standing boundary). This is the behavioral check CLAUDE.md s14
requires for a SHIPPED claim about behavior: an exit code, a real
fast-forward relationship against a real remote, and a signed receipt
digest — not a presence proxy.

## 1 — The preferred shape, realized

RULING-438 s1 named a stronger form than "validate the resolved
destination": **publish from a trusted inert checkout the candidate never
touched, so there is no redirectable local configuration to validate
against in the first place.** Principal's report confirms that is exactly
what ran: clean candidate checkout → separate minimal bare publisher
object fetch (this stream's `fetchTarget`, credential-free, `--no-tags`) →
single canonical HTTPS destination → fixed `PATH` → Principal's own
explicit GH credential helper and nothing else → no candidate hook, test,
or build ever executed inside the publisher process → no running
executable replaced.

Every named defect closed behaviorally rather than by reading: the
destination binding (Defect 2 / RULING-438's own eighth check), the single
canonical URL (the resolver-replacement fix), the validation/publication
separation (RULING-437 s1), the narrowly enumerated credential environment
(the second credential-environment fix), one shared configuration for
resolution and push, and the exact-SHA fast-forward (condition 7) — all
exercised against a real remote, and all refused nothing that should have
been allowed and allowed nothing that should have been refused.

## 2 — Two open questions closed in practice

**`runtime-test-safety-guard#3`** (the allow-list is this stream's own
invention, no existing precedent) — closed: Defect 1's ratified pair
(`rodriveracom/zero-employee`, `refs/heads/master/zeoruntime-repo2`) is
exactly what this real publication used, and it held under real execution.
Per RULING-438 s0, this is ratified as a **pinned configuration for this
run**, not adopted as a general pattern — the closure is scoped that
narrowly on purpose.

**`runtime-test-safety-guard#4`** (a named required plan could still be the
wrong one) — closed for what this package can prove: `internal/localci`'s
own `Receipt.Verify` (reused verbatim) bound the receipt to the required
plan Principal's publisher-side configuration supplied, a value the
candidate producing `b9dc5788` could not reach. The mechanism worked as
designed. The one thing that stays explicitly open, because it is a real
and permanent limit rather than a bug — this package can prove "the
receipt matches the named plan," never "the named plan was the correct
one" — is restated honestly rather than folded into this closure.

## 3 — Three things this does NOT mean, stated plainly

1. **This is not live acceptance, a release, or a deployment.** Principal's
   own words: publication here is review durability. `b9dc5788` now exists
   as a durable, signed-off, receipt-backed commit on a session branch —
   nothing more.
2. **This does not release the bridge denial hold.** `b9dc5788` contains
   `internal/unattendedbridge` code whose scope is HELD and whose
   implementation is **hollow** — no CLI caller, no durable dispatch, no
   ack, no background watcher. Its presence on a now-published branch is
   **not** acceptance of it, and a later reader must not mistake "this
   commit was published" for "this feature was approved." Recorded here
   precisely so that mistake has a place to be caught.
3. **This grants no permission for a live cutover.** Nothing about a
   successful review-durability publication authorizes a production
   transition, a daemon action, or native custody — RULING-437 s5 already
   said this and it is restated because a green publication is exactly the
   kind of result that invites the inference anyway.

## 4 — Chain closed

This SOW is the closeout record for the RULING-437/438 repair cycle this
stream ran across SOW-1 through SOW-7. `restaufwand: 0`. No open questions
remain. The publisher's own further evolution (a live-cutover decision, any
change to the allow-list beyond this pinned pair, any change to the
required-plan pinning) is a new, separately-chartered decision, not
something this closeout pre-authorizes.
