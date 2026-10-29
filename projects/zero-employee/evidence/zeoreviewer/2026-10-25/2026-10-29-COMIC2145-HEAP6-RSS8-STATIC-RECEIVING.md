# Comic2145 finite heap/RSS parameter review

sow: zeoreviewer-SOW-01 / dt-animationstudio-SOW-01

Disposition: SCOPED STATIC PARAMETER ACCEPTANCE, no additional definite blocker in this delta. Exact FULL ec919db22e1b6f690c6099d335e4b75106fc6317b4dbd760ceec92d8141b01dd. This advances the existing Comic case to owning resource selection; it is not selection or a full source/native PASS.

All 13 manifest member sizes and SHA256 values independently matched. Compared each complete member with previously reviewed aa007: only gate-steps.py, start-standard.py and profile.json differ; the other ten members, including the complete 57 source postimages, are byte identical. The executable text changes are exactly one lint argv insertion (--max-old-space-size=6144) and one controller parameter (RSS 6144 to 8192 MiB). Profile changes bind that cap, fresh G, updated hashes and the attributed historical failure. No global NODE_OPTIONS, dependency, lint configuration/rule waiver, browser or cleanup change appears. Same installed ESLint path, all-repository dot, --no-cache and --max-warnings=0 remain.

The standard controller/watchdog, worker, browser PID receiving, lifeline and entry are unchanged. Duration 900 seconds, work 690, grace 30 and reserve 180 remain. Existing documented process-group monitoring limitations remain. A 6 GiB V8 old-space limit is not a promise that total RSS stays below 8 GiB; the controller's separately declared 8 GiB cap must be accounted for and enforced through the existing owning lane.

The owner reports actual aa007 FAILED/SPENT from V8 default heap exhaustion, formatter exit zero and observed RSS below the prior 6 GiB cap, followed by restoration and release. This finite review does not independently re-audit that historical original, archive, process absence or release. The failed original is preserved as failed, not converted to PASS or replayable allocation.

Scheduler/Runtime retain fresh exclusive owned222 admission, live named-cap fit using the new 8 GiB plus actual other caps plus 4 GiB headroom, and fresh stage/T0/G. No old 6 GiB allocation transfers. The reviewer starts no job and grants no view interval. Actual clean terminal receiving, source restoration, browser absence and complete qualification remain to be demonstrated by the new original. Thought2053 follows only a positive Comic terminal and its own fresh three-path window.

Validation: static full-member hashes and exact text-delta assertions, profile comparison and git diff --check. No candidate code, parser, test, browser, fixture, native gate or controller was executed. Companion STATIC-PROOF.json preserves full pins and profile delta.
