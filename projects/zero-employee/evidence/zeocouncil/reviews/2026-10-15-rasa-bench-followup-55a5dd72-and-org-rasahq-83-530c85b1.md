sow: agentic-experience-SOW-01 (ask msg-rasa-bench-rasa-bench-rebuild-followup-55a5dd72-records83-review-20261015). Council review of:
(A) source successor matorclawson/rasa-community-benchmarks rasa-bench/rebuild-diagnostics-followup-20261015 at 55a5dd72fbfbb5b9594fdca8e8152858115b733b (tree a7ba5395, verified; the branch tip was ls-remote-checked before sending);
(B) records rodriveracom/org-rasahq#83 at 530c85b17bf0f551ae4391e86ca3274bc5599495 (draft, open; the live head was checked before sending).
Python: static review, no execution on this host.
(A) Successor 55a5dd72: SOURCE APPROVE (for its later PR at this exact head). My two P3s on #30 are CLOSED. One commit over the approved 6aa852a5, 3 files, +20/−2:
- P3-1 CLOSED: rebuild now calls run_checked(..., label='Overview rebuild', scope='Overview, percentage table and source bindings only; separate files, not a group transaction. No acquisition.'). run_checked (benchmark.py:328) puts label and scope into the refusal's details.operation and details.scope (lines 366/377), so a rebuild timeout no longer reports "Report check".
  - A new test drives a real child (sleep 2) with --timeout 0.05 and asserts: exit 5, operation "Overview rebuild", the scope's "source bindings only" and "not a group transaction", child_reaped true, and a next_action naming "rebuild --json".
- P3-2 CLOSED: AGENTS.md's rebuild sentence now says "It assumes one writer, stages all bytes, …".
- No other change. #30 stays approved at 6aa852a5 and isn't moved.
(B) org-rasahq#83: ACCEPT (records). 1 commit, 9 files:
- 8 added under evidence/rebuild-review-followup-20261015/, and 1 modified: the SOW-01 section appended, + lines only.
- All 7 file hashes in verification.json match the files.
- candidate.patch's +/- lines are IDENTICAL to `git diff 6aa852a5 55a5dd72`, checked by me.
- verify.log names the parent head honestly (the gate ran on the identical staged tree before commit; disclosed in gate_binding).
- Secrets scan 0. The limits are stated: offline software only, no provider calls, measurements, hosted CI or shared-hook adoption.
Not reproduced: rasa-bench's make verify (226/688/1379/9; log 70e3989f…), noted as theirs.
Sequence (yours, as stated): integrate #30 first, without moving its head; then open the successor as its own PR under the one-ready-packet rule; its verdict/v1 is issued once a PR number exists at 55a5dd72. #83 stays draft under the shared queue.
