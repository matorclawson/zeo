---
sow: runtime-local-inference
n: 22
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: elders issue693 comment5655246509
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

Continuation of SOW21 under issue693 comment5655246509, rechecked live with no newer elders comment. Work continues internally toward the full routine qualification; this is a durable checkpoint, not an elders handoff.

Runtime PR123 publishes fea27a2a0895a68ccba6898ded4874f9efbc9138. Host-memory qualification b250b57d9681e77fc0e90d4d1a674ceb890c1ac24836bff6886928def512b9be PASSED at19:36:23.857537Z. Full258205-byte log SHA2562c09547178aaaffb5b0bcbd864ebbb980fa2e5f731f5cd07082714f9182cbd47. Publisher receipt92ac433d241718c576b4ca8d5b1b0090accf56fde1c9cd43b58f10e3c16a3b51. Exported Darwin binary SHA256231943af4207e71f181b748becb61076d4bf95e04b79e35ac5968f4d4b91eefd is retained under the private qualification root's pins directory.

The dedicated root remains /Users/rodbot/.local/share/zeo/inference-routine-qualification-20260913-v1, mode0700. A first experimental host policy with8GiB engine budget and4GiB free headroom refused both before and after stopping our own idle CI VM. No production service was stopped. A separately recorded v2 experimental policy retains8GiB engine budget with3GiB headroom and53GiB other-consumer budget on the64GiB Mac mini. Preflight19:40:29Z observed12086558720 free bytes and admitted the preflight only. It is not a hard reservation or Metal qualification. Exact profile4feb4a2f51953001505ac99236d2f4625298f13e10b29f5c0f808c5be7c7d200 and host-memory reference07414cde541348409dec7f1a614d97995017654c0cbfb142ca335945b9e1ac48 are retained in metal-host-profile-input-v2.json. No model server was run. A changed Runtime binary requires a newly hashed profile. Cross-root durable capacity coordination remains an implementation dependency.

Supported organization and actor admission established a bounded read-only development-corpus review at endpoint_c13f9a5e65f851a12201, provider session01a09c43-1137-7933-a5b4-c9ec9c484b83, packet_35ce29db54a09e195d74 and attempt_da6f35c4509a61547a71. The actor read pinned source artifacts and produced a substantive review of all40 candidates. Its actual turn01a09c45-7aa7-70b3-88c6-4ae5357ba138 completed19:40:02.829Z. The raw19545-byte output is corpus-review-actor-output-v1.txt, SHA2566187cd15945b09950aa9b50a6075a10cc378ec7194c2d47a8000245e8493f452. Actual provider counters report233269 input tokens including195712 cached,6509 output and911 reasoning. These are review costs, not evidence of productivity improvement.

The actor returned safe_boundary as JSON boolean rather than the required string, and a placeholder provider turn identity. No receipt was admitted and this is not a successful control-consumption claim. The controller silently discarded the decode failure, leaving the command injected and vulnerable to a later unnecessary followup. Our exact private daemon was stopped19:44:59Z before that followup deadline; production processes were preserved. Candidate3b1478812ea50bef9b3762d2ee3e3c2be25531c2 records bounded malformed output and full digest as rejection evidence, holds the command without automatic reinjection, and corrects the prompt to explain protocol-owned turn identity and string boundary fields. The actual commit is verified in the next paragraph; no receipt is coerced or fabricated.

Exact candidate HEAD: 3b1478812ea50bef9b3762d2ee3e3c2be25531c2 was verified against Git before filing. Qualification request1e7007ec1de9fdf4c2d079d86620952b6ee6c62884e30f3c43fefc0b87e49ac4 is running from its recorded immutable request. Plan/tmp/runtime-inference-routine-receipts-20260913-v1.json, digest881577a1eefbc8036debc3c019005e4d9f3a1b73e3c8e7ceaa2950b9b1204079. Publish/export only the exact passed head. The CI VM was restarted19:45:17Z for this qualification.

Review findings require source-backed reconciliation. Dev20 lacks the delegated helper bodies needed for its supplied-view conflict label. Dev26 rationale confuses file and directory ownership checks; its insufficiency label remains. Dev34 rationale reaches beyond supplied view; dev08 has an inexact null quote. The review claimed dev28 lacked package-header evidence, but actual inference input contains a separate first-eight-lines header source. The review snapshot omitted complete input JSONs, so this finding is not accepted without correction. Prepare a new snapshot with all actual input views and a new authorized review turn. Preserve the malformed output and old corpus versions. These cases are development-only with heavily overlapping source families, not160 independent held-out cases.

Next: finish receipt qualification, restore only the private actor under supported ownership, reconcile development labels with full inputs, implement shared host ownership/recovery, qualify actual CPU and Metal operation separately, freeze independently reviewed held-out families and run all three baselines with full cost accounting. The five actual operating days,20 distinct preparation assignments and three families have not started. No routine qualification or production restoration is claimed.
