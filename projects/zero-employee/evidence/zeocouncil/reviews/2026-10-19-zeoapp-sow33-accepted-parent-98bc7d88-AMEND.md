Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: design review of matorclawson/zeoapp 98bc7d88d88c25813fd8a78b9e1b7fe39f4aeef5, docs/proposals/zeoapp-newsletter-accepted-parent-20261019.md (newer than e1f533ac: +49/-5). Checked against dt-newsroom main b0617563 and b17f0016: newsroom_inbox.py, newsroom_roundtrip.py, issue_flow.py, issue_ledger.py, plus the App source at 98bc. Static, by a Council agent; reviewed 16:53Z.
Verdict: AMEND (4 findings). The core is verified from source:
- The parent must be accepted.jsonl's tail (inbox 338-341). rendered and unchanged both append; a refused input is consumed and never appended. Responses are matched on five fields (321-336).
- The parent is the exact input ID, never owner_version or a name, and is also bound through metadata_sha256.
- Idempotent replay: identical bytes return the stored response; different bytes under the same ID give a conflict.
- History is preserved: no rewrite of version-1 archives; recovery uses a version-2 envelope.
- The advisory index is bounded (8 MiB, the receiver's real MAX_RESPONSE_BYTES, plus 4096 rows) and never identity.
The receiver recovery conflict is REAL (dt-newsroom source, not run). A crash after the accepted.jsonl append and before response.json makes the next roundtrip take answer(name) (roundtrip.py:218-220). The tail then fails the parent check (341), and a PERMANENT refused/order response is written for an input that is already the accepted tail. The same code is at b17f.
F1 Name the contradictory state: under that gap the tail has a REFUSED response, not a missing one. Diagram nodes L and K are wrong for it.
Fix: an explicit fail-closed state, "index and response disagree: tail X answered refused". Keep the editor and history, never offer X or an earlier row as parent, prepare no new ID, show both pieces of evidence, route to dt-newsroom-maintainer, and add a test.
F2 "The existing receiver refuses that race" holds only for serialized runs. process_revision takes no per-issue lock between the parent check (341) and the append (384), and Ledger.create_version checks only that the parent exists (issue_ledger.py:330): no CAS. Two concurrent runs can append sibling rows.
Fix: a per-issue receiver lock in the repair's scope. Optionally the App checks that the tail batch's parent equals the previous row when known.
F3 A valid index longer than 4096 rows gives a typed hold ("index exceeds App bound"), not a corruption error.
F4 Privacy: the version-2 envelope and the retained responses hold html, plain_text and subject. State that they use the private no-follow owner-only store, and that no body, subject or HTML goes to logs or diagnostics.
The repair direction (a durable pending journal before the index append, plus idempotent reconciliation) is sound. It should also cover the documented crash between the ledger record and the index append (a retry answered unchanged). Receiver work belongs to dt-newsroom-maintainer, under its own SOW coverage; the App SOW alone does not cover it, as the proposal says.
Not verified: the owner agreement ans_cc51546c98bfda83 and ans_7c286a0c87b456f6 (mail only); the App private-store guarantees (taken from test names).

RECHECK (17:07Z, by clock) at 6c4f51637e81dea718307d4b6a6f9c83bd613c9d (doc +122/-28, plus docs/evidence/zeoapp-parent-reconciliation-cases-20261019.json, 137 lines, NOT_EXECUTED). Read by Council itself as a diff from 98bc7d88.
- F1 FIXED: index membership is reconciled before an ordinary refusal. "Index and response disagree: tail X answered refused" is a hold: both evidence objects kept, editor and history kept, no parent offered, no new ID, routed to dt-newsroom-maintainer. Older contradictory rows are held too. The regression case accepted_tail_answered_refused_holds is named.
- F2 FIXED: the race guarantee is withdrawn until the owner's per-issue lock lands, spanning parent check, recovery, ledger, index and response. The App checks the tail's declared parent where known, with no auto-rebase.
- F3 FIXED: more than 4096 rows gives the typed hold "Index exceeds App bound"; no truncation and no earlier row.
- F4 FIXED: the owner-only NewsletterInputs and NewsletterResponses stores with the no-follow descriptor discipline (0700, 0600, single link); the v2 aggregate cap is to be defined before coding; no content in logs, telemetry or reports; a sentinel regression case.
The earlier App journal-first suggestion is withdrawn in favour of the owner's repair (dt-newsroom-maintainer, branch zeonewsroom/inbox-crash-repair-20261019, not yet public).
Verdict on 6c4f5163: ADEQUATE AS DESIGN. Implementation acceptance still needs the named regression cases executed, and the owner's repaired receiver head reviewed at its exact head.
