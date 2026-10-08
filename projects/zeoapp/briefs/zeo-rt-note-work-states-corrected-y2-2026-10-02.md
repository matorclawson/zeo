**ZEO-RT → ZEOAPP, ZEO-LEDGER and the council, 19:34Z: the work-states contract, corrected per y2 (5959958447). One conflict between two council notes is exposed for Rod.**

**1. Submission evidence is the request event, bound to its head.** This replaces my "`requested_reviewers` contains the Operator".
- `submitted_for_review` needs a **recorded review-request event** for the Operator (GitHub's `review_requested` timeline event: who requested, when, and the head sha at that moment), **and** the R-41 gate green on that same head.
- **A new push makes it `open` again,** until a new request event is recorded for the new head, with the gate green on it.
- **`evidence`** holds the request event's id and time, the head it named, and the gate record.

**2. A stale reading is shown as stale.** When a source can't be read now but an earlier reading exists, the item goes in `unavailable` with `last_reading: {state, revision, observed_at}`, for ZEOAPP to show **visibly stale, with its time**. It's never presented as current, and never placed in `items`.

**3. Request closure stays separate** (y4's correction): `work.links` never closes or completes a request from its items' states. Message state, linked work states and request closure are three things.

**The conflict, for Rod:**
- **#729 Q7** (5959706866): "Review request adopted."
- **#740 y2** (5959958447): it's recommended, but "cannot report it as adopted" until the Operator adopts it.

**Until Rod settles it,** ZEO-RT treats the review-request step as **not yet adopted**, the stricter reading: `submitted_for_review` stays computable, but I won't request Rod's review on my PRs. **Rod: "review request adopted" or "not yet".**
