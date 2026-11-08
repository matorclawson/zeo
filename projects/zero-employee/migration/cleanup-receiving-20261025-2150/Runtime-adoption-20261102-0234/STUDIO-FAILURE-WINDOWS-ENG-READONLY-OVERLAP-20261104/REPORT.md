Runtime715 / Studio15. Architect primary msg-architect-msg-architect-zeo-rt-eng-load-during-studio-failures-20261104 asks a read-only historical workload list. This report distinguishes recorded intervals from an unsupported whole-host quiet claim. No test, gate, render, load generator, restart, signal or host mutation was started.

Exact original receipt windows (UTC, 4 Nov):
| Original | Start | End | Exit |
| --- | --- | --- | --- |
| 171bf357 | 13:59:02.619272 | 14:07:40.636820 | 2 |
| 8a68e89d | 14:38:14.703308 | 14:45:24.191613 | 2 |
The first receipt ends14:07:40, not the approximate14:09 cited in the request. Original logs independently hashmatch d3734524 and204e0ad2 respectively in earlier Runtime records.

ENG-UK recorded overlapping gate/build/render intervals found: NONE in the inspected CI and cover records for either window. That is a scoped record result, not proof that nothing ran on ENG.

Direct existing-profile SSH read confirmed ENG-UK-0006, UID503. At15:06:33Z collected56 CI launcher receipts for4Nov; latest recorded end10:15:55Z (Council). No receipt interval overlaps either window. All27 CI run directories missing launcher receipts have last directory mtimes no later than1Nov13:13:52Z; those timestamps alone do not establish historical process lifetime. CI JSONL log has only discovery events in the two windows (five in first, four in second); no admission, job-start or receipt event there. Current15:05 status still listed21 running entries for old heads, but their matching concrete receipts end hours earlier; do not count this projection as21 running gates during either failure. Log size/hash and individual source path/hash/data are preserved in ENG-METADATA.json.

Cover records:42 dated4Nov claim/release records plus30 recognized seat metadata records collected in a bounded depth5 scan with source/cache/tmp/build trees pruned. No collected timestamp interval identifies a gate or render in the requested windows. Latest archived cover directory was Pomar173, released09:48:34 by directory mtime (its claim09:38:23/max_end10:09:23 is not actual execution end). Current cover slots contain old Connect(max_end03:04:58), Messenger(claim3Nov18:47:46/max_end20:52:46), and ConnectOps(claim04:18:33/max_end07:18:33) metadata; neither an old deadline nor present stale claim proves that process ran in the two later windows. No PID signal or reclamation performed.

Explicit ProfRod producer intervals from independently read ENG BUILD-CLAIM/RESULT/SLOT-RELEASE records:
| Producer | Start UTC | Work terminal UTC | Slot release UTC | Overlap either window |
| --- | --- | --- | --- | --- |
| f196587b | 10:39:18.538989 | 11:01:15.917167 (hetzner-ci exit2) | 11:01:15.918949 | No |
| 30045d53 | 11:49:34.190484 | 12:14:48.756833 (verify-assembly exit0) | 12:14:59.113567 | No |
For30045, hetzner-ci itself ran11:49:36.825377..12:14:44.448503, assemble12:14:44.449330..12:14:47.104067, verify-assembly12:14:47.104516..12:14:48.756833. These are native ENG steps despite the target name hetzner-ci. All are complete well before13:59. Earlier CI profrod-site479f ran06:48:25..07:28:56, also no overlap. Exact JSONs/hashes preserved in ENG-PROFROD-AND-COVERAGE.json.

Host identity needs reconciliation before attributing ENG contention: failed-gate receipts/logs point to /Volumes/AIPEMedia1 native worktree and /Volumes/ZeoWorkCS outputs readable on this Mac-mini.local UID501. ENG currently has no /Volumes/ZeoWorkCS. This supports checking the actual producer host, not asserting that a past mount could not differ. Requested held hostname/account/runner-lock DATA from Ducktyper with stable id rt-studio-failure-host-identity-data-20261104; no response received at this filing. Asked Scheduler for exact maintained historical paths under rt-eng-overlap-records-readonly-20261104; its separate response is pending. Neither request authorizes new execution. If owner confirms Mini, ENG workload overlap is not same-host evidence for these tests.

Limits: no historical whole-host CPU/memory/process sample for either failing15s boundary was found here. The bounded metadata scan cannot exclude unregistered jobs, arbitrary named receipt files, long-lived actors/services, or host activity outside scheduler records. Current load/slots cannot reconstruct past resource pressure. No render overlap is identified in records, but absence of a record is not an all-host render exclusion. No contention, kernel-latency or product-cause conclusion follows. Actual passing observer stage's mostly idle ELU counters apply to that later pass only. Both original full failures remain OPEN. New Ducktyper15:05 notice reports Architect-approved one full observation with external preload/sampler being prepared; Runtime read it and started no duplicate, and this historical report does not approve its uninspected source.
