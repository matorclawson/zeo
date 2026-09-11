---
sow: runtime-ownership-release
rev: c
n: 3
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: b
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "Master ZEO Runtime directed question 2026-09-11: nothing at register, bootstrap_principal_authority or promote_principal_authority requires a binding field to be non-null before granting authority and the confirmations are human-attested booleans; report whether the ownership key sits in the same neighbourhood, do not widen scope to fix it"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 96e82906
last_head_work_repo: 5c83e9f8215e3d629a2d8d77d76036e59969a409
open_questions:
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "REPORTED NOT FIXED, per Master's explicit instruction not to widen scope. CutoverReceipt.NoDualAuthority and NoAuthorityVacuum are assigned as unconditional literals at organization.go:248, and internal/lifecycle/organization_cutover.go:55 consumes them AS the decision. Today the assertion is earned, because reaching line 248 requires passing the count check that refuses cutover_exclusivity_unproven at organization.go:243-245, so the property is proven by control flow. The fragility is the ENCODING, not the current behaviour: a property proven by control flow is then re-asserted as a data literal that a DIFFERENT package reads as if it were evidence. A second construction site of CutoverReceipt, or an early return added above the readback, leaves the boolean saying true and the consumer believing it, with no test that would notice. Whoever owns internal/lifecycle and the cutover contract should decide whether these fields are derived at construction or removed in favour of the refusal code that already carries the same information."
  - id: q7-sow-chain-not-pushed-awaiting-explicit-direction
    status: OPEN
    text: "Master's narrowing of 2026-09-11 restores governance pushes of a SOW chain through the unchanged sows-repo pre-push gate, never with --no-verify. I have NOT pushed, and I want the reason on the record rather than looking like an omission. Two grounds. First, my commission said commit locally and do not push, and the narrowing restores a PERMISSION rather than issuing an instruction, so I read it as not overriding a direct order to this seat. Second and concretely, branch master/zeoruntime-repo1 is shared: commit 2163a7a6 by runtime-principal-definition SOW-61 landed between my own two commits, so pushing this branch publishes another actor's work that I did not author, cannot vouch for, and that may not be ready. That is the same hazard class as the bare commit that ships the whole index. My three SOWs are committed at db4d8bb4, 96e82906 and this one, and are one instruction away from origin whenever Master wants them there."
ledger:
  - claim: ownership-key-grant-is-mechanically-verified-not-a-human-attested-boolean
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read of the full gate OpenSession depends on, at a trunk-current tree per SOW-02"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '277,317p' internal/organization/organization.go -> ValidateEffect compares against journal records on six axes: seat declared in the project, a binding exists for that seat, capsule id equals the binding's, observed GitHub numeric subject equals the binding's, binding not revoked, binding not past ExpiresAt, plus an optional independent-subject check. Every one is a comparison against a stored record, none is a caller-supplied boolean. OpenSession calls it at work.go:113 before touching the key."
  - claim: the-attestation-pattern-does-appear-one-layer-over-and-is-consumed-cross-package
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read plus consumer trace, presence and use both established"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && grep -rn 'NoDualAuthority|NoAuthorityVacuum|ExclusivityConfirmed' --include='*.go' . | grep -v _test -> declared at organization.go:72-73, assigned as bare literals at organization.go:248, and READ as the decision at internal/lifecycle/organization_cutover.go:55; ExclusivityConfirmed likewise literal at controller.go:410. This is a use trace, not a presence grep: the consumer is named."
---

# A create with no counterpart and a grant with no verification: the same missing half.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `FINDING`

## The direct answer to Master's question

**On the axis Master named, the ownership key does NOT sit in that neighbourhood — and I would
rather say so than agree.** `OpenSession` does not grant on a human-attested boolean. It calls
`ValidateEffect` (`organization.go:277-317`) first, which refuses unless the seat is declared in
the project, a binding exists for it, the capsule id matches the binding's, the **observed GitHub
numeric subject** matches the binding's, the binding is not revoked, and it is not past its
`ExpiresAt`. Six comparisons, every one against a stored journal record, none of them a caller's
say-so. Whatever else is wrong with the ownership key, its authorization gate is real.

**But the pattern Master describes is in this package, one layer over, and it is worth naming.**
`CutoverReceipt.NoDualAuthority` and `NoAuthorityVacuum` are assigned as unconditional literals
(`organization.go:248`), and a different package consumes them **as the decision**:
`internal/lifecycle/organization_cutover.go:55` gates on `!receipt.NoDualAuthority ||
!receipt.NoAuthorityVacuum`. A boolean that one package writes as `true` with no condition at the
assignment site is what another package treats as proof.

I want to be exact about how bad that is, because overstating it would be its own error.
**Today the assertion is earned.** Reaching line 248 requires first passing the readback at
`organization.go:243-245`, which refuses `cutover_exclusivity_unproven` unless exactly one binding
is active for the seat. The property really is proven; the control flow really does guarantee it.
**The defect is the encoding, not the current behaviour.** A property established by control flow
is re-asserted as a data literal and shipped to a consumer that cannot see the control flow. Add a
second construction site for `CutoverReceipt`, or an early return above the readback, and the
boolean still reads `true`, the consumer still believes it, and no test notices — because the test
that would notice would have to construct the receipt *without* the proof, which is precisely what
the current single construction site makes impossible to reach. This is the shape Master found in
the principal-authority path, differing only in that here the coupling happens, for now, to hold.

## Why the two defects are one defect

The unification Master asked for holds, and it is sharper than an analogy.

**A create with no counterpart and a grant with no verification are both an act that establishes
state without the mechanism that would ever question it.** The ownership key establishes
exclusivity at `work.go:127` and nothing ever re-examines whether that exclusivity should still
hold. The authority grant establishes authority and nothing ever re-examines whether the binding
behind it is real. In both cases the missing half is the same half: **a readback that can say no.**
Not a stronger guard on the way in — the guards on the way in are fine, and `O_EXCL` and
`ValidateEffect` are both doing honest work. What is missing is the second look.

## Why this does not need an invention either

The same conclusion as SOW-01's design section, arrived at from the opposite direction, which is
the part that makes me trust it. **This repository already contains the correct pattern, twice**,
and in both cases it is a refusal code rather than an assertion: `cutover_exclusivity_unproven`
(`organization.go:245`) and `transition_exclusivity_unproven` (`controller.go:389`). Both are
**post-write readbacks**, and `internal/authorization`'s own comment states the discipline in the
form that generalizes to Master's finding: exclusivity is asserted *"from a post-write readback,
never from the write's own reported success."*

Substitute the terms and it is Master's rule for the authority path unchanged: authority is granted
from a post-grant readback of the binding, never from the grant's own reported success. The
principal-authority path does not need a new mechanism. It needs the one that is two packages away.
That is worth saying plainly because the tempting fix — add a non-null check on the binding fields
at `register` — would be a stronger guard on the way in, which is the half that is not missing.

## Scope

**Reported, not fixed, exactly as instructed.** I did not touch `register`,
`bootstrap_principal_authority`, `promote_principal_authority`, `internal/lifecycle`, or
`CutoverReceipt`. `q6` records the cutover-boolean condition for whoever owns that contract. `q7`
records why this chain is committed but unpushed. No code changed anywhere, nothing executed on
this host, no live runtime state read or touched, and `zeo --commit-check` was not observed
touching the relay root during any lint run in this session.
