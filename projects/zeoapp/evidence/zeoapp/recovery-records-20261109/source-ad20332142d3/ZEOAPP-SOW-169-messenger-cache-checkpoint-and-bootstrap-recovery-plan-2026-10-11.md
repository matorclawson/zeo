---
sow: "zeoapp"
n: 169
rev: "ei"
supersedes: "eh"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-11"
updated: "2026-10-11"
requested_by: "Architect PR81 medium recovery finding before HTTP/UI integration"
status: "HELD"
lifecycle: "RECOVERY-FIX-IMPLEMENTATION-PLAN"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-v2-cache-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "111c8dd9793d7bd75717f06440575ffd926439ed"
last_head_work_repo: "032708e303f3270f22c6cdfb72cecd26f1bc9f48"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Implement raw checkpoint CAS recovery and marker-proven first-run recovery without adopting foreign data.", "Qualify corruption/reset and real initialization-crash fixtures with full native gate on the supported native wrapper.", "Update same PR81 exact head and send Architect retained failures/new qualification for re-review."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Messenger PR22 exactbc34 merged e6bc5dff17:36:38UTC; current service stillab915551/CLI61cf7a86. Qualified serving/principal pending; source/native qualification independent."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# Recover damaged metadata checkpoints and interrupted first initialization

Architect ans_01f96265dc1008d9 source-read APPROVE-WITH-LOWS at exact032708e3 includes MEDIUM: malformed stored checkpoint blocks normal discard, and interrupted first-run setup leaves application_id0 that cannot open. Fix before authenticated HTTP/UI wiring. PR81 is still open at the qualified source; return it to draft while this scoped recovery revision changes its reviewed head. Old qualification and review remain exact-head evidence, never retroactive acceptance.

Add an explicit raw stored-checkpoint recovery basis, bound to its scope. Reading this opaque basis and comparing it under BEGIN IMMEDIATE must not require decoding the checkpoint. A stale or wrong-scope recovery basis cannot clear newer/other work. Explicit recovery removes only the selected scope, retains private notes/queued work, and requires a fresh owner page afterward. Normal decoded-checkpoint CAS remains unchanged.

For first-run setup, create a small durable, exclusive owned creation-intent marker before creating the fixed database file. New file mode0600 precedes WAL creation. Under the SQLite write transaction, allow bootstrap/recovery only when that marker is valid, application_id/user_version are zero and no user schema objects exist. Otherwise keep foreign/unmarked databases refused. Create tables and application identity together in one transaction; successful prior databases remain compatible. Marker is local creation provenance, not an authentication/security boundary. Do not unlink SQLite journals, adopt foreign schemas or destroy ambiguous old files.

Native fixtures must corrupt the stored checkpoint, obtain raw recovery basis, demonstrate stale/wrong-scope refusal and successful scoped reset/rebuild without private-file changes. Owned child-process exits before and during initialization must reopen successfully. Unmarked empty database and a marked zero-identity database with foreign schema remain refused. Test crash seams must remain conditional to native test compilation only.

Use ENG-UK-0006/zeobuild504 pinned toolchain, two workers and sequential focused/full native stages. SOW168 applies: this direct native Xcode gate keeps the existing supported wrapper; Pomar managed submissions are separate and no host-lock wrapper around their waits. Coordinate actual shared load before the new run. No GUI, actor attach, production signing/install or token/account changes. Low same-user path race, existing directory permissions and repeated envelope decode remain named review observations, without widening this scoped recovery change.

This plan is locally add-only committed/bundled/restored. Canonical governance/publication and Recorder acceptance remain NOT_RUN pending the Runtime-owned bounded loader/dependency route. Next authenticated connector/UI work follows closure of this recovery finding.
