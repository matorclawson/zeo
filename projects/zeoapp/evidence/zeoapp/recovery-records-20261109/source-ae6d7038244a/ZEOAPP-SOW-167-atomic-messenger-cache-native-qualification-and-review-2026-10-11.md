---
sow: "zeoapp"
n: 167
rev: "eg"
supersedes: "ef"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-11"
updated: "2026-10-11"
requested_by: "Operator: ok go ahead after Architect update; implement atomic SQLite metadata cache"
status: "HELD"
lifecycle: "NATIVE-QUALIFIED-REVIEW-PENDING"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-v2-cache-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "a3dc1f039aa540a3d4182c81115f2be8db86c7f1"
last_head_work_repo: "032708e303f3270f22c6cdfb72cecd26f1bc9f48"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Architect review exact PR81 at032708e3 and retained source/native proof.", "Wire authenticated HTTP/enrollment and cache/UI only under owner-supported source contract; retain explicit offline/reset/refusal states.", "Continue canonical record preparation when Runtime-owned bounded corpus/dependency governance is available; no bypass."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Messenger PR22 exactbc34 merged e6bc5dff17:36:38UTC; current service stillab915551/CLI61cf7a86. Qualified serving/principal pending; source/native qualification independent."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# Atomic Messenger metadata cache implementation and qualification

The operator authorised continuation after the Architect update. One App PR81 contains the cache change; the existing main b54e5d6ec69944c3436c1b9998262001e0058397 remains its base. Exact candidate 032708e303f3270f22c6cdfb72cecd26f1bc9f48 is frozen for native qualification and independently restored from preserved own blobs/patch. The five changed files are Makefile, OperatorMessengerCache.swift, OperatorMessengerChanges.swift, OperatorMessengerCacheTests.swift and messenger-metadata-cache.md.

## Implemented behavior

A separate fixed-name messenger-metadata.sqlite stores rebuildable export/v2 latest-state metadata. Authority/principal/inbox/incarnation labels isolate scopes; they do not authenticate a principal. BEGIN IMMEDIATE compares the persisted checkpoint with the caller basis, then validates the received page, upserts metadata and stores its exact original envelope/checkpoint in one commit. upper_bound never becomes a cursor. Refused/reset/incomplete outcomes preserve both rows and progress; complete empty pages may advance their received continuation. Explicit scoped discard preserves other scopes and local-work.sqlite notes/queued work.

SQLite FULL WAL durability, 4096-byte pages and 8192-page ceiling bound the database to 32 MiB. A scope has at most 20,000 posts. Indexed snapshots cap queries at 100 rows; encoded rows have a 256 KiB local limit, checked before installation. Worst encoded snapshot data is 25 MiB. A retained WAL above 8 MiB requires a successful SQLite truncating checkpoint before another write. Busy readers stay alive; the caller receives busy. This is a pre-write threshold, not an instantaneous WAL cap: a single transaction can add pages and framing. No silent eviction, filesystem journal unlinking, per-trial corpus copies, body import or private-work cleanup.

## Findings fixed with retained original evidence

Initial 5c6a9e1, 0b83701, 2f7a70b and 0f7e1e9 attempts failed before cache initialization; 2f/0f independently reported SQLite CANTOPEN14. Foundation canonical URLs alone did not solve it. The cache now resolves the created owned directory with POSIX realpath before SQLite NOFOLLOW opens. Native 9535d6c verified cache initialization and atomic/crash/scope fixtures, then failed the WAL-budget fixture: repeated identical payload pages did not reliably grow its journal. The corrected fixture alternates full payload contents and bounds the loop. The quota fixture also now uses the installed checkpoint plus one after that WAL test. Failed receipts/logs remain failed, with full gate NOT_RUN on each; all original shared holders released normally. Their evidence lives under messenger166*, never overwritten.

## Acceptance and next work

Exact 032708e303f3270f22c6cdfb72cecd26f1bc9f48: make ci-static PASS; sequential make messenger-reader-test and make verify both native exit0 on ENG-UK-0006 as zeobuild UID504, Xcode27.1(27A9269)/SDK27.0, two workers. Started 2026-10-11T05:15:17.515389+00:00, ended 2026-10-11T05:26:41.690693+00:00, duration 684.175304 seconds. Ordinary holder64606 released normally result=ok after11min; original local coordinator23146 and wrapper both terminal exit0, receipt fetched. Source remained clean. Independently reread all17 Zeo.app files and matched their receipt hashes. Receipt SHA256 d0511b3f2beab5db8f311a29f8283a77e8f0c4914d0b7ea410cab1097fd249e7. Fresh acquired headroom: CPU idle [74.4, 78.95], available memory90%, swap0, Data free358752538624 bytes. Both stages open no windows; GUI skips remain skips, not interaction acceptance.

The crash test exits an owned child with code23 before checkpoint installation, then reopens the database to prove neither orphan rows nor progress survive. Other tests exercise competing handles/stale CAS, rollback, latest-state replacement, exact owner cursor, reset/refusal/incomplete outcomes, escaping expansion, complete-empty progress, all four scope labels, keyset/query bounds, pinned-reader checkpoint refusal/release, actual WAL budget blocking/resume, row capacity and private-file hash preservation. The failure seam is test-conditional and absent from the App build.

Next: Architect review of exact PR81, then authenticated HTTP/enrollment and UI integration in its own scoped change. Current attended GUI/Metal usability remains pending; no window or installed App was opened or closed. Live service/principal acceptance, issuer/token custody, Runtime actor attachment/input fence and release signing remain separate dependencies. SOW165 distributed Developer ID/notarisation plan is unchanged and unimplemented. Runtime v3 release mail is owner evidence, not App verification. Existing local terminal remains independent from real actor authority.

This SOW is locally committed/bundled/restored as LOCAL-PROVENANCE-ONLY. The Runtime-owned bounded corpus/dependency governance blocker still prevents canonical records publication. No protected foreign corpus materialization, sparse-governance bypass, API transport bypass, Recorder acceptance claim or integrated record edit.

Review packet: evidence/messenger166g-cache-native-20261011/zeoapp-pr81-review.bundle, SHA256 3e93bab60878cf7d040d249243b02730695803e57014ede96fb113f2571636f7, requires accepted mainb54e5d6e. Native increment measured5465 bytes; the original receipt's source_storage18KiB estimate overstates it and is corrected additively in independent-qualification-verification.json. No original receipt edited.
