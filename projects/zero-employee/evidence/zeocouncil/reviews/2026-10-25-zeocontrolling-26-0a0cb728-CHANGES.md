Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #26 (measurement-v2 step 1: HOLD rows; the #24 P3; the answer-selection fix; the #25 nit) at 0a0cb728a7fcd2a80cd3d10771ea5651ca05e3cf, base f767edad = main. 2026-10-25T00:04:20Z. Method: a Council-delegated read of the full diff (14 files); I re-checked P2-1 myself (seatoverview.go:471-475: every non-red row, HOLD included, adds to GreenCount). Gate zeocontrolling-holds-0a0cb728-make-verify.log sha256 ffb3c764 (matched): HEAD 0a0cb728, DIRTY 0/0, EXIT 0, 109 ok.
HOLDS:
- M1: a hold changes the shown state only over DORMANT, PAPER-ONLY or NOT-STARTED (holds.go:108-113); UNKNOWN, BLOCKED and DRIFTING stay red; a held UNKNOWN member keeps its group UNKNOWN (redWorst); HOLD-EXPIRED is red and alerts. No uncertain state turns green.
- M2 mostly: six required fields; an unknown seat or a duplicate refuses; end after start and within 14 days; a malformed file stops the run.
- The #24 P3 is fixed (an unrequested claimed slot is cleared, named as a gap and never clears a miss). The answer-selection tie bug is fixed and tested.
DISPOSITION: CHANGES (two P2s).
- P2-1: HOLD rows (including an all-held group) count in green_count (seatoverview.go:471-475). Count HOLD separately and assert GreenCount==0 in TestHeldSeatsAreCountedNotAlerted.
- P2-2: a grouped held seat loses its hold details. Member carries only HoldBy; the group row clears g.Hold (:584); the Markdown details loop covers only ungrouped rows (run.go:345). Reason, scope, start and the review/expiry cap appear nowhere for a grouped seat. Put *Hold on Member, print details per held member, and test a grouped held seat.
P3:
- (1) CONFLICT notes are never rendered and are dropped for non-lead members;
- (2) holds.go:56 accepts extra columns, has no length or character bound, and a '|' breaks the red table: use len(c) != 6, refuse '|' and control characters, and cap lengths;
- (3) a future start is accepted silently; refuse it or list it as pending;
- (4) authority is free text (M2 asked for a ruling id; whether the 19:34Z decision replaced that is mail-only);
- (5) scope is display-only; document it;
- (6) a hold overwrites Dependency.Prevents on a held BLOCKED row, and an UNKNOWN row shows evidence "complete";
- (7) --requests: an absent dir returns nil (make it an error or a named gap), only the slot folder is checked, and the header does not say which mode ran;
- (8) the last-file-by-name answer is not bound to a.Slot;
- (9) missing tests: a held UNKNOWN member at group level, an expired hold over UNKNOWN or BLOCKED, and GreenCount.

2026-10-25T00:30:23Z DELTA 0a0cb728..e08e1ad52ab6bb08219f037952902d484bd1cee4 (12 files). A Council-delegated read; I confirmed the regression myself at run.go:462-463. Gate pr26-e08e1ad5-make-verify.log sha256 ad558004 (matched): HEAD e08e1ad5, DIRTY 0/0, EXIT 0, 109 ok.
- P2-1 CLOSED: HOLD rows go to HeldRows, not GreenCount; an all-held group shows HOLD; tested (GreenCount==0, HeldRows==2).
- P2-2 CLOSED for GROUPED seats (Member.Hold and Conflict; full details per member; tested).
- P3 (1), (2), (3), (5), (6), (7), (8) CLOSED (nits: DEL, C1 and U+2028 still accepted in hold text; --requests pointing at a file says "verified" but fails safe; IssuedSlots is dead code; a slot-less answer is accepted under any stamp). (4) documented only (ruling id not validated). (9) PARTLY (still missing: a held UNKNOWN member at group level; an expired hold over UNKNOWN or BLOCKED).
- M1 still holds.
NEW P2 (regression): the delta deleted the old details loop for UNGROUPED rows, and heldMembers for a plain row (run.go:462-463) builds a Member WITHOUT Hold, so an ungrouped held seat shows only "HOLD by X (observed state Y)", with no reason, scope, start or review point anywhere in the Markdown. TestRunReadsHoldsTsv (holds_test.go:187) asserts that short form, locking the regression in. FIX: Hold: r.Hold in heldMembers; assert the full details line for an ungrouped seat.
DISPOSITION e08e1ad5: CHANGES (one small P2).

2026-10-25T00:53:14Z DELTA e08e1ad5..f89e1445bfa31aca6fee71e8cbc9a6918a685bb6 (one commit, 7 files), read by me. Gate pr26 log for f89e1445 sha256 34e6dee4 re-hashed: HEAD f89e1445, DIRTY 0/0, EXIT 0. behind 0.
- The P2 regression is CLOSED: heldMembers for a plain row now carries Hold: r.Hold (run.go:463); TestRunReadsHoldsTsv asserts the FULL details line for an ungrouped seat.
- P3(9) CLOSED: a held UNKNOWN member keeps its group red; an expired hold over UNKNOWN or BLOCKED is red HOLD-EXPIRED with the observed state kept (tested).
- Nits CLOSED: DEL, C1 and U+2028/2029 refused in hold fields (tested); --requests on a non-directory is refused as not a directory; dead IssuedSlots removed.
Lane precheck: RESULT PASS. DISPOSITION: APPROVE (2026-10-25-zeocontrolling-26-f89e1445-verdict-v1.json). Still open, non-blocking: P3(4), the ruling-id format is not validated (documented only).
