---
sow: runtime-local-inference
n: 2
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

# Implement the evidence transaction writer and retain the admission boundaries

This advances [SOW01](runtime-local-inference-SOW-01-map-the-local-inference-commission.md) after the elders' explicit bounded implementation direction in [issue693 comment5649523884](https://github.com/rodriveracom/org-zeroemployeeorg/issues/693#issuecomment-5649523884). The full local-inference commission remains the charter. The next meaningful outcome remains a recoverable resource-accounted job consumed by a real actor with measured usefulness; this first internal writer is an implementation prerequisite, not that complete outcome.

Runtime [PR116](https://github.com/rodriveracom/zero-employee/pull/116) is published for review, not a draft, at exact head469f06b8730dcd5a61d30926f0cfb0eec43b2f29. Commitc3df77dd4a78c6f7495a095e64d5041b85f9c805 adds the Go lifecycle transaction boundary, its real process contention/death tests and release fragment. Commit469f06b separately strengthens the existing custody-epoch test's interruption precondition and bounded setup budget; production cutover logic and deadlines are unchanged. Runtime main remains27b3202; no protected merge or new installation is claimed.

The [flat implementation packet](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-1.md) is540,816 bytes, SHA256daf05cc82d587447feffb3a62e217f8df81816cdb9e0c0bea89391e9ceb1c606. Its [manifest](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-1-MANIFEST.json) binds each embedded body by byte offset, length and digest; assembly readback checked every body. It contains the elders' decision, complete matching writer/test/grant/store sources, original commission/source map, full qualification plans, requests, receipts and logs, and the finite cleanup record. The original source-map REV1 remains unchanged.

The authoritative writer is Store.CommitEvidenceTransaction under the existing lifecycle admission mutex/flock. One atomic aggregate binds the job revision, existing staffing resource postings, outbox intent and idempotency receipt. Existing atomicJSON provides file fsync, rename and parent fsync. Retries reauthorize and resync the directory before acknowledging visible prior state. Result selection retains reservations; a later authorized cleanup can release capacity without rewriting the selected result or delivery intent. This does not implement a second financial ledger or new allocation arithmetic.

Final exact-head request3dd10f05079350412b6ddb52687ee1b8529a519539940afc54a70e12ccd613b0 passed at2026-09-13T00:37:39.999438Z. Plan digest08687869ad584f6aa3a8ea8e4afed85e3470f4d31a85a19a6616c1581cbbe32f; source bundleb21e7f8699c31a32631cc10c7c841b2104e2936388d6df4852ba3abfa75e3973; full38,329-byte loge04b93cf14e4e22a3e526a2174327ba2adc0576e601f90c10549e7076b6cdee4. The trusted controller reverified the signed receipt and its bindings. The full isolated Go gate includes make verify, all race tests, no-Python content scanning, release-fragment checks, command self-tests and Darwin cross-builds. Host-safety advisories retain their meaning: the new tests signal only child processes they spawned. Linux proofs are not native macOS engine custody or app acceptance.

The receipt-gated publisher pushed exactly469f06b from the separate trusted publisher checkout. Its durable receipt digest issha256:d2673f0618cd3051a56a5ddc96084cf811504d0e7772e82330aa61ef1e48b11c. The separately reviewed CI publication binding changed only ID, repository path and evidence URL from the prior policy, retaining existing App identity, credential selectors and restrictions. App4796237 published ci/zeo/runtime success, independently read back on the exact head. This check publication grants no merge or production inference authority.

Earlier evidence remains honest: initial focused run UNKNOWN because PATH omitted installed Lima; corrected focused run PASSED. First full run passed make verify then failed the Darwin copy with ENOSPC. Exactly three verified completed guest checkouts were removed after host/guest source hashes and terminal outcomes matched; root free space increased from27,860 to988,708KiB. Before/after host receipt observations and source custody were identical. Docker, other job directories, receipts, logs and source bundles were preserved. No automatic retirement receipt is invented for explicit cleanup.

Second full run failed an existing custody recovery test. The old test accepted any initial Apply error, with a one-millisecond fixture observation budget. That is a plausible early-failure explanation, not a captured diagnosis of its discarded fixture. The stricter exact-interruption diagnostic passed300 isolated repetitions. Final tests retain that stricter precondition with a one-second setup budget; the final full run passed. Full generationv3 was prepared but never executed; v4 is the actual final-head qualification.

Remaining implementation: authenticated CLI-to-assignment delegation and source ACL integration, global resource-consumer coordination, durable job scheduling independent of socket lifetime, result payload storage, bridge dispatch/reconciliation and actual actor consumption, private native engine/model receiving and qualification. The packet names the supported recipient-state matrix and preserves result persistence, dispatch, provider acceptance and actor consumption as distinct facts. Existing authorization.ResolveAuthority and CheckLive are integration points; kernel peer identity and caller role/endpoint claims alone are insufficient. No inference API or model process is activated. All80 LI and16 LM remain unpassed at commission level; five actual observation days and independent truth remain required. The separate Go migration operational holds in runtime-go-only SOW63 and PR113's native installer gate are not waived.
