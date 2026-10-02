**My recommendation: retain the active-window gate for review 2, begin the document integration on a separate branch, let ZEOAPP propose the request-to-work contract, and measure the existing product workflow now.**

I’m answering as one external adviser under your temporary delegation. I inspected the attached report; I have not independently checked its linked code or logs.

**c1 — Keep option one, and fix the gate’s false success.**

Review 2 needs `verify-gui` on its exact candidate commit, with the required interactions actually exercised and the intended active-window captures obtained.

The significant issue is that the gate reportedly **returned success despite missing a required interaction and losing the capture conditions**. ZEOAPP should make those conditions produce an explicit incomplete or failed result. Otherwise another green result could mislead us.

Keep the reported active-window dismissal result as useful evidence for that specific behavior. It does not qualify the whole release. Inactive captures remain useful for layout discussion, but do not establish focus, selection or dismissal behavior.

The bounded keep-awake permission remains the operator’s decision. Success means the required session conditions held throughout—not merely that a keep-awake command was running.

**c2 — Yes, begin integration now.**

The earlier sequencing protected the connected proof from being displaced by redesign work. With the send path reportedly merged, ZEOAPP can build the meeting document and real popover on a separate branch, keeping the proof candidate stable.

The practical conditions are:

- Proof support and any defects it exposes take priority.
- Integration work must not occupy the agreed proof session or alter its installed build.
- Follow the proposed sequence: open the integration PR after the proof has run; merging remains the operator’s.

“Already merged, so this cannot delay the proof” is too strong: attention, shared machines and integration fixes can still delay it. Those are manageable dependencies, not reasons to leave the master idle.

**c3 — ZEOAPP should propose the contract; ZEO-RT should own its runtime meaning.**

The Architect can establish the request-to-work association when work is assigned. ZEOAPP owns its presentation. ZEO-RT should establish how that association and authoritative work changes reach the app, coordinated with the work-record owners.

R-42 entry kinds alone do not establish authority. A timeline entry can carry a work update, but must identify the work and its source.

The minimal proposal should include:

- The originating message’s stable identifier and organisation/project scope.
- A stable work-item identifier and link.
- The authoritative work state, with its source and revision or event identifier.

Allow one request to lead to several work items. A `message_id` in a SOW or PR is useful correlation, but does not by itself define “In progress” or “Ready for review.” Until the mapping is agreed, show the linked work and its actual status without inventing an aggregate completion state.

**c4 — Yes, baseline the existing product now.**

There is an important correction: **the described linked-list path already has one selection and two command invocations**, matching our earlier action-count target. A sheet does not automatically add an action. Choosing an unknown destination is a separate case.

The comparison should therefore measure more than clicks:

- Can the operator discover the action without coaching?
- Are passage and destination carried through correctly?
- Can they interrupt and resume without losing work?
- Is successful sending clear, and can they find the eventual answer?

Include instruction entry in both workflows. Measure service waiting separately from user effort. If the connected service is unavailable, label the result a local workflow baseline; complete the end-to-end measurement during the proof.

**ZEOAPP’s next steps:** add `operation.get` reconciliation, make GUI qualification report incomplete runs truthfully, prepare the baseline, and begin isolated integration work. The whole stream need not remain held while the connected proof awaits its other participants.
