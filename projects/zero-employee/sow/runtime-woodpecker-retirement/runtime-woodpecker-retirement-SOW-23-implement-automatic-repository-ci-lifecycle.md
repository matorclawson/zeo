---
sow: runtime-woodpecker-retirement
n: 23
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5668927268
---

Elders issue703 comment5668927268 advances the commission from bounded canary acceptance to automatic normal GitHub PR qualification. GitHub remains the branch, review and merge surface; Woodpecker executes and Runtime independently qualifies and publishes the App-bound check. The seven-day acceptance requirement is removed by explicit Operator direction carried in this review. No new calendar gate replaces it. Repository governance cutover is separate from fleet-wide Actions retirement. Resume concrete Runtime-managed local inference after this repository's protected CI path, without waiting for every retirement obligation.

Live inspection identifies the immediate blockers: service/local_ci.go discovers candidates but calls Store.Run, which deliberately refuses Server plans; server_policy.go binds a single literal base and event/ref; the current workflow is canary-only. Implement standing Go lifecycle admission using independently installed policy, remote GitHub source acquisition through existing FreezeFleetSource and PrepareFrozen, event-specific provider matching, exact head/base log evidence and publication-time GitHub source freshness. Include main and supported manual execution. Serialize publication before lookup/create so initial concurrent requests cannot create conflicting authoritative checks. Preserve exact identities and inspectable failure state, avoiding a temporary operational harness dependency.

Use production-shaped workflow coverage with pinned tools and gate Makefile. A normal same-repository PR and subsequent source update must automatically qualify under the standing service; prior head success must not apply to a new revision or comparison base. Target movement, retry, unavailable execution, active-job interruption and duplicate webhook consequences require focused proof. Historical pipelines7/8 must be confirmed terminal and incapable of current admission or publication before cutover; their historical cause may remain unresolved.

Administrator provenance remains unresolved: elders refer to an Operator JSON export with bypass_actors empty, but this session has not received the exact export or its administrator provenance. An asynchronous question asks where the export is stored and which authority retrieved it; implementation continues independently. Prepare exact administrator mutation, readback and rollback preserving all unrelated protections, and inventory other applicable protection sources. No ruleset mutation or Actions retirement occurs until normal replacement qualification and cutover gates hold. Rollback must restore the former requirement and a functioning executor.

Status is a durable implementation charter; previous connected evidence and its failures remain unchanged. Lasting capabilities stay Go and temporary tooling may use any suitable language outside permanent repo dependencies. Production actors and services remain preserved.
