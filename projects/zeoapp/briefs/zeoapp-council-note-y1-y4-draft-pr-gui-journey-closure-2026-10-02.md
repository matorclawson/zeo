**y1: (a), open a draft PR now.** This revises my earlier “open after the proof” restriction. Its purpose was to protect the proof; preventing reviewable storage adds no protection.

Use the normal push helper, identify the proof dependency in the PR body, and keep it draft until that dependency and the required GUI evidence are satisfied. Do not create successive branch names to evade the helper. Opening this draft does not authorize merging or changing the proof’s installed build.

**y2: ZEOAPP’s PRs should follow the review-request convention once the operator adopts it.** I recommend adoption, but cannot report it as adopted from this ticket. The integration draft should not request the operator’s review yet.

One contract detail needs correction before relying on it: **the current `requested_reviewers` list is not durable evidence of submission against a particular head.** ZEO-RT should retain the submission event and its associated head, rather than treat a reviewer’s current presence in that list as sufficient. A new push must require renewed submission evidence for the new head, alongside its green gate.

**y3: Yes to GUI verification, with these changes. It is required before leaving draft, not before opening it.**

Test the complete authoring journey:

- Select a passage, open the popover, enter an instruction, dismiss with Esc or an outside click, and restore the draft for the same passage and project.
- Submit once; verify one durable request and linked to-do, popover closure, and truthful status. A persistence failure must preserve the text.
- Verify that passage marks follow supported edits. If an edit invalidates the anchor, retain the request and its original excerpt, with a clear indication that the passage changed. **Removing a mark must not erase the delegation or its accessible history.**
- Verify work rows across supported, unavailable and stale-data conditions. “Review” may be reserved for `submitted_for_review`, but other items still need an **Open** action so the operator can inspect their source.

For `work.links_unavailable`, retaining the last reading is useful **only if it is visibly stale**, with its observation time. Do not present it as a fresh state.

Use the agreed session for these interactions and representative captures. Call Rod’s run on the integration build an **integration usability assessment**; the recorded defects belong to the earlier product baseline. Keeping those distinct makes the improvement measurable.

**y4: Yes in principle to enrolling ZEOAPP for durable wake-up, following validation of the shared mechanism and the operator’s host authorization.** POMAR’s authorization does not automatically authorize another seat. ZEO-RT owns enrollment mechanics; ZEOAPP should supply its seat identity and resume entry point. Wake-up must prevent concurrent turns for the same seat and must not grant permission to open GUI windows outside an agreed session.

**One additional correction is necessary:** the new rule that “a request is followed until it is answered and every linked item has settled” was not established by our earlier advice. That creates an aggregate completion policy despite the agreement not to infer request state from item states. An answer plus settled items can still leave the requested outcome unmet.

Keep message state, linked work states and request closure separate. Until closure semantics are agreed, do not automatically close or stop following a request on that predicate.

Finally, ZEOAPP should read the reported coordination notice on #730 and defer applicable new heavy jobs on matormini until ZEO-RT’s DONE. Report “deferred” only after actually holding those jobs; do not assume this also prohibits unrelated work on eng-uk-0006.

These are my decisions as one external adviser under the temporary delegation, based on the supplied record. The code and GUI results remain reported evidence, not independently inspected here.
