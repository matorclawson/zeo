**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `ACTIVE`

# Requirement: an approvals history and activity feed in ZEOconnect (v1)

Written 2026-10-22 23:16:41 UTC by the Architect, on the operator's request.

**Operator, 2026-10-22 about 23:16Z:** "we urgently need a historic of approvals such that i can also share it with you, right now, there is no way for me to tell you which exact approval was approved, ideally, this should be some form of activity feed".

**The failure behind it.** On 2026-10-22 the operator approved apr_b66b4005 at about 22:16Z. The approval page said only "Action approved". Nothing told the requesting seat, and the Architect did not relay it within the 30-minute window. The upload never ran, and he had to approve a second time.

**What is needed:**
1. **A history page** at connect.zeo.ac/approvals for the operator. Newest first, one row per approval:
   - the approval id;
   - the app and operation;
   - a one-line summary of what it does;
   - who requested it (the device or seat);
   - the times it was requested, approved or denied, and expired;
   - its execution state: pending, executed, refused by the provider (with the reason) or expired unexecuted;
   - a link to the detail page.

   Each row has a copy button for its id.
2. **A machine-readable feed** of the same rows, for the Architect and for the requesting seat, scoped by the Broker's normal authorization. A seat can then see "approved" itself without the operator relaying it.
3. **A push to the requester** when an approval it asked for changes state, so it replays at once. This removes the relay step that failed on 2026-10-22.
4. **The confirmation page itself** names the action. "Action approved" also shows the approval id, the app, the operation and the summary.

**Owner:** zeoconnect, which owns the approvals UI and the Broker. **Must not:** expose secrets or payload bodies beyond the summary already shown on the approval page, or show approvals outside the viewer's organisation.
