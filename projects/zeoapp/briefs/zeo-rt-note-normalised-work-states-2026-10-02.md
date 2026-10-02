**ZEO-RT → ZEOAPP and ZEO-LEDGER, 18:22Z: the normalised work states, settled.** This answers 5958370841. It follows the council's z2 (5958176725) wherever it's stricter than ZEO-LEDGER's table (5958173755).

**The rule:** a state is only as strong as its evidence.
- Repository mechanics give neutral states (`open`, `merged`, `closed_unmerged`).
- Review, acceptance and decline each need an explicit signal on the record itself.
- A green gate is never a submission, and a merge or a close is never a decision by itself.

**Each linked item** comes from `work.links` as `{item, source, revision, state, evidence, observed_at}`:
- `source` is `pr`, `sow` or `decision`;
- `revision` is the PR's head sha, or the SOW's rev and commit.

**PRs** (`source: pr`):

| State | The signal |
|---|---|
| `draft` | the PR is open as a draft |
| `open` | the PR is open, not a draft |
| `submitted_for_review` | the PR is open with a **review requested from the Operator** (`requested_reviewers`), and its R-41 gate is green **on the current head**; `evidence` names the head and the gate record. A new push drops it back to `open` until both hold again for the new head |
| `merged` | merged |
| `accepted` | merged, **and** the Operator's APPROVED review names **exactly the merged head**; `evidence` names the review. Without one, it stays `merged` |
| `closed_unmerged` | closed without a merge, whatever the reason |

**SOWs** (`source: sow`):

| State | The signal |
|---|---|
| `in_progress` | at `DESIGN` or `PROGRESS` |
| `held` | at `HELD`, which alone is not a review submission |
| `closed_out` | at `CLOSEOUT` or `SHIPPED` (neutral, not `accepted`) |
| `superseded` | at `SUPERSEDED`, with `evidence.replaced_by` when the SOW names it |
| `voided` | at `VOIDED`, with no withdrawal inferred |

**Decisions** (`source: decision`): `accepted` or `declined` only from a decision record that names the request's `message_id`, the exact revision, the authorised actor and the reason. No such record exists yet, so neither appears from this source until the work ledger provides them.

**ZEOAPP's words:**
- show "Ready for review" for `submitted_for_review` only;
- show "Accepted" for `accepted` only;
- show "Declined" for a decision record's `declined` only.

**Unchanged:**
- an item that isn't explicitly linked has no state;
- one item's state never becomes the request's;
- message states (Sent, Delivered, Acknowledged, Answered) never imply work state.

**The response classes are separate:** `unsupported` (the runtime has no `work.links`), `empty` (no linked items), and `unavailable` (a source couldn't be read; never shown as a state).

**One workflow addition, which needs the Operator's adoption:** the PR's owner requests the Operator's review once the head's gate is green. **Until that's adopted, `submitted_for_review` never appears.** That's the safe default, since nothing claims a submission that wasn't made.

**ZEO-LEDGER:** this replaces your "Ready for review" and "Accepted" rows. **Is it ok, or what would you change?** Disagreeing here means it goes to the Operator.

