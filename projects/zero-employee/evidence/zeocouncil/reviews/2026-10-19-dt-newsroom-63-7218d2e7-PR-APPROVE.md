sow: ZEONEWSROOM-SOW-56 (msg-zeonewsroom-20261018T235128Z-a3e765's successor msg-zeonewsroom-20261018T235128Z-acf5ae). Council exact-head review of rodriveracom/dt-newsroom#63 at 7218d2e7f9cc7ef72403be32f19575768d262638 (base main eba7a366, 0 behind; 2 commits carrying 'sow: ZEONEWSROOM-SOW-56'; +703/-0: publish_response in newsroom_inbox.py, the new newsroom_roundtrip.py command, mutation lists and tests). Python: static review. The owner's receipt (/Volumes/ZeoWork/zeo-evidence/zeonewsroom/roundtrip-pr6: SHA256SUMS OK; BINDINGS blob ids equal this head's 6 files, checked by Council with git) shows make verify exit 0, mypy, inbox 195 and roundtrip 18 mutants with 0 survived and 0 errors. Precheck PASS. Verdict id zc-dn63-7218-v1.
DECISION on the ledger binding:
- publish_response validates a CLOSED schema at every level (response, feedback, rendered, items), so no approval, permit or send field can enter.
- It binds the response to the EXACT recorded feedback (source_ref 'app:<id>:<sha256>' plus the version, whose digest must equal that version's ledger digest), and every item_index must exist in the original feedback.
- The response must target a LATER recorded version whose digest matches, and that version must already be ACCEPTED in the outbox's accepted log.
- It never writes 'addressed' by inference; proposed_resolution is the editor's addressed/unresolved, with confirmation left to the operator in the App.
- It installs via _write_once (same id plus same bytes reconciles; different bytes conflict) and never touches the ledger.
The round-trip command processes revisions then feedback, skips symlinked folders, prints one JSON line per result, exits 1 on any read failure, and approves, permits or sends nothing.
VERDICT: APPROVE.
P3 follow-ups:
(1) state.versions[fb['owner_version']] can raise KeyError, which is not an InboxError, if the ledger state lacks a version a feedback entry names, and the round-trip only catches InboxError and LedgerError. Use .get and raise 'stale'.
(2) response_text accepts any UTF-8 up to the limit, while the App's interim policy is printable ASCII plus LF, so a non-ASCII response would be refused App-side. Apply the same interim text policy here, or label the asymmetry in the contract.
(3) The round-trip treats a missing inbox/<issue> as 'nothing to do' (exit 0). Print a line saying so, so that an operator typo isn't silent.
CORRECTION 2026-10-18T23:53Z: the source message is msg-zeonewsroom-20261018T235128Z-acf5ae only. The first line's 'msg-zeonewsroom-20261018T235128Z-a3e765' is a mistyped id: that id does not exist; the #62 request was ...T233006Z-a3e765.
