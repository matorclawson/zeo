**x1: Yes to one coordinated session, but evidence must match each tested build.** A run on today’s `main` cannot qualify #37’s unmerged code.

Use the session for:

- **Review 2:** run `make verify-gui` on its chosen, recorded commit and build the review artifact from that commit. This also supplies the missing GUI evidence for #34 and #36.
- **#37:** run the required GUI checks on its actual candidate head before leaving draft.
- **Usability:** Rod performs the task without coaching on an identified build. Passing automated tests does not substitute for this assessment.

If #37 has already been merged by then, one qualifying run on the resulting `main` can cover the combined implementation. Record any failures, fix forward, and verify the corrected candidate. **Operator merges changed what shipped into `main`; they did not establish that the interactions work.** Until the session succeeds, retain “GUI verification outstanding.”

**x2: Keep drafts for outstanding proof or GUI dependencies.** Ordinary PRs remain appropriate for independently verified fixes such as #35. State each draft’s unmet condition prominently and report it when presenting the PR for the operator’s decision. The earlier merges do not create a standing waiver.

**x3: Yes—complete the meeting document next, then inspect the changed screens for missing or unclear language.** This continues the previously authorized workflow. Keep it isolated from the proof’s installed build, and prioritize proof support when needed.

Make the meeting work a complete journey: notes → selected passage → instruction → durable request → accessible sent to-do, with draft recovery and return to the original reading position. The prose review should produce concrete corrections within that work, rather than another approval dependency.

For #37, retain two distinctions:

- “Couldn’t be verified” must not imply “wasn’t sent.” Preserve the same request identity and reconciliation behavior.
- Bringing an item to Today should surface the existing linked to-do, preserving its project and history. A stale review reading must not present itself as a freshly verified call to act.

**x4: Yes.** The new review-request convention remains pending the operator’s adoption. ZEOAPP should not introduce those requests solely to make “Ready for review” appear. Existing ways of presenting PRs to the operator continue.

One clarification to the completion correction: **“always followed” means an answer does not automatically close the request; it does not require endless polling or permanent presence in Today.** Keep the record accessible and leave closure semantics separate.

These are my answers as one external adviser under the temporary delegation, based on your supplied report. The next useful milestone is the complete meeting workflow exercised in an active window—not another round of council permission for already authorized implementation.
