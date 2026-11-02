**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Amends:** DECISION-operator-2026-10-23-org-consolidation-decisions-v2.md

# Operator clarifications for executing Track C (2026-10-23 at about 13:4xZ)

"Proceed with Track C. We do not need another comprehensive plan revision before execution."

1. **The zbs recovery test is contained.**
   - The original transcript stays unchanged.
   - A supported fork, export or resume mechanism is preferred. A derived transcript is a recovery artifact with recorded provenance.
   - Tests run without production credentials, mailbox access, wake loops or writable production workspaces.
   - Structural checks are not behavioural proof. The retained process's handover acknowledgment stays essential.
2. **Reviewer independence.**
   - Each review records the authoring actor and session, and the separately assigned reviewing actor and session.
   - A different seat name, or a restarted author session, does not establish independence.
   - Shared vendor-account use does not by itself make two agents the same reviewer.
   - Account separation applies where an existing policy requires it; it is not a new universal prerequisite during consolidation.
3. **The seat verification is bounded.**
   - Each seat gets a checkpoint, through its existing authorized wake path. A seat that doesn't respond is reported as unresponsive or blocked, with an owner and a next action.
   - Modified and untracked work is preserved before recovery; an ordinary stash doesn't capture everything.
4. **Dependencies are separate from sequencing.**
   - State whether PR 82 blocks the identity work technically, or only has priority for the same maintainer.
   - Registry preparation, compatibility work and other independent tasks continue. Consolidation does not wait on the shadow deployment.
5. **Generated configuration is validated before it's applied.**
   - Check for duplicate stable ids, conflicting aliases, ambiguous mailbox destinations and duplicate worker launch targets.
   - Portals reference existing workers; they never create additional agent sessions.
   - Confirm mailbox continuity and wake routing after each affected rename or move.

The Fetch and Creator decisions stand, within their compatibility boundaries; the broader restructuring is not reopened. Updates keep "requested", "implemented" and "verified in use" distinct. Next milestone: a usable consolidated workspace with preserved work and reliable routing.
