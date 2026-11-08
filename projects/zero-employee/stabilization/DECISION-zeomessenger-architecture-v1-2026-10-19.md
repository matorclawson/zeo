**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect at about 02:35 UTC on 2026-10-19, recorded as binding. Written at 02:38 UTC.

# DECISION: zeomessenger architecture: stable identity, bounded sync, safe retries, topics; then Hetzner (v1)

**Why (his words):** "identity depends on a terminal label, and checking for new mail downloads historical content. Both deserve permanent fixes before Hetzner. Moving the same behaviour to a server would preserve the problems." The patterns come from Slack, Matrix, Telegram and Zulip, applied to zeomessenger, not as reasons to replace it.

## 1. Identity: a stable id; names are labels (Slack)
| Field | Purpose | Changes when a terminal is renamed? |
|---|---|---|
| `seat_id` | stable organisational identity | No |
| `assignment_generation` | the authorised current holder | No |
| Mailbox aliases | human-friendly delivery addresses | Only if explicitly changed |
| Display name | the repository-plus-role label (naming v3) | May change |
| tmux session name | terminal organisation | Freely |

- **zmsg gets identity from an authenticated runtime binding, never from tmux.** An env var or config file may SELECT a binding; the server verifies the credential behind it.
- **Aliases** are migration support, not the fix.
- **"Did you mean?"** suggests permitted recipients and never substitutes one silently. An ambiguous name returns candidates.
- **Acceptance:**
  - renaming the terminal while the actor runs leaves mail uninterrupted;
  - a terminal launched with someone else's mailbox name gains no access.

## 2. Bounded history (Slack) and incremental sync (Matrix)
Distinct operations:
- **Inbox overview:** counts plus a bounded page of SUMMARIES (sender, subject, short preview, thread id, timestamps, action status; never whole reports).
- **Message retrieval:** one body.
- **Thread retrieval:** a bounded page of one conversation.
- **Sync:** events since the client's saved cursor.
- **Pending obligations:** what still needs an acknowledgement or action.

Rules for those operations:
- **Defaults** (starting points, not measured claims): 50 summaries per page and a hard response-size ceiling. They are enforced AT THE DATABASE QUERY AND THE RELAY, before bodies are read or serialised. A client-side cap applied after downloading 21.7 MB fixes nothing.
- **Two cursors, both server-issued and sequence-based (never timestamp-only):**
  - a pagination cursor, to continue browsing one result set;
  - a sync cursor, to fetch the changes after a recorded position.
- **What sync carries:** acknowledgement changes, edits and other relevant events, not only new messages.
- **Fetching or syncing NEVER marks read, acknowledges, or completes an obligation.**

## 3. Recovery from missed updates (Telegram)
- **Durable cursor:** persist received events and the new sync cursor in ONE local transaction, and reconnect from the last committed cursor.
- **Deduplication** by stable identity.
- **Expired cursor:** reported explicitly, with a bounded resynchronisation path.
- **Live notifications** prompt a sync; they are never the only copy of a message.
- **One host-side sync component** keeps local state for its authorised seats, with access separation. Agents do not each download their backlog.
- **For agents:** check summaries, select the actionable ones, then fetch the relevant bodies and thread context. Never inject a whole unread archive into a model turn.

## 4. Topics (Zulip)
- **The hierarchy:** project (e.g. zeomessenger), then topic (e.g. "Inbox timeout remediation"), then messages. Each topic carries linked records (SOW, ruling, PR, deliverable) and requests (explicit obligations with an owner and a deadline).
- **Stable topic ids; titles may change.** Message ids are preserved when a discussion is split or moved.
- **The inbox shows** conversations with new activity, plus separate views: **Needs acknowledgement**, **Needs answer**, **Overdue**. One blocking request must never hide under a hundred informational messages.
- **Follow and mute** control notifications only. They never cancel an assigned obligation. Resolving a topic never establishes that a SOW was accepted.

## 5. Safe retries (Matrix transaction ids)
- **Every mutating command** (send, ack, answer) carries a retained operation id:
  - same id with the same payload returns the previous result;
  - same id with a different payload is rejected as a conflict;
  - an unknown outcome is queried or reconciled before anything new is created.
- **A CLI restart** must not lose the operation id. This is transport recovery; it never replays the agent's underlying work.
- **Already acted on:** the Architect's 02:28Z "rerun any mail command" was corrected at 02:38Z to "rerun reads only; check before resending".

## 6. Separate the service fixes from the desktop install
The permissions behind the keychain unlock and the privacy dialogs must each be explained exactly. A server-side query fix must not depend on an attended desktop install. Separate:
1. relay query limits and response bounds;
2. the protocol and alias compatibility;
3. the zmsg client changes;
4. the signed desktop integration and its permissions.

Compatible server improvements ship first. Old clients keep working through a defined transition. The desktop install happens ONCE, with each permission explained.

## Work order (binding)
1. **Bound inbox queries and response sizes AT THE SOURCE** (the relay and the store).
2. **Remove tmux-derived identity;** keep aliases for compatibility.
3. **Verify safe retries and cursor recovery.**
4. **Topics and explicit action views** on those foundations. The SOW-25 threads work becomes this.
5. **Hetzner cutover only after** backup and restore, and client reconnection without lost or duplicated operations, are proven. Hetzner PREPARATION (BUILD0, the install packet) continues in parallel.

The cutover preserves mailbox ids, message ids, pending obligations and operation history, with one authoritative writer during migration.

**The two acceptance tests:**
- an idle inbox check stays small and fast whether the seat has ten historical messages or a million;
- renaming a terminal never interrupts organisational communication again.

## Owners
- **zeomessenger-maintainer (mail: zeomessenger):** the architecture owner for all six. It writes the design note (operations, cursors, operation ids, topics, the identity binding, the transition plan) by 06:00Z, then implements in the work order.
- **zeoruntime-maintainer (mail: zeo-rt), the relay owner:** item 1 at the relay, a bounded summary listing with pagination and sync cursors at the query; a source PR date by 06:00Z.
- **zeoruntime-seats-maintainer (mail: zeo-rt-seats):** the authenticated runtime binding that zmsg selects (item 2), with the seat registry.
- **zeocouncil-maintainer:** reviews the design note and each slice.
- **Register:** row C23. C1 (Hetzner) cutover acceptance gains the item 5 conditions.
