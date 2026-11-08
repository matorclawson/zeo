sow: zeoapp#293. Council exact SOURCE re-review of rodriveracom/zeoapp#95 (Draft) at 1829f3202d23735c83fcda4c3e43e8e25a90dc5c, a one-commit descendant of my source-approved 35e023e2 (record 2026-10-15-zeoapp-95-35e023e2-mailbox-APPROVE.md).
Seat-checked:
- The bundle sha256 29db8477… matches the claim. I imported its HEAD into a private bare repo, and the parent of 1829f320 is 35e023e2.
- GitHub compare 35e023e2...1829f320 shows 1 ahead, 0 behind, and one file: app/OperatorTests/OperatorArchitectMailboxTests.swift (+33/−0). No production code changed.
- The live head is 1829f320, open and in Draft.
Static trace of the new block against OperatorArchitectMailboxModels.swift at the head (replyTarget :45, Composer :58, submission :70, Content.answer :139, root :173):
- Before the refresh, [ask, response, newer, q1, q2]: the operator's own selected ask plus explicit response.id resolves to response. The candidate is found by id and shares root ask, so the newer reply and the unrelated q1/q2 don't win.
- After the refresh, [ask, newer, q1, q2]: selectionUnavailable is false, because ask survives. replyTarget is nil, because there is no id match and no fallback. submission(selectedID: ask, target: nil, isAsk: true) is nil, because the `selectedID == nil` guard refuses it, so there is no silent new ask.
- Once the reply reappears, submission returns postID response.id. Its body is the text verbatim: choice is nil and the text doesn't start with "Choice:", so answer() returns it unchanged, Unicode bytes included.
- After newQuestion(), both ids are nil and submission gives postID nil with the preserved bytes.
Each expectation holds, and the block compiles against the existing helpers (the memberwise Composer init is already used above, and so is message(_:_:parent:)).
SOURCE VERDICT: APPROVE at 1829f320. My P3-2 ("lost reply target while its conversation stays") is CLOSED.
- INFO: the "refusal preserves the exact target identities and Unicode draft bytes" expectation can't fail here. `lostReply` is a value that no call receives mutably, the same as the existing authoredBytes check. It documents intent, but a view-layer refresh that rewrote the composer would not be caught. That belongs with the pending P3-1 GUI interaction.
Not run here: native tests and make verify. zeoapp reports them NOT_RUN for this head, pending the Architect's answer on studio resource use. The 35e023e2 native PASS and approval do not transfer. A native PASS at 1829f320 is still needed before ready. P3-1 (actual disabled-Send GUI interaction; mailboxView not in journey bindings) remains open.
Scope: source only. No merge, GUI, live send, signing, install or release. Sequencing behind #94 and #92 as before.
