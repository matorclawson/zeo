---
sow: "zeoapp"
n: 184
rev: "ex"
supersedes: "ew"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-11"
updated: "2026-10-11"
requested_by: "operator directive 2026-10-11; zeoapp#179, zeoapp#180"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-connector-readiness-2026-10-11"
last_host: "matormini"
last_head_sow_repo: "db5d07100adbfc268c8cf6e61de9a479634442df"
last_head_work_repo: "8b2ab0fcfa5d1433bf3f95734674e080f0176625"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Send exact Pomar slice1 detach/control interleaving to POMAR-CC; inspect corrected pin on return.", "Continue App-owned off-UI cache initialization and deterministic guard preparation.", "Review versioned reconstruction/wire and remote authority separately when owner pins arrive."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Current owner ans_09b75340be52811c: export/v2 serving not built, waits on RT relay counter; Phase1 identity/enrollment/issuer unbuilt. export/v1 rev b is same-host attribution-only, no cross-seat capability. Separate merged source, supported serving and principal admission required."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# Pomar session slice 1: consumer inspection and detach race

POMAR-CC message msg-pomar-cc-pomar-cc-20261011-pr122-zeoapp reports how SOW179/180 map to Pomar slice 1 and planned slices 2/3. Independently queried https://github.com/zeroemployeeorg/pomar/pull/122: OPEN, not draft, exact head6b4691ca2f5e3aa66154828744da2c1259f58ddc, base49c3d49dbd8b856159fae9305fe54f850b59696b. Preserved only the two new source/test files at that pin. No whole foreign checkout, private output or credentials copied. Inspection is static; owner-reported race tests/make verify are not App-executed qualification.

Source supports the intended first slice: SessionHost caps eight sessions/eight viewers, retains one MiB output, bounded viewer/input queues; snapshotLocked and attach/resnapshot share the output mutex and provide [From,To) plus subsequent offsets. Snapshot Kind is replay and Complete means base==0, not reconstructed terminal state. A replay even from byte zero does not encode prior geometry changes, so it must not be promoted into an exact reconstruction claim. Viewer input/resize is refused by the controller/epoch check; writer rechecks grants and marks in-flight writes; Control attempts a bounded fence and refuses an uncertain successor. None of this establishes authenticated remote principals, durable actor authority or App attachment. PR body explicitly says wiring is absent. Slices 2/3 remain plans, not delivered contracts or source.

Concrete static finding at host.go613-622: Detach invokes Release, which unlocks the session at604, before it reacquires the lock and sets gone. A concurrent Control on that same Client can acquire the session lock in between, see gone=false and reacquire control. Detach then marks gone/deletes the viewer but leaves s.controller and the new grant epoch intact. Client.queue at573-589 tests controller and epoch but not gone; the detached client can still enqueue input/resize. This is a logical interleaving, not necessarily a Go data race, so owner -race results do not close it. Request one correction: make detached-state transition and grant revocation atomic under the session lock, reject gone clients at queue defense, and add a deterministic concurrent-detach/control regression covering controller identity, grant invalidation, input and resize refusal, with the program surviving detach. Owner chooses implementation; App does not alter Pomar source or take over its gate.

Input currently acknowledges enqueueing, not actual PTY delivery: writer ignores Write byte count/error and resize outcome. Future v2 must preserve queued versus written/partial/unknown outcome and must never automatically replay uncertain input. That is a retained SOW179/180 wire requirement, not a claim of an implemented wire bug. Observer SwiftTerm adapters must suppress terminal-generated replies as well as deliberate keys and resize. Reconstruction continuation, explicit negotiation, encoded/decoded/page bounds, stable history identity and remote principal/authority remain prerequisites on their owners. No request to repeat already delivered designs or standing remote-allocation requests.

App source remains clean8b2ab0fc; PR84 is actually mergedc9fc3cf4 at its approved tree. Local interactive PTY/SwiftTerm remains distinct from actor transport. No App source change, PR, native build, GUI window, live actor attachment, remote access, service operation, signing or deployment here. Independent off-UI cache initialization and deterministic guard preparation remain next App work; this consumer finding does not pause them. Return one scoped reply to POMAR-CC with exact source pin and local SOW184 provenance. No courtesy reply loop requested; the owner should return a corrected source/test pin when ready.

Add-only SOW184 ex supersedes183 ew, LOCAL-PROVENANCE-ONLY. Canonical governance/publication and Recorder acceptance remain NOT_RUN because the known corpus-loader route is unresolved; no hook/API bypass. Own patch/increment bundle and independent own-blob restoration verify recoverability. Next SOW185 ey.
