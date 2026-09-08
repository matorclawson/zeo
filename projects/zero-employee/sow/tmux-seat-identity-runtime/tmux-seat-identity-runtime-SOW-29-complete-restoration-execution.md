---
sow: tmux-seat-identity-runtime
n: 29
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: make verify exits zero; isolated live lifecycle and restoration canaries
  pass; every SOW01 requirement has a concrete implementation and explicit execution
  evidence or external credential fact
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-08 finish all restoration implementation
  before elders review
---

# Complete restoration implementation under Operator execution authority

The Operator explicitly orders all remaining implementation completed before the
elders review again. This supersedes the previous increment-by-increment review
cadence. No new issue review request will be published until implementation and
its checks are complete. Principal implements, judges and integrates the work
under standing Judge Dredd authority, preserving actual platform approval rules.

Ground: runtime185e37fd contains accepted console launch, single-use activation,
guarded Git/gh and pending cancellation, but no post-activation reservation release.
internal/terminalactivation/store.go retains claims for every state except CANCELLED;
service/terminal.go only launches, activates, cancels pending and observes. Identity
Observe currently collapses missing processes and observation errors, so it cannot
prove original-process death. That distinction must exist before retirement.

Implementation sequence, all part of this execution rather than separate review stops:
1. Add native original-incarnation absence evidence and a durable STOP_REQUESTED to
RETIRED transaction. Stop revokes guarded actions before optional tmux mutation;
recovery releases only after positive kernel evidence that the recorded root is gone.
Unknown observations retain the claim. Old IDs/nonces remain permanently fenced.
No arbitrary PID signal, unowned pane/session deletion, or workspace removal occurs.
2. Wire explicit stop/recover through authenticated RPC and CLI, with exact stored
spec/server/pane/process matching, idempotent crash reconciliation, original Principal
preservation, and real process-death tests at journal and external mutation boundaries.
3. Complete the bounded Master/Sparring workflow surface, provider readiness and team
restoration/cutover preparation with truthful provider/authentication versus authority
states; add source/install and journal compatibility/rollback preflight evidence.
4. Exercise the full portable gate and isolated live canaries, including actual
provider/transport evidence when required credentials are available. Deliver one
finished implementation and one self-contained evidence file for the elders.

The current same-UID cooperative boundary remains explicit. Guarded action revocation
is not revocation of external credentials or proof that business effects are accepted.
Original root death does not claim all external jobs/effects ended; unknown resources
are preserved, and occupied target refusal remains in force after reservation release.
The actual launchd/desktop and transport checks must be separate observed facts.
No Principal takeover, production bridge retirement or authority fabrication occurs.

An asynchronous factual question asks whether Claude login was completed after the
previous failed authentication check. This does not pause independent implementation;
no failed authentication check is retried without that fact. Full SOW01 remains the
scope reference; runtime console progress never manufactures organizational authority.
All design decisions/findings this turn are filed in this chain.
