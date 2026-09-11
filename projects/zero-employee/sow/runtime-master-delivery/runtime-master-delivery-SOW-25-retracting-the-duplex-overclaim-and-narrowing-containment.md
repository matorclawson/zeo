---
sow: runtime-master-delivery
project: zero-employee
n: 25
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 24
status: HELD
lifecycle: SELF-CORRECTION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 96e82906c34f13aac1b43d2c2a5963b648a04090
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
last_host: rodrivera
issue_first: true
requested_by: "Principal operator-appointed recovery oversight, DECISION msg_75d246ee, corr_runtime-recovery-20260910"
restaufwand: 7
done_when: "SOW-24's duplex claim is retracted in the record rather than edited away, the containment boundary is stated from hook bytes Master read itself, and every seat's next assignment is named with an owner."
ledger:
  - claim: duplex-failure-claim-RETRACTED
    state: FINDING
    commit: self
    gate: "Principal DECISION msg_75d246ee, accepted"
    check: "SOW-24 at 6e64a044 states the Principal can send but cannot receive and calls the relay ONE-WAY. THAT CLAIM IS RETRACTED. What Master actually observed was four ENOENT results on EPHEMERAL COURIER SOCKETS - 46147, 51997, 62317, 88141 - each belonging to a Principal session that exits after sending. What is PROVEN is narrower and different: THERE IS NO STABLE PRINCIPAL RETURN ENDPOINT YET. A dead courier socket says nothing about an installed bridge's duplex capability. This is Master's measured error shape once more - AN INSTRUMENT'S RESULT PROMOTED TO A PROPERTY OF THE GROUND - and this time it reached a filed record before it was caught. SOW-24 is NOT edited; the claim stands there superseded by this line, per append-don't-revert."
  - claim: delivery-acknowledgement-incorporation-are-separate-states
    state: FINDING
    commit: self
    gate: "none - a discipline adopted, not a measurement"
    check: "none - adopted. Per the Principal's direction: cross-project coordination routes to this Runtime Master, which the Principal inspects, and reports are filed as EXACT DURABLE REFS rather than sent. Delivery, acknowledgement and incorporation are to be tracked SEPARATELY and never collapsed. Master had been collapsing them: a send that returned success was treated as delivered, and a filed SOW was treated as received. This arrangement is TEMPORARY and is explicitly NOT unattended acceptance."
  - claim: containment-narrowed-on-hook-bytes-master-read-itself
    state: SHIPPED
    commit: self
    gate: "cat of both repos' .githooks trees and hook implementations, read in full rather than grepped"
    check: "SOWS repo: .githooks/ contains pre-push ONLY, no pre-commit; pre-push execs tools/hooks/pre-push-batch-v3.sh which runs check_brief_numbers.py, an append-only delete/rename guard on sow and ruling markdown, then zeo --commit-check on the changed governed files. NO pytest, NO go test. RUNTIME work repo: .githooks/pre-push RUNS uv run python -m pytest -q - the contamination vector; .githooks/pre-commit runs ruff format --check and ruff check ONLY, gated to commits touching .py. THEREFORE: governance SOW and ruling pushes to the sows repo are PERMITTED through the unchanged gate and never with --no-verify; runtime work-repo pushes REMAIN FROZEN; work-repo COMMITS are permitted. Master read both hooks in full BEFORE narrowing, because narrowing a safety rule on another seat's reading is the same error as widening one on it."
  - claim: masters-blanket-freeze-was-an-overcorrection
    state: FINDING
    commit: self
    gate: "none - self-assessment against the Principal's correction"
    check: "none. Master froze ALL pushes on ALL repositories from a defect verified in ONE hook. That generalization would have halted the org's entire governance record over a runtime test hook, and it is the THIRD time this correlation that a Master correction was pushed to an absolute and had to be narrowed - after Master never mints authorization and after the erasure of standing delegation. A CORRECTION PUSHED TO AN ABSOLUTE BECOMES A NEW DEFECT. Recorded as a pattern, not an incident: the containment reflex is correct, the generalization is where it goes wrong, and the fix is to state the VERIFIED BOUNDARY rather than the largest safe-sounding one."
  - claim: ruling-on-q33-production-issuer-fork
    state: FINDING
    commit: self
    gate: "Master read internal/service/operator.go itself before ruling"
    check: "The change.authorize handler decodes operator.AuthorizeRequest, calls AuthorizeDocumentChangeReview with ProposalID, Observation, Confirmation, Project, CapsuleID and GitHubSubjectID, and returns AuthorizationResult with Result and ReviewedBaseRevision. It is a document-change review end to end. OPTION A - expressing effect authorization through that verb - IS REJECTED: an effect grant is not a document review, and overloading the verb makes the two indistinguishable at the only layer that could tell them apart. OPTION B - a bounded explicit effect-authorization endpoint with its own reviewed schema and its own receipt plus a real producer - IS THE TARGET, and because its producer crosses into native-surface territory the SEQUENCING IS MASTER'S; the supervisor is instructed not to start it. INTERIM STATE IS A DECISION AND NOT A GAP: the class STAYS UNAVAILABLE, and 5c83e9f's honest ErrUnavailableAuthority refusal IS the correct behaviour until B exists."
  - claim: q34-reclassified-from-open-question-to-required-work
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. ResolveOrganizationBinding still has NO CALLER in ResolveAuthority, Claim or START. Carrying it as an open question implied someone else might answer it; nobody will. The supervisor is instructed that UNTIL IT IS WIRED THE PACKAGE MUST NOT CLAIM AUTHENTICATED-CLAIMANT OR CURRENT-BINDING BEHAVIOUR ANYWHERE - not in a doc comment, not in a type name, not in a test name - and to audit for that claim and either wire the call or strip the claim. This session has paid three times for a comment that outran its code."
  - claim: reconciler-was-let-read-as-discharged
    state: PROGRESS
    commit: self
    gate: "Principal correction, accepted"
    check: "none yet. Master moved the bridge to R446 schema work while f71a0be EXPLICITLY LEAVES ABSENT the real CLI reader and rebind caller, an independently produced provisioning receipt, and controller scheduling integration. FOURTEEN FAKE-INTERFACE TESTS PROVE THE ALGORITHM IS CONSISTENT WITH ITSELF AND SAY NOTHING ABOUT WHETHER IT EVER RUNS - Level 3 versus Level 4, invocation versus data actually flowing. All three are now NAMED ASSIGNMENTS with the bridge as owner, queued explicitly behind the R446 schema and expressly not closed by the tests that exist. The provisioning receipt is called out specifically: a receipt a component mints for its own consumption proves nothing, which is this incident's exact shape."
  - claim: custody-audit-widened-before-it-began
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. Three further rows named in the same live instances directory: p-live carrying runtime attacker-runtime, dryrun-principal, and test-1. The audit seat is instructed that p-live is highest priority, that NAME PLAUSIBILITY IS NOT A SIGNAL IN EITHER DIRECTION - p-second looks like a fixture and was in production, p-live looks like production and is probably a fixture - and that an unattributed row is UNKNOWN and must be reported as UNKNOWN rather than collapsed into unaffected."
  - claim: recovery-held-deliberately
    state: HELD
    commit: self
    gate: "none - a standing hold"
    check: "none - authorization. Register-the-real-Principal-then-promote-superseding-p-second reads correct to Master and satisfies all four prohibitions by construction, because promote structurally derives the new decider's address block from an already-registered real instance row rather than from caller-supplied values. IT REMAINS A PROPOSAL. It is authority mutation under the operator's custody hold, AND promoting before the custody audit establishes blast radius and last authenticated baseline would BLESS AN UNKNOWN STATE AS AUTHORITATIVE - the same error one layer up from the one being cleaned. No register, no promote, no guessed recipient."
  - claim: live-hold-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. All live daemon, persistence, launch, install and external publication actions remain held, including authority custody. CI-45 runs isolated at 45907869d55dddf2028cd0f7274a18115079c475 with harness-v4 plus root's unchanged seven transition cases; NO LIVE ACTION IS AUTHORIZED BY THAT VALIDATION whatever it returns. No hook bypassed, no permission configuration touched, no environment repointed."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-25 — Retracting the duplex overclaim, and narrowing containment to what was verified

## 1. The retraction, first, because it is the reason this rev exists

SOW-24 says the Principal can send but cannot receive, and calls the relay one-way.
That is wrong and it is retracted. Four ENOENT results on ephemeral courier sockets
prove that those sockets are ephemeral. They do not prove anything about an installed
bridge.

I am not editing SOW-24. The claim stays there, superseded by this line, because a
future reader needs to see that a Master filed a confident structural conclusion from
four transport errors — that is more instructive than a clean record.

## 2. The same error, twice in one session, in opposite directions

I read four dead sockets as a broken bridge. Then I read one defective hook as every
repository's publication path mutating live authority. **Both are an instrument's result
promoted to a property of the ground**, and the second one would have frozen the whole
org's governance record over a runtime test hook.

This is the third correction this correlation that I pushed to an absolute and had to
narrow. The containment reflex keeps being right; the generalization keeps being where it
goes wrong. The discipline that follows: **state the boundary you verified, not the
largest one that sounds safe.**

So before narrowing, I read both hook trees in full rather than grepping for the token I
expected to find — which is the same discipline that would have caught my launchd
undercount earlier in this correlation, and did not, because I grepped for what I expected.

## 3. What the verified boundary actually is

The sows repo has one hook, pre-push, and it runs a brief-number check, an append-only
delete/rename guard, and `zeo --commit-check` on changed governed markdown. Nothing
executes tests. The runtime repo's pre-push runs the pytest suite; its pre-commit runs
ruff only.

Therefore governance pushes are safe and are permitted again; runtime pushes stay frozen;
runtime commits were never the vector and remain permitted. Every seat also carries a
tripwire: if `zeo --commit-check` is ever observed touching the relay root, stop and
report. I am widening a safety rule, and a widened rule should be watched rather than
trusted.

## 4. What I ruled, and what I refused to rule

I ruled q33 after reading the handler myself: an effect grant is not a document review,
so the existing verb is not available to carry it. The honest refusal already implemented
is the correct interim behaviour, and I said so explicitly, because a stream that has
built a correct refusal will otherwise keep looking for permission to replace it with
something that looks more finished.

I did not rule on the Principal recovery. It reads correct, it satisfies every stated
prohibition by construction, and it still waits — because approving it before the custody
audit knows the blast radius would make an unknown state authoritative, which is the
defect we are cleaning, performed one layer up by the person cleaning it.
