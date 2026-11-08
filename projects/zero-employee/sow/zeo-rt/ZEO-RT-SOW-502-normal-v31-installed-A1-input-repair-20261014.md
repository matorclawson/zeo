---
sow: zeo-rt
project: zero-employee
n: 502
rev: 1
supersedes: 501
schema_rev: 17
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeo-rt#501, zeocouncil ans_ab32a6e0bce77d3c, architect msg-architect-20261014T124119Z-20eeb4"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: bd7c5c9ac78c7dcdc1c545bdba00dd740a2d937b
last_head_work_repo: bd7c5c9ac78c7dcdc1c545bdba00dd740a2d937b
status: HELD
lifecycle: SELF-CORRECTION
done_when: "Council exact0c9ffaa3 v3.1 vote then Architect second voice then ENG input/sequence fixtures and actual Operator remaining-step RESULT"
restaufwand: 3
restaufwand_unit: exact_voices_native_qualification_operator_result
next_three_acts:
  - "Request fresh exact v3.1 source review of installed-A1 snapshot and input fixtures"
  - "Obtain Architect voice then qualify native fixtures without root/service effects"
  - "Send qualified b/c-only paste for rodadmin through Architect"
---

# Correct the missing step-b input and false no-payload assertion

DELIVERY: b/c-only v3.1 paste0c9ffaa3d3510ef0b42f8a773ce19ca5b802dba1512a919bad3e471e748acf81; prefix20a796bcc7a134347a640a47a95e7d4c4da93bf5764788f0b98a031a864450b8; live remains fa700053. Evidence and manifests under evidence/zeo-rt/sow502-20261014.

Council AMEND on501 is accepted. My first v3 removed shared input staging but left step b reading it; it also retained an unused embedded A1 blob, contradicting the no-payload claim and the prepared test assertion. That source was never released or run by the operator. The incorrect501 claim is explicitly superseded here; append-only records retain the failure.

v3.1 takes option(b): step b verifies installed A1 SHA55fb before acquiring prefix.lock, copies it into its own private evidence directory0600, verifies the captured SHA55fb and slurps that copy to generate paired config2cbf. It no longer reads STATE/inputs/council-A1.json. Root paste carries no embedded A1 blob/hash/input staging or step-a invocation; it verifies the existing installed A1 and runs only b/c. Exact identifier/leaf requirement, binary hash first, run-as-rodadmin guard, scope18, role/custody/locks and independent rollback stay as501. No private packet, key or root service is read/changed by RT.

The static input-contract test checks absence of shared staged-input dependency, installed preflight before lock, and copy→hash→slurp ordering. Prepared native fixtures now execute the actual input-generation lines under owned paths and an inert install shim, comparing actual snapshot55fb/paired2cbf bytes, and refusing drift/missing input before generation. Seven outer inert sequence/refusal cases remain. Native execution is NOT_RUN pending Council then Architect; Mat performed syntax/static parsing only. Read-only real signature proof7d4a6da4 from501 remains applicable because signing clauses are unchanged.

Concurrent source work: full18169d actually completed with native/runner/full-native0, clean0bytes, logb80e414984bc2e0d2b2fb1853db5ac04dd8ae1ce467737de35e2b27eb6f970ef and bundle1c08f83dfa032d7e02b3374758d50b04101e7a86451f6d0e6da1f0ef9e8f5d33; original12518 released normally30m and observer14208 returned0. It remains AMEND, not frozen. Source187 data7838ca8f and raw22a5652539 are authored on0f4e: preserve168, replace seat128 with81, add six semantic refusals, fix rawseat progress1, canonical-one controls, new release fragment. Shared raw test and native qualification still needed.

Consumer fd931 owner reports181/0/full32e6ec9e, but seat128 is jq-program-only; raw framing/semantics are still open. Wake d48d83a5 source fixes pipes/numeric guard but is uninstalled and lacks an actual failing-jq watcher witness. Provider84620f80 is fence preparation, not installed lifecycle/capacity. Provisioning ruling v1 current48df is superseded by v2e73d8fec: three new seats on ENG, no ZeoWork; exact product launch/auth/capacity and first heartbeat still required. Other follow-ups are v14 scope, exact ProfRod SSH/thread launch binding and one-minute latency/placement audit. No guessed actor launch, actual migration, source publication/freeze, repaired live result or six-part completion is claimed. All findings are filed through502; private checkpoint is not an admitted actor ledger.
