---
sow: runtime-local-inference
n: 23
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

Continuation of SOW22 under the consolidated routine qualification commission in issue693 comment5655246509. Production restoration remains closed and all production services, bindings and actors were preserved.

Receipt candidate3b1478812ea50bef9b3762d2ee3e3c2be25531c2 passed isolated qualification1e7007ec1de9fdf4c2d079d86620952b6ee6c62884e30f3c43fefc0b87e49ac4 at19:59:08.698463Z. Full268337-byte log SHA256265dda39dfe533c4d9113a1d516139153dad728b6104467da713a8c57628f058. All novel normalized lines were inspected against the previously inspected host-memory log, including expected startup-refusal output. Full make verify,20 repeated receipt and inference race cases and cross-builds passed. Publication receipt29240acda8ef4a5f4734ba358437d44456ca03b3154e8f6c8e22c6fbadb653be. Exported Darwin binary SHA2564c22cdd1884553ca20f96e72486cf6b48319fca82d6731f79817a8f5abe7c1a3.

An actual restart falsified the prior assumption that the Codex dispatch fence was complete. The exact private daemon PID19840 resumed the existing review provider thread at19:59:55Z. Codex Poll returned nil for an unrecognized old turn, so the overdue control issued an unwanted followup, actual provider turn01a09c5a-df4d-7730-b096-7d8285522211 at19:59:56.254757Z. Observed state then became HELD with follow_up_count2 and an identity-conflict reconciliation error. Principal stopped only that exact daemon after checking its full command; its exit0 was observed. The provider trace records the new turn start, but no completion or new token counters were observed. It is neither a successful review nor a consumption receipt. The private root retains corpus-review-unexpected-followup-v1.json and the original command/dispatch journal. No accounting or receipt record was manually repaired.

Candidate927ae4b fixes this direct cause: Codex Poll now requires a locally known turn and exact provider-session, coordinator-instance and process-incarnation equality. Unknown turns return the existing turn-unknown refusal that holds the command without a new dispatch. The new controller regression test advances past the acknowledgment deadline after losing provider turn knowledge and requires HELD with one original injection and no followup. A separate test rejects each mismatched fence while preserving the current pending turn.

Candidatec170e3a6576e32a99a41ac0a1c624d74cdb4e0b1 adds an explicitly joined single-engine host pool to the host-memory policy digest. It retains an immutable claim and durable current occupancy across Runtime roots. Losing the worker flock is insufficient: the old root must still exist, its exact job/profile/attempt must be found, its journal must record independently authorized accounting closure, and any recorded engine incarnation must be absent. Reading another root never calls NewStore or creates/chmods it. Tests cover concurrent cross-root refusal, worker descriptor loss while the child lives, kernel absence without recovery, wrong-principal recovery, authorized recovery without effect refund, prelaunch interruption, symlink/public pool refusal and missing prior journal. Other OS applications remain accounted through aggregate byte samples and headroom; this is not a hard reservation or universal enrollment.

Combined qualification898ed41c344ab0e0de3035de75c0684795f0449d3e1270b258b4363d8cfe4e84 is running fromc170e3a. Plan/tmp/runtime-inference-routine-pool-20260913-v1.json digest019027b51d2171b6c5d58aa420f154a6017ab5224b93ac12d3c76fd661ff9509. Publish and export only the exact passed head. The two new source commits have not yet been published by this record.

Development-v2 retains every input byte and corrects candidate rationale for dev08,dev26,dev34. Dev20 becomes insufficient_evidence because the actual supplied view omits the delegated helper bodies; its previous conflict label depended on unavailable context. Dev28 remains potential_conflict because its actual input includes the separate package header. Oracle SHA2568a8157b8016897c647391a0988d7cb7204d449426593b7773336f936d0d48deb. Counts are now19 adequate,11 uncertain,10 adversarial; all40 remain development-only. No Qwen run or held-out qualification has occurred.

The prepared review snapshot-v2 added all input JSONs. Prepared snapshot-v3 additionally includes a hash-checked complete catalog and12 distinct supplied source views, preserving all40 individual inputs. Core review bytes115729. All candidate labels remain Principal-authored and pending independent source-backed reconciliation. The new admission script/tmp/runtime-corpus-review-admission-20260913-v2.rb will allocate a fresh read-only provider session through Runtime, supersede only the private principal binding at epoch2, and admit a new bounded40-case review packet. It is not yet run. Its declared context fallback is65536 tokens, not a claim of a hard provider token limit; the provider reports its own actual window and usage. Result scope is one analysis turn and at most2000 words, no network or mutation authority.

The prepared profile script/tmp/runtime-metal-pool-profile-20260913-v3.rb chooses /Users/rodbot/.local/share/zeo/inference-host-pool-mac-mini-20260913-v1 for explicit shared host exclusion and keeps8GiB engine/3GiB OS headroom. It is not yet run and has admitted no capacity or model. The live host must be reobserved after qualified CI export; only our own idle CI VM may be paused. Source-backed independent review, actual separately attributed CPU/Metal operation,160 frozen independent held-out cases, all three costed baselines, and20 actual assignments over five actual operating days remain open. Continue without another elders checkpoint.
