---
sow: "zeoapp"
n: 166
rev: "ef"
supersedes: "ee"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-11"
updated: "2026-10-11"
requested_by: "Operator: ok go ahead after Architect update; implement atomic SQLite metadata cache"
status: "HELD"
lifecycle: "IMPLEMENTATION-PLAN"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-v2-cache-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "82ed88aaec482d06eb3f82b1c298f60c878d4a29"
last_head_work_repo: "b54e5d6ec69944c3436c1b9998262001e0058397"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Implement separate bounded metadata SQLite database using existing export/v2 decoder and expected-checkpoint CAS.", "Run rollback, child crash/reopen, namespace isolation, update/replay, empty/reset/refusal and resource-bound fixtures on ENG-UK UID504 under ordinary lock.", "Preserve exact source/receipts, publish one review PR, notify Architect with actual verification and remaining GUI/live boundaries."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Messenger PR22 exactbc34 merged e6bc5dff17:36:38UTC; current service stillab915551/CLI61cf7a86. Qualified serving/principal pending; source/native qualification independent."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# Atomic Messenger metadata cache implementation plan

Implement in the independent clean workspace zeoapp-messenger-v2-cache-20261010, branch zeoapp/messenger-v2-cache-2026-10-10, base b54e5d6ec69944c3436c1b9998262001e0058397. The operator authorised the continuation after the Architect update. No new dependency: use system SQLite3 and existing Foundation/export-v2 decoder.

Store only bounded rebuildable latest-state message metadata and the exact returned checkpoint, isolated by authority/principal/inbox/store incarnation. BEGIN IMMEDIATE, compare current checkpoint with the request's expected checkpoint, parse using that checkpoint, upsert validated rows and persist returned continuation in one commit. upper_bound remains observation only. Refused/reset/incomplete outcomes never install progress or erase existing data. Empty complete pages may install their validated returned checkpoint.

Separate fixed-name owned cache database from local-work.sqlite and imported reading.sqlite. Database byte cap, per-scope row cap, bounded query pages, SQLite-owned WAL maintenance and explicit busy/capacity errors; no filesystem journal unlinking, automatic private-data cleanup, automatic network requests or account admission. Reject symlinks and foreign database identities before mutation. Scope reset/discard is explicit and retains other scopes/private files.

Meaningful native fixtures: stale concurrent writers, metadata update, page/cursor rollback failure, real child process termination before commit then reopen, authority/principal/inbox/incarnation isolation, empty complete page and refusal/reset/incomplete outcomes, bounded queries/storage and private-file byte preservation. Test seam conditional to test compilation only. Native suites remain ENG-UK-0006/zeobuild504, pinned Xcode27.1/SDK27.0, two workers, sequential focus/full stages, normal owner-installed shared lock and fresh resource admission. Current readonly status reports RTv3 liveholder87317; do not alter or interrupt it. No windows, signing, deployment, live Messenger read/ack, Runtime store access or actor attach.

SOW165 remains the distributed release plan. Canonical records loader/governance blocker remains; this plan is locally committed, bundled and independently restored, not published or accepted by Recorder.
