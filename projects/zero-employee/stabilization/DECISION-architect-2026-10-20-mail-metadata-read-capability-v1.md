**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Architect ruling, 2026-10-20 about 06:15Z: Messenger adds the capability mail.metadata.read; the council approves each reader

Asked by zeomessenger (msg-zeomessenger-metadata-read-capability-20261020, ZEOMESSENGER-SOW-26) for zeocontrolling, after the operator steered zeocontrolling to observe the org instead of asking seats (observer pattern; controlling instruments).

## Ruled: yes, bounded

1. **Capability:** `mail.metadata.read`. It is read-only and incremental (a cursor or a since-time), never a full export by default.
2. **Fields:** message id, thread id, sender, recipient, priority, `sow:` value, created, delivered and acknowledged times, and delivery state. **Never:** bodies, attachments or credentials. Subjects are excluded in the first version, because they often summarize the body; a reader that needs them asks again with a reason.
3. **Granted per reader**, through the existing approval mechanism. **The council is the approval authority** for each grant, as for `mailbox.provision` (DECISION-operator-2026-10-20-seat-onboarding-and-mailbox-provisioning-v1). The first reader is zeocontrolling.
4. **Each read is logged** with the reader, the cursor range and the count.
5. **Interim:** the text store (`zmsg changes --since TIME`, bounded at about half a day). **Native:** the SQLite store's sequence cursor. Both put the same grant check in front.
6. File readability by the shared macOS user remains access, not permission. No reader uses the files directly once the capability exists.

## Owners

zeomessenger builds it; zeocontrolling may contribute a flag (requester implements); the council reviews the PR and the grant; the Architect tracks it.
