# READ: zeomessenger PR 128 at 9665f605 (2026-10-29T09:13:22Z)

CHANGES REQUESTED on PR 128 at 9665f605c04085eeb7c063d5a0f1d3a671d64f30: one MUST, and it reaches the path the unit installs today (scan-ttl 90s), not only serve mode. No verdict file. Read: the full diff of the 9 non-test files (mirror.go and localapi.go in full, main.go, scanflight.go, shadow.go, stall.go, store.go, the unit, the install test), with the tests skimmed for what they pin; bin/zmsg's send, send-group and reply exit paths at the same head.

M1 (MUST, a regression): main.go's new rule "errE == nil && codeI != 0 && codeI != 3: the program REFUSED, nothing was written" skips BOTH scanInvalidatePeers and mirrorNoteWrite. It is false for send-group:
- bin/zmsg group_send stores one message per seat in a loop, then exits 5 if ANY seat was refused, or 8 if any was in conflict. So a group send to {a, b, nosuchseat} stores for a and b and exits 5.
- Today (gold) that write clears the peers' cached answers. With PR 128 it clears nothing: a and b can be answered "nothing new" from the 90 s scan cache for up to 90 s, even for an --allow-p0 group message. In serve mode the mirror would not learn of the copies until the 1 h audit.
- The same applies to `send` with an @group selector (it calls group_send).
- `send` exit 5 is "the store refused for any other reason", built from the relay's error text; nothing in bin/zmsg proves that every such relay failure wrote nothing.
Fix: invert the rule. Skip the invalidation only for exits that PROVE no write: 8 from a plain send (identity_conflict, same id, so nothing new), 9 (fenced), 2 (usage) and 4 (who am I). Treat every other non-zero exit, and every send-group or @group exit other than 0, as a possible write: invalidate, and mirrorNoteWrite with uncertain=true. Test (it fails today): send-group to a known seat plus an unknown one gives exit 5, and the known seat's next inbox is not a reused answer and the mirror's allGen moved. Add a mutation on the new condition.

Held (no finding):
- SHADOW as installed: the program still answers everything; mirrorAfter compares at most once a minute per seat, never blocks, never changes an answer, and skips rather than queues (2 slots).
- SERVE behind -mirror-seats only, with fallback to the program on every doubt: cold, distrusted, the 250 ms lock wait, a failed refresh, a failed render. The sampler compares through the SAME serveFrom path (detects, does not heal), alternates inbox and pending, and a divergence distrusts the seat until restart.
- Freshness: dirty marks for the actor, the recipients, a reply's original sender (store.Sender), everything for a group send or unreadable names; the audit is bounded 10 s to 24 h; an uncertain write is noted twice.
- My C1 (receipt): served answers still pass the server receipt, which is written before the response and chained (receipt.go; chain_test TestEveryReceiptChainsToTheOneBeforeIt).
- localapi.go: asks the daemon's socket on every call, with no cache of its own, a 1 MiB cap and no redirects; it is OFF in the unit (the install test pins "no -tailscale-socket"). The mirror DB lives in its own 0700 directory outside the mailbox root (privateMirrorPath).
- No go.mod change, so no new dependency.

Conditions before any SERVE (not this PR, restated so the install plan carries them): (1) zeo-rt's list of every writer of /var/lib/zeo-messenger/org with an enforcement readback; checkSingleWriter sees only owner and mode, not other processes of the same user; (2) zeo-ledger's condition that the last CLI chain head is recorded before the first served answer; (3) the CPU budget for mail on -02 (my C2) and the shadow day with the comparison counters at zero.
Also: PR 128 is 7 commits behind main (232115b1), so the fix commit needs a rebase and a fresh gate anyway. My own exact-head run waits for that head.
