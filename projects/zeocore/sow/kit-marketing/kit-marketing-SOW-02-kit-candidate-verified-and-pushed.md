---
sow: kit-marketing
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator Kit directive and reviewer follow-up 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD

# Kit implementation ready for independent code review

Advances SOW01 from design to a verified, pushed implementation. The Operator requested the same marketing surface for Kit; Principal zcp3 executed under the original explicit implementation/integration delegation. The first-class provider decision remains: distinct integrations/kit and tools/builtin/kit with the existing registry and shared effect/host contracts, no HubSpot import, new registry or dependency.

Candidate https://github.com/profrodai/zeocore/pull/54 is a820b63907ac5001be1ab057b71018edc5b7bd1d on base 8019154c3e3d911a1736df077fa98d3022f7840d. Two commits: 84640d33 HubSpot review fixes; a820b639 Kit marketing. Local head equals origin/principal/zcp3/hubspot-marketing-20260907. Both Zeocore worktrees are clean; exactly main and this principal session branch/worktree remain. Main is the PR53 merge, not this new candidate.

Final make verify and unchanged pre-push hook: 3730 passed, four skipped, 90.37 percent coverage. Final CPython 3.14.3; make build source and wheel pass; wheel client, capabilities and entry point inspected. No version bump or release. Code review requested at https://github.com/rodriveracom/org-zeroemployeeorg/issues/621. Hosted verify Python3.14 and zeo already pass; verify-all was still pending at this filing. No independent approval of PR54, live provider acceptance or production readiness is claimed.

Offline relay artifact /Users/rodbot/code/zeroemployeeorg/recovery/zeocore-cleanup-20260907/marketing-review-dossier-a820b639.zip, 3837260 bytes, SHA256 059b532e57e40970b55b08ae16cf5a924c6a7cd75e7fc0adc16149aaee43af7f. It contains the full candidate public repository, imported contracts/config/tests, complete diff, full Kit and pinned HubSpot schemas, original review comments, gate/build logs and verified per-file manifest. It embeds the original d99a2e89 HubSpot dossier requested by the source-blocked reviewer. It is ready for Operator relay, not falsely claimed as an uploaded attachment. First dependency install needs a package index or pre-provisioned environment, and final CPython3.14; no third-party wheels are vendored.

## Result and behavior

Thirteen canonical kit.marketing capabilities cover read, broadcast save/send, sequence save/email save/email publish/state/enroll, subscriber create/unsubscribe, tag save/membership and delete. 115 Kit-focused tests prove HTTP wire behavior, existing registry invocation and all 24 Kit+HubSpot projections, safe errors/no retries, consent refusal, identity and digest mismatch, pagination completeness and sequence validation. examples/kit_usage.py executes through the real registry/client and MockTransport and reports separate draft57/send58 IDs plus SIMULATED. docs/tutorials/kit-marketing.md covers use, host admission and live limits. pyproject.toml installs kit.marketing discovery.

Kit current source https://developers.kit.com/api-reference/v4.json retrieved 2026-09-07 SHA256 a8edeb6df018764cb7b7126185ac9bcf0d9c75bbb3917f2d0665adb4135c5e76. The fixture preserves selected upstream operation definitions and success examples, not generated expectations. Current sequence and email CRUD is verified in source despite stale search summaries.

Decision made concrete: sending POSTs a new broadcast built from reviewed source-draft bytes and approved schedule/web flag. Source remains private unscheduled draft; returned new ID is the send/cancel/metrics identity. This avoids update prose that couples scheduling to public=true, without silently adding web publication. Draft editing still uses PUT send_at=null per documented draft semantics, against the schema's nonnullable string. Single logical filter groups follow prose despite schema requiring all three. The tests name both exact schema exceptions and the guide explicitly requires live validation. This is not a claim that all provider semantics are settled.

Sequence authoring is paused and unpublished; full bounded snapshot binds the sequence and up to100 email steps before edits, publication, activation or enrollment. Mutable stats/counts omitted, actual emails included. Publication/activation can affect queued readers and require host-authenticated render/audience approval. Pause depends on reviewed sequence identity/settings rather than intact email graph. Null preview text and hourly day-schedule response decoration are tolerated; invalid content, delays, IDs/positions or partial pages still fail closed. No automatic consent repair or per-subscriber removal endpoint invented. Active creation requires independent evidence; provider upsert state is preserved. Global unsubscribe is an explicitly separate account-wide effect. Tag add/remove declares possible Visual Automation communication effects.

## Boundary and next act

Host owns proposal organization/publication/assignment/connection/destination/artifact bindings, admission, independent evidence, durable attempt ledger and delivery reconciliation. Dynamic audiences/templates are not recipient snapshots or capped. No exactly-once guarantee, compare-and-swap, distributed lock or generic Sovereign Agent external-receipt acceptance invented. API acceptance is not delivery; revocation/local cancellation is not provider cancellation. The host composition surface is implemented; live host/provider acceptance is not claimed.

Next: record final hosted aggregate, receive exact-head reviewer findings on issue621/PR54, correct and rerun gates if changed, obtain normal last-push approval and integrate. Test-account entitlement, real render, private scheduled-copy behavior, PUT draft discrepancy, queued sequence behavior, suppression/consent and designated recipient remain live acceptance items. Principal Zeocore owns pre-release/monthly API drift watch, next2026-10-07. No unilateral scope reduction or unsafe fallback.

Resting state: implementation and artifacts complete, pushed review candidate; independent review/merge and live provider checks pending.
