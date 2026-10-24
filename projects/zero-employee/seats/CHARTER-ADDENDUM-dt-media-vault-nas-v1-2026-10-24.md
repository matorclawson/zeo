**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** ACTIVE

# Addendum to the dt-media-vault-maintainer charter: the NAS (operator, 2026-10-24 about 14:20Z)

Adds to section 3 of `CHARTERS-four-new-seats-v1-2026-10-24.md`; nothing there is replaced.

## What the operator said

- The NAS is **rodnas**, a **UGREEN** NAS.
- It is **usually powered off, to protect it**. It is reachable over **Tailscale**. The operator brings it online when the seat needs it.
- It has **several user accounts** already.
- The seat decides the access strategy: for example, whether it gets a separate NAS user of its own, and how that user is limited.

## What the seat delivers on this, inside its first design memo

1. **An access strategy**, for the operator's approval. It answers at least these questions:
   - Which NAS account the seat uses. A dedicated account is the expected default.
   - Its rights: read-only for discovery. Any write right is separate, limited to named folders, and granted only for an approved plan.
   - How the seat reaches rodnas over Tailscale.
   - How a credential is held: only through ZEOconnect, never in a file, a message or a log.
   - What happens when the NAS is off. The seat asks the Architect, who asks the operator; it never waits silently.
2. **The protection plan** for the data before any write is ever allowed: snapshots on the NAS, if UGREEN's system offers them; the off-site copy first; restore tests.
3. **A first read-only session**, written as an exact plan the operator approves. It states the time window, the commands (read-only), what is recorded, and where. Inventories stay private.

## Unchanged and binding

- The seat never deletes, moves or renames anything on the NAS.
- Every change is a written plan the operator approves, with a dry run first.
- Duplicates are reported, not removed.
- Nothing about personal files goes into the public repository.
