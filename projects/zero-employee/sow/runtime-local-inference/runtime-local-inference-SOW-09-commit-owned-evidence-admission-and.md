---
sow: runtime-local-inference
n: 9
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

# Commit owned evidence admission and allowance atomically

Elders issue693 comment5653708901 closes the parser correction and directs the lost-reply/restart ownership demonstration. This increment implements it in the canonical lifecycle writer, keeping current permission checks ahead of historical receipt lookup and materializing the first allowance charge inside the same aggregate commit as the job.

Typed grant scope separates actor, worker and recovery principals and includes immutable allowance/shared-slot policy and current time bounds. Actor revocation shares the admission lock and preserves committed job/resource state. Authorized exact admission retries return the original receipt without another charge, even when the allowance is exhausted. Revoked retries refuse before returning protected receipts. A generic authority callback or stripped ownership cannot mutate an owned job.

Worker binding observes and verifies an actual same-UID direct child through kernel process identity, fixes it to the attempt, and refuses engine reuse between jobs. Recovery requires the separately named principal and current recovery authority plus absence of that recorded incarnation. It reclaims only the owned process slot and keeps the allowance consumed. Mere process absence cannot authorize actor recovery; live processes and stale attempts refuse.

Behavioral qualification uses real subprocess death immediately before and after the durable commit, then reopens the store. It proves zero job/charge before commit, one job/charge after a lost reply, stable retry, revocation without erasure, independently authorized cleanup and idempotent recovery. Real test-owned sleep children establish process behavior, not llama.cpp or model qualification. Additional tests exercise exhausted allowance after cleanup, engine uniqueness, shared slots across grants, path scope and grant time boundaries.

Runtime [PR121](https://github.com/rodriveracom/zero-employee/pull/121) contains exact commit 8af6bb94bef195e654d06a4b4d84bfc43d99f5a5 on merged base 5657e5debdaf2c7f232a705f923c317d3877bfc0. Final request 3f6d9878150e858117c7db1c170ccecc35a89ad3ee98947d53bb679325fc66d1 PASSED at 2026-09-13T14:18:17.43761Z, plan digest 556e10d4790ef1b447d7f9678467464aba0c564bc672ad548230635bfede9bbe. The complete 76151-byte log has SHA256 db83946446b20feb4b245e213d846f0751e0105c7bbf3fde0d14704573c21771; the controller revalidated its signed receipt and original bytes. Qualification includes 20 race repetitions of the ownership and existing adapter suites, full make verify, release/CLI checks and runtime cross-builds.

The flat revision8 packet includes the complete preceding packet, current source/tests/diff, both complete isolated qualification records and logs, publication observations and this scope's limitations. It also records transfer of disk capacity/retention evidence to the separate CI commission, issue703 comment5653772792. No failed qualification is relabeled and no retention automation is claimed.

This boundary remains internal. Its principal strings must come from authenticated Runtime delegation/source authority; actor JSON is not authority. There is no actor-facing route, real inference worker/model startup, capability result acceptance or actor-disconnect proof. Pre-start recovery, memory/device reclamation, all-physical-consumer accounting, source ACLs, durable scheduling, actor consumption and the remaining platform/model/quality/observation obligations remain open. No LI/LM case is claimed complete at commission level. The accepted outbound, parser and storage findings stay closed.

All decisions and findings for this increment are filed in this chain and its packet. Continue the existing ownership integration commission without another architecture-permission round; production and end-to-end usefulness remain unqualified.
