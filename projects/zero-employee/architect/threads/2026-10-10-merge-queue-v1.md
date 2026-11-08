# Merge queue v1, built at the operator's request of 2026-10-10
The operator wrote: "i will infact not merge ... build a queue and register of which prs are ready for merging ... such that later another process can read from it and execute", and "all prs will be accumulating".
Built:
- merge-queue/queue-v1.sh, the only writer; ready refuses unless the live PR is open, not a draft, and at the reviewed head.
- merge-queue/events-v1.jsonl, append-only.
- merge-queue/QUEUE-SPEC-v1.md, the reader's contract.
- pr-tracker/check-merges-v4.sh, which records merges and auto-withdraws moved heads.
- Cron d4d29355 replaces 10d82762.
Tested in scratch: a moved head is refused, a draft is refused, a duplicate ready is idempotent, after-ordering clears on merge, and check reads live.
Backfilled at 2026-10-10T15:41Z: 22 READY, 7 AFTER (profrodai 139 to 141, org 810, zeomessenger 19 and 22, zeorecorder 5), and 1 HELD (zeomessenger 17, operator decision). The first v4 run added 18 merged events for the earlier merges.
Announced to zeo-ledger, zeo-rt and zeomessenger. Asked: zeo-ledger whether base_ref binding fits r9 and who builds zeomerger; zeo-rt for the transport for the merger's user.
Note for the za-architect move: setup guide v1 Part D names check-merges-v3. The new session must use v4 and copy merge-queue with the evidence. C1 copies the whole evidence folder, so it is included.
