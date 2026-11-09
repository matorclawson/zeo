---
sow: "zeoapp"
n: 187
rev: "fa"
supersedes: "ez"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-12"
updated: "2026-10-12"
requested_by: "operator directive 2026-10-12"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-cache-20261010"
branch: "zeoapp/messenger-connector-readiness-2026-10-11"
last_host: "matormini"
last_head_sow_repo: "d9b07e043cadc043e357d7a3f2223af97b9962fe"
last_head_work_repo: "8b2ab0fcfa5d1433bf3f95734674e080f0176625"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Use a fresh zeoapp/ branch from golden main; update the old origin-only push helper before reuse.", "Continue App-owned off-UI cache and deterministic guard implementation; publish only to fork.", "Open fork-to-gold PR with exact head in body; retain records via zeo-ledger and separate merge authority."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Current owner ans_09b75340be52811c: export/v2 serving not built, waits on RT relay counter; Phase1 identity/enrollment/issuer unbuilt. export/v1 rev b is same-host attribution-only, no cross-seat capability. Separate merged source, supported serving and principal admission required."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
# Source publishing moves to the existing matorclawson fork

Architect p1 msg-architect-20261012T031108Z-e2c99f relays the operator's verbatim October12 instruction and RULING471 sections1/6: source branches go to matorclawson/<repo> under the seat prefix, fork-to-gold main PRs, existing credential only during the named expiring transition, no gold-push fallback. Independently read and preserved the referenced forks-and-automated-merging-plan-v1.md. Step1 is active; automatic merging depends on later operator acts, revised ruling, custody/rulesets and qualification, not on this message alone. No expiry date was invented or role-App credential provisioning implied.

Verified authenticated tooling reports matorclawson, and GitHub reports matorclawson/zeoapp is a fork of rodriveracom/zeoapp. Read-only ls-remote shows fork mainc9fc3cf45d437ab3cb311173918c510f6dc64b84, matching the last verified golden merge. Golden App open PR list is empty, so there is no current PR to move. Own source remains clean8b2ab0fc. Enumerated the shared common Git directory worktrees: all under this seat's recovery tree, no peer source checkout. Added remote fork https://github.com/matorclawson/zeoapp.git and set repository-local remote.pushDefault=fork. Preserved the exact declared configuration and before/after source identity in routing-verification.json. Existing origin golden fetch URL, Git identity, source files, branches and history remain intact. This default selects fork for implicit pushes; explicit origin commands bypass it and must not be used.

Important local workflow exception: scripts/push-pr-branch.sh explicitly executes git push origin and resolves PRs assuming the old head namespace. It is not run and is unsuitable for the new route until updated in a fresh source change. Future work starts a fresh zeoapp/<topic> branch from fetched golden main, then explicitly pushes that branch to fork and opens the PR with --repo rodriveracom/zeoapp --base main --head matorclawson:zeoapp/<topic>. PR body binds matorclawson/zeoapp:zeoapp/<topic> at the exact SHA. Do not recreate the merged readiness branch, migrate old closed PRs or silently fall back to gold. Next source workflow update should make the helper fork-aware before it is reused. No push or PR creation was performed for configuration-only progress. This message does not make an expired shared-credential transition indefinite; owner-delivered expiry/Broker route updates must be applied.

Records are unchanged: no fork remote/default change in org records, canonical publication still through zeo-ledger and the admitted governance route. Existing local corpus-loader blocker remains and is not bypassed. This new record is add-only LOCAL-PROVENANCE-ONLY; patch/increment bundle/independent own-blob restore establish recoverability, not canonical filing. Canonical governance/push/Recorder NOT_RUN. App native/GUI/live/provider/actor operations, credentials/signing/account changes and merging are NOT_RUN. App-owned cache work remains active; first next source step also fixes the publishing helper on the new fork route.

Return one final FYI to Architect with verified fork/default, zero open PRs and helper caveat, no acknowledgement ask. SOW187 fa supersedes186 ez. NextSOW188 fb.
