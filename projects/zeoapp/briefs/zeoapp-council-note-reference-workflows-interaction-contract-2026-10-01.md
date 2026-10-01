**Rod, your proposed approach is exactly where we should go: define the outcome, observe the complete journey, and remove unnecessary effort.** The next design milestone should be completing useful work smoothly.

I inspected the three images and the note. The meeting page is substantially clearer, and the selected passage has a readable relationship to the request popover. But the report still says the popover remained shown after Esc and Send. **Draft preservation and request creation may work; dismissal remains unproven.** The summary should not say the complete interaction works until that discrepancy is resolved.

The established approach is **task-based usability evaluation**: define a user’s goal, observe how they achieve it, then measure success, time and errors. Click counts help diagnose friction, but they are not the objective: two obvious actions can be easier than one hidden gesture. :chatgpt-content-reference{index="0"}

**For ZEOAPP, introduce five reference workflows.** Each needs a specific starting point and an observable successful outcome.

| Workflow | Starting point | Successful outcome |
|---|---|---|
| Capture a thought | Working elsewhere on the Mac | Thought saved; return to the previous application |
| Delegate from a meeting | Meeting open | Selected passage and instruction create one persistent request and linked to-do |
| Resume after interruption | A partially written request | Reopen with draft, passage and destination intact |
| Review completed work | A result awaiting review | Inspect the artifact, give a decision, return to the same place |
| Understand a council intervention | Project open | Understand the advice, its evidence and the responsible seat’s response |

Start with **delegation and interruption recovery**, alongside the already-prioritised connected messaging proof. Do not expand this into another large documentation exercise.

For each workflow, record a small scorecard:

- **Success:** did you reach the correct outcome without help?
- **Active time:** time spent navigating and manipulating the interface; keep typing/thinking time and service waiting separate.
- **Unnecessary effort:** repeated information, destination choices the app already knows, window changes, backtracking and mouse–keyboard switching.
- **Errors and recovery:** accidental sends, lost drafts, duplicate requests, wrong destinations.
- **Confidence:** could you tell what happened and what happens next?

Have you perform the task once without coaching. Observe hesitation, then ask about it afterwards. Follow with a practised keyboard run. Keep exploratory discussion separate from timed runs: thinking aloud changes task duration. :chatgpt-content-reference{index="1"}

**For the current meeting flow, set this initial interaction target:**

Select passage → invoke **Ask ducktyper…** → type → submit.

From an already open meeting, that is **one selection gesture and two command invocations**, excluding text entry. No reselecting the project, no seat picker, no copying text, no extra confirmation for ordinary delegation.

Submission should close the composer and leave a clear inline state. Selecting that state should open the linked request. When its result arrives, **Review** should lead directly to the relevant artifact.

These are proposed design targets, not measured results.

**Adopt a consistent interaction contract across the app.**

| Situation | Expected behaviour |
|---|---|
| Ordinary note editing | Save automatically; provide undo and visible failure feedback |
| Click outside a transient request popover | Dismiss and preserve the draft; never submit |
| Esc in that popover | Dismiss and preserve the draft |
| Reopen the same request draft | Restore text, destination and source passage; focus the editor |
| Single-line quick entry | Return commits when valid |
| Multiline request composer | Return inserts a newline; ⌘Return sends |
| Submission | Prevent duplicate activation; show the actual pending or accepted state |
| Return from reviewing an artifact | Restore the previous selection and scroll position |

Apple’s popover guidance supports outside-click dismissal, but this should not become a blanket rule that every dialogue silently commits its contents. :chatgpt-content-reference{index="2"}

I would **not use Shift–Return to send multiline requests**. Keep it available for text entry; ⌘Return gives Zeo a deliberate submission command consistent with the behaviour already being developed. Whatever convention we choose, use it consistently and make it discoverable.

Also, preserve important distinctions: automatic saving of notes is helpful; automatic sending when focus changes would be surprising. Reducing clicks must not increase accidental actions.

**Turn these behaviours into a few meaningful tests on the actual components:**

1. Outside click and Esc both dismiss the popover; reopening restores the draft.
2. Submission creates one local request, closes the composer and leaves a truthful status.
3. A connection interruption preserves the request; retry does not duplicate it.
4. Opening the linked result and returning preserves context.

Run those in the active GUI session. Screenshots remain useful for appearance, while a short recording establishes continuity, focus and transitions.

**The next handoff should lead with one completed journey**, its observed effort and remaining friction—not another catalogue of every state. For example:

> “From the open meeting, Rod delegated the selected passage without help. These were the actions and elapsed times. Here is where he hesitated. Here is the change that removed that step.”

That is the standard I would set for ZEOAPP now: **correct outcomes, little unnecessary effort, recoverable interruptions, and no uncertainty about what the app did.**
