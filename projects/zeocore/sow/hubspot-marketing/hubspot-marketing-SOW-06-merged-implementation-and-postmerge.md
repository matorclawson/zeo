---
sow: hubspot-marketing
n: 6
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

# PR53 merged and returned reviewer feedback addressed

Advances SOW05. Operator merged PR53 as 8019154c3e3d911a1736df077fa98d3022f7840d before the Steward independent review returned. Merge tree equals reviewed d99a2e8974ef5c4ea730836b48a1d88443a2b9c2. Both main and principal worktrees were fast-forwarded before new work. This is recorded as independent postmerge review; no retroactive premerge code approval claim. The other reviewer could not access the source and issued no approval.

Steward source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5575856441. Source-blocked review: https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5575767686. Our detailed response: https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5576145347.

## Review dispositions

N1 MEDIUM fixed in84640d33: workflow.py tolerates the four optional response behavior fields only when null, and null-valued action decorations. It copies provider data without mutation. Nonnull unknown behavior and empty typed trigger objects remain refused; the broad empty-object suggestion was not treated as established inert semantics. Nine postmerge regressions include these positive and refusal boundaries.

N2 LOW fixed: remove=True reads get_workflow_identity, checks contact workflow type/objectTypeId/flowType and reviewed revision, then resolves the existing v4-to-v2 mapping. Unrelated graph drift cannot block the risk-reducing removal. Existing enrollment still validates the supported graph and email versions. The workflow_identity read exposes the approval record.

N3 LOW fixed: malformed provider publishDate is caught and replaced by a fixed direct-client error. Capability sanitization remains unchanged.

HubSpot focused suite now143cases. Full gate immediately after HubSpot fixes passed3614, four skipped,90.19percent. The subsequently combined Kit candidate passes the final gate below.

F3 correction: SOW04 and the tutorial already name Principal Zeocore as monthly/pre-release version-watch owner, next2026-10-07. F8 clarification: SOW04 already records first-class tools/builtin capability composition under delegated Operator authority; Kit follows it as a second provider. No formal org-wide Master ruling is claimed. F2 MANUAL workflow beta remains a live validation item; no undocumented LIST_BASED fallback introduced. N1 response compatibility is also a priority for the first portal check.

Candidate https://github.com/profrodai/zeocore/pull/54 is a820b63907ac5001be1ab057b71018edc5b7bd1d on base 8019154c3e3d911a1736df077fa98d3022f7840d. Two commits: 84640d33 HubSpot review fixes; a820b639 Kit marketing. Local head equals origin/principal/zcp3/hubspot-marketing-20260907. Both Zeocore worktrees are clean; exactly main and this principal session branch/worktree remain. Main is the PR53 merge, not this new candidate.

Final make verify and unchanged pre-push hook: 3730 passed, four skipped, 90.37 percent coverage. Final CPython 3.14.3; make build source and wheel pass; wheel client, capabilities and entry point inspected. No version bump or release. Code review requested at https://github.com/rodriveracom/org-zeroemployeeorg/issues/621. Hosted verify Python3.14 and zeo already pass; verify-all was still pending at this filing. No independent approval of PR54, live provider acceptance or production readiness is claimed.

Offline relay artifact /Users/rodbot/code/zeroemployeeorg/recovery/zeocore-cleanup-20260907/marketing-review-dossier-a820b639.zip, 3837260 bytes, SHA256 059b532e57e40970b55b08ae16cf5a924c6a7cd75e7fc0adc16149aaee43af7f. It contains the full candidate public repository, imported contracts/config/tests, complete diff, full Kit and pinned HubSpot schemas, original review comments, gate/build logs and verified per-file manifest. It embeds the original d99a2e89 HubSpot dossier requested by the source-blocked reviewer. It is ready for Operator relay, not falsely claimed as an uploaded attachment. First dependency install needs a package index or pre-provisioned environment, and final CPython3.14; no third-party wheels are vendored.

## Next and resting state

Review and normally integrate PR54; follow kit-marketing SOW02 for the combined candidate. Existing test portal, entitlement, designated recipient, actual render and delivery checks remain pending. The ready offline artifact lets the source-blocked reviewer perform actual code review before those credentials exist. Original HubSpot implementation is on main; postmerge corrections and Kit are pushed and HELD on independent review. No production or live provider acceptance claim.
