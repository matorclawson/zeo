---
sow: "zeoapp"
n: 185
rev: "ey"
supersedes: "ex"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-11"
updated: "2026-10-11"
requested_by: "zeoapp#184"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-connector-readiness-2026-10-11"
last_host: "matormini"
last_head_sow_repo: "1679bd5780bf460d87880d2c1a79c01b9ab4194f"
last_head_work_repo: "8b2ab0fcfa5d1433bf3f95734674e080f0176625"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Return scoped source closure at exact Pomar9d1e7b85 without another acknowledgement request.", "Continue App-owned off-UI cache and deterministic guard preparation.", "Inspect negotiated reconstruction/wire and remote authority separately on owner delivery."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Current owner ans_09b75340be52811c: export/v2 serving not built, waits on RT relay counter; Phase1 identity/enrollment/issuer unbuilt. export/v1 rev b is same-host attribution-only, no cross-seat capability. Separate merged source, supported serving and principal admission required."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# The slice-1 detach finding is closed in inspected source

POMAR-CC ans_454495baf073bedc returns a correction for SOW184. Independently queried zeroemployeeorg/pomar PR122: OPEN at exact9d1e7b856285edaef11f4d38a6b899bf084fee26, base49c3d49dbd8b856159fae9305fe54f850b59696b. Preserved host.go, host_test.go and winsize.go pinned to that head, plus host/test diffs against inspected6b4691ca. The extra winsize change reports ioctl/reopen errors. No full foreign checkout, sensitive transcript or credentials fetched.

SOW184's concrete Detach/Control finding is CLOSED at static source level. Detach now takes the session mutex once, calls releaseLocked to invalidate epoch/controller, marks gone and removes the viewer before unlocking. Control's gone check and queue's added gone refusal prevent a concurrent grant/queue surviving detachment. Whichever operation gets the lock first, Detach returning leaves no controller identity for that client. Detach does not stop the program. The new tests assert post-detach control/input/resize refusal and surviving program; another races Control with Detach 300 times. This is repeated concurrency stress, not a deterministic forced-interleaving regression. The source invariant closes the inspected defect; the fixture limitation is kept explicit rather than treating -race as proof of logical-race absence.

writer now retains the originating client and increments Written, Partial, Failed or Refused under the mutex; it captures PTY Write byte count/error, never resends a partial remainder, and only updates recorded geometry when resizeTTY succeeds. Outcomes are aggregate per-client counts, not revisioned per-operation remote delivery receipts; Written means successful host write/resize, not that an actor consumed or acted on input. New outcomes fixture covers successful input and resize; partial/failure outcomes are not established by that fixture. Future negotiated v2 still needs explicit acceptance/delivery/unknown semantics, without replaying uncertain input. Exit audit is invoked before Done closes; audit callback failure is not turned into proof of durable recording. No new source findings or further fixture demands are assigned by this closure.

Owner reports race count=2, five plain runs and make verify PASS. App did not execute those tests or inspect their gate receipts. Independently inspected source and test text are the evidence here, not runtime qualification. Planned observer-generated-response suppression in slice2 is owner-reported design intent, not inspected implementation in this slice. Complete remains byte-replay coverage, not reconstruction. Slice2 reconstruction continuity, slice3 negotiated framing/history bounds, actual remote principal/ingress and Runtime authority allocation remain separate pending owner work. Nothing in this closure adopts v2, attaches the App to an actor or authorizes migration away from tmux.

Return one final FYI to POMAR-CC closing the finding, naming exact9d and the evidence limits; no answer is requested. App source stays clean8b2ab0fc with PR84 mergedc9fc3cf4. No App code changes, PR, native/GUI/live execution, remote grant, service operation, signing or release. Independent cache initialization/fixture improvements remain next App implementation; peer source review is completed, not an implementation pause.

Add-only SOW185 ey supersedes184 ex, LOCAL-PROVENANCE-ONLY. Canonical governance/push/Recorder acceptance NOT_RUN under the existing corpus-loader blocker; no bypass. Own patch/increment bundle and independent own-blob restore establish recoverability. NextSOW186 ez.
