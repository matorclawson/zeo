---
sow: connection-program-682
n: 2
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: SELF-CORRECTION
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: All six slices in SOW01 meet their gates with deployed conformance evidence
  and exact production approval
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: connection-program-682#1
---


**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# Reconciliation and first behavioral repairs

Continues SOW01 without reducing any of its six slices or 72 cases. The source/composition inventory v1 records private main fc82b60, review c004d4e, released Core4fb6dc9c, Creator3aed47c, and Runtime/App shared monorepo35b7d99 with pending independent PRs108-110. Default private source exposes root/health only; browser journeys and production Broker composition are absent. Actual deployed coordinates, roles and active native binary remain UNKNOWN. An empty GitHub deployment list does not prove no deployment exists.

Private commit7b6e494 upgrades PR5 from Core0.10 to0.11. Both pins passed the same95-test gate. This proves service compatibility only, not deployed or old-client/new-server acceptance. Commitf72e678 fixes two independently reproduced failures in app/enrollment/oauth.py and repository.py: an already-consumed callback was returned to a second caller as an exchange claim, and SQL storage persisted a redacted PKCE reference that could not redeem custody after reload. The regression failed on both original adapters. In-memory and SQL adapters now refuse in-flight replay; completed replay returns its existing connection; lost exchange cannot trigger another call. A barrier-controlled two-writer SQL test proves one winner. Full make verify passed100 tests and91.07 percent coverage. These are local SQL/SQLite proofs; deployed PostgreSQL contention and the complete uncertain-state/repair UI are unproved. Existing rows with redacted references require fresh consent; that identifier cannot be reconstructed. Public serialization remains redacted.

Next: typed versioned presentation metadata beside ServiceRequirement/ExecutionProfile; seven independently fresh availability dimensions with all blockers and a deterministic primary; fixed actions with authorization destinations retained only in server configuration. Reuse Connection and receipt families. Catalogue coverage must include all19 tracks and honest per-profile limitations, with actual UI consumption bound to the precise Core revision. An all-clear snapshot grants no dispatch authority. Provider facts, resource semantics, identity/entitlement and Runtime issuer binding remain separate qualification. The proposed prepare/consume/commit seam still needs its required joint schema/order ratification before implementation.

Operator account identifier and rehearsal-recipient clarification is pending; no secrets requested. No live provider qualification, customer admission, production send or independent acceptance is claimed. Continue implementation and review preparation while these external identifiers and later exact business approval remain outstanding. Local test logs: /private/tmp/zcp4-connection682-private-baseline-v1.log, /private/tmp/zcp4-connection682-private-core0110-v1.log and /private/tmp/zcp4-connection682-enrollment-claims-v1.log. Both private commits are pushed to the existing PR5 branch.
