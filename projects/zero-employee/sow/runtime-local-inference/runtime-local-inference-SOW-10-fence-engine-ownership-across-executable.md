---
sow: runtime-local-inference
n: 10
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

# Fence engine ownership across executable transitions

This is a self-review correction to SOW09's engine-uniqueness claim. The previous comparison used the complete processidentity.Identity, including executable path. A real exec can change that path without changing PID/Birth, allowing the same incarnation to acquire a second admitted job. The previous qualification remains a true record of its tests, which did not exercise this transition. Revision8 and SOW09 are retained; this revision annotates the claim rather than rewriting testimony.

Runtime commit bad428b367761d76f4649e0116c36534ff53916f changes the duplicate-owner fence to PID and kernel Birth. Full current child identity verification still occurs before binding. A new behavioral test binds an owned shell to job one, instructs it through stdin to exec sleep, verifies changed executable with unchanged PID/Birth, and requires a second-job claim to refuse. This tests the actual kernel transition rather than manufacturing matching identity structures.

The final isolated plan first runs that same regression against the preceding ownership implementation and requires its specific second-job acceptance failure. It then removes only the owned temporary copy and runs 20 race repetitions of the full owned-evidence suite, the existing adapter suite and the complete repository/release/CLI/cross-build gate. Expected preimage exit1, crash-child exit42 and watchdog refusal exit2 are explicit fixture outcomes. No production process, model or host candidate is run.

Runtime PR121 and org PR707 were temporarily changed to draft while this correction was qualified. Issue693 comment5653862444 recorded the finding before final qualification. The final revision9 flat packet preserves revision8 in full, adds corrected source and regressions, and carries the complete final qualification and publication evidence.

The one-job/one-charge lost-reply proof and independent process-slot recovery remain implemented. Actor-disconnect independence, authenticated source/delegation routing, pre-start recovery, general physical-consumer accounting, real model supervision, capability result acceptance, scheduling and actual actor consumption remain open. The accepted parser/outbound/storage findings stay closed. Production and end-to-end usefulness remain unqualified.

All decisions and findings for this correction are filed in the SOW chain and packet. Continue the existing ownership commission; this record grants no production admission and requests no new architecture-permission round.

Final request 50561282d9e129efb32415804e4f370ecf88b793533c92ea81f35bf732f91f91 PASSED at 2026-09-13T14:31:18.148111Z, plan digest 824882651ddd2fa4f711f856bdaa8019e04889b333b13c091c97447746faf404, head bad428b367761d76f4649e0116c36534ff53916f. Its complete 81017-byte log has SHA256 9ccfd7402844322592fd185b49001ccb82a9c6f617e21d2c60744e81422eaaee. The controller revalidated the signed receipt and exact log bytes. The final gate includes 20 race repetitions, make verify, CLI/release checks and cross-builds.
