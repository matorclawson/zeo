---
sow: runtime-woodpecker-retirement
n: 25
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

Normal non-draft org PR711 is open at c5b9f89cdae6302440e27f75f0f9b17a9415986b. Standing qualified Go service c3a391be01638d720dfec2e512f1068340c92728 was running before PR creation and automatically discovered it. Runtime c3a391 passed signed request 3695d8dd6285b1fea755cec9e9c6eff8eb844831e58c9f82b5f56687e351eeba and qualified publication; Darwin binary SHA2563793bd4a46095b014f2ee9b10aa0c3903cd6f2435d15c974aff784f3bda6c713. This is source-specific qualification, not proof that the new production lifecycle completed.

Woodpecker automatically executed pull_request pipeline22, provider ID61, with commit c5b9f89c and ref refs/pull/711/merge. Both pinned clone and full corpus gate succeeded. Actual gate log SHA256772c1a6754bf6645e285060c5b2359e9b0d39a55fc9d5938cc653f858f0aed5e contains comparison base565b491ac1155f1c7842a943de8503670edc8e8e, 24 graded passing changed artifacts, final full-gate GREEN and all three credential-read refusals. Clone log SHA256bed63958b95fcc630aa3e10d9b522275c1112cd2554c8f7b8c936952a7304536. No successful Runtime check or receipt is claimed for this run yet.

Actual GitHub initial pending-check creation returned422 because conclusion:null is not a valid string enum. The local HTTP test double had accepted this invalid payload. The actual error was reproduced with the same restricted App scope and captured without credentials; no check was created by that failed diagnostic. The standing reconciler was stopped before repair, and Go worker admission stopped cleanly with durable STOPPED at19:50:09.94309Z. Production services remain preserved.

Implementation corrections omit conclusion from pending requests and require an empty conclusion in readback, accept the exact GitHub merge-event ref while retaining actual PR-head equality and range proof, and reconcile the actual Woodpecker manual message wrapper rather than comparing the raw submitted message. A pre-admission failure also writes pending metadata so storage or source acquisition failure cannot preserve an old successful check. Tests cover the real422 shape, both ref identity and foreign-source negatives, exact manual wrapper and invalidation of a prior success before request admission. Full isolated gate v6 and v7 were intentionally interrupted with exit137 as additional provider contract mismatches were found; their logs are retained and are not passing evidence. Final combined gate v8 is running against the new source overlay. Commit and signed qualification must follow its success before service replacement.

Actual GitHub webhook delivery occurred for PR711, but administrator redelivery remains unproven. Principal GET /repos/rodriveracom/org-zeroemployeeorg/hooks returned404 with an explicit admin:repo_hook scope requirement. Authorized webhook administration is the exact prerequisite for inspecting delivery identifiers and requesting redelivery. No alternate user identity or extracted forge credentials are used as a workaround. Ruleset21196718 still requires zeo/App15368; complete administrator export provenance and the authorized narrow replacement remain open, with independent approval also required. No Actions workflow has been disabled.

The three org Actions workflows provide changed governance on PR/main, manual corpus and changed SOW/ruling integrity, and PR/main dry watchdog fixtures plus live-sweep refusal. None contains schedule or cron. Workflow v7 runs changed governance followed by the Go corpus gate covering corpus collisions, document rules, watchdog selftests and no-live-sweep contract. Execution replacements must still be qualified through normal update, manual/retry and protected-main paths before retirement. Existing Actions workflows reference retired Python artifacts, so rollback cannot be described as functioning merely by re-enabling them while budget and implementation remain unavailable; preserve protection and repair the replacement if a functioning old executor cannot be restored.

Inference handoff SOW46 on principal/runtime-inference-routine-20260913 records useful consumption but failed routine model quality, qualified Runtime16ee62983366e78257e92d032df2bf73c9ac73c4 and stopped private services. That source is not an ancestor of this CI branch; its qualification must remain distinct. Do not escalate to another model or claim routine production readiness. After the protected repository path, perform a real bounded Runtime-managed inference operation under explicit private admission, preserving known model limitations and production actors. Fleet retirement and arbitrary observation days are not prerequisites for that operation.
