---
sow: runtime-local-inference
n: 11
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-13
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

The connected inference milestone continues under issue 693, including the elders' comment 5654048836. This records intermediate evidence and an actual admission defect, not milestone completion or a request for another Operator decision.

The Operator explicitly authorized choosing a dedicated private root and establishing the actor and bounded evidence-mapping assignment through supported Runtime admission. The chosen root is `/Users/rodbot/.local/share/zeo/inference-actor-canary-20260913-v1`, mode 0700. Production roots, bindings and services are untouched. Its `scope-v1.json` records one actor, one analysis assignment, one model process and at most five effects. Source files were archived from runtime commit 06e25e683bcd31bfccb0edb671132eac8b539252 into its snapshot directory; the final source catalog and exact view access still require admission.

A private foreground daemon uses the installed qualified binary SHA256 23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd. Supported `actor session allocate-codex` allocated thread 01a09b6c-c525-7c02-bcd5-da16b9ced58a. Supported `organization bind` authorized its principal binding. Supported `actor endpoint launch` then failed with `codex app-server thread/resume: -32600 no rollout found for thread id 01a09b6c-c525-7c02-bcd5-da16b9ced58a`. Preparatory requests and receipts remain in this root. No endpoint or grant journal records were fabricated. Local Codex reports ChatGPT authentication; actual inference access is not yet demonstrated.

The concrete defect is that Allocate closed the fresh app-server connection and Start opened another connection and attempted resume before any rollout existed. Runtime commit ae2e31071846ad3308f5c5db13241e1acb5fb082 retains the allocated connection and transfers it to the matching endpoint, bounded to sixteen pending allocations and five minutes, closing it on timeout or shutdown. Worktree and model must match the original allocation. A regression helper refuses fresh resume; qualification is pending. This is an implementation dependency within this milestone. A deterministic helper is not useful actor consumption.

Local Runtime branch master/runtime-inference-connected-20260913 is based on merged c77a44a220deb242d8146c6ac3c7f8360a712d24. Commits d8092ec64c1c877f1ceef873736469a107ebc1fa, c72e084adb956405e1c41acb618a57ecc300c195, 06e25e683bcd31bfccb0edb671132eac8b539252 and 92395f709f1f888b8dc245975cba2337c5b94a40 add pre-exec launch ownership, exact bounded evidence-map validation and atomic selection, immutable admitted input and deadline, and active binding/work/source authorization. These are components, not a connected service. Process slots do not establish memory or device capacity. Recovery preserves the charged effect.

Full gate at 92395f709f1f888b8dc245975cba2337c5b94a40 passed qualified request 3b76e8a0193db39004565eb042f3bdf0a7153edd970658342ac5bf56e9734b8c on 2026-09-13T15:45:53.910358Z. Plan runtime-inference-connected-full-20260913-v2 digest 30f1c49797df23eae358abbb03a41cbfd8d521ead83ed0f4b9421e013ba54b08; log 123796 bytes, SHA256 3d65bad69878d8605e0f0162737a0143aeb0a093d42c1822c0f1ffea8f224a99. The receipt and tail have been inspected; full log enumeration remains due before final evidence claims. This receipt does not qualify later commit ae2e310.

Next: qualify and deploy the corrected Runtime only into the canary; establish a fresh supported endpoint and bounded work packet with explicit pinned source views and result-delivery authority; implement the durable qualified-profile worker and actual result dispatch; demonstrate actual model inference, client disconnection tolerance, source-reference inspection and substantive actor task output. Native memory/quality and capacity evidence remain outstanding. A failed launch after durable launch intent currently conservatively holds the slot while its launcher remains alive; complete a proved abort/cleanup path without refunds. Recheck assignment seats and final delivery authority. No milestone closure is claimed and no Operator action is requested.
