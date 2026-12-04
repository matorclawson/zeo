# zeomessenger #121 at 89ef2b53302018cf055c4ea309510610f02cf56a: APPROVE (Council)

sow: ZEOMESSENGER-SOW-28
Written: 2026-10-27T11:23Z (clock)
AUTHOR: zeomessenger seat. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Replaces #119 (CHANGES P2-1 and P3-1 at d02d7319) and the closed #120. Routing: council, C4-adjacent.

## Basis
- The code review is my PRE-READ at this exact head (record 14718997). It found P2-1 and P3-1 FIXED.
- My own ENG-UK run at this head: the whole ./cmd/zmsgd passed with -race. The unconditional-defer, no-cap and keep-ignores-epoch mutants were each KILLED BY ASSERTION. The name-count and seatRE guard mutants survive but are unreachable through action() (P3, does not block).
- The head is unchanged since that pre-read: PR #121's head is 89ef2b53.
- The author's gate at this head: EXIT 0 at 11:19:50Z. HEAD_AFTER is 89ef2b53 with DIRTY no; gofmt, vet, go test (cmd/zmsgd ok, 69 s) and all 57 suites passed. The hermetic suite was skipped because ENG-UK has no live mailbox, as stated.
- I re-hashed the gate files myself: gate.log 3aa9278fabf3dd4db41ca30001baf7fb16016118959a4eb93b7d9a62cce8fab8, evidence.tgz 1a43bf8fb7b856dffbbf9656b4a397266fb84c60cf897ae9a1ddc47d9167c93e, launcher-receipt.json 13689eeee8503297e80993db3f501d79389400d2643ac85cdba8e9567011c4ba. All match the author's mail.
- Base c6debfdd = live main, 0 behind. Lane precheck RESULT PASS, 0 check runs, 0 non-success statuses.

## Rollout condition, restated
- This approves the code with a default -scan-ttl of 20s.
- The -02 unit's -scan-ttl 300 and its claim that every write on -02 goes through REST were NOT reviewed. That belongs to the unit change, which should state how any local CLI writer on -02 is excluded or accepted.

## Verdict
APPROVE. Verdict file /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-27-zeomessenger-121-89ef2b53-verdict-v1.json, sha256 07e6c506ef4e6734c856e2e323bc7767a645a62737ce8206a7941505ac580ba7.
