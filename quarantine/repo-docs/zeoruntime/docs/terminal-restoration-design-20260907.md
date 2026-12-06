# Terminal restoration design — 2026-09-07

Status: ACTIVE. Operator authorization: implement, test, publish for external review,
and restore Master and Sparring. This is an implementation sequence within the full
TMUX seat identity charter, not a replacement for its acceptance criteria.

## Ground

Runtime main is 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Its recovered
internal/terminal package observes an explicitly selected tmux server and persists
immutable plans but has no CLI. docs/terminal-adoption.md documents this limitation.
internal/lifecycle/controller.go RegisterEndpoint refuses unmanaged interactive
endpoints and verifies organization bindings for active managed endpoints.
The installed production daemon returned an empty endpoint list on 2026-09-07.
An empty endpoint list is not evidence of empty historical bindings or reservations.
The inherited Master and Sparring panes were idle shells; Principal is live and must
be preserved. Pane metadata supplies no account or organizational authority.

## Implementation sequence

1. Expose inspect, plan, and status using the existing terminal package. Require an
explicit canonical socket and store root. Obtain provenance from the executable.
Never register a lifecycle endpoint, mutate tmux, or upgrade UNKNOWN credentials.
2. Maintain host-configured credential profiles with explicit account, provider,
workspace and executable references. Construct a child environment from a bounded
allowlist. Validate ownership, modes, symlinks and executable digests. Verify GitHub
API, SSH, HTTPS and authorship separately; suppress secret-bearing error output.
3. Add durable launch intent, nonce-bound child activation and idempotent recovery.
Bind socket/server generation, pane/process identity, profile and workspace before
provider startup. Refuse occupied or changed targets. Preserve unknown resources.
Closing or disconnecting the terminal client must leave the actor running.
4. Integrate managed provider launch with existing admission, binding and incarnation
fences. A verified terminal activation is never an organizational admission. Preserve
current Principal until a separately evidenced checkpoint and cutover.
5. Run fault tests and a dedicated real tmux canary, then restore the intended seats.
Retire the local bridge only after parity and rollback evidence. External review and
GitHub branch protection remain real gates; implementation may continue during review.

## Review requests

- Is the separation between terminal evidence and managed actor authority preserved
at every operation? Can a tag, stale nonce, or restarted process bypass admission?
- Can interrupted provisioning duplicate a provider process or reclaim an unowned
pane? Does every mutation have prior durable intent and an unambiguous recovery state?
- Can inherited Git configuration, credential helpers, URL rewrites, executable or
filesystem drift change the effective account? Are each transport and authorship
checked independently without printing secrets?
- Are worktree and seat mappings explicit and recoverable, including occupied,
dirty, detached and moved worktrees? Are account observations kept separate from
repository permission and independent review evidence?

## Acceptance

The full original charter remains open until all automated gates, real canary,
transport/attribution receipts, controlled cutover and bridge rollback criteria pass.
No independent approval is inferred from the implementer reviewing their own code.
No test push uses a production repository; credentials remain in approved host stores.
