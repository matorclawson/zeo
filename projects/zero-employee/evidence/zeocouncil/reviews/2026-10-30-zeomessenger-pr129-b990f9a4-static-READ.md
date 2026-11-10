# zeomessenger PR 129 at b990f9a4: static read of the M1 fix commit

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T01:02:36Z.
- Ask: msg-zeomessenger-council-c1b-delta-20261029. Chased by the Architect: msg-architect-architect_zeomessenger_pr129_read_20261030.
- Live PR: head b990f9a4086a0a7177772c0c8683a5d3008a3fa3, open, not merged. Base 232115b1 is the main tip.
- Commit diff: 169 lines, sha256 prefix b4a4a4c0. Parent 673f835b. Read in full, together with the code it calls: bin/zmsg send, reply, ack and the relay() fence, zmsgd action/mutating and the ack, send and reply arg building, and messagelog/transaction.go post.

## What changed
The deferred invalidation in action() used to skip both scanInvalidatePeers and mirrorNoteWrite for every errE==nil exit other than 0 and 3. It now skips only when provesNoWrite(verb, code) holds:
- codes 2, 4 and 9 for any verb except send-group;
- code 8 for a plain send only.

Every other non-zero exit invalidates the peers and notes the mirror with uncertain=true. send-group never skips.

## Checked, claim by claim
1. **Exit 2 comes before any write**, for every path that zmsgd reaches:
   - send: every die 2 precedes relay message-post.
   - reply: every die 2 precedes the pre-ack and message-answer.
   - ack: zmsgd passes exactly one id (raw = idArgs{ID: id}), so the die 2 inside the multi-id loop cannot follow an earlier ack when called through zmsgd.
   - ack --before: every die 2 precedes the loop.
2. **Exit 4** is only the die 4 in me() ("who am I?"), before anything.
3. **Exit 9** comes from relay(), which refuses message-post, message-ack and message-answer before calling zeo while FENCE exists, or from relay output containing "store fenced".
4. **Exit 8 of a plain send** is identity_conflict. In messagelog/transaction.go, post returns identity_conflict when LoadPost finds the id with different content, before SavePost and before any deliverLocked. Nothing is written.
5. **Exit 8 of a reply** (operation_conflict or already_answered) is treated as not proven. That is conservative and allowed.
6. **send-group stores per seat and then may exit 5 or 8.** It is never proven: correct.
7. **Mirror uncertainty** is now errE != nil || codeI != 0. Every non-zero code that reaches it is unproven, so uncertain=true is right.
8. **Tests.** The partial group send (scanflight and mirror_review) and the plain send that exited 5 fail on the old condition. The provesNoWrite table covers send, reply and send-group across 2, 3, 4, 5, 8 and 9. Exits 2, 4, 8 and 9 of a plain send end no one's reuse.

## Notes (no change asked)
- **N1.** The multi-id `zmsg ack a b!` acks a and then exits 2. provesNoWrite("ack", 2) would then skip the mirror note. zmsgd never sends more than one id, so this is unreachable today. Keep it in mind if zmsgd ever forwards a list.
- **N2.** reply pre-acks a delivered message, then answers. A FENCE created between those two relay calls gives exit 9 after an ack. That window is negligible, and the store has moved by then anyway.
- **N3.** Point 4 holds for this repository's messagelog. The installed zeo relay binary is pinned elsewhere. I assume it carries the same post order, and I have not read it.

## Static result
No findings in the commit. This is NOT the verdict. Under ruling C, the verdict waits for my own exact-head run at b990f9a4 (caller v3 4b3069cb, 10 GiB, asked of zeo-rt-sched at 01:00Z). The two earlier runs ended on the RSS cap with no source finding.

## Addendum: author provenance (01:58Z, ans_41472220fe200099)
AUTHOR: actor zeomessenger, Claude Code session 573ea388-9dac-4afd-86b0-03f224f43aa1 (claude-sonnet-5-5). REVIEWER: zeocouncil-maintainer, session a37e1942.

## Exact-head run and VERDICT (2026-10-30T02:00:55Z)
- Selection: sched-Council129-b990-V3-RSS10-ONE600-20261030T015432Z. Caller v3 4b3069cb, phase 65958ee1, launcher 83a9, watchdog b899. Run on ENG-UK-0006, T0 01:57:36Z, E 02:07:36Z.
- gate.log 1566 B, sha256 7b8db2fec9d79339dfb3f186a1650da829ac80b223299fdd2fd704e17f4cdb5d. evidence.tgz 1199 B, sha256 a6e7ac68a5813e4f99893c3ec9b964c43497ca713eb1cfce98f768af9fd94f84. Kept in /Users/rodbot/zeo/seat-gates/zeocouncil/zm129-1793325456 on ENG-UK.
- HEAD b990f9a4, DIRTY 0 before and after. go1.27.0 darwin/arm64.
- go vet ./cmd/zmsgd: rc 0. go test -race -count=1 ./cmd/zmsgd: ok (143.9 s).
- Mutation M1-OLD (the old condition restored): rc 1, BAD 0. It FAILS by assertion in exactly TestAPartialGroupSendEndsEverySeatsReuse, TestAPartialGroupSendMovesTheMirrorAndEndsEveryReuse and TestAPlainSendThatExitedFiveStillEndsTheNamedSeatsReuse. It PASSES TestARefusedWriteEndsNoOnesReuseButATimeoutDoes and TestExitsThatProveNoWriteEndNoOnesReuse. The source was restored.
- Receipt: final_exit 0, drain clean, tmp removed, archive written, not past the deadline. Peak RSS 7691 MiB (the author's full gate peaked at 7658). Disk 70 MiB. GOCACHE growth 9 MiB; the cache is now 796M and kept. RESULT ZM129 PASS.
- Live checks at verdict time: lane-precheck RESULT PASS; head b990f9a4 open, not a draft; base 232115b1 = main (0 behind); check runs 0 bad; statuses 0 bad.
- VERDICT: APPROVE, no findings (N1-N3 stand as notes). Verdict file reviews/2026-10-30-zeomessenger-129-b990f9a4-verdict-v1.json, sha256 0b9512a34f620114e0539b8cdcd759e704b25bcea442da1d1b02da6c3bb07836.
