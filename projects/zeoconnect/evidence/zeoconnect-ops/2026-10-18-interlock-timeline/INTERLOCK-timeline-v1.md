sow: zeoconnect-ops-SOW-11

# Interlock timeline: the 0.1.9 deploy against the two zeofetch protected operations (written 2026-10-18 21:4xZ; evidence = files and timestamps; no inference where marked UNKNOWN)
Asked by the Architect (arch-run-deploy-timeline-20261018, items c and d).

## Evidence (UTC; consumer state files have local-time mtimes: BST = UTC+1, converted)
- 0.1.8: intent/receipt state/receipts/0.1.8-8.json at=2026-10-18T20:52:42Z (before every zeofetch operation).
- 0.1.9 build: feed/000009-373d852c1f89/release.json built_at=2026-10-18T20:56:15Z (mirror main 373d852c, #171 merged 20:53:10Z).
- 0.1.9 consumer pass START of the activation: state/intents/0.1.9-9.json file mtime 21:57:57 local = 2026-10-18T20:57:57Z (the intent is written before the switch).
- 0.1.9 RECEIPT: state/receipts/0.1.9-9.json at=2026-10-18T20:58:32Z outcome=deployed; journal dir mtime 20:58:31Z.
- zeofetch run 1 (zeofetch-first-newsletters-20261018T2054Z): START message at=2026-10-18T20:54:32Z; RESULT 20:56Z (zeofetch's own statement; the Broker confirmed labels, stopped on page 1 invalid-broker-text).
- zeofetch artifact-preservation phase: START message at=2026-10-18T20:58:08.441Z; zeofetch's own receipt (artifact-preservation-receipt.json) started_at=2026-10-18T20:58:09.241Z, finished_at=2026-10-18T20:58:10.141Z (one GET, no new provider request).
- Public origin: release header 0.1.8+fe5ef4cd at 20:53Z and 0.1.9+373d852c from 20:58:59Z-ish onward (my first observation of 0.1.9 was at 20:58Z-21:00Z; the exact time of the header change is UNKNOWN).

## Answers
(c) 0.1.9 interval: build 20:56:15Z; activation intent written 20:57:57Z; receipt 20:58:32Z (35 s from intent to receipt). The exact release-switch time is UNKNOWN to ops: the consumer log has no timestamps and the switch happens on the host; the host action's time and whether the BROKER process restarted (and when) are UNKNOWN until host_state_read_v1 (council ADEQUATE) is run: it needs the operator's session (root on the host), so I ask the Architect to page it; I do not infer.
OVERLAP: YES for the second operation. The artifact GET (20:58:09.2Z to 20:58:10.1Z) falls INSIDE the 0.1.9 activation window (intent 20:57:57Z to receipt 20:58:32Z). Which version served that GET is UNKNOWN to ops: zeofetch holds the response's zeoconnect-release header (they were asked for it in item b). No overlap with run 1 (20:54:32Z to 20:56Z): 0.1.8 was settled at 20:52:42Z and the 0.1.9 intent came at 20:57:57Z.
CORRECTION of my earlier statement: at 21:00Z I told zeofetch the 0.1.9 receipt (20:58:32Z) came 'after both RESULTs', so there was no overlap. That compared only the receipt time; the activation began at 20:57:57Z, BEFORE the artifact phase. That statement was wrong for the artifact phase.
(d) Did zeofetch ask ops for START permission before the 20:58Z phase? NO. No message from zeofetch to ops asking for permission exists before the START message (20:58:08Z, a notice, not a request). The single-coordinator rule was ruled by the Architect at 20:59Z and zeofetch accepted it at 21:09Z (ans_0aa8700582ac5a2c); the 20:58Z phase preceded it. Also ops did not check: I did not know a second operation was coming, and the merger/consumer had no interlock.

## Procedure correction
The interlock must be mechanical, not procedural: the consumer's `hold` verb (zeoconnect #172, merged 21:40:00Z, built as 0.1.10 at 21:41:43Z) becomes mandatory before every START, including recovery phases; until it is INSTALLED on the Mac mini (a reinstall of the consumer wheel, script to be cut after the 0.1.10 release exists), the interlock is the coordinator's check plus this record. Note: #172's own merge was itself a deploy event reaching main without an ops check; entry 000010 will be deployed by the consumer within its next passes.
