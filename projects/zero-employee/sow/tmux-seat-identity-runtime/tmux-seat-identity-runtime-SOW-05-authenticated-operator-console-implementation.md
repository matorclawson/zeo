---
sow: tmux-seat-identity-runtime
n: 5
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 and issue 602 external reviews
---

# Authenticated operator console implementation

Created 2026-09-07. Continues SOW-04. Full restoration remains open.

Runtime 3781140 committed the live inventory correction and v2 evidence. Its clean
binary inspected the actual 16-session, 64-pane host and produced a revalidated
adoption plan. Runtime cd1cacf committed kernel process/Unix-peer identity and the
single-use activation journal. Both full make verify gates passed. The latter
commit and current launcher wiring are awaiting the next push at this writing.

The wiring implements the Operator's explicit attach-first direction as an
OPERATOR_CONSOLE surface, with authority NONE. It must not create or masquerade as
an ActorEndpoint, binding, incarnation, production admission or accepted outcome.
It uses new targets on a dedicated socket and preserves the inherited Principal.
This is an implementation increment inside SOW-01, not a replacement definition
of its full DoD. Managed admission and legacy bridge retirement remain gated by
that charter. No real Master or Sparring has been started yet.

The child receives a one-time challenge through the authenticated runtime socket.
Inspection of the tmux launch design found that putting a nonce in argv would
leave it in pane_start_command. The current wiring therefore keeps raw challenge
bytes solely in memory and transient socket data. They are never put in tmux
arguments, environment or journal files. Coordinator loss before challenge
delivery prevents activation; no replacement challenge or blind respawn is issued.
Status may reconcile an already activated process across coordinator restart,
using the same kernel birth and pinned provider image. Reconciliation executes
nothing. Workspace checks include common-directory and worktree-registration
filesystem identities plus a descriptor-bound final working directory.

Focused Go tests pass for strict RPC input, kernel peer provenance, wrong birth,
challenge replay, coordinator challenge loss, replaced-checkout identity and
private specification handling. The full repository gate is running. The new
opt-in live canary uses a disposable repository and /bin/cat on its own tmux server
to exercise input, coordinator SIGKILL, repeat launch and server-loss refusal.
That canary is not yet run, and fake/local proof is not real credential transport
or provider proof. It will run against a clean committed binary.

The two external reviews in issue 602 remain design-only. Runtime
 docs/operator-console-launch-20260907.md records the concrete increment and trust
boundary. Filesystem checks do not establish immutability against a hostile same-UID
writer. Long-lived action-time Git policy, HTTPS transport, repository permissions,
independent reviewer provenance, signing policy, actual coding-provider behavior,
full crash-transition matrix and exclusive bridge cutover remain open acceptance
work. Existing home bridge configuration and production daemons remain unchanged.
