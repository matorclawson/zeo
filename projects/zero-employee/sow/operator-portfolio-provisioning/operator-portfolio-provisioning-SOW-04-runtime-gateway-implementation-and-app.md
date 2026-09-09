---
sow: operator-portfolio-provisioning
n: 4
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-08 implement issue641 runtime counterpart
  in Judge Dredd mode
ledger:
- claim: scoped-operator-gateway-and-shift-kernel
  state: SHIPPED
  commit: rodriveracom/zero-employee@c86fde380a47657a96427f738fc8f654953f565b
  check: make verify exited 0 with 1156 Python tests and one existing skip, Go vet,
    race tests and crash gate. TestOperatorGatewayMeetingPlanAndReconciledPullRequest
    covers actual socket and stored proposal wiring with controlled provider uncertainty.
    TestGatewaySubprocessReconnectDoesNotOwnRuntime covers the real CLI process. Separate
    compiled CLI real coordinator canary passed dropped reply, daemon restart and
    revocation. Full log and canary receipt are in evidence/issue641-runtime-implementation-20260908.
  gate: make verify
branch: principal/zeo-runtime/operator-gateway-20260908
issue_first: true
last_head_sow_repo: 62503e6b
last_head_work_repo: 56781273028b375dda54dcd83111fd6478b8dc1e
next_three_acts:
- Inspect PR99 runtime API and protocol fixtures at 56781273028b375dda54dcd83111fd6478b8dc1e
- Connect the app Principal typed transport to the restricted gateway through issue641
- Pair the two Macs and record the real meeting to README to one observed PR acceptance
  including reconnect and quiet time
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
standdown_cause: DOD-MET
standdown_ground: The immediate runtime implementation seam is complete and verified
  at PR99. Integrated client pairing and a real provider acceptance run are not claimed.
supersedes: 3
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Runtime gateway implementation and app integration handover

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HANDOVER

SOW04 closes the implementation checkpoint in SOW03. The Operator-authorized immediate R1 and bounded R2/R3 runtime seam is implemented. Restaufwand one denotes integrated client/provider acceptance, not missing gateway code. The broader R4/R5 project provisioning, interactive remote consoles, federation, calendar adapters, indefinite account/actor rotation and controlling program remains explicit in the original counterpart and is not graded complete by this delivery.

Code is c86fde380a47657a96427f738fc8f654953f565b, published at 56781273028b375dda54dcd83111fd6478b8dc1e in https://github.com/rodriveracom/zero-employee/pull/99. PR97 merged during implementation at f4c9a129d0ffa991a07f87fb35848f9bca633951. The new branch starts at that exact merged base. A merge-only commit preserves b2c03d5, the earlier local recovery checkpoint; tree equality with c86fde3 was checked. The obsolete local runtime recovery branch was then retired, with its bytes/history retained in the published graph. Org recovery records remain on their existing branch and are included in the preservation PR rather than deleted or repeated.

The client/server boundary is operational code: fixed server-selected device, scoped allow-list, expired/revoked-device refusal on every request, no raw local dispatcher passthrough, bounded length-prefixed JSON, duplicate-key/invalid-UTF8 refusal, correlated replies, serving build identity, event epoch/cursor, durable operation reservation and same-key reconciliation. The gateway never owns actor/runtime lifetime. Host enrollment and remote declared-availability editing are distinct. Client cannot add scopes, supply a capsule/subject or change host/provider credentials through its payload.

The planner uses one declared operator calendar across organizations; readiness and coherent full intervals determine the prepared buffer. Empty availability holds. Rest and window exceptions are explicit and limited. Briefing placement is at declared boundaries. Ratification binds exact plan/input revisions and grants no external effect authority. Corrections persist and recompile into a proposed plan; suppression is limited to informational questions with matching scope/question/evidence. A changed artifact must reappear. Shutdown preserves unfinished work and retained plans. Repeat ratification of one shift does not inflate shift count. Time-bounded presentation receipts cannot cross a known rest/device-expiry boundary and do not prove attention or acceptance.

Existing meeting and document-change kernels supply the actual first plan item. The native proposal handler projects a stored README proposal automatically. The remote app receives scoped transcript/understanding and exact immutable review bytes; the server constructs operator binding references. Authorization retries preserve the first server timestamp after checking current authority. Submission reconstructs the stored content authorization, rechecks the current binding and delegates to the existing provider effect journal. An uncertain result remains RECONCILING and retries observe the original effect. Old superseded proposals remain inspectable but refuse new authorization/submission. A PR receipt resolves the pending human review while explicitly leaving outcome acceptance false.

Evidence: projects/zero-employee/evidence/issue641-runtime-implementation-20260908/ contains the complete flat ISSUE641-RUNTIME-IMPLEMENTATION-REVIEW-PACKET-v1.md, SHA-256 source manifest, full make verify log, and compiled-cli-local-recovery-v1.json. The packet includes all changed source, directly used kernel context, exact diff and verification logs; external reviewers need no repository access. Public runtime contract: docs/operator-gateway-v1.md. Versioned schema and examples: protocol/operator-v1.schema.json and protocol/fixtures/operator-v1/.

Verification: final runtime make verify exited zero with 1156 Python tests and one existing sibling-org-dependent skip; Go formatting/vet/race and crash gate passed. Push hook repeated the same Python count. The isolated real compiled CLI/coordinator canary verified a committed reply discarded before reading, surviving gateway death, restart-preserved epoch/operation and revocation on the existing channel. Its SSH and real-provider flags are explicitly false. Corpus make verify passed all configured gates. The final gate caught a missing release fragment after moving off the already merged PR97 branch; a new minor fragment was added and the full gate rerun. No dependency was added.

This is not a claim that the client Mac has been paired, the Swift SSH transport is connected, or an actual GitHub effect has passed integrated acceptance. The app Principal owns that client work. No production actor, provider login, SSH/key policy, firewall, service installation or app build was changed by these tests. The schema supports the agreed runtime integration without authoring the app Principal's worktree. The state store currently refuses beyond its 32 MiB bound and retains 4096 cursor events; indefinite archival, engagement/controlling reports and universal production-buffer admission are explicitly subsequent storage/product work, not hidden behind a success flag.

Next: consume PR99 and the flat packet through issue641; complete app transport/pairing against the exact server contract; then capture real two-Mac, real README PR and quiet/focus/reconnect acceptance receipts. There was no early elder implementation-acceptance request. All decisions and findings in this turn are filed in the SOW chain and implementation packet; no decision remains solely in chat.
