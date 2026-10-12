---
sow: zeo-rt
project: zero-employee
n: 229
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 228
requested_by: "Finish the merged-contract Runtime wire component and return concrete source proof and publication route packet"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-broker-door-wire-20261012
last_host: matormini
last_head_sow_repo: 46828c9700b1f6f11d453219578509f521cc6205
last_head_work_repo: cac0349af2a59c98d51a482b00a5876215489d13
next_three_acts:
  - "Request exact-source review of the frozen cac0349a bundle"
  - "Obtain an actually executable admitted protected publication route without actor credentials"
  - "Continue the facade with pinned digest parity and durable request identity after source review"
---

# Qualified offline wire component

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: HELD for source review and a current protected publisher route; final changed-package gate PASS.**

Runtime source cac0349af2a59c98d51a482b00a5876215489d13 on main18ba644db104732968210cb5fff5f9d39a37ce39 implements the first offline Broker door boundary. internal/brokerdoor embeds the19 exact schema documents from Broker1.4.0 mergec134661e. It compiles fixed draft2020 schemas with an offline loader and validates six complete envelopes. Existing authorityjson preflight rejects ambiguous keys, malformed UTF8, trailing documents and excessive depth. JSON numbers retain precision. Wire, UTF8 field and decoded-file size bounds are enforced. Errors are fixed codes; no caller controls a schema URL. There is no CLI, transport, credential lookup, subject authentication or provider call.

The30-case upstream fixture retains every case, schema and expected verdict. Exactly two synthetic unknown-field values were shortened for the unchanged credential detector; the local fixture is not byte-identical to upstream. pins.json explicitly separates upstream SHA2563394ad34aabfeae2e5cab717d8e31845be66eaa54915f60713cf8cb04c7d45ca from adapted SHA2565a3db1a35f11ee582cea320c36ad3ea20c360eafae034b9fdbaffb19a8ac0ad5. Additional race tests cover byte boundaries, Unicode/escape inflation, fractional large integers, invalid base64, malformed/duplicate JSON and concurrent validation.

Test-only bridge fixtures now use fixed historical times, while the real remote helper checks the actual expired-policy refusal before creating a job. The publisher synthetic request timestamp is bound to its historical completion epoch. Explicit expired-bridge and signed wrong-host refusals remain. Production bridge constants and enforcement are unchanged. The release fragment is no-user-change: this helper is not yet wired into a public command.

# Exact native result and earlier failed attempts

On ENG-UK-0006 as zeobuild UID504, original ordinary wrapper33267 admission readback at01:53:00.713Z and completed at2026-10-12T01:54:37.960Z. Focused brokerdoor/localci/publish race tests passed, followed by the complete make verify-publish RELEASE_BASE=origin/main gate: project/release/content checks, format, build, vet, darwin build/vet and all three changed packages' serial race tests passed. The final source remained clean. The original wrapper exited0 and released normally after98seconds. The completion record is unsigned preparation evidence, not a publication receipt, deployment or Runtime admission.

Earlier attempt1 exited2 after focused wire PASS and long socket paths/expired historical fixture failures. Attempt2 exited2 with every full-suite package except the historical publisher fixture passing. Attempt3 passed all focused packages, then exited2 on the two fake fixture credential values. Each wrapper released normally. Their complete gate logs and terminal/admission/release records are retained. No full-suite PASS is claimed for the final head: the applicable verify-publish gate was run after the bounded corrections rather than repeating the unchanged slow suites a third time.

Final focused log SHA2562051d7ffaadfd93432304ba6919ab50148c1092a74946c57ab8cf250de867e79; publication gate log SHA2561da79ed674f2302d2dc11c116a093dc6ec9138980180fcf32aeaee0b17a2cf16. The frozen source bundle has SHA256b98da7b2c30f6a070401c853fd704c8eb99c597e97f124e636efee29ce3877ee and prerequisite d98dc463896489c43d5e3425ea3c0863f2a45005. It includes base18ba plus the exact source commits and is ready for independent source review.

# Concrete publication packet and current limits

Architect's answer confirms no current admitted publisher route. The review-only packet records this exact branch/head/base, bundle, old installed host/tool/controller pins, one-hour command bound and a proposed2026-10-12T12:00:00Z deadline for operator review. It is explicitly non-executable. The old pinned controller0822cce9 hard-codes2026-10-11T22:59:59Z: policy validation refuses a later expiry and execution/outcome checks also enforce the cutoff. Retaining its digest cannot make a config-only renewal work. A separately reviewed controller/helper qualification with measured new hashes, or another admitted protected publisher route, is necessary. Those replacement hashes remain null. No old receipt, actor GitHub credential, expiry edit, source push or PR creation occurred.

SOW225 through228 record the before-build plan and successive discoveries; this final substantive head batches them for one D2 and records review request. Source review is separate from records review and from publication permission. The signed release component and Go-only release direction remain in force for future releases; no Python packaging was restored or removed.

The1.4.1 draft2 P1/P2 changes remain documentary findings awaiting pinned successor review. The announced zeocore digest-vector merge is an input for the next stage, not implemented canonicalization. Durable intents, original/current subject snapshots, authenticated transport, resolution/reconciliation, holder custody, actual two-host wake/read qualification, actors.yaml projection dry run and service-account grant qualification remain separate work. All decisions and findings in this cycle are filed in the SOW chain: yes.
