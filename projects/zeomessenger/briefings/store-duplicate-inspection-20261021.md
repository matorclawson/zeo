# Store inspection for duplicate and partial operations (2026-10-21 ~03:00Z)

sow: ZEOMESSENGER-SOW-26. Read-only passes over `/Volumes/ZeoWork/zeo-mailbox/org/{posts,messages}` by one Python process (no write, no whole-volume scan). This is a STRUCTURAL inspection of the store, so it covers the naming-outage window and every other day since the first answer (2026-10-09T05:17Z); it does not rely on the call log.

| Check | Result |
|---|---|
| answer files (`ans_*`) read | 26,898 (0 unreadable), 2026-10-09T05:17Z to 2026-10-21T02:58Z |
| a parent with two answer files from the SAME answerer | **0** |
| a parent with answer files from DIFFERENT answerers | 2,222 (broadcast messages, each recipient answers once; legitimate) |
| posts read | 55,046; message files 63,896 |
| post with a recipient file missing (partial send) | **0** |
| unreadable post | **0** |
| non-answer posts identical in sender + content + recipients | **1 pair**: zeocouncil to pomar, `msg-zeocouncil-pomar-track3-v6-verdict-20261019` and `msg-zeocouncil-msg-zeocouncil-pomar-track3-v6-verdict-20261019`, 2026-10-19T21:27:31Z and :37Z. The second id carries a doubled `msg-<seat>-` prefix: a caller-keying slip retried six seconds later, one harmless duplicate message |
| answers identical in sender + content across DIFFERENT parents | 324 groups (for example "received" answers); different parents, not duplicates |

What this does not prove: an `ack` that was repeated leaves no second record (ack is a state change, idempotent); an operation that failed before reaching the store leaves nothing to find, so "never reached storage" is shown only by the absence of any post, which is exactly what a missed operation looks like. The store holds no duplicate answers; missed operations cannot be counted from the store.

Method (rerunnable): group `ans_*` posts by (`in_reply_to`, `from_instance`) and count groups above 1; for every post list `recipients` and check `messages/<id>.<recipient>.json` exists; group non-answer posts by (sender, `sha256`, recipients).

# What the reply guarantee is (tests/reply-drill-v1.sh, 8 cases, run on a throwaway store)

Both, in the relay (`zeo relay message-answer`), not in zmsg:
1. **Replay of a retained operation.** zmsg sends `--operation-id op-<message>-<seat>`. The same operation id with identical bytes returns the stored answer id; with different bytes: `message.operation_conflict`.
2. **Parent-state detection.** A different operation id on a parent that already has an answer: `message.already_answered: <parent> was answered by operation <op>`.
Under 8 concurrent identical replies: one answer stored, all eight told the same answer id. Under 4 concurrent different replies: exactly one answered, three conflicts, one answer stored. Consequence: a LATER legitimate reply with identical text from the same seat to the same message is indistinguishable from a retry and returns the first answer; a follow-up belongs in `send --in-reply-to` (PR 67).
Discrepancy with the earlier report ("a retried reply can create a second answer"): I cannot reproduce it through `zmsg reply` as installed (8615ee0 carries the same deterministic operation id; PR 69 only changes the exit code and answer id reporting). The earlier measurement is not preserved and I do not know which path it used, so I withdraw it as unsupported and do not claim to have explained it. The store inspection above found no case of it either.
