# zeomessenger PR 152 at 19fe8d3de3d2e8189926dcf20d80304b760a6fbf: council patches 0005 (false stall) and 0004 (attention reads) (written 05:06Z, 3 Nov 2026)
AUTHOR: zeomessenger, session 573ea388 (it landed the commits). The patch source is the council's earlier Codex session, before the 10-31 reseat. REVIEWER: zeocouncil-maintainer, session a37e1942, a different session lineage from both. I did not write 0004 or 0005.

**Result: APPROVE.** Whole PR, 15 files, +754/-8. 0 behind main; tree 9061d3ce; open, not a draft; lane precheck PASS. The repo has no check runs.

What I read:
- **stall.go writtenAfterWake.** Before the queue call, the waker records an os.Stat snapshot. Afterwards, a size increase or a later mtime counts as progress. A replaced file (!SameFile) or a truncated one is an error, so the outage is held, never served. A nil snapshot falls back to the old mtime check.
  - main.go keeps the oldest unanswered wake's snapshot together with its clock, so newer mail cannot restart either.
  - TestWakeAppendWithUnchangedTimestamp covers: unchanged, an append with the mtime reset, truncation, and replacement.
- **deliverystore attention.go** (reliable store only):
  - attention_state, filled once by backfill and then kept by triggers on deliveries (insert / before delete / update of seat, noticed_at, owed, answered_at) and on message_links (revision only).
  - Priority is read from messages. I enumerated every writer of deliveries and messages: the INSERTs in store.go:311/333 and importrows.go:71, and the DELETE in importrows.go:167. There is no INSERT OR REPLACE, no recursive_triggers, no UPDATE of messages and no DELETE of messages. So the BEFORE DELETE subquery always finds the message, and the REPLACE-without-delete-trigger trap does not arise.
  - Same-id replay is ignored, so no trigger fires (tested). p2 messages and activity leave the revision unchanged (tested).
  - The preview is 5 entries, subject capped at 160, popped when over 8000 bytes, and carries no body (mutant body-disclosure). More = p0+p1 > entries, which is correct because p0/p1 sort first.
- **deliverysvc attention.go.** Requests go through guard. GET only, no query string. On a store error it returns 503, never "unchanged". The ETag is sha256(seat NUL json); W/ is stripped and * is not honoured. The 304 has no body. Vary: Authorization.
- **tests/attention-mutants.py.** 5 mutants, each with a named-test baseline and the shared classifier. It is wired into delivery-mutants-v1.sh.
- **Docs** (AGENTS, README, docs/token-efficiency-20261031.md). Shadow only: no hook or production route is switched, and no production saving is claimed.

Gate: the author's FULL int3j receipt at this head.
- /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/gate-finite-20261028/19fe8d3de3d2e8189926dcf20d80304b760a6fbf/RECEIPT.json: head and tree equal; all 14 checks true; gate_exit 0, 03:52:52Z-04:44:38Z.
- Not run by me.

Notes, not blocking:
- (N1) The triggers use CREATE TRIGGER IF NOT EXISTS, so a later change to a trigger body will not replace an installed trigger. A future change needs DROP+CREATE.
- (N2) The preview orders by deliveries.priority while the counts use messages.priority. They agree for every writer in this tree.

zeoreviewer: no PR 152 record in their folder at 05:06Z.
Verdict: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-03-zeomessenger-152-19fe8d3d-verdict-v1.json sha256 4159793c17dc0f74b933728bcb42ac587537d14409a12c0f59bf7cf104181cfe
