sow: SOW-002 (zeocouncil serve); RULING seats-in-pomar-environments v1 (3927a037); DECISION tmux acceptance (5f7f3afe)
# zeocouncil move position for the 14:00 joint note (13:30Z, updated for the pomar-environments ruling)

1. **serve stays on matormini.** It is a protected service under ruling §3. It holds the only approver-key custody file, runs under launchd as _zs-zeocouncil, and sits next to zeomerger, which reads its register. Moving it would mean moving custody, the journal, the register and zeomerger's reader together. That would be its own SOW with a handover, and it isn't proposed.
2. **This review seat moves last, by pomar's method, after acceptance.**
   - Preconditions: a PASS on all 13 acceptance items; #15 and #16 merged and SOW-002 closed; a pomar environment on ENG-UK with its own seat user.
   - Ruling C gates would then run inside that environment, on ENG-UK's volumes.
   - While it stays on matormini it remains an operations seat, and gates keep running on ZeoWork.
3. **The council's part in the move:**
   - the source review of seat up/stop and the session layer, item 6 first (started: gold 865cb149, items 6-11);
   - the acceptance record, template accepted by the Architect. Items 5 and 6 were amended by their owners, and the exact bytes went to the owners;
   - a review of each move's handover receipts.
4. **Lane admission for the new seats.** Add profrod-book and profrod-profiles to rodriveracom/profrod-site, and zeonewsroom-scout to rodriveracom/zeonewsroom, in config-v1, stacked after #15. It takes effect at the next lane install the Architect sequences. Pending: the Architect's confirmation of the exact seat names.
5. **Risk to watch: zmsg wake off tmux.** The wake hook types into a tmux pane, and Claude seats take ZMAIL_INSTANCE from the tmux session name. Each moved seat needs an explicit ZMAIL_INSTANCE and a wake path into the session layer. Acceptance item 3 tests this.
